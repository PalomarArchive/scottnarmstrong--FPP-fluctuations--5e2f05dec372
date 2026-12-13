module

public import FPPFluctuations.Lattice.ScScale.Defs
public import Mathlib.Analysis.Calculus.Deriv.Basic
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
import FPPFluctuations.Lattice.IntRegular
import FPPFluctuations.Lattice.ScForce.Finishing
import FPPFluctuations.Lattice.ScRegular.Finishing
import FPPFluctuations.Lattice.ThmD

/-! Unconditional exports for INT-REGULAR. -/

public section

namespace FPPLattice

open CurvatureVariance MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal

theorem int_scaleR_growth_and_isC1HolderOnCircle_of_envelope_comparison
    (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2)
    (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ)
    (hcompare :
      ∃ C : ℝ, 0 < C ∧ ∀ t : ℝ, |t| ≤ 1 → ∀ s : ℝ, 1 ≤ s →
            envelopeB μ (1 / 10) 1 s t ≤
              C * scaleR μ s t) :
    IsC1HolderOnCircle μ (1 / 2) ∧
      ∃ c : ℝ, 0 < c ∧ ∀ t : ℝ, |t| ≤ 1 → ∀ r s : ℝ, 1 ≤ r → r ≤ s →
        c * (s / r) ^ (1 / 10 : ℝ) * scaleR μ r t ≤ scaleR μ s t ∧
        scaleR μ s t ≤ Real.sqrt (s / r) * scaleR μ r t ∧
        c * s ^ (1 / 4 : ℝ) ≤ scaleR μ s t := by
  exact int_scaleR_growth_and_isC1HolderOnCircle_of_envelope_comparison_of_inputs (Adm := fun F _ => F {minWeight F} < 1 / 2)
    @strictConvex_timeConstant_of_atom_lt_half
    @scaleR_mul_envelopeB_pow_three_ge_of_atom_lt_half @slopeCost_deriv_holder_of_atom_lt_half F
    hexp hatom P hP μ hμ hcompare

end FPPLattice
