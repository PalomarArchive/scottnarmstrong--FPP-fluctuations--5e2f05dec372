module

public import CurvatureVariance.Statements.Lattice.PassageTime
public import CurvatureVariance.Statements.TimeConstant.IsTimeConstant
public import CurvatureVariance.Statements.Weights.IsIIDWeights
public import FPPFluctuations.Lattice.ScScale.Defs
public import Mathlib.Algebra.Order.Round
public import Mathlib.Probability.Moments.Variance
import FPPFluctuations.Lattice.IntCompareFin
import FPPFluctuations.Lattice.IntMainFinal
import FPPFluctuations.Lattice.IntNegative.Finishing
import FPPFluctuations.Lattice.ScMain.Finishing
import FPPFluctuations.Lattice.ScRegular.Finishing
import FPPFluctuations.Lattice.ThmD

/-! Unconditional exports for INT-MAIN. -/

public section

namespace FPPLattice

open CurvatureVariance Filter MeasureTheory ProbabilityTheory Set

open scoped NNReal ENNReal Topology BigOperators

theorem int_passageTime_scaleR_bounds_of_atom_lt_half (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∃ n₀ : ℕ, ∀ t : ℝ, |t| ≤ 1 → ∀ n : ℕ, n₀ ≤ n →
      AEMeasurable (fun ω => (passageTime ω 0 (vtx n (round ((n : ℝ) * t))) : ℝ)) P ∧
      ENNReal.ofReal ((c * scaleR μ n t) ^ 2) ≤
          evariance (fun ω => (passageTime ω 0 (vtx n (round ((n : ℝ) * t))) : ℝ)) P ∧
      evariance (fun ω => (passageTime ω 0 (vtx n (round ((n : ℝ) * t))) : ℝ)) P ≤
          ENNReal.ofReal ((C * scaleR μ n t) ^ 2) ∧
      (∀ x : ℝ, 1 ≤ x →
        P {ω | C * x ^ 2 * scaleR μ n t <
            |(passageTime ω 0 (vtx n (round ((n : ℝ) * t))) : ℝ) - n * slopeCost μ t|} ≤
          ENNReal.ofReal (Real.exp (-x))) ∧
      ENNReal.ofReal c ≤
        P {ω | (passageTime ω 0 (vtx n (round ((n : ℝ) * t))) : ℝ) <
            n * slopeCost μ t - c * scaleR μ n t} := by
  exact int_passageTime_scaleR_bounds_of_atom_lt_half_of_inputs (Adm := fun F _ => F {minWeight F} < 1 / 2)
    @assumptionW_of_atom_lt_half
    @measure_abs_passageTime_round_sub_gt_le_envelopeB_of_atom_lt_half
    @secondDiff_le_rpow_of_atom_lt_half @int_envelope_le_scaleR @int_negative_deviation F hexp hatom
    P hP μ hμ

end FPPLattice
