module
-- FROZEN_ANCHOR_PREFIX_BEGIN

import FPPFluctuations.Provider.Curvature.EvarianceAndMeanPassageTimeOneThirdOfUseful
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
      (∫ ω, (passageTime ω 0 z : ℝ) ∂P) - μ.1 (point z) ≤ C * ‖point z‖ ^ ((1 : ℝ) / 3) :=
-- FROZEN_ANCHOR_PROOF_BEGIN
  by exact FPPCurvature.Provider.evariance_and_mean_passageTime_oneThird_of_useful F hexp huse₀ huse P hP μ hμ
-- FROZEN_ANCHOR_PROOF_END
-- FROZEN_ANCHOR_SUFFIX_BEGIN

end FPPCurvature

end
-- FROZEN_ANCHOR_SUFFIX_END
