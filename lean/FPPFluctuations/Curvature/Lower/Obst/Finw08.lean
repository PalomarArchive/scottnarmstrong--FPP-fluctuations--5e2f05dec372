module

public import FPPFluctuations.Curvature.Lower.Defs.Defs
public import FPPFluctuations.Curvature.Found.Useful.Defs
public import FPPFluctuations.Lattice.PowTree.Defs
public import CurvatureVariance.Statements.TimeConstant.IsTimeConstant
import FPPFluctuations.Curvature.Lower.Obst.Obstruction
import FPPFluctuations.Curvature.Lower.Pin.Finishing
import FPPFluctuations.Curvature.Lower.Same.Useful
import FPPFluctuations.Curvature.Lower.Two.Finw08

/-! Unconditional exports for CC-OBST. -/

public section

namespace FPPCurvature

open MeasureTheory ProbabilityTheory Filter Set CurvatureVariance FPPLattice
open scoped NNReal ENNReal Topology BigOperators

/-- `f:obst` / `f:obstruction` (pl:1661–1679), both choices of `m`. -/
theorem obstruction_of_contactBound
    (F : Measure ℝ≥0) [IsProbabilityMeasure F] (hU : UsefulLaw F)
    (P : Measure (Config 1)) [IsProbabilityMeasure P] (hP : IsIIDWeights P F)
    (μ : PtNorm 1) (hμ : IsTimeConstant P μ)
    (c₀ C₀ κ T : ℝ) (hc₀ : 0 < c₀) (hC₀ : 0 < C₀) (hκ : 0 < κ) (hT : 0 < T) :
    ∃ m₀ : ℕ, 1 ≤ m₀ ∧ ∀ (a : ℝ) (constant : Option ℕ),
      (match constant with | none => 0 < a | some m => a = 200 ∧ m₀ ≤ m) →
      ContactBound P μ a →
      ∃ c : ℝ, 0 < c ∧ ∃ n₀ : ℕ, 2 ≤ n₀ ∧ ∀ n : ℕ, n₀ ≤ n → ∀ t w : ℝ,
        |t| ≤ T → (n : ℝ) ^ c₀ ≤ w → w ≤ C₀ * n →
        |deriv (slopeCost μ) t| ≤ μ.1 (pt2 0 1) - 2 * κ →
        |deriv (slopeCost μ) (t - w / (2 * n)) - deriv (slopeCost μ) t| ≤ (Real.log n ^ 40)⁻¹ →
        |deriv (slopeCost μ) (t + w / (2 * n)) - deriv (slopeCost μ) t| ≤ (Real.log n ^ 40)⁻¹ →
        c * w / (planarMovement constant n : ℝ) ≤ powErrorScale μ n t w ^ 2 := by
  exact @obstruction_of_contactBound_of_inputs
    @pin_small_of_contactBound
    @common_endpoint_of_useful
    @integral_abs_stripTime_sub_tangent_le
    F _ hU P _ hP μ hμ c₀ C₀ κ T hc₀ hC₀ hκ hT

end FPPCurvature
