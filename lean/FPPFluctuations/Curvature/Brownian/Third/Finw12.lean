module

public import FPPFluctuations.Curvature.Found.Useful.Defs
public import FPPFluctuations.Lattice.Defs
public import Mathlib.Topology.MetricSpace.Holder
public import Mathlib.Analysis.Calculus.IteratedDeriv.Defs
import FPPFluctuations.Curvature.Brownian.Third.Scale
import FPPFluctuations.Curvature.Brownian.Shape.Finw12

/-! Unconditional scaleR oneThird of useful. -/

public section

namespace FPPCurvature

open MeasureTheory ProbabilityTheory Filter Set CurvatureVariance FPPLattice
open scoped NNReal ENNReal Topology BigOperators

/-- j:third (pl:3325–3327): `Q_s ≍ s^{1/3}` uniformly for `|t| ≤ 1`, `s ≥ 1`. -/
theorem scaleR_oneThird_of_useful (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hU : UsefulLaw F) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ t : ℝ, |t| ≤ 1 → ∀ s : ℝ, 1 ≤ s →
      c * s ^ ((1 : ℝ) / 3) ≤ scaleR μ s t ∧ scaleR μ s t ≤ C * s ^ ((1 : ℝ) / 3) := by
  refine scaleR_oneThird_of_useful_of_inputs ?_ F hU P hP μ hμ
  intro F _ hexp huse₀ huse P _ hP μ hμ
  obtain ⟨hg, _, hbounds⟩ :=
    slopeCost_contDiff_two_of_useful F ⟨hexp, huse₀, huse⟩ P hP μ hμ
  exact ⟨hg, hbounds⟩

end FPPCurvature
