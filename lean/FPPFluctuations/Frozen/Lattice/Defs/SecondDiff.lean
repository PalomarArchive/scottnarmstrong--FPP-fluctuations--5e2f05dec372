module

public import Mathlib.Algebra.Order.Round
public import Mathlib.Analysis.Calculus.FDeriv.Basic
public import Mathlib.Analysis.Convex.Strict
public import CurvatureVariance.Statements.Lattice.PassageTime
public import CurvatureVariance.Statements.Space.Point
public import CurvatureVariance.Statements.TimeConstant.IsTimeConstant
public import CurvatureVariance.Statements.Weights.IsIIDWeights
public import FPPFluctuations.Frozen.Lattice.Defs.SlopeCost

@[expose] public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

namespace FPPLattice

open CurvatureVariance

/-- The symmetric second difference `d_t(u) = ½(g(t+u) + g(t−u)) − g(t)` (intrinsic.tex
l.101–105, regularity.tex l.117–121). -/
noncomputable def secondDiff (μ : PtNorm 1) (t u : ℝ) : ℝ :=
  (slopeCost μ (t + u) + slopeCost μ (t - u)) / 2 - slopeCost μ t

end FPPLattice

end
