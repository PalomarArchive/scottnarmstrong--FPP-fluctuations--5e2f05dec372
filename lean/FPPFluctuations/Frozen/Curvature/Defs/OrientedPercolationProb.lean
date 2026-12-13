module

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
public import FPPFluctuations.Frozen.Curvature.Defs.OrientedOpenStep

/-! Frozen definition of the planar campaign (author-approved with the planar roots, D-24). -/

@[expose] public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

namespace FPPCurvature

open CurvatureVariance

/-- `θ⃗(p)`: the probability, when each edge of `ℤ²` is open independently with probability `p`,
that infinitely many sites are reached from the origin by open oriented paths. -/
noncomputable def orientedPercolationProb (p : unitInterval) : ℝ≥0∞ :=
  setBernoulli (Set.univ : Set (Edge 1)) p
    {S | {x | Relation.ReflTransGen (orientedOpenStep S) 0 x}.Infinite}

end FPPCurvature

end
