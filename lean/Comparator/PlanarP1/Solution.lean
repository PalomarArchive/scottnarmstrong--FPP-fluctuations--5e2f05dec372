module

public import Comparator.PlanarP1.SolutionBasic
import FPPFluctuations.Frozen.Curvature.EvarianceAndMeanPassageTimeOneThirdOfUseful

/-!
# Planar first-passage percolation, A-P1 solution

The standalone vocabulary agrees with the sealed theorem's vocabulary by unfolding.
-/

public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

namespace FPPFluctuationsChallenge

/-- **A-P1** (`main:size`). -/
theorem evariance_and_mean_passageTime_oneThird_of_useful (F : Measure ℝ≥0)
    [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (huse₀ : minWeight F = 0 → F {0} < 1 / 2)
    (huse : 0 < minWeight F → F {minWeight F} < ENNReal.ofReal orientedCriticalProb)
    (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ z : Vertex 1, z ≠ 0 →
      Integrable (fun ω => (passageTime ω 0 z : ℝ)) P ∧
      ENNReal.ofReal ((c * ‖point z‖ ^ ((1 : ℝ) / 3)) ^ 2) ≤
          evariance (fun ω => (passageTime ω 0 z : ℝ)) P ∧
      evariance (fun ω => (passageTime ω 0 z : ℝ)) P ≤
          ENNReal.ofReal ((C * ‖point z‖ ^ ((1 : ℝ) / 3)) ^ 2) ∧
      c * ‖point z‖ ^ ((1 : ℝ) / 3) ≤ (∫ ω, (passageTime ω 0 z : ℝ) ∂P) - μ.1 (point z) ∧
      (∫ ω, (passageTime ω 0 z : ℝ) ∂P) - μ.1 (point z) ≤ C * ‖point z‖ ^ ((1 : ℝ) / 3) := by
  exact @FPPCurvature.evariance_and_mean_passageTime_oneThird_of_useful
    F inferInstance hexp huse₀ huse P ‹IsProbabilityMeasure P› hP μ hμ

end FPPFluctuationsChallenge
