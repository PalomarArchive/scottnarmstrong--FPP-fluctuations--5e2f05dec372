module

public import FPPFluctuations.Lattice.Move.Repair
public import FPPFluctuations.Frozen.Lattice.Defs.SlopeCost
import FPPFluctuations.Lattice.ApGeom.Bounds
import FPPFluctuations.Lattice.StrictCmp.HighEdges

/-! Aperture Proposition move, aperture.tex lines 134–159 and 287–294. -/

public section

open CurvatureVariance MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology BigOperators

namespace FPPLattice

private theorem apertureMove_lipschitz_of_tilt {G : ℤ → ℝ} {β e L : ℝ}
    (hβ : |β| + e ≤ L)
    (hG : ∀ i j : ℤ, |(G i - β * i) - (G j - β * j)| ≤ e * |(i : ℝ) - j|) :
    ∀ i j : ℤ, |G i - G j| ≤ L * |(i : ℝ) - j| := by
  intro i j
  calc
    _ = |((G i - β * i) - (G j - β * j)) + β * ((i : ℝ) - j)| := by
      congr 1
      ring
    _ ≤ |(G i - β * i) - (G j - β * j)| + |β * ((i : ℝ) - j)| := abs_add_le _ _
    _ ≤ e * |(i : ℝ) - j| + |β| * |(i : ℝ) - j| := by
      rw [abs_mul]
      exact add_le_add_left (hG i j) _
    _ = (|β| + e) * |(i : ℝ) - j| := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_right hβ (abs_nonneg _)

