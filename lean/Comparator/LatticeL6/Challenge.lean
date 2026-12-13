module

public import Mathlib.Algebra.Order.Round
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.InnerProductSpace.ProdL2
public import Mathlib.Analysis.Normed.Module.Seminorm.Basic
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Combinatorics.SimpleGraph.Walk.Basic
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.Probability.HasLaw
public import Mathlib.Probability.Independence.Basic
public import Mathlib.Probability.Moments.Variance

/-!
# A-L6D in Mathlib terms

The planar lattice first-passage percolation statement of the sealed anchor
`FPPLattice.passageTime_oneThird_of_curvatureBounds_of_atom_lt_half` in the lattice drafts.

The nearest-neighbour lattice, walk cost, passage time and Euclidean coordinates are copied from
`Audit/LatticeVariance/Challenge.lean` of FPPVariance (Scott Armstrong and Ahmed Bou-Rabee,
Apache 2.0). The i.i.d. law and almost sure time-constant predicates and the type of norms come
from that dependency's CurvatureVariance statements. The planar definitions and theorem statement
are copied from the frozen lattice declarations.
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

/-- The essential infimum `τ_* = inf supp ν` of the weight law (same body as
`AhlbergHoffman.Strict.weightEssInf` of FPP-Geodesics, with the same binders). -/
noncomputable def minWeight (F : Measure ℝ≥0) [IsProbabilityMeasure F] : ℝ≥0 :=
  sSup {a : ℝ≥0 | F (Iio a) = 0}

/-- The planar vertex `(a, b) ∈ ℤ²`, as a vertex `ℤ × ℤ^1` of `CurvatureVariance`. -/
def vtx (a b : ℤ) : Vertex 1 := (a, fun _ => b)

/-- The point `(a, b) ∈ ℝ²`, as a point of `Pt 1 = ℝ × ℝ^1` (Euclidean). -/
def pt2 (a b : ℝ) : Pt 1 := WithLp.toLp 2 (a, WithLp.toLp 2 fun _ : Fin 1 => b)

/-- The time constant in the slope chart, `g(t) = μ(1, t)` (all drafts, e.g. regularity.tex
l.93, intrinsic.tex l.87). -/
def slopeCost (μ : PtNorm 1) (t : ℝ) : ℝ := μ.1 (pt2 1 t)

/-- **A-L6D (target 4 as Scott stated it, recommended form)** — A-L6 for every law with an
exponential moment and `ν({τ_*}) < 1/2`; neither (S) nor the gap is assumed (both follow). At a
direction `|t₀| ≤ 1` with upper and lower curvature bounds
`κ v² ≤ g(t₀+v) − g(t₀) − b₀ v ≤ K v²` (`|v| ≤ r`): `sd T(0,(n,[nt₀])) ≍ n^{1/3}` and
`P(|T(0,(n,[nt₀])) − μ(n,[nt₀])| > u n^{1/3}) ≤ C exp(−c min(u^{3/2}, u n^{1/3}))`. -/
theorem passageTime_oneThird_of_curvatureBounds_of_atom_lt_half (F : Measure ℝ≥0)
    [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) (t₀ : ℝ) (ht₀ : |t₀| ≤ 1)
    (κ K b₀ r : ℝ) (hκ : 0 < κ) (hr : 0 < r)
    (hG : ∀ v : ℝ, |v| ≤ r →
      κ * v ^ 2 ≤ slopeCost μ (t₀ + v) - slopeCost μ t₀ - b₀ * v ∧
        slopeCost μ (t₀ + v) - slopeCost μ t₀ - b₀ * v ≤ K * v ^ 2) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∃ n₀ : ℕ,
      (∀ n : ℕ, n₀ ≤ n →
        ENNReal.ofReal ((c * (n : ℝ) ^ ((1 : ℝ) / 3)) ^ 2) ≤
            evariance (fun ω => (passageTime ω 0 (vtx n (round ((n : ℝ) * t₀))) : ℝ)) P ∧
          evariance (fun ω => (passageTime ω 0 (vtx n (round ((n : ℝ) * t₀))) : ℝ)) P ≤
            ENNReal.ofReal ((C * (n : ℝ) ^ ((1 : ℝ) / 3)) ^ 2)) ∧
      ∀ n : ℕ, 1 ≤ n → ∀ u : ℝ, 1 ≤ u →
        P {ω | u * (n : ℝ) ^ ((1 : ℝ) / 3) <
            |(passageTime ω 0 (vtx n (round ((n : ℝ) * t₀))) : ℝ) -
              μ.1 (point (vtx n (round ((n : ℝ) * t₀))))|} ≤
          ENNReal.ofReal
            (C * Real.exp (-(c * min (u ^ ((3 : ℝ) / 2)) (u * (n : ℝ) ^ ((1 : ℝ) / 3))))) := by
  sorry

end FPPFluctuationsChallenge
