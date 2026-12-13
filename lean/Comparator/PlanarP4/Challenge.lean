/-
Copyright (c) 2026 Scott Armstrong and Ahmed Bou-Rabee. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Scott Armstrong, Ahmed Bou-Rabee
-/
module

public import Mathlib.Analysis.Calculus.ContDiff.Defs
public import Mathlib.Analysis.Calculus.IteratedDeriv.Defs
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.InnerProductSpace.ProdL2
public import Mathlib.Analysis.Normed.Module.Seminorm.Basic
public import Mathlib.Analysis.SpecialFunctions.Exp
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Combinatorics.SimpleGraph.Paths
public import Mathlib.Logic.Relation
public import Mathlib.MeasureTheory.Function.L1Space.Integrable
public import Mathlib.Probability.Distributions.SetBernoulli
public import Mathlib.Probability.HasLaw
public import Mathlib.Probability.Independence.Basic
public import Mathlib.Topology.MetricSpace.Holder

/-!
# Planar first-passage percolation, A-P4

This is the statement of `FPPCurvature.curvature_limitShape_pos_holder_of_useful` from the sealed planar roots
of `paper/planar/planar.tex`. The lattice vocabulary is from the pinned FPPVariance dependency,
with the oriented percolation and usefulness definitions from the project's frozen vocabulary.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

namespace FPPFluctuationsChallenge

/-- The vertices of `ℤ^d = ℤ × ℤ^m`, `d = m + 1`. The product only indexes the `d` coordinates:
no direction is distinguished. -/
abbrev Vertex (m : ℕ) : Type := ℤ × (Fin m → ℤ)

/-- The nearest-neighbour graph of `ℤ^d`: `x` and `y` are adjacent when one is obtained from the
other by adding a unit coordinate vector. -/
def latticeGraph (m : ℕ) : SimpleGraph (Vertex m) :=
  SimpleGraph.fromRel fun x y => y = x + (1, 0) ∨ ∃ j : Fin m, y = x + (0, Pi.single j 1)

/-- The nearest-neighbour edges of `ℤ^d`. -/
abbrev Edge (m : ℕ) : Type := (latticeGraph m).edgeSet

/-- Weight configurations: a weight `ω e ≥ 0` on every nearest-neighbour edge. -/
abbrev Config (m : ℕ) : Type := Edge m → ℝ≥0

/-- The cost of a walk: the sum of the weights of its edges, with multiplicity. -/
def walkCost {m : ℕ} (ω : Config m) {u v : Vertex m} (p : (latticeGraph m).Walk u v) : ℝ≥0 :=
  (p.darts.map fun t => ω ⟨t.edge, t.edge_mem⟩).sum

/-- The first-passage time `T(u, v) = inf_π ∑_{e ∈ π} ω e` over the nearest-neighbour walks `π`
from `u` to `v`. -/
noncomputable def passageTime {m : ℕ} (ω : Config m) (u v : Vertex m) : ℝ≥0 :=
  ⨅ p : (latticeGraph m).Walk u v, walkCost ω p

/-- The open subgraph of bond percolation on `ℤ^d`: its edges are those of the set `S`. -/
def openGraph (m : ℕ) (S : Set (Edge m)) : SimpleGraph (Vertex m) :=
  SimpleGraph.fromEdgeSet ((↑) '' S)

/-- The space `ℝ^d`, `d = m + 1`, as the `L²` product `ℝ × ℝ^m`, which carries the Euclidean norm.
The product only indexes the `d` coordinates. -/
abbrev Pt (m : ℕ) : Type := WithLp 2 (ℝ × EuclideanSpace ℝ (Fin m))

/-- A vertex as a point of `ℝ^d`. -/
def point {m : ℕ} (x : Vertex m) : Pt m :=
  WithLp.toLp 2 ((x.1 : ℝ), WithLp.toLp 2 fun j => (x.2 j : ℝ))

