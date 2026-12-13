module

public import FPPFluctuations.Lattice.Move
import FPPFluctuations.Lattice.JPoly.Finish

/-! Aperture Proposition move from the uniform polynomial contact estimate. -/

public section

open CurvatureVariance MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology BigOperators

namespace FPPLattice

/-- Aperture Proposition move. The coupling inequality applies to each old optimal path. -/
theorem exists_aperture_move (F : Measure ℝ≥0) [IsProbabilityMeasure F]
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
  exact exists_aperture_move_of_inputs exists_contactMass_le_of_orderedStarts_of_bounds
    F hexp hatom P hP μ hμ t₀ ht₀ d₀ D₀ b₀ δ r hd₀ hD₀ hδ hδ₁ hr hG α hα

end FPPLattice
