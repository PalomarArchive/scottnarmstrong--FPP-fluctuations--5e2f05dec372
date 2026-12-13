module

public import Comparator.PlanarP3.SolutionBasic
import FPPFluctuations.Frozen.Curvature.ContDiffTwoSlopeCostOfUseful

/-!
# Planar first-passage percolation, A-P3 solution

The standalone vocabulary agrees with the sealed theorem's vocabulary by unfolding.
-/

public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

namespace FPPFluctuationsChallenge

/-- **A-P3** (`main:shape`). -/
theorem contDiff_two_slopeCost_of_useful (F : Measure ℝ≥0)
    [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (huse₀ : minWeight F = 0 → F {0} < 1 / 2)
    (huse : 0 < minWeight F → F {minWeight F} < ENNReal.ofReal orientedCriticalProb)
    (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) :
    ContDiff ℝ 2 (slopeCost μ) ∧
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧
      (∀ t : ℝ, |t| ≤ 1 → c ≤ iteratedDeriv 2 (slopeCost μ) t ∧ iteratedDeriv 2 (slopeCost μ) t ≤ C) ∧
      ∃ γ K : ℝ≥0, 0 < γ ∧ HolderOnWith K γ (iteratedDeriv 2 (slopeCost μ)) (Set.Icc (-1) 1) := by
  exact @FPPCurvature.contDiff_two_slopeCost_of_useful
    F inferInstance hexp huse₀ huse P ‹IsProbabilityMeasure P› hP μ hμ

end FPPFluctuationsChallenge