/-- Aperture Proposition move, given the polynomial contact estimate.
The coupling inequality applies to each old optimal path. -/
theorem exists_aperture_move_of_inputs
    (h_exists_contactMass_le_of_orderedStarts_of_bounds :
      ∀ (F : Measure ℝ≥0) [IsProbabilityMeasure F],
        (∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F) →
        F {minWeight F} < 1 / 2 → ∀ (P : Measure (Config 1)) [IsProbabilityMeasure P],
        IsIIDWeights P F → ∀ (μ : PtNorm 1), IsTimeConstant P μ → ∀ (t₀ : ℝ), |t₀| ≤ 1 →
        ∀ (d₀ D₀ b₀ δ r : ℝ), 0 < d₀ → 0 < D₀ → 1 / 2 < δ → δ ≤ 1 → 0 < r →
        (∀ v : ℝ, |v| ≤ r →
          d₀ * v ^ 2 ≤ slopeCost μ (t₀ + v) - slopeCost μ t₀ - b₀ * v ∧
            slopeCost μ (t₀ + v) - slopeCost μ t₀ - b₀ * v ≤ D₀ * |v| ^ (1 + δ)) →
        ∀ (α : ℝ), 0 < α →
        ∃ C N₀ : ℝ, 0 < C ∧ 2 ≤ N₀ ∧ ∀ (K : StripCompetition) (a b : ℤ),
          N₀ ≤ K.N → ApertureOrderedStarts K a b →
          (∀ k l : ℤ, |(K.G₁ k - b₀ * k) - (K.G₁ l - b₀ * l)| ≤ (K.N : ℝ) ^ (-α) * |((k - l : ℤ) : ℝ)|) →
          (∀ k l : ℤ, |(K.G₂ k - b₀ * k) - (K.G₂ l - b₀ * l)| ≤ (K.N : ℝ) ^ (-α) * |((k - l : ℤ) : ℝ)|) →
          (∀ k l : ℤ, |(K.F k + b₀ * k) - (K.F l + b₀ * l)| ≤ (K.N : ℝ) ^ (-α) * |((k - l : ℤ) : ℝ)|) →
          ∀ h : ℝ, 1 ≤ h → K.contactMass P h ≤ ENNReal.ofReal (C * h ^ C))
    (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) (t₀ : ℝ) (ht₀ : |t₀| ≤ 1)
    (d₀ D₀ b₀ δ r : ℝ) (hd₀ : 0 < d₀) (hD₀ : 0 < D₀) (hδ : 1 / 2 < δ) (hδ₁ : δ ≤ 1) (hr : 0 < r)
    (hG : ∀ v : ℝ, |v| ≤ r →
      d₀ * v ^ 2 ≤ slopeCost μ (t₀ + v) - slopeCost μ t₀ - b₀ * v ∧
        slopeCost μ (t₀ + v) - slopeCost μ t₀ - b₀ * v ≤ D₀ * |v| ^ (1 + δ))
    (α : ℝ) (hα : 0 < α) :
    ∃ C N₀ : ℝ, 0 < C ∧ 2 ≤ N₀ ∧ ∀ (K : StripCompetition) (a b : ℤ),
      N₀ ≤ K.N → ApertureOrderedStarts K a b →
      (∀ i j : ℤ, |(K.G₁ i - b₀ * i) - (K.G₁ j - b₀ * j)| ≤ (K.N : ℝ) ^ (-α) * |(i : ℝ) - j|) →
      (∀ i j : ℤ, |(K.G₂ i - b₀ * i) - (K.G₂ j - b₀ * j)| ≤ (K.N : ℝ) ^ (-α) * |(i : ℝ) - j|) →
      (∀ i j : ℤ, |(K.F i + b₀ * i) - (K.F j + b₀ * j)| ≤ (K.N : ℝ) ^ (-α) * |(i : ℝ) - j|) →
      Measurable (Function.uncurry K.moveCharge) ∧
      (∫⁻ c : ℝ, ∫⁻ ω, K.moveCharge c ω ∂P) ≤ ENNReal.ofReal C ∧
      ∀ σ : ℤ, (σ = 1 ∨ σ = -1) → ∀ᵐ c : ℝ,
        ∃ π : Measure (Config 1 × Config 1), π.map Prod.fst = P ∧ π.map Prod.snd = P ∧
          ∀ᵐ q ∂π, ∀ (typ : Bool) (i j : ℤ), i ∈ (if typ then K.I₁ else K.I₂) →
            ∀ γ : (latticeGraph 1).Walk (vtx 0 i) (vtx K.N j), γ.IsPath → IsStripWalk 0 K.N γ →
            ((K.offered typ c i + (walkCost q.1 γ : ℝ) + K.F j : ℝ) : EReal) = K.U q.1 c →
            K.unrestrictedCost q.2 c ≤ K.U q.1 c + (K.moveCharge c q.1 : EReal) +
              ((if typ then K.G₁ (i + σ) - K.G₁ i + K.F (j + σ) - K.F j else 0 : ℝ) : EReal) := by
  obtain ⟨M, Npoly, hM, hNpoly, hpoly⟩ :=
    h_exists_contactMass_le_of_orderedStarts_of_bounds F hexp hatom P hP μ hμ t₀ ht₀
      d₀ D₀ b₀ δ r hd₀ hD₀ hδ hδ₁ hr hG α hα
  have hgap := abs_lt_norm_e2_of_bounds μ t₀ d₀ D₀ b₀ δ r hd₀ hD₀ hδ hδ₁ hr hG
  let κ := (μ.1 (pt2 0 1) - |b₀|) / 2
  have hκ : 0 < κ := half_pos (sub_pos.mpr hgap)
  have hevent : ∀ᶠ n : ℝ in atTop, n ^ (-α) < κ :=
    (tendsto_rpow_neg_atTop hα).eventually (gt_mem_nhds hκ)
  obtain ⟨Nlip, hNlip⟩ := eventually_atTop.mp hevent
  obtain ⟨C, hC, hcharge⟩ := exists_apertureMoveCharge_integral_bound
    F hexp hatom P hP μ hμ κ M hκ hM
  have hN₀ : 2 ≤ max Npoly Nlip := hNpoly.trans (le_max_left _ _)
  refine ⟨C, max Npoly Nlip, hC, hN₀, ?_⟩
  intro K a b hN hstarts hg₁ hg₂ hf
  have hN₂ : 2 ≤ K.N := by exact_mod_cast hN₀.trans hN
  have htilt : |b₀| + (K.N : ℝ) ^ (-α) ≤ μ.1 (pt2 0 1) - κ := by
    have hs := hNlip (K.N : ℝ) ((le_max_right Npoly Nlip).trans hN)
    change (K.N : ℝ) ^ (-α) < κ at hs
    dsimp [κ] at hs ⊢
    linarith only [hs]
  have hvert₁ := apertureMove_lipschitz_of_tilt htilt hg₁
  have hvert₂ := apertureMove_lipschitz_of_tilt htilt hg₂
  have hvertF := apertureMove_lipschitz_of_tilt (G := K.F) (β := -b₀)
    (by simpa only [abs_neg] using htilt) (by simpa only [neg_mul, sub_neg_eq_add] using hf)
  have hmass := hpoly K a b ((le_max_left Npoly Nlip).trans hN) hstarts
    (by simpa only [Int.cast_sub] using hg₁) (by simpa only [Int.cast_sub] using hg₂)
    (by simpa only [Int.cast_sub] using hf)
  obtain ⟨hI₁, hI₂⟩ := apertureOrderedStarts_nonempty hstarts
  exact ⟨K.measurable_moveCharge, hcharge K a b hN₂ hstarts hvert₁ hvert₂ hvertF hmass,
    fun σ hσ => ae_exists_apertureMove_coupling F hexp (zero_atom_lt_bondCriticalProb_of_minWeight hatom) P hP K hN₂ hI₁ hI₂ σ hσ⟩

end FPPLattice
