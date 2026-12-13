# Lattice campaign: root theorems (frozen)

*Approved by Scott on 2026-12-13 05:24 UTC ("approve all seven", ruling D-17) and frozen in `lean/FPPFluctuations/Frozen/Lattice/` (roots `DRAFT_SORRY`; definitions and the two characterization theorems of `scaleR` sealed). Exact Lean text, namespace `FPPLattice`, vocabulary of Armstrong–Bou-Rabee's `CurvatureVariance` (planar case `m = 1`).*

**What approval does.** Each approved theorem is frozen with its proof body `by sorry` (state `DRAFT_SORRY`) and its statement can no longer change; the campaign then proves it. The definitions below are frozen with the roots. Changing a frozen statement later needs your ruling and a new version.

**Status of the statement checks.** Two independent Opus audits compared every statement with the pinned drafts (`paper/lattice/`): AUD-29 (A-L1D, A-L2D, A-L3D, A-L4aD, A-L4bD and the definitions) and AUD-30 (A-L5D, A-L6D). Both found the statements faithful. A-L3D can be frozen only once the scale `R(s,t)` is proved well defined (`scaleR_spec`: a positive solution of `s·d_t(R²/s) = R` exists; `scaleR_unique`: it is unique, for every norm). Packet LD-R has proved both (landed on `main` 05:16 UTC, `lean/FPPFluctuations/Lattice/Scale.lean`; independent proof audit AUD-31: PASS); they will be frozen, already proved, together with the definition.

**Common hypotheses (all seven).** `F` is the weight law, `P` the i.i.d. product law, `μ` the time constant (`IsTimeConstant P μ` determines it). The law has an exponential moment (`hexp`) and less than 1/2 mass at its minimum `τ_*` (`hatom : F {minWeight F} < 1/2`). This is the "D regime" of your ruling: through ABG Theorem D (FPP-Geodesics `strictConvex_shapeNorm`) it replaces the drafts' (U)+(S) and aperture's (W) + gap, which become theorems instead of hypotheses. Notation: `vtx n y` is the lattice point (n, y); `round` rounds ties up (`⌊x + 1/2⌋`); `slopeCost μ t = g(t) = μ(1,t)`; `secondDiff μ t u = d_t(u) = ½(g(t+u) + g(t−u)) − g(t)`; variances are `evariance` (so `sd ≥ a` is `Var ≥ a²`).

