module

public import FPPFluctuations.Lattice.Likelihood.Defs
import Mathlib.MeasureTheory.Constructions.Pi

/-! Measurability and freshness for predictable reading of coordinate data. -/

public section

namespace FPPLattice.ParamReadRule

open MeasureTheory Set
open scoped NNReal

variable {H ι : Type*} [MeasurableSpace H] [Fintype ι]
variable (R : ParamReadRule H ι)

theorem values_eq_apply (η : H) (x : ι → ℝ≥0) (k : ℕ) :
    R.values η x k = x (R.index η x k) := by
  rw [values, index]

theorem measurable_values_at (k : ℕ) :
    Measurable (fun p : H × (ι → ℝ≥0) => R.values p.1 p.2 k) := by
  induction k using Nat.strong_induction_on with
  | h k ih =>
    let history : H × (ι → ℝ≥0) → H × (Fin k → ℝ≥0) :=
      fun p => (p.1, fun l => R.values p.1 p.2 l)
    have hm : Measurable history :=
      measurable_fst.prodMk (measurable_pi_iff.mpr fun l => ih l l.isLt)
    intro s hs
    have he : (fun p : H × (ι → ℝ≥0) => R.values p.1 p.2 k) ⁻¹' s =
        ⋃ i : ι, history ⁻¹' {p | R.next p.1 k p.2 = i} ∩
          (fun p : H × (ι → ℝ≥0) => p.2 i) ⁻¹' s := by
      ext p
      simp only [mem_preimage, mem_iUnion, mem_inter_iff, mem_ofPred_eq, history]
      rw [R.values_eq_apply]
      change p.2 (R.next p.1 k (fun l => R.values p.1 p.2 l)) ∈ s ↔ _
      exact ⟨fun h => ⟨_, rfl, h⟩, fun ⟨_, h, hs'⟩ => h ▸ hs'⟩
    rw [he]
    exact MeasurableSet.iUnion fun i =>
      (hm (R.measurableSet_next k i)).inter (((measurable_pi_apply i).comp measurable_snd) hs)

theorem measurableSet_index_eq (k : ℕ) (i : ι) :
    MeasurableSet {p : H × (ι → ℝ≥0) | R.index p.1 p.2 k = i} :=
  (measurable_fst.prodMk (measurable_pi_iff.mpr fun l : Fin k =>
    R.measurable_values_at l)) (R.measurableSet_next k i)

theorem measurableSet_lab_eq (k : ℕ) (b : Bool) :
    MeasurableSet {p : H × (ι → ℝ≥0) | R.lab p.1 k (fun l => R.values p.1 p.2 l) = b} := by
  have ht : MeasurableSet {p : H × (ι → ℝ≥0) |
      R.lab p.1 k (fun l => R.values p.1 p.2 l) = true} :=
    (measurable_fst.prodMk (measurable_pi_iff.mpr fun l : Fin k =>
      R.measurable_values_at l)) (R.measurableSet_lab k)
  cases b
  · convert ht.compl using 1
    ext p
    simp
  · exact ht

theorem index_ne_of_lt (η : H) (x : ι → ℝ≥0) {j k : ℕ}
    (hj : j < k) (hk : k < Fintype.card ι) : R.index η x k ≠ R.index η x j :=
  R.fresh η k (fun l => R.values η x l) ⟨j, hj⟩ hk

theorem index_injective_fin (η : H) (x : ι → ℝ≥0) :
    Function.Injective (fun k : Fin (Fintype.card ι) => R.index η x k) := by
  intro j k h
  rcases lt_trichotomy j k with hj | hj | hj
  · exact (R.index_ne_of_lt η x hj k.isLt h.symm).elim
  · exact hj
  · exact (R.index_ne_of_lt η x hj j.isLt h).elim

theorem index_surjective_fin (η : H) (x : ι → ℝ≥0) :
    Function.Surjective (fun k : Fin (Fintype.card ι) => R.index η x k) :=
  ((Fintype.bijective_iff_injective_and_card _).mpr ⟨R.index_injective_fin η x, by simp⟩).2

theorem eligible_index_iff (η : H) (x : ι → ℝ≥0) {k : ℕ} (hk : k < Fintype.card ι) :
    R.index η x k ∈ R.eligible η x ↔ R.lab η k (fun l => R.values η x l) = true := by
  constructor
  · rintro ⟨j, hj, he, hl⟩
    have hjk : (⟨j, hj⟩ : Fin (Fintype.card ι)) = ⟨k, hk⟩ :=
      R.index_injective_fin η x he
    cases Fin.val_eq_of_eq hjk
    exact hl
  · exact fun h => ⟨k, hk, rfl, h⟩

theorem measurableSet_eligible (i : ι) :
    MeasurableSet {p : H × (ι → ℝ≥0) | i ∈ R.eligible p.1 p.2} := by
  have he : {p : H × (ι → ℝ≥0) | i ∈ R.eligible p.1 p.2} =
      ⋃ k : Fin (Fintype.card ι),
        {p | R.index p.1 p.2 k = i} ∩ {p | R.lab p.1 k (fun l => R.values p.1 p.2 l) = true} := by
    ext p
    simp only [mem_iUnion, mem_inter_iff, mem_ofPred_eq, eligible]
    exact ⟨fun ⟨k, hk, hi, hl⟩ => ⟨⟨k, hk⟩, hi, hl⟩,
      fun ⟨k, hi, hl⟩ => ⟨k, k.isLt, hi, hl⟩⟩
  rw [he]
  exact MeasurableSet.iUnion fun k =>
    (R.measurableSet_index_eq k i).inter (R.measurableSet_lab_eq k true)

theorem measurable_lower (ε : ℝ) :
    Measurable (fun q : H × (ι → ℝ≥0) × (ι → unitInterval) × (ι → ℝ≥0) =>
      R.lower ε q.1 q.2.1 q.2.2.1 q.2.2.2) := by
  classical
  refine measurable_pi_iff.mpr fun i => ?_
  have hx : Measurable (fun q : H × (ι → ℝ≥0) × (ι → unitInterval) × (ι → ℝ≥0) =>
      q.2.1 i) := (measurable_pi_apply i).comp measurable_snd.fst
  have hs : Measurable (fun q : H × (ι → ℝ≥0) × (ι → unitInterval) × (ι → ℝ≥0) =>
      q.2.2.2 i) := (measurable_pi_apply i).comp measurable_snd.snd.snd
  have hc : Measurable (fun q : H × (ι → ℝ≥0) × (ι → unitInterval) × (ι → ℝ≥0) =>
      (q.2.2.1 i : ℝ)) :=
    measurable_subtype_coe.comp ((measurable_pi_apply i).comp measurable_snd.snd.fst)
  exact (hx.min hs).ite
    (((measurable_fst.prodMk measurable_snd.fst) (R.measurableSet_eligible i)).inter
      (hc measurableSet_Iio)) hx

theorem values_congr_prefix (η : H) {x y : ι → ℝ≥0} {k : ℕ}
    (h : ∀ l < k, y (R.index η x l) = x (R.index η x l)) :
    ∀ l < k, R.values η y l = R.values η x l := by
  intro l
  induction l using Nat.strong_induction_on with
  | h l ih =>
    intro hl
    have hp : (fun j : Fin l => R.values η y j) = fun j : Fin l => R.values η x j :=
      funext fun j => ih j j.isLt (j.isLt.trans hl)
    rw [R.values_eq_apply, R.values_eq_apply, index, index, hp]
    exact h l hl

end FPPLattice.ParamReadRule
