module
-- FROZEN_ANCHOR_PREFIX_BEGIN

import FPPFluctuations.Provider.Curvature.MeasureAbsPassageTimeSubGtLeOfUseful
public import Mathlib.Algebra.Order.Round
public import Mathlib.Analysis.Calculus.ContDiff.Defs
public import Mathlib.Analysis.Calculus.IteratedDeriv.Defs
public import Mathlib.Topology.MetricSpace.Holder
public import Mathlib.Probability.Distributions.SetBernoulli
public import Mathlib.Probability.Moments.Variance
public import Mathlib.Logic.Relation
public import CurvatureVariance.Statements.Percolation.OpenGraph
public import CurvatureVariance.Statements.Lattice.PassageTime
public import CurvatureVariance.Statements.Space.Point
public import CurvatureVariance.Statements.TimeConstant.IsTimeConstant
public import CurvatureVariance.Statements.Weights.IsIIDWeights
public import FPPFluctuations.Frozen.Curvature.Defs.OrientedCriticalProb
public import FPPFluctuations.Frozen.Lattice.Defs.MinWeight

public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

namespace FPPCurvature

open CurvatureVariance FPPLattice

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
          |(passageTime ω 0 z : ℝ) - μ.1 (point z)|} ≤ ENNReal.ofReal (Real.exp (-v)) :=
-- FROZEN_ANCHOR_PROOF_BEGIN
  by exact FPPCurvature.Provider.measure_abs_passageTime_sub_gt_le_of_useful F hexp huse₀ huse P hP μ hμ
-- FROZEN_ANCHOR_PROOF_END
-- FROZEN_ANCHOR_SUFFIX_BEGIN

end FPPCurvature

end
-- FROZEN_ANCHOR_SUFFIX_END