| Root | Target | Source | Plain reading |
|---|---|---|---|
| A-L2D | Target 1 | regularity.tex Theorem main, (1.4), l.112 | For some ε > 0, the time constant μ restricted to the unit circle is C^{1,1/2+ε}: μ is differentiable away from 0 and its gradient is (1/2+ε)-Hölder on the Euclidean unit circle (equivalent to the angular form θ ↦ μ(cos θ, sin θ) ∈ C^{1,1/2+ε}: proved in Lean, `isC1HolderOnCircle_iff_angle`, packet LD-C1, proof audit AUD-32 PASS). |
| A-L1D | Targets 2 and 3 | regularity.tex Theorem main, (1.3), l.107–113 | For some ε > 0 and constants c, C > 0: for every lattice point z ≠ 0, (c&#124;z&#124;^{1/4+ε})² ≤ Var T(0,z) ≤ (C&#124;z&#124;^{1/2−ε})². (A-L2D picks its own ε; a common ε follows by taking the minimum.) |
| A-L3D | Target 4 (intrinsic scale) | intrinsic.tex Theorem main, l.108–116 | With T = T(0,(n,[nt])) and R = R(n,t) the scale defined from the second differences d_t of g(t) = μ(1,t) by s·d_t(R²/s) = R: for &#124;t&#124; ≤ 1 and n ≥ n₀, c R ≤ sd T ≤ C R; P(&#124;T − n g(t)&#124; > C x² R) ≤ e^{−x} for x ≥ 1; and P(T < n g(t) − cR) ≥ c (negative deviations of order R). |
| A-L4aD | Target 4 (power laws) | intrinsic.tex Corollary power, l.127–132 | Given p > 1 and a, b, u₀ > 0, there are c, C, n₀ such that for every slope &#124;t&#124; ≤ 1 with a u^p ≤ d_t(u) ≤ b u^p on (0, u₀]: c n^{(p−1)/(2p−1)} ≤ sd T(0,(n,[nt])) ≤ C n^{(p−1)/(2p−1)} for n ≥ n₀. With p = 2: order n^{1/3}. Constants are uniform over all slopes with the same input bounds. |
| A-L4bD | Target 4 (converse) | intrinsic.tex Corollary power, l.131–132 | Given C and n₀ there are c, u₀ > 0 such that at every slope &#124;t&#124; ≤ 1 with sd T(0,(n,[nt])) ≤ C n^{1/3} for all n ≥ n₀: d_t(u) ≥ c u² for 0 < u ≤ u₀. |
| A-L5D | Target 4 (3/2 tails) | aperture.tex Theorem tails, l.655–663 (assumption (G), l.71–83) | At a slope &#124;t₀&#124; ≤ 1 where the tangent remainder e(v) = g(t₀+v) − g(t₀) − b₀v satisfies d₀v² ≤ e(v) ≤ D₀&#124;v&#124;^{1+δ} for &#124;v&#124; ≤ r (1/2 < δ ≤ 1): for all n ≥ 1, &#124;y&#124; ≤ 2n and u ≥ 1, P(&#124;T(0,(n,y)) − n g(y/n)&#124; > C n (y/n − t₀)² + u n^{1/3}) ≤ C exp(−c min(u^{3/2}, u n^{1/3})). |
| A-L6D | Target 4 (as you stated it) | intrinsic.tex Corollary power (p = 2) + aperture.tex Theorem tails | At a slope &#124;t₀&#124; ≤ 1 with upper and lower curvature bounds κv² ≤ g(t₀+v) − g(t₀) − b₀v ≤ Kv² (&#124;v&#124; ≤ r): c n^{1/3} ≤ sd T(0,(n,[nt₀])) ≤ C n^{1/3} for n ≥ n₀, and P(&#124;T(0,(n,[nt₀])) − μ(n,[nt₀])&#124; > u n^{1/3}) ≤ C exp(−c min(u^{3/2}, u n^{1/3})) for n, u ≥ 1. The constants depend on the law and on t₀, κ, K, b₀, r (pointwise in t₀; no draft claims constants uniform on a neighbourhood). An assembly of two source theorems, so it needs your approval as the statement of target 4. |

Not proposed for freezing: A-L7D (power.tex Theorem fluc, the tail bound at |z|^{1/2−ξ}). It stays an internal milestone, since target 3 is already in A-L1D.

## Definitions (frozen with the roots; landed in `lean/FPPFluctuations/Lattice/Defs.lean`)

```lean
public import Mathlib.Algebra.Order.Round
public import Mathlib.Analysis.Calculus.FDeriv.Basic
public import Mathlib.Analysis.Convex.Strict
public import CurvatureVariance.Statements.Lattice.PassageTime
public import CurvatureVariance.Statements.Space.Point
public import CurvatureVariance.Statements.TimeConstant.IsTimeConstant
public import CurvatureVariance.Statements.Weights.IsIIDWeights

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
for every norm and `s > 0` this `R` solves the equation (`scaleR_spec`) and is its only positive
solution (`scaleR_unique`). -/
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
```

## A-L2D — Target 1

*Source: regularity.tex Theorem main, (1.4), l.112.* For some ε > 0, the time constant μ restricted to the unit circle is C^{1,1/2+ε}: μ is differentiable away from 0 and its gradient is (1/2+ε)-Hölder on the Euclidean unit circle (equivalent to the angular form θ ↦ μ(cos θ, sin θ) ∈ C^{1,1/2+ε}: proved in Lean, `isC1HolderOnCircle_iff_angle`, packet LD-C1, proof audit AUD-32 PASS).

```lean
/-- **A-L2D** — A-L2 with (U) and (S) replaced by an exponential moment and
`ν({τ_*}) < 1/2` (through ABG Theorem D). -/
theorem isC1HolderOnCircle_timeConstant_of_atom_lt_half (F : Measure ℝ≥0)
    [IsProbabilityMeasure F] (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) :
    ∃ ε : ℝ, 0 < ε ∧ IsC1HolderOnCircle μ (1 / 2 + ε) := by
  sorry  -- frozen as DRAFT_SORRY; proved by the campaign
```

## A-L1D — Targets 2 and 3

*Source: regularity.tex Theorem main, (1.3), l.107–113.* For some ε > 0 and constants c, C > 0: for every lattice point z ≠ 0, (c|z|^{1/4+ε})² ≤ Var T(0,z) ≤ (C|z|^{1/2−ε})². (A-L2D picks its own ε; a common ε follows by taking the minimum.)

```lean
/-- **A-L1D** — A-L1 with (U) and (S) replaced by an exponential moment and
`ν({τ_*}) < 1/2` (regularity.tex l.105; ABG Theorem D, FPP-Geodesics
`AhlbergHoffman.Strict.strictConvex_shapeNorm`). -/
theorem evariance_passageTime_rpow_bounds_of_atom_lt_half (F : Measure ℝ≥0)
    [IsProbabilityMeasure F] (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) :
    ∃ ε : ℝ, 0 < ε ∧ ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ z : Vertex 1, z ≠ 0 →
      ENNReal.ofReal ((c * ‖point z‖ ^ ((1 : ℝ) / 4 + ε)) ^ 2) ≤
          evariance (fun ω => (passageTime ω 0 z : ℝ)) P ∧
        evariance (fun ω => (passageTime ω 0 z : ℝ)) P ≤
          ENNReal.ofReal ((C * ‖point z‖ ^ ((1 : ℝ) / 2 - ε)) ^ 2) := by
  sorry  -- frozen as DRAFT_SORRY; proved by the campaign
```

## A-L3D — Target 4 (intrinsic scale)

*Source: intrinsic.tex Theorem main, l.108–116.* With T = T(0,(n,[nt])) and R = R(n,t) the scale defined from the second differences d_t of g(t) = μ(1,t) by s·d_t(R²/s) = R: for |t| ≤ 1 and n ≥ n₀, c R ≤ sd T ≤ C R; P(|T − n g(t)| > C x² R) ≤ e^{−x} for x ≥ 1; and P(T < n g(t) − cR) ≥ c (negative deviations of order R).

```lean
/-- **A-L3D** — A-L3 with (U) and (S) replaced by an exponential moment and
`ν({τ_*}) < 1/2` (intrinsic.tex l.99; through ABG Theorem D). -/
theorem passageTime_scaleR_bounds_of_atom_lt_half (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∃ n₀ : ℕ, ∀ t : ℝ, |t| ≤ 1 → ∀ n : ℕ, n₀ ≤ n →
      AEMeasurable (fun ω => (passageTime ω 0 (vtx n (round ((n : ℝ) * t))) : ℝ)) P ∧
      ENNReal.ofReal ((c * scaleR μ n t) ^ 2) ≤
          evariance (fun ω => (passageTime ω 0 (vtx n (round ((n : ℝ) * t))) : ℝ)) P ∧
      evariance (fun ω => (passageTime ω 0 (vtx n (round ((n : ℝ) * t))) : ℝ)) P ≤
          ENNReal.ofReal ((C * scaleR μ n t) ^ 2) ∧
      (∀ x : ℝ, 1 ≤ x →
        P {ω | C * x ^ 2 * scaleR μ n t <
            |(passageTime ω 0 (vtx n (round ((n : ℝ) * t))) : ℝ) - n * slopeCost μ t|} ≤
          ENNReal.ofReal (Real.exp (-x))) ∧
      ENNReal.ofReal c ≤
        P {ω | (passageTime ω 0 (vtx n (round ((n : ℝ) * t))) : ℝ) <
            n * slopeCost μ t - c * scaleR μ n t} := by
  sorry  -- frozen as DRAFT_SORRY; proved by the campaign
```

## A-L4aD — Target 4 (power laws)

*Source: intrinsic.tex Corollary power, l.127–132.* Given p > 1 and a, b, u₀ > 0, there are c, C, n₀ such that for every slope |t| ≤ 1 with a u^p ≤ d_t(u) ≤ b u^p on (0, u₀]: c n^{(p−1)/(2p−1)} ≤ sd T(0,(n,[nt])) ≤ C n^{(p−1)/(2p−1)} for n ≥ n₀. With p = 2: order n^{1/3}. Constants are uniform over all slopes with the same input bounds.

```lean
/-- **A-L4aD** — A-L4a with (U) and (S) replaced by an exponential moment and
`ν({τ_*}) < 1/2`. -/
theorem evariance_passageTime_asymp_of_secondDiff_of_atom_lt_half (F : Measure ℝ≥0)
    [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) (p a b u₀ : ℝ)
    (hp : 1 < p) (ha : 0 < a) (hb : 0 < b) (hu₀ : 0 < u₀) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∃ n₀ : ℕ, ∀ t : ℝ, |t| ≤ 1 →
      (∀ u : ℝ, 0 < u → u ≤ u₀ → a * u ^ p ≤ secondDiff μ t u ∧ secondDiff μ t u ≤ b * u ^ p) →
      ∀ n : ℕ, n₀ ≤ n →
        ENNReal.ofReal ((c * (n : ℝ) ^ ((p - 1) / (2 * p - 1))) ^ 2) ≤
            evariance (fun ω => (passageTime ω 0 (vtx n (round ((n : ℝ) * t))) : ℝ)) P ∧
          evariance (fun ω => (passageTime ω 0 (vtx n (round ((n : ℝ) * t))) : ℝ)) P ≤
            ENNReal.ofReal ((C * (n : ℝ) ^ ((p - 1) / (2 * p - 1))) ^ 2) := by
  sorry  -- frozen as DRAFT_SORRY; proved by the campaign
```

## A-L4bD — Target 4 (converse)

*Source: intrinsic.tex Corollary power, l.131–132.* Given C and n₀ there are c, u₀ > 0 such that at every slope |t| ≤ 1 with sd T(0,(n,[nt])) ≤ C n^{1/3} for all n ≥ n₀: d_t(u) ≥ c u² for 0 < u ≤ u₀.

```lean
/-- **A-L4bD** — A-L4b with (U) and (S) replaced by an exponential moment and
`ν({τ_*}) < 1/2`. -/
theorem secondDiff_ge_of_evariance_le_of_atom_lt_half (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) (C : ℝ) (n₀ : ℕ) :
    ∃ c u₀ : ℝ, 0 < c ∧ 0 < u₀ ∧ ∀ t : ℝ, |t| ≤ 1 →
      (∀ n : ℕ, n₀ ≤ n →
        evariance (fun ω => (passageTime ω 0 (vtx n (round ((n : ℝ) * t))) : ℝ)) P ≤
          ENNReal.ofReal ((C * (n : ℝ) ^ ((1 : ℝ) / 3)) ^ 2)) →
      ∀ u : ℝ, 0 < u → u ≤ u₀ → c * u ^ 2 ≤ secondDiff μ t u := by
  sorry  -- frozen as DRAFT_SORRY; proved by the campaign
```

## A-L5D — Target 4 (3/2 tails)

*Source: aperture.tex Theorem tails, l.655–663 (assumption (G), l.71–83).* At a slope |t₀| ≤ 1 where the tangent remainder e(v) = g(t₀+v) − g(t₀) − b₀v satisfies d₀v² ≤ e(v) ≤ D₀|v|^{1+δ} for |v| ≤ r (1/2 < δ ≤ 1): for all n ≥ 1, |y| ≤ 2n and u ≥ 1, P(|T(0,(n,y)) − n g(y/n)| > C n (y/n − t₀)² + u n^{1/3}) ≤ C exp(−c min(u^{3/2}, u n^{1/3})).

```lean
/-- **A-L5D** — A-L5 with (W) and the gap replaced by an exponential moment and
`ν({τ_*}) < 1/2` (the gap `g(t₀) > τ_*(1+|t₀|)` then holds at every direction, and (W) holds
because `p_c ≥ 1/2`). -/
theorem measure_abs_passageTime_sub_gt_le_of_bounds_of_atom_lt_half (F : Measure ℝ≥0)
    [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) (t₀ : ℝ) (ht₀ : |t₀| ≤ 1)
    (d₀ D₀ b₀ δ r : ℝ) (hd₀ : 0 < d₀) (hD₀ : 0 < D₀) (hδ : 1 / 2 < δ) (hδ₁ : δ ≤ 1) (hr : 0 < r)
    (hG : ∀ v : ℝ, |v| ≤ r →
      d₀ * v ^ 2 ≤ slopeCost μ (t₀ + v) - slopeCost μ t₀ - b₀ * v ∧
        slopeCost μ (t₀ + v) - slopeCost μ t₀ - b₀ * v ≤ D₀ * |v| ^ (1 + δ)) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ n : ℕ, 1 ≤ n → ∀ y : ℤ, |(y : ℝ)| ≤ 2 * n → ∀ u : ℝ, 1 ≤ u →
      P {ω | C * n * ((y : ℝ) / n - t₀) ^ 2 + u * (n : ℝ) ^ ((1 : ℝ) / 3) <
          |(passageTime ω 0 (vtx n y) : ℝ) - n * slopeCost μ ((y : ℝ) / n)|} ≤
        ENNReal.ofReal
          (C * Real.exp (-(c * min (u ^ ((3 : ℝ) / 2)) (u * (n : ℝ) ^ ((1 : ℝ) / 3))))) := by
  sorry  -- frozen as DRAFT_SORRY; proved by the campaign
```

## A-L6D — Target 4 (as you stated it)

*Source: intrinsic.tex Corollary power (p = 2) + aperture.tex Theorem tails.* At a slope |t₀| ≤ 1 with upper and lower curvature bounds κv² ≤ g(t₀+v) − g(t₀) − b₀v ≤ Kv² (|v| ≤ r): c n^{1/3} ≤ sd T(0,(n,[nt₀])) ≤ C n^{1/3} for n ≥ n₀, and P(|T(0,(n,[nt₀])) − μ(n,[nt₀])| > u n^{1/3}) ≤ C exp(−c min(u^{3/2}, u n^{1/3})) for n, u ≥ 1. The constants depend on the law and on t₀, κ, K, b₀, r (pointwise in t₀; no draft claims constants uniform on a neighbourhood). An assembly of two source theorems, so it needs your approval as the statement of target 4.

```lean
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
  sorry  -- frozen as DRAFT_SORRY; proved by the campaign
```

## The scale characterization (frozen with `scaleR`, proved by LD-R before freezing)

```lean
/-- **D-R1.** For every norm and `s > 0`, `scaleR μ s t` is a positive solution of
`s d_t(R²/s) = R`. -/
theorem scaleR_spec (μ : PtNorm 1) {s : ℝ} (hs : 0 < s) (t : ℝ) :
    0 < scaleR μ s t ∧ s * secondDiff μ t (scaleR μ s t ^ 2 / s) = scaleR μ s t := by
  sorry  -- frozen as DRAFT_SORRY; proved by the campaign

/-- **D-R2.** The positive solution of `s d_t(R²/s) = R` is unique, for every norm (intrinsic.tex
l.106, scales.tex l.89; strict convexity is not needed, AUD-29). -/
theorem scaleR_unique (μ : PtNorm 1) {s : ℝ} (hs : 0 < s) (t R : ℝ) (hR : 0 < R)
    (h : s * secondDiff μ t (R ^ 2 / s) = R) : R = scaleR μ s t := by
  sorry  -- frozen as DRAFT_SORRY; proved by the campaign
```
