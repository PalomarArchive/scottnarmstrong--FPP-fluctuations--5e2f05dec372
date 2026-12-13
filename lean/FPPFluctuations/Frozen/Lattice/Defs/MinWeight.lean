module

public import Mathlib.Algebra.Order.Round
public import Mathlib.Analysis.Calculus.FDeriv.Basic
public import Mathlib.Analysis.Convex.Strict
public import CurvatureVariance.Statements.Lattice.PassageTime
public import CurvatureVariance.Statements.Space.Point
public import CurvatureVariance.Statements.TimeConstant.IsTimeConstant
public import CurvatureVariance.Statements.Weights.IsIIDWeights

@[expose] public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

namespace FPPLattice

open CurvatureVariance

/-- The essential infimum `τ_* = inf supp ν` of the weight law (same body as
`AhlbergHoffman.Strict.weightEssInf` of FPP-Geodesics, with the same binders). -/
noncomputable def minWeight (F : Measure ℝ≥0) [IsProbabilityMeasure F] : ℝ≥0 :=
  sSup {a : ℝ≥0 | F (Iio a) = 0}

end FPPLattice

end
