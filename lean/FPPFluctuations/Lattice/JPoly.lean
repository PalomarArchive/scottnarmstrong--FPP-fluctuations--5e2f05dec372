module

public import FPPFluctuations.Lattice.Erase.Defs
public import FPPFluctuations.Frozen.Lattice.Defs.MinWeight
public import FPPFluctuations.Frozen.Lattice.Defs.SlopeCost
public import CurvatureVariance.Statements.Weights.IsIIDWeights
public import CurvatureVariance.Statements.TimeConstant.IsTimeConstant
import FPPFluctuations.Lattice.JPoly.Iteration
import FPPFluctuations.Lattice.Erase.Finish
import FPPFluctuations.Lattice.Erase.Integrated
import FPPFluctuations.Lattice.Erase.Pointwise
import FPPFluctuations.Lattice.LocTest.Probability
import FPPFluctuations.Lattice.Crude.ContactMass
import FPPFluctuations.Lattice.Crude.ContactRoute
import FPPFluctuations.Lattice.ApGeom.Bounds
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
public import CurvatureVariance.Statements.Percolation.BondCriticalProb
import FPPFluctuations.Lattice.StrictCmp.HighEdges

/-! Uniform polynomial contact mass for the ordered starting configurations of the aperture. -/

public section

namespace FPPLattice

open CurvatureVariance MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

