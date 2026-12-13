module

public import FPPFluctuations.Lattice.PowTree.Defs
public import FPPFluctuations.Curvature.Found.Useful.Defs
public import FPPFluctuations.Lattice.Strip.Defs
public import CurvatureVariance.Statements.Lattice.PassageTime
public import CurvatureVariance.Statements.TimeConstant.IsTimeConstant
public import CurvatureVariance.Statements.Weights.IsIIDWeights
public import Mathlib.Probability.Moments.Variance
import FPPFluctuations.Curvature.Lower.Two.Main
import FPPFluctuations.Curvature.Upper.Theorem.Useful
import FPPFluctuations.Curvature.Lower.Strip.Useful

/-! Unconditional exports for CC-TWO. -/

public section

namespace FPPCurvature

open MeasureTheory ProbabilityTheory Filter Set CurvatureVariance FPPLattice
open scoped NNReal ENNReal Topology BigOperators

/-- `f:two` (pl:1671–1675): joining two chords of slopes `t±`.
`ℓ_t(z_a − s_i) = n g(t) + p (a − i − n t)`. -/
theorem integral_abs_stripTime_sub_tangent_le
    (F : Measure ℝ≥0) [IsProbabilityMeasure F] (hU : UsefulLaw F)
    (P : Measure (Config 1)) [IsProbabilityMeasure P] (hP : IsIIDWeights P F)
    (μ : PtNorm 1) (hμ : IsTimeConstant P μ)
    (c₀ C₀ κ T : ℝ) (hc₀ : 0 < c₀) (hC₀ : 0 < C₀) (hκ : 0 < κ) (hT : 0 < T) :
    ∃ C : ℝ, 0 < C ∧ ∃ n₀ : ℕ, 2 ≤ n₀ ∧ ∀ n : ℕ, n₀ ≤ n → ∀ t w : ℝ,
      |t| ≤ T → (n : ℝ) ^ c₀ ≤ w → w ≤ C₀ * n →
      |deriv (slopeCost μ) t| ≤ μ.1 (pt2 0 1) - 2 * κ →
      |deriv (slopeCost μ) (t - w / (2 * n)) - deriv (slopeCost μ) t| ≤ (Real.log n ^ 40)⁻¹ →
      |deriv (slopeCost μ) (t + w / (2 * n)) - deriv (slopeCost μ) t| ≤ (Real.log n ^ 40)⁻¹ →
      ∀ i a : ℤ, |(i : ℝ)| ≤ w / 8 → |(a : ℝ) - n * t| ≤ w / 8 →
        let X := fun ω : Config 1 => (stripTime 0 n ω (vtx 0 i) (vtx n a)).toReal -
          (n * slopeCost μ t + deriv (slopeCost μ) t * ((a : ℝ) - i - n * t))
        Integrable X P ∧ (∫ ω, |X ω| ∂P) ≤ C * powErrorScale μ n t w := by
  exact @integral_abs_stripTime_sub_tangent_le_of_inputs
    @passageTime_moments_le_envelopeB
    @measure_stripTime_gt_passageTime_add_le_of_useful
    F _ hU P _ hP μ hμ c₀ C₀ κ T hc₀ hC₀ hκ hT

end FPPCurvature
