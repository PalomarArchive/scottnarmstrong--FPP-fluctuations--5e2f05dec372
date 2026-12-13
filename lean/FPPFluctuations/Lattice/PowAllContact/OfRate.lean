module

public import FPPFluctuations.Lattice.CorContact.Defs
public import FPPFluctuations.Lattice.CorRate.Defs
public import FPPFluctuations.Lattice.Defs
public import CurvatureVariance.Statements.TimeConstant.IsTimeConstant
import FPPFluctuations.Lattice.CorCount.Recurrence
import FPPFluctuations.Lattice.PowAllContact

/-! The uniform contact bound from the improved rate secants in power.tex, lines 718–741. -/

public section

open MeasureTheory Set
open scoped NNReal ENNReal

namespace FPPLattice

open CurvatureVariance

theorem pow_all_contact_of_rate
    (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2)
    (P : Measure (Config 1)) [IsProbabilityMeasure P] (hP : IsIIDWeights P F)
    (μ : PtNorm 1) (hμ : IsTimeConstant P μ)
    (κ : ℝ) (hκ : 0 < κ)
    (hrate : ∀ K : ℝ, 0 < K → ∃ s₀ : ℕ, 2 ≤ s₀ ∧ ∀ s : ℕ, s₀ ≤ s →
      ∀ k : ℤ, |k| ≤ 1 → ∀ v : {z : Vertex 1 // z ≠ 0},
      ∀ r t : ℝ, 0 ≤ r → r ≤ t → t ≤ 1 / (s : ℝ) →
        let u := corRate P μ k v r
        let w := corRate P μ k v t
        0 ≤ u ∧ u ≤ w ∧ w < ⊤ ∧ w ≤ u + (((Real.log s) ^ (-K) * (t - r) : ℝ) : EReal)) :
    ∀ a : ℝ, 0 < a → ∃ C : ℝ, 0 < C ∧ ∀ (k N : ℤ), |k| ≤ 1 → 2 ≤ N →
      ∀ (S T : Finset ℤ) (G H f : ℤ → ℝ),
        corOrderedOffers S T G H (corVertical μ k - κ) →
        (∀ x y : ℤ, |f x - f y| ≤ (corVertical μ k - κ) * |(x : ℝ) - y|) →
        ∀ h : ℝ, 1 ≤ h →
          corContactMass P k N S T G H f h ≤
            ENNReal.ofReal (C * Real.exp (C * h / (Real.log (2 + h)) ^ (a))) :=
  pow_all_contact_of_rate_of_inputs corContactMass_le_recurrence_of_rate_witness
    F hexp hatom P hP μ hμ κ hκ hrate

end FPPLattice
