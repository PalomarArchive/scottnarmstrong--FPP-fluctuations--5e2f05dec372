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
public import FPPFluctuations.Frozen.Curvature.Defs.OrientedPercolationProb

/-! Frozen definition of the planar campaign (author-approved with the planar roots, D-24). -/

@[expose] public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

namespace FPPCurvature

open CurvatureVariance

/-- `p⃗_c = sup {p : θ⃗(p) = 0}`, the critical probability of oriented bond percolation on `ℤ²`
(planar.tex l.116). -/
noncomputable def orientedCriticalProb : ℝ :=
  sSup (Subtype.val '' {p : unitInterval | orientedPercolationProb p = 0})

end FPPCurvature

end
