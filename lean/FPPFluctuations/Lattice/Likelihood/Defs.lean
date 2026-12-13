module

public import Mathlib.MeasureTheory.Constructions.UnitInterval
public import Mathlib.MeasureTheory.Constructions.Pi
public import Mathlib.MeasureTheory.Constructions.BorelSpace.Real

/-! Predictable finite reading rules and their associated lowering operation. -/

@[expose] public section

namespace FPPLattice

open scoped NNReal

/-- A finite predictable reading rule with labels over a finite index type `ι`, depending
measurably on a parameter `η : H` (the exterior field): the `k`-th index read and its label are
functions of `η` and of the `k` values read before; indices are fresh while `k < card ι`
(lattice.tex Lemma `likelihood` l.325–336; aperture.tex l.269, "only requires predictability"). -/
structure ParamReadRule (H : Type*) [MeasurableSpace H] (ι : Type*) [Fintype ι] where
  next : H → (k : ℕ) → (Fin k → ℝ≥0) → ι
  measurableSet_next : ∀ k i, MeasurableSet {p : H × (Fin k → ℝ≥0) | next p.1 k p.2 = i}
  fresh : ∀ (η : H) (k : ℕ) (v : Fin k → ℝ≥0) (j : Fin k), k < Fintype.card ι →
    next η k v ≠ next η j (fun l => v (Fin.castLE (le_of_lt j.isLt) l))
  lab : H → (k : ℕ) → (Fin k → ℝ≥0) → Bool
  measurableSet_lab : ∀ k, MeasurableSet {p : H × (Fin k → ℝ≥0) | lab p.1 k p.2 = true}

/-- The values read by the rule from the array `x` (step `k` reads `x (next η k (previous values))`). -/
noncomputable def ParamReadRule.values {H : Type*} [MeasurableSpace H] {ι : Type*} [Fintype ι]
    (R : ParamReadRule H ι) (η : H) (x : ι → ℝ≥0) : ℕ → ℝ≥0
  | k => x (R.next η k fun l => R.values η x l)
termination_by k => k
decreasing_by exact l.isLt

/-- The index read at step `k`. -/
noncomputable def ParamReadRule.index {H : Type*} [MeasurableSpace H] {ι : Type*} [Fintype ι]
    (R : ParamReadRule H ι) (η : H) (x : ι → ℝ≥0) (k : ℕ) : ι :=
  R.next η k fun l => R.values η x l

/-- The eligible indices: those read at a step `k < card ι` with label `true`. -/
def ParamReadRule.eligible {H : Type*} [MeasurableSpace H] {ι : Type*} [Fintype ι]
    (R : ParamReadRule H ι) (η : H) (x : ι → ℝ≥0) : Set ι :=
  {i | ∃ k < Fintype.card ι, R.index η x k = i ∧ R.lab η k (fun l => R.values η x l) = true}

/-- The lowered array (lattice.tex l.325): at each eligible index, independently with probability
`ε` (the coin `ξ i < ε`), replace `x i` by `min (x i) (σ i)`. -/
noncomputable def ParamReadRule.lower {H : Type*} [MeasurableSpace H] {ι : Type*} [Fintype ι]
    (R : ParamReadRule H ι) (ε : ℝ) (η : H) (x : ι → ℝ≥0) (ξ : ι → unitInterval)
    (σ : ι → ℝ≥0) : ι → ℝ≥0 :=
  fun i => by
    classical
    exact if i ∈ R.eligible η x ∧ ((ξ i : unitInterval) : ℝ) < ε then min (x i) (σ i) else x i

end FPPLattice