/-- The norms on `ℝ^d`: the seminorms that vanish only at `0` (the introduction). -/
abbrev PtNorm (m : ℕ) : Type := {μ : Seminorm ℝ (Pt m) // ∀ x, μ x = 0 → x = 0}

/-- The weights are independent and identically distributed with law `F` (the introduction): under
the law `P` of the configuration, the weights `ω e` of the nearest-neighbour edges are independent,
each with law `F`. The predicate determines `P` (`IsIIDWeights.unique`) and is satisfiable
(`exists_isIIDWeights`). -/
def IsIIDWeights {m : ℕ} (P : Measure (Config m)) (F : Measure ℝ≥0) : Prop :=
  iIndepFun (fun (e : Edge m) (ω : Config m) => ω e) P ∧
    ∀ e : Edge m, HasLaw (fun ω : Config m => ω e) F P

/-- **The time constant** (the introduction): a norm `μ` on `ℝ^d` such that, for every
`x ∈ ℤ^d`, almost surely `T(0, nx)/n → μ(x)` as `n → ∞`. The norm property is carried by the type
`PtNorm m` ("extends to a norm on `ℝ^d`"). The predicate determines `μ` (`IsTimeConstant.unique`);
under (W) it is satisfiable (`exists_isTimeConstant`). -/
def IsTimeConstant {m : ℕ} (P : Measure (Config m)) (μ : PtNorm m) : Prop :=
  ∀ x : Vertex m, ∀ᵐ ω ∂P,
    Tendsto (fun n : ℕ => (passageTime ω 0 (n • x) : ℝ) / n) atTop (𝓝 (μ.1 (point x)))

/-- One open oriented step of bond percolation on `ℤ²`: `y = x + e₁` or `y = x + e₂`, along an
open edge (an edge of `S`). -/
def orientedOpenStep (S : Set (Edge 1)) (x y : Vertex 1) : Prop :=
  (y = (x.1 + 1, x.2) ∨ y = (x.1, x.2 + 1)) ∧ (openGraph 1 S).Adj x y

/-- `θ⃗(p)`: the probability, when each edge of `ℤ²` is open independently with probability `p`,
that infinitely many sites are reached from the origin by open oriented paths. -/
noncomputable def orientedPercolationProb (p : unitInterval) : ℝ≥0∞ :=
  setBernoulli (Set.univ : Set (Edge 1)) p
    {S | {x | Relation.ReflTransGen (orientedOpenStep S) 0 x}.Infinite}

/-- `p⃗_c = sup {p : θ⃗(p) = 0}`, the critical probability of oriented bond percolation on `ℤ²`
(planar.tex l.116). -/
noncomputable def orientedCriticalProb : ℝ :=
  sSup (Subtype.val '' {p : unitInterval | orientedPercolationProb p = 0})

/-- The essential infimum `τ_* = inf supp ν` of the weight law (same body as
`AhlbergHoffman.Strict.weightEssInf` of FPP-Geodesics, with the same binders). -/
noncomputable def minWeight (F : Measure ℝ≥0) [IsProbabilityMeasure F] : ℝ≥0 :=
  sSup {a : ℝ≥0 | F (Iio a) = 0}

/-- The point `(a, b) ∈ ℝ²`, as a point of `Pt 1 = ℝ × ℝ^1` (Euclidean). -/
def pt2 (a b : ℝ) : Pt 1 := WithLp.toLp 2 (a, WithLp.toLp 2 fun _ : Fin 1 => b)

/-- The time constant in the slope chart, `g(t) = μ(1, t)` (all drafts, e.g. regularity.tex
l.93, intrinsic.tex l.87). -/
def slopeCost (μ : PtNorm 1) (t : ℝ) : ℝ := μ.1 (pt2 1 t)

/-- **A-P4** (the curvature sentence of `th:main`): in the chart `t ↦ (1, t) / g(t)`, `|t| ≤ 1`, which
covers the boundary of the limit shape up to the symmetries of the square, the curvature
`(x'y'' - y'x'') / (x'² + y'²)^{3/2}` is bounded below by a positive constant and Hölder continuous. -/
theorem curvature_limitShape_pos_holder_of_useful (F : Measure ℝ≥0)
    [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (huse₀ : minWeight F = 0 → F {0} < 1 / 2)
    (huse : 0 < minWeight F → F {minWeight F} < ENNReal.ofReal orientedCriticalProb)
    (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) :
    let x : ℝ → ℝ := fun t => 1 / slopeCost μ t
    let y : ℝ → ℝ := fun t => t / slopeCost μ t
    let κ : ℝ → ℝ := fun t =>
      (deriv x t * iteratedDeriv 2 y t - deriv y t * iteratedDeriv 2 x t) /
        ((deriv x t) ^ 2 + (deriv y t) ^ 2) ^ ((3 : ℝ) / 2)
    ContDiff ℝ 2 x ∧ ContDiff ℝ 2 y ∧
    ∃ c : ℝ, 0 < c ∧ (∀ t ∈ Set.Icc (-1 : ℝ) 1, c ≤ κ t) ∧
      ∃ γ K : ℝ≥0, 0 < γ ∧ HolderOnWith K γ κ (Set.Icc (-1) 1) := by
  sorry

end FPPFluctuationsChallenge
