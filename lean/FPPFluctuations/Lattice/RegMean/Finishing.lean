module

public import CurvatureVariance.Statements.TimeConstant.IsTimeConstant
public import CurvatureVariance.Statements.Weights.IsIIDWeights
public import FPPFluctuations.Lattice.RegFlat.Defs
public import FPPFluctuations.Lattice.RegStop
public import Mathlib.Analysis.Calculus.Deriv.Basic
public import Mathlib.Probability.Moments.Variance
import FPPFluctuations.Lattice.IntConnectFin
import FPPFluctuations.Lattice.RegFlatMean.Finishing
import FPPFluctuations.Lattice.RegInputs.Finishing
import FPPFluctuations.Lattice.RegLow.Finishing
import FPPFluctuations.Lattice.RegMean
import FPPFluctuations.Lattice.RegPowers.Finishing

/-! Unconditional exports for REG-MEAN. -/

public section

namespace FPPLattice

open CurvatureVariance Filter MeasureTheory ProbabilityTheory Set

open scoped NNReal ENNReal Topology BigOperators

theorem reg_flat_mean_fourth_of_atom_lt_half (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2)
    (P : Measure (Config 1)) [IsProbabilityMeasure P] (hP : IsIIDWeights P F)
    (μ : PtNorm 1) (hμ : IsTimeConstant P μ) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∃ N : ℕ, 2 ≤ N ∧
      ∀ t : ℝ, |t| ≤ 1 → ∀ s : ℕ, N ≤ s → ∀ a a' x : ℤ, |a' - a| = s →
        let X := fun ω => (regFlat μ t (deriv (slopeCost μ) t) a a' x ω).toReal
        c * scaleR μ s t ≤ (∫ ω, X ω ∂P) ∧
        (∫ ω, |X ω| ^ 4 ∂P) ≤ C * scaleR μ s t ^ 4 := by
  exact reg_flat_mean_fourth_of_atom_lt_half_of_inputs
    @reg_integral_flat_nonneg_of_atom_lt_half @reg_measure_low_le_of_atom_lt_half
    @reg_tangent_and_scale_powers_of_atom_lt_half @int_scaleR_growth_and_isC1HolderOnCircle
    @reg_passageTime_scaleR_bounds_wide_chart F hexp hatom P hP μ hμ

end FPPLattice
