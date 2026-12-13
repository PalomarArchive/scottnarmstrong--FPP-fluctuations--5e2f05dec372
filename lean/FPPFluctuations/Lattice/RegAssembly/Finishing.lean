module

public import FPPFluctuations.Lattice.Defs
public import CurvatureVariance.Statements.TimeConstant.IsTimeConstant
public import CurvatureVariance.Statements.Weights.IsIIDWeights
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Probability.Moments.Variance
import FPPFluctuations.Lattice.RegAssembly
import FPPFluctuations.Lattice.IntMainFinalFin
import FPPFluctuations.Lattice.IntConnectFin
import FPPFluctuations.Lattice.PowFluc.Finishing
import FPPFluctuations.Lattice.RegGain.Finishing

/-! # All-vertex variance powers and circle regularity -/

public section

open MeasureTheory ProbabilityTheory Filter Set CurvatureVariance
open scoped NNReal ENNReal Topology BigOperators

namespace FPPLattice

theorem reg_evariance_passageTime_rpow_bounds_of_atom_lt_half (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) :
    ∃ ε : ℝ, 0 < ε ∧ ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ z : Vertex 1, z ≠ 0 →
      ENNReal.ofReal ((c * ‖point z‖ ^ ((1 : ℝ) / 4 + ε)) ^ 2) ≤
          evariance (fun ω => (passageTime ω 0 z : ℝ)) P ∧
        evariance (fun ω => (passageTime ω 0 z : ℝ)) P ≤
          ENNReal.ofReal ((C * ‖point z‖ ^ ((1 : ℝ) / 2 - ε)) ^ 2) := by
  exact Provider.evariance_passageTime_rpow_bounds_of_atom_lt_half_of_inputs
    @int_passageTime_scaleR_bounds_of_atom_lt_half @int_scaleR_growth_and_isC1HolderOnCircle
    @pow_fluctuations_of_atom_lt_half @exists_reg_scaleR_gt_quarter_of_atom_lt_half
    F hexp hatom P hP μ hμ

theorem reg_isC1HolderOnCircle_timeConstant_of_atom_lt_half (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) :
    ∃ ε : ℝ, 0 < ε ∧ IsC1HolderOnCircle μ (1 / 2 + ε) := by
  exact Provider.isC1HolderOnCircle_timeConstant_of_atom_lt_half_of_inputs
    @int_scaleR_growth_and_isC1HolderOnCircle @exists_reg_scaleR_gt_quarter_of_atom_lt_half
    F hexp hatom P hP μ hμ

end FPPLattice
