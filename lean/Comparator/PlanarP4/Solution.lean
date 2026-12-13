module

public import Comparator.PlanarP4.SolutionBasic
import FPPFluctuations.Frozen.Curvature.CurvatureLimitShapePosHolderOfUseful

/-!
# Planar first-passage percolation, A-P4 solution

The standalone vocabulary agrees with the sealed theorem's vocabulary by unfolding.
-/

public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

namespace FPPFluctuationsChallenge

/-- **A-P4** (the curvature sentence of `th:main`): in the chart `t ↦ (1, t) / g(t)`, `|t| ≤ 1`, which
covers the boundary of the limit shape up to the symmetries of the square, the curvature
`(x'y'' - y'x'') / (x'² + y'²)^{3/2}` is bounded below by a positive constant and Hölder continuous. -/
theorem curvature_limitShape_pos_holder_of_useful (F : Measure ℝ≥0)
    [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (huse₀ : minWeight F = 0 → F {0} < 1 / 2)
    (huse : 0 < minWeight F → F {minWeight F} < ENNReal.ofReal orientedCriticalProb)
    (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) :
    let x : ℝ → ℝ := fun t => 1 / slopeCost μ t
    let y : ℝ → ℝ := fun t => t / slopeCost μ t
    let κ : ℝ → ℝ := fun t =>
      (deriv x t * iteratedDeriv 2 y t - deriv y t * iteratedDeriv 2 x t) /
        ((deriv x t) ^ 2 + (deriv y t) ^ 2) ^ ((3 : ℝ) / 2)
    ContDiff ℝ 2 x ∧ ContDiff ℝ 2 y ∧
    ∃ c : ℝ, 0 < c ∧ (∀ t ∈ Set.Icc (-1 : ℝ) 1, c ≤ κ t) ∧
      ∃ γ K : ℝ≥0, 0 < γ ∧ HolderOnWith K γ κ (Set.Icc (-1) 1) := by
  exact @FPPCurvature.curvature_limitShape_pos_holder_of_useful
    F inferInstance hexp huse₀ huse P ‹IsProbabilityMeasure P› hP μ hμ

end FPPFluctuationsChallenge