private theorem jPoly_contactMass_le_split (K : StripCompetition) (P : Measure (Config 1))
    [IsProbabilityMeasure P] (μ : PtNorm 1) (v : ℝ≥0) (θ aS C c₁ Cs h l : ℝ) :
    K.contactMass P h ≤
      (∫⁻ lag : ℝ, ∑' p : Vertex 1, P {ω | K.IsContact ω lag h p ∧
        RegAbove μ v θ aS C c₁ Cs K.N p l ω}) +
      (∫⁻ lag : ℝ, ∑' p : Vertex 1, P {ω | K.IsContact ω lag h p ∧
        ¬ RegAbove μ v θ aS C c₁ Cs K.N p l ω}) := by
  let f (p : Vertex 1) (lag : ℝ) := P {ω | K.IsContact ω lag h p ∧
    RegAbove μ v θ aS C c₁ Cs K.N p l ω}
  let g (p : Vertex 1) (lag : ℝ) := P {ω | K.IsContact ω lag h p ∧
    ¬ RegAbove μ v θ aS C c₁ Cs K.N p l ω}
  have hf (p : Vertex 1) : Measurable (f p) :=
    measurable_measure_prodMk_left ((K.crude_measurableSet_isContact h p).inter
      (measurable_snd (measurableSet_erase_regAbove μ v θ aS C c₁ Cs K.N p l)))
  change _ ≤ (∫⁻ lag : ℝ, ∑' p, f p lag) + (∫⁻ lag : ℝ, ∑' p, g p lag)
  rw [← lintegral_add_left (Measurable.tsum hf), StripCompetition.contactMass]
  apply lintegral_mono
  intro lag
  change (∑' p : Vertex 1, P {ω | K.IsContact ω lag h p}) ≤
    (∑' p, f p lag) + (∑' p, g p lag)
  rw [← ENNReal.tsum_add]
  apply ENNReal.tsum_le_tsum
  intro p
  refine (measure_mono (t := {ω | K.IsContact ω lag h p ∧ RegAbove μ v θ aS C c₁ Cs K.N p l ω} ∪
    {ω | K.IsContact ω lag h p ∧ ¬ RegAbove μ v θ aS C c₁ Cs K.N p l ω}) ?_).trans
    (measure_union_le _ _)
  intro ω hω
  rcases em (RegAbove μ v θ aS C c₁ Cs K.N p l ω) with hgood | hbad
  · exact Or.inl ⟨hω, hgood⟩
  · exact Or.inr ⟨hω, hbad⟩

private theorem jPoly_lipschitz_of_tilted {G : ℤ → ℝ} {β e L : ℝ}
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

/-- The polynomial bound for singleton sources and ordered intervals, given the
integrated regular-contact estimate. -/
theorem exists_contactMass_le_of_orderedStarts_of_bounds_of_inputs
    (h_exists_lintegral_regular_contacts_le_of_bounds : ∀ (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (_hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (_hzero : F {0} < ENNReal.ofReal (bondCriticalProb 1)) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (_hP : IsIIDWeights P F) (μ : PtNorm 1) (_hμ : IsTimeConstant P μ) (t₀ : ℝ) (_ht₀ : |t₀| ≤ 1)
    (d₀ D₀ b₀ δ r : ℝ) (_hd₀ : 0 < d₀) (_hD₀ : 0 < D₀) (_hδ : 1 / 2 < δ) (_hδ₁ : δ ≤ 1) (_hr : 0 < r)
    (_hG : ∀ v : ℝ, |v| ≤ r →
      d₀ * v ^ 2 ≤ slopeCost μ (t₀ + v) - slopeCost μ t₀ - b₀ * v ∧
        slopeCost μ (t₀ + v) - slopeCost μ t₀ - b₀ * v ≤ D₀ * |v| ^ (1 + δ))
    (α : ℝ) (_hα : 0 < α) (v : ℝ≥0) (_hv : minWeight F < v) (θ aS C c₁ Cs : ℝ)
    (_hθ : 0 < θ) (_haS : 1 / 2 < aS) (_haS₁ : aS < 0.6) (_haSδ : aS < δ)
    (_hC : 0 < C) (_hc₁ : 0 < c₁) (_hCs : 0 < Cs),
    ∃ B A c ξ N₀ h₀ : ℝ, 1 < B ∧ 1 ≤ A ∧ 0 < c ∧ 0 < ξ ∧ 2 ≤ N₀ ∧ 1 ≤ h₀ ∧
      ∀ (K : StripCompetition) (a b : ℤ), N₀ ≤ K.N → ApertureOrderedStarts K a b →
      (∀ i j : ℤ, |(K.G₁ i - b₀ * i) - (K.G₁ j - b₀ * j)| ≤ (K.N : ℝ) ^ (-α) * |(i : ℝ) - j|) →
      (∀ i j : ℤ, |(K.G₂ i - b₀ * i) - (K.G₂ j - b₀ * j)| ≤ (K.N : ℝ) ^ (-α) * |(i : ℝ) - j|) →
      (∀ i j : ℤ, |(K.F i + b₀ * i) - (K.F j + b₀ * j)| ≤ (K.N : ℝ) ^ (-α) * |(i : ℝ) - j|) →
      ∀ h : ℝ, h₀ ≤ h → let l := h ^ B
        (∫⁻ lag : ℝ, ∑' p : Vertex 1, P {ω | K.IsContact ω lag h p ∧
            RegAbove μ v θ aS C c₁ Cs K.N p l ω}) ≤
          ENNReal.ofReal (A * l ^ 4) + ENNReal.ofReal (A * Real.exp (-(c * h ^ ξ))) *
            (ENNReal.ofReal (l ^ 3) + K.contactMass P (A * l)))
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
      (∀ k l : ℤ, |(K.G₁ k - b₀ * k) - (K.G₁ l - b₀ * l)| ≤ (K.N : ℝ) ^ (-α) * |((k - l : ℤ) : ℝ)|) →
      (∀ k l : ℤ, |(K.G₂ k - b₀ * k) - (K.G₂ l - b₀ * l)| ≤ (K.N : ℝ) ^ (-α) * |((k - l : ℤ) : ℝ)|) →
      (∀ k l : ℤ, |(K.F k + b₀ * k) - (K.F l + b₀ * l)| ≤ (K.N : ℝ) ^ (-α) * |((k - l : ℤ) : ℝ)|) →
      ∀ h : ℝ, 1 ≤ h → K.contactMass P h ≤ ENNReal.ofReal (C * h ^ C) := by
  let aS := (1 / 2 + min (0.6 : ℝ) δ) / 2
  have haS₀ : (1 / 2 : ℝ) < min 0.6 δ := lt_min (by norm_num) hδ
  have haS : 1 / 2 < aS := by dsimp [aS]; linarith only [haS₀]
  have haS₁ : aS < 0.6 := by dsimp [aS]; linarith only [haS₀, min_le_left (0.6 : ℝ) δ]
  have haSδ : aS < δ := by dsimp [aS]; linarith only [hδ, min_le_right (0.6 : ℝ) δ]
  obtain ⟨v, hv, θ, C, c₁, Cs, q, η, Rtest, hθ, hC, hc₁, hCs, hq, hη, hRtest, htest⟩ :=
    exists_measure_not_locGood_le F hexp hatom aS haS haS₁
  obtain ⟨B, A, c, ξ, Nreg, hreg, hB, hA, hc, hξ, hNreg, hhreg, hregular⟩ :=
    h_exists_lintegral_regular_contacts_le_of_bounds F hexp (zero_atom_lt_bondCriticalProb_of_minWeight hatom) P hP μ hμ t₀ ht₀
      d₀ D₀ b₀ δ r hd₀ hD₀ hδ hδ₁ hr hG α hα v hv θ aS C c₁ Cs hθ haS haS₁ haSδ hC hc₁ hCs
  have hgap := abs_lt_norm_e2_of_bounds μ t₀ d₀ D₀ b₀ δ r hd₀ hD₀ hδ hδ₁ hr hG
  let κ := (μ.1 (pt2 0 1) - |b₀|) / 2
  have hκ : 0 < κ := half_pos (sub_pos.mpr hgap)
  have hevent : ∀ᶠ n : ℝ in atTop, n ^ (-α) < κ :=
    (tendsto_rpow_neg_atTop hα).eventually (gt_mem_nhds hκ)
  obtain ⟨Nlip, hNlip⟩ := eventually_atTop.mp hevent
  obtain ⟨E, R₀, hE, hR₀, hirregular⟩ :=
    lintegral_not_regAbove_contacts_le F hexp (zero_atom_lt_bondCriticalProb_of_minWeight hatom) P hP μ hμ κ hκ v θ aS C c₁ Cs q η Rtest
      hθ haS haS₁ hC hc₁ hCs hq hη hRtest (htest P hP μ hμ)
  let N₀ := max Nreg Nlip
  have hN₀ : (2 : ℝ) ≤ N₀ := hNreg.trans (le_max_left _ _)
  let h₀ := max hreg R₀
  obtain ⟨D, hD, hbound⟩ :=
    exists_jPoly_le_of_recurrence B A E c ξ q η h₀ hB hA hE hc hξ hq hη
  refine ⟨D, N₀, hD, hN₀, ?_⟩
  intro K a b hN hstarts hG₁ hG₂ hF
  have hN₂ : 2 ≤ K.N := by exact_mod_cast hN₀.trans hN
  have htG₁ i j := hG₁ i j
  have htG₂ i j := hG₂ i j
  have htF i j := hF i j
  simp only [Int.cast_sub] at htG₁ htG₂ htF
  have htilt : |b₀| + (K.N : ℝ) ^ (-α) ≤ μ.1 (pt2 0 1) - κ := by
    have hsmall := hNlip (K.N : ℝ) ((le_max_right Nreg Nlip).trans hN)
    change (K.N : ℝ) ^ (-α) < κ at hsmall
    dsimp [κ] at hsmall ⊢
    linarith only [hsmall]
  have hvert₁ := jPoly_lipschitz_of_tilted htilt htG₁
  have hvert₂ := jPoly_lipschitz_of_tilted htilt htG₂
  have htiltF : |-b₀| + (K.N : ℝ) ^ (-α) ≤ μ.1 (pt2 0 1) - κ := by
    simpa only [abs_neg] using htilt
  have hvertF := jPoly_lipschitz_of_tilted (G := K.F) (β := -b₀) htiltF
    (by simpa only [neg_mul, sub_neg_eq_add] using htF)
  obtain ⟨hI₁, hI₂⟩ := apertureOrderedStarts_nonempty hstarts
  obtain ⟨U, hU, hcrude⟩ := exists_contactMass_le_cubic_of_vertical_gap F hexp (zero_atom_lt_bondCriticalProb_of_minWeight hatom) P hP μ hμ
    κ hκ K.N hN₂ (K.I₁.card + K.I₂.card)
  refine hbound (K.contactMass P) (erase_contactMass_mono K P)
    ⟨U, hU, hcrude K rfl hI₁ hI₂ le_rfl hvertF⟩ ?_
  intro h hh
  have hhreg' : hreg ≤ h := (le_max_left hreg R₀).trans hh
  have hh₁ : 1 ≤ h := hhreg.trans hhreg'
  have hhl : h ≤ h ^ B := by
    simpa only [Real.rpow_one] using Real.rpow_le_rpow_of_exponent_le hh₁ hB.le
  have hR : R₀ ≤ h ^ B := ((le_max_right hreg R₀).trans hh).trans hhl
  have hregpart := hregular K a b ((le_max_left Nreg Nlip).trans hN) hstarts
    htG₁ htG₂ htF h hhreg'
  have hirregpart := hirregular K a b hN₂ hstarts hvert₁ hvert₂ hvertF h (h ^ B) hh₁ hhl hR
  exact (jPoly_contactMass_le_split K P μ v θ aS C c₁ Cs h (h ^ B)).trans
    (add_le_add hregpart hirregpart)

/-- Uniform polynomial contact mass for coincident interval supports and strictly
ordered offers, given the integrated regular-contact estimate. -/
theorem exists_contactMass_le_of_bounds_of_inputs
    (h_exists_lintegral_regular_contacts_le_of_bounds : ∀ (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (_hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (_hzero : F {0} < ENNReal.ofReal (bondCriticalProb 1)) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (_hP : IsIIDWeights P F) (μ : PtNorm 1) (_hμ : IsTimeConstant P μ) (t₀ : ℝ) (_ht₀ : |t₀| ≤ 1)
    (d₀ D₀ b₀ δ r : ℝ) (_hd₀ : 0 < d₀) (_hD₀ : 0 < D₀) (_hδ : 1 / 2 < δ) (_hδ₁ : δ ≤ 1) (_hr : 0 < r)
    (_hG : ∀ v : ℝ, |v| ≤ r →
      d₀ * v ^ 2 ≤ slopeCost μ (t₀ + v) - slopeCost μ t₀ - b₀ * v ∧
        slopeCost μ (t₀ + v) - slopeCost μ t₀ - b₀ * v ≤ D₀ * |v| ^ (1 + δ))
    (α : ℝ) (_hα : 0 < α) (v : ℝ≥0) (_hv : minWeight F < v) (θ aS C c₁ Cs : ℝ)
    (_hθ : 0 < θ) (_haS : 1 / 2 < aS) (_haS₁ : aS < 0.6) (_haSδ : aS < δ)
    (_hC : 0 < C) (_hc₁ : 0 < c₁) (_hCs : 0 < Cs),
    ∃ B A c ξ N₀ h₀ : ℝ, 1 < B ∧ 1 ≤ A ∧ 0 < c ∧ 0 < ξ ∧ 2 ≤ N₀ ∧ 1 ≤ h₀ ∧
      ∀ (K : StripCompetition) (a b : ℤ), N₀ ≤ K.N → ApertureOrderedStarts K a b →
      (∀ i j : ℤ, |(K.G₁ i - b₀ * i) - (K.G₁ j - b₀ * j)| ≤ (K.N : ℝ) ^ (-α) * |(i : ℝ) - j|) →
      (∀ i j : ℤ, |(K.G₂ i - b₀ * i) - (K.G₂ j - b₀ * j)| ≤ (K.N : ℝ) ^ (-α) * |(i : ℝ) - j|) →
      (∀ i j : ℤ, |(K.F i + b₀ * i) - (K.F j + b₀ * j)| ≤ (K.N : ℝ) ^ (-α) * |(i : ℝ) - j|) →
      ∀ h : ℝ, h₀ ≤ h → let l := h ^ B
        (∫⁻ lag : ℝ, ∑' p : Vertex 1, P {ω | K.IsContact ω lag h p ∧
            RegAbove μ v θ aS C c₁ Cs K.N p l ω}) ≤
          ENNReal.ofReal (A * l ^ 4) + ENNReal.ofReal (A * Real.exp (-(c * h ^ ξ))) *
            (ENNReal.ofReal (l ^ 3) + K.contactMass P (A * l)))
    (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) (t₀ : ℝ) (ht₀ : |t₀| ≤ 1)
    (d₀ D₀ b₀ δ r : ℝ) (hd₀ : 0 < d₀) (hD₀ : 0 < D₀) (hδ : 1 / 2 < δ) (hδ₁ : δ ≤ 1) (hr : 0 < r)
    (hG : ∀ v : ℝ, |v| ≤ r →
      d₀ * v ^ 2 ≤ slopeCost μ (t₀ + v) - slopeCost μ t₀ - b₀ * v ∧
        slopeCost μ (t₀ + v) - slopeCost μ t₀ - b₀ * v ≤ D₀ * |v| ^ (1 + δ))
    (α : ℝ) (hα : 0 < α) :
    ∃ C N₀ : ℝ, 0 < C ∧ 0 < N₀ ∧ ∀ K : StripCompetition, N₀ ≤ K.N → K.I₁ = K.I₂ →
      (∃ a b : ℤ, a ≤ b ∧ K.I₁ = Finset.Icc a b) →
      (∀ k l : ℤ, |(K.G₁ k - b₀ * k) - (K.G₁ l - b₀ * l)| ≤ (K.N : ℝ) ^ (-α) * |((k - l : ℤ) : ℝ)|) →
      (∀ k l : ℤ, |(K.G₂ k - b₀ * k) - (K.G₂ l - b₀ * l)| ≤ (K.N : ℝ) ^ (-α) * |((k - l : ℤ) : ℝ)|) →
      (∀ k l : ℤ, |(K.F k + b₀ * k) - (K.F l + b₀ * l)| ≤ (K.N : ℝ) ^ (-α) * |((k - l : ℤ) : ℝ)|) →
      StrictMono (fun i => K.G₁ i - K.G₂ i) →
      ∀ h : ℝ, 1 ≤ h → K.contactMass P h ≤ ENNReal.ofReal (C * h ^ C) := by
  obtain ⟨C, N₀, hC, hN₀, hbound⟩ :=
    exists_contactMass_le_of_orderedStarts_of_bounds_of_inputs
      h_exists_lintegral_regular_contacts_le_of_bounds F hexp hatom P hP μ hμ t₀ ht₀
      d₀ D₀ b₀ δ r hd₀ hD₀ hδ hδ₁ hr hG α hα
  refine ⟨C, N₀, hC, by linarith only [hN₀], ?_⟩
  rintro K hN hI ⟨a, b, hab, hIcc⟩ hG₁ hG₂ hF hmono
  have hstarts : ApertureOrderedStarts K a b :=
    ⟨hab, Or.inl ⟨hIcc, hI.symm, hmono.strictMonoOn _⟩⟩
  exact hbound K a b hN hstarts hG₁ hG₂ hF

end FPPLattice
