module

public import Comparator.PlanarP2.SolutionBasic
import FPPFluctuations.Frozen.Curvature.MeasureAbsPassageTimeSubGtLeOfUseful

/-!
# Planar first-passage percolation, A-P2 solution

The standalone vocabulary agrees with the sealed theorem's vocabulary by unfolding.
-/

public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

namespace FPPFluctuationsChallenge

/-- **A-P2** (`main:tail`). -/
theorem measure_abs_passageTime_sub_gt_le_of_useful (F : Measure ℝ≥0)
    [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (huse₀ : minWeight F = 0 → F {0} < 1 / 2)
    (huse : 0 < minWeight F → F {minWeight F} < ENNReal.ofReal orientedCriticalProb)
    (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) :
    ∃ C : ℝ, 0 < C ∧ ∀ z : Vertex 1, z ≠ 0 → ∀ v : ℝ, 1 ≤ v →
      P {ω | C * v ^ 2 * ‖point z‖ ^ ((1 : ℝ) / 3) <
          |(passageTime ω 0 z : ℝ) - μ.1 (point z)|} ≤ ENNReal.ofReal (Real.exp (-v)) := by
  exact @FPPCurvature.measure_abs_passageTime_sub_gt_le_of_useful
    F inferInstance hexp huse₀ huse P ‹IsProbabilityMeasure P› hP μ hμ

end FPPFluctuationsChallenge
