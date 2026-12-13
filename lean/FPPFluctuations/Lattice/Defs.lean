module

public import Mathlib.Algebra.Order.Round
public import Mathlib.Analysis.Calculus.FDeriv.Basic
public import Mathlib.Analysis.Convex.Strict
public import CurvatureVariance.Statements.Lattice.PassageTime
public import CurvatureVariance.Statements.Space.Point
public import CurvatureVariance.Statements.TimeConstant.IsTimeConstant
public import CurvatureVariance.Statements.Weights.IsIIDWeights

/-!
# Definitions of the planar lattice formalization

The slope chart of the time constant and the fluctuation scale of the lattice drafts
(`paper-lattice/intrinsic.tex` l.99–106, `regularity.tex` l.117–121), in the vocabulary of the
`CurvatureVariance` library of Armstrong–Bou-Rabee (planar case `m = 1`). Design:
`notes/plan/LATTICE.md` §(d). These are the definitions the proposed lattice root anchors use; they
will be frozen together with the roots (until then this module is their working copy).
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

namespace FPPLattice

open CurvatureVariance

/-- The planar vertex `(a, b) ∈ ℤ²`, as a vertex `ℤ × ℤ^1` of `CurvatureVariance`. -/
def vtx (a b : ℤ) : Vertex 1 := (a, fun _ => b)

/-- The point `(a, b) ∈ ℝ²`, as a point of `Pt 1 = ℝ × ℝ^1` (Euclidean). -/
def pt2 (a b : ℝ) : Pt 1 := WithLp.toLp 2 (a, WithLp.toLp 2 fun _ : Fin 1 => b)

/-- The time constant in the slope chart, `g(t) = μ(1, t)` (all drafts, e.g. regularity.tex
l.93, intrinsic.tex l.87). -/
def slopeCost (μ : PtNorm 1) (t : ℝ) : ℝ := μ.1 (pt2 1 t)

/-- The symmetric second difference `d_t(u) = ½(g(t+u) + g(t−u)) − g(t)` (intrinsic.tex
l.101–105, regularity.tex l.117–121). -/
noncomputable def secondDiff (μ : PtNorm 1) (t u : ℝ) : ℝ :=
  (slopeCost μ (t + u) + slopeCost μ (t - u)) / 2 - slopeCost μ t

/-- The fluctuation scale `R(s,t)`, the positive solution of `s d_t(R²/s) = R` (intrinsic.tex
l.101–106, scales.tex l.85–89). It is defined as the largest `R > 0` with `s d_t(R²/s) ≤ R`;
for every norm and `s > 0` this `R` solves the equation (`scaleR_spec`), and under strict
convexity it is the only positive solution (`scaleR_unique`). -/
noncomputable def scaleR (μ : PtNorm 1) (s t : ℝ) : ℝ :=
  sSup {R : ℝ | 0 < R ∧ s * secondDiff μ t (R ^ 2 / s) ≤ R}

/-- The essential infimum `τ_* = inf supp ν` of the weight law (same body as
`AhlbergHoffman.Strict.weightEssInf` of FPP-Geodesics, with the same binders). -/
noncomputable def minWeight (F : Measure ℝ≥0) [IsProbabilityMeasure F] : ℝ≥0 :=
  sSup {a : ℝ≥0 | F (Iio a) = 0}

/-- `μ|_{S¹} ∈ C^{1,α}`: `μ` is differentiable away from the origin and its derivative is
`α`-Hölder on the Euclidean unit circle. For a norm (homogeneous of degree one) this is
equivalent to the `C^{1,α}` regularity of `θ ↦ μ(cos θ, sin θ)` (node D-C1). -/
def IsC1HolderOnCircle (μ : PtNorm 1) (α : ℝ) : Prop :=
  (∀ x : Pt 1, x ≠ 0 → DifferentiableAt ℝ (fun y => μ.1 y) x) ∧
    ∃ C : ℝ, ∀ x y : Pt 1, ‖x‖ = 1 → ‖y‖ = 1 →
      ‖fderiv ℝ (fun z => μ.1 z) x - fderiv ℝ (fun z => μ.1 z) y‖ ≤ C * ‖x - y‖ ^ α

end FPPLattice
