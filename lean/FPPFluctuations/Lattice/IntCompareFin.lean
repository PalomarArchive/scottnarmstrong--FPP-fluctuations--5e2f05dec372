module

public import CurvatureVariance.Statements.TimeConstant.IsTimeConstant
public import FPPFluctuations.Lattice.IntCoordinates
public import FPPFluctuations.Lattice.IntCuts.Defs
public import FPPFluctuations.Lattice.IntLocalEvent
public import FPPFluctuations.Lattice.ScScale.Defs
public import FPPFluctuations.Lattice.ScWidth.Defs
public import Mathlib.Algebra.Order.Round
public import Mathlib.Order.Filter.AtTopBot.Basic
import FPPFluctuations.Lattice.IntCompare
import FPPFluctuations.Lattice.IntCuts.Finishing
import FPPFluctuations.Lattice.IntLocalTestsFin
import FPPFluctuations.Lattice.IntReturn.Finishing
import FPPFluctuations.Lattice.ScMain.Finishing
import FPPFluctuations.Lattice.ScRegular.Finishing

/-! Unconditional exports for INT-COMPARE. -/

public section

namespace FPPLattice

open CurvatureVariance Filter MeasureTheory ProbabilityTheory Set

open scoped NNReal ENNReal Topology BigOperators

theorem int_envelope_le_scaleR
    (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2)
    (P : Measure (Config 1)) [IsProbabilityMeasure P] (hP : IsIIDWeights P F)
    (μ : PtNorm 1) (hμ : IsTimeConstant P μ) :
    ∃ C : ℝ, 0 < C ∧ ∀ t : ℝ, |t| ≤ 1 → ∀ s : ℝ, 1 ≤ s →
      envelopeB μ (1 / 10) 1 s t ≤
        C * scaleR μ s t := by
  exact int_envelope_le_scaleR_of_inputs (Adm := fun F _ => F {minWeight F} < 1 / 2)
    @measure_abs_passageTime_round_sub_gt_le_envelopeB_of_atom_lt_half
    @secondDiff_le_rpow_of_atom_lt_half @int_cheap_subseq_of_envelope_le @int_measure_good_cuts
    @int_local_variance_tests F hexp hatom P hP μ hμ

end FPPLattice
