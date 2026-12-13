module

public import FPPFluctuations.Curvature.Stability.Twin.Defs
public import FPPFluctuations.Curvature.Found.Useful.Defs
public import CurvatureVariance.Statements.TimeConstant.IsTimeConstant
public import CurvatureVariance.Statements.Weights.IsIIDWeights
import FPPFluctuations.Curvature.Stability.Twin.Main
import FPPFluctuations.Curvature.Stability.Net.Finw09

/-! The twin-crossing probability bound, pl:2933–2969. -/

public section

namespace FPPCurvature

open MeasureTheory CurvatureVariance
open scoped NNReal ENNReal

/-- Two edge-disjoint strip crossings confined together have small probability. -/
theorem twinEvent_le_of_useful (F : Measure ℝ≥0) [IsProbabilityMeasure F] (hU : UsefulLaw F)
    (P : Measure (Config 1)) [IsProbabilityMeasure P] (hP : IsIIDWeights P F)
    (μ : PtNorm 1) (hμ : IsTimeConstant P μ) :
    ∃ γ c C κ : ℝ, 0 < γ ∧ 0 < c ∧ 0 < C ∧ 0 < κ ∧ ∃ m₀ : ℕ, ∀ t : ℝ, |t| ≤ 5 / 4 →
      ∀ m : ℕ, m₀ ≤ m → ∀ n : ℕ, C * (m : ℝ) ^ 2 ≤ n → ∀ (a : ℤ) (h : ℝ),
      P (twinEvent μ t h a n m γ) ≤ ENNReal.ofReal (C * Real.exp (-(c * (m : ℝ) ^ κ))) := by
  exact twinEvent_le_of_useful_of_inputs visitSet_independent_far_of_useful F hU P hP μ hμ

end FPPCurvature
