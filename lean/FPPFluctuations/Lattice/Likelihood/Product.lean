module

public import FPPFluctuations.Lattice.Likelihood.Reading
public import Mathlib.MeasureTheory.Integral.Lebesgue.Basic
import Mathlib.Probability.Independence.Integration

/-! Integration at a fresh coordinate of a finite array of independent samples. -/

public section

namespace FPPLattice.ParamReadRule

open MeasureTheory Set ProbabilityTheory
open scoped NNReal ENNReal BigOperators

variable {H ι A : Type*} [MeasurableSpace H] [Fintype ι] [DecidableEq ι] [MeasurableSpace A]
variable (R : ParamReadRule H ι) (η : H) (old : A → ℝ≥0)

private theorem lintegral_mul_eval_of_update
    (μ : Measure A) [IsProbabilityMeasure μ] (a : A) (i : ι)
    (g : (ι → A) → ℝ≥0∞) (f : A → ℝ≥0∞) (hg : Measurable g) (hf : Measurable f)
    (hfix : ∀ z, g (Function.update z i a) = g z) :
    (∫⁻ z, g z * f (z i) ∂(Measure.pi fun _ : ι => μ)) =
      (∫⁻ z, g z ∂(Measure.pi fun _ : ι => μ)) * ∫⁻ x, f x ∂μ := by
  let S : Finset ι := Finset.univ.erase i
  let T : Finset ι := {i}
  have hi : i ∈ T := Finset.mem_singleton_self _
  have hind := (iIndepFun_pi (μ := fun _ : ι => μ) (X := fun _ => id)
    (fun _ => measurable_id.aemeasurable)).indepFun_finset S T
      (Finset.disjoint_singleton_right.mpr (Finset.notMem_erase i _))
      (fun j => measurable_pi_apply j)
  let fill (v : S → A) (j : ι) : A := if hj : j = i then a else v ⟨j, by simp [S, hj]⟩
  have hmfill : Measurable fill := measurable_pi_iff.mpr fun j => by
    by_cases hj : j = i
    · simpa only [fill, dite_eq_left hj] using
        (measurable_const : Measurable (fun _ : S → A => a))
    · simpa only [fill, dite_eq_right hj] using
        (measurable_pi_apply (⟨j, by simp [S, hj]⟩ : S) :
          Measurable (fun v : S → A => v ⟨j, by simp [S, hj]⟩))
  have hind' : IndepFun g (fun z : ι → A => f (z i)) (Measure.pi fun _ : ι => μ) := by
    convert hind.comp (hg.comp hmfill) (hf.comp (measurable_pi_apply (⟨i, hi⟩ : T))) using 1
    · funext z
      change g z = g (fill fun j : S => z j)
      rw [← hfix z]
      congr 1
      ext j
      by_cases hj : j = i
      · subst j
        simp only [Function.update_self, fill, dite_eq_left rfl]
      · simp only [Function.update_of_ne hj, fill, dite_eq_right hj]
    · rfl
  calc
    _ = (∫⁻ z, g z ∂(Measure.pi fun _ : ι => μ)) *
        ∫⁻ z, f (z i) ∂(Measure.pi fun _ : ι => μ) :=
      lintegral_mul_eq_lintegral_mul_lintegral_of_indepFun hg
        (hf.comp (measurable_pi_apply i)) hind'
    _ = _ := congrArg (_ * ·) ((measurePreserving_eval (fun _ : ι => μ) i).lintegral_comp hf)

/-- The selected index and label at a fixed step, as functions of the array of samples. -/
@[expose] noncomputable def sampleChoice (z : ι → A) (n : ℕ) : ι × Bool :=
  (R.index η (old ∘ z) n, R.lab η n fun l => R.values η (old ∘ z) l)

omit [DecidableEq ι] in
theorem measurableSet_sampleChoice_eq (hold : Measurable old) (n : ℕ) (p : ι × Bool) :
    MeasurableSet {z : ι → A | R.sampleChoice η old z n = p} := by
  have hm : Measurable (fun z : ι → A => (η, old ∘ z)) :=
    measurable_const.prodMk (measurable_pi_iff.mpr fun i => hold.comp (measurable_pi_apply i))
  exact hm ((R.measurableSet_index_eq n p.1).inter (R.measurableSet_lab_eq n p.2)) |>.congr
    (by ext z; simp [sampleChoice, Prod.ext_iff])

omit [DecidableEq ι] [MeasurableSpace A] in
theorem sampleChoice_congr_prefix {z w : ι → A} {n : ℕ}
    (h : ∀ k < n, w (R.sampleChoice η old z k).1 = z (R.sampleChoice η old z k).1)
    {k : ℕ} (hk : k ≤ n) :
    R.sampleChoice η old w k = R.sampleChoice η old z k := by
  have hv := R.values_congr_prefix η (x := old ∘ z) (y := old ∘ w)
    (fun k hk => congrArg old (h k hk))
  have hp : (fun l : Fin k => R.values η (old ∘ w) l) =
      fun l : Fin k => R.values η (old ∘ z) l := funext fun l => hv l (l.isLt.trans_le hk)
  simp only [sampleChoice, index, hp]

omit [MeasurableSpace A] in
private theorem sampleChoice_update (z : ι → A) (a : A) (n : ℕ)
    (hn : n < Fintype.card ι) {i : ι} (hi : (R.sampleChoice η old z n).1 = i) {k : ℕ}
    (hk : k ≤ n) :
    R.sampleChoice η old (Function.update z i a) k = R.sampleChoice η old z k := by
  apply R.sampleChoice_congr_prefix η old (n := n) _ hk
  intro l hl
  apply Function.update_of_ne
  rw [← hi]
  exact (R.index_ne_of_lt η (old ∘ z) hl hn).symm

/-- Integrate a factor at the selected coordinate, while leaving any function of earlier
readings in place. The factor may also depend on the predictable label. -/
theorem lintegral_mul_sampleChoice
    (hold : Measurable old) (μ : Measure A) [IsProbabilityMeasure μ] (a : A)
    {n : ℕ} (hn : n < Fintype.card ι) (g : (ι → A) → ℝ≥0∞) (hg : Measurable g)
    (hfix : ∀ z, g (Function.update z (R.sampleChoice η old z n).1 a) = g z)
    (f : (ι × Bool) → A → ℝ≥0∞) (hf : ∀ p, Measurable (f p)) :
    (∫⁻ z, g z * f (R.sampleChoice η old z n) (z (R.sampleChoice η old z n).1)
        ∂(Measure.pi fun _ : ι => μ)) =
      ∫⁻ z, g z * (∫⁻ x, f (R.sampleChoice η old z n) x ∂μ)
        ∂(Measure.pi fun _ : ι => μ) := by
  let cell (p : ι × Bool) : Set (ι → A) := {z | R.sampleChoice η old z n = p}
  have hc (p : ι × Bool) : MeasurableSet (cell p) :=
    R.measurableSet_sampleChoice_eq η old hold n p
  let w (p : ι × Bool) := (cell p).indicator g
  have hw (p : ι × Bool) : Measurable (w p) := hg.indicator (hc p)
  have hwi (p : ι × Bool) (z : ι → A) : w p (Function.update z p.1 a) = w p z := by
    by_cases h : z ∈ cell p
    · have hp : R.sampleChoice η old z n = p := h
      have he := R.sampleChoice_update η old z a n hn (congrArg Prod.fst hp) le_rfl
      have hh : Function.update z p.1 a ∈ cell p := he.trans hp
      rw [show w p (Function.update z p.1 a) = g (Function.update z p.1 a) from
        indicator_of_mem hh g, show w p z = g z from indicator_of_mem h g, ← congrArg Prod.fst hp]
      exact hfix z
    · have hh : Function.update z p.1 a ∉ cell p := by
        intro hu
        have hp : R.sampleChoice η old (Function.update z p.1 a) n = p := hu
        have he := R.sampleChoice_update η old (Function.update z p.1 a) (z p.1)
          n hn (congrArg Prod.fst hp) le_rfl
        apply h
        simpa only [cell, mem_ofPred_eq, Function.update_idem, Function.update_eq_self] using
          he.trans hp
      simp only [w, indicator_of_notMem h, indicator_of_notMem hh]
  have hs₁ (z : ι → A) :
      g z * f (R.sampleChoice η old z n) (z (R.sampleChoice η old z n).1) =
        ∑ p : ι × Bool, w p z * f p (z p.1) := by
    rw [Finset.sum_eq_single (R.sampleChoice η old z n)]
    · rw [show w (R.sampleChoice η old z n) z = g z from indicator_of_mem (show z ∈ cell (R.sampleChoice η old z n) from rfl) g]
    · intro p _ hp
      rw [show w p z = 0 from indicator_of_notMem (show z ∉ cell p from Ne.symm hp) g, zero_mul]
    · simp
  have hs₂ (z : ι → A) :
      g z * (∫⁻ x, f (R.sampleChoice η old z n) x ∂μ) =
        ∑ p : ι × Bool, w p z * (∫⁻ x, f p x ∂μ) := by
    rw [Finset.sum_eq_single (R.sampleChoice η old z n)]
    · rw [show w (R.sampleChoice η old z n) z = g z from indicator_of_mem (show z ∈ cell (R.sampleChoice η old z n) from rfl) g]
    · intro p _ hp
      rw [show w p z = 0 from indicator_of_notMem (show z ∉ cell p from Ne.symm hp) g, zero_mul]
    · simp
  simp_rw [hs₁, hs₂]
  have h₁ (p : ι × Bool) : Measurable (fun z => w p z * f p (z p.1)) :=
    (hw p).mul ((hf p).comp (measurable_pi_apply p.1))
  have h₂ (p : ι × Bool) : Measurable (fun z => w p z * (∫⁻ x, f p x ∂μ)) :=
    (hw p).mul measurable_const
  rw [lintegral_finsetSum _ (fun p _ => h₁ p), lintegral_finsetSum _ (fun p _ => h₂ p)]
  apply Finset.sum_congr rfl
  intro p _
  rw [lintegral_mul_eval_of_update μ a p.1 _ _ (hw p) (hf p) (hwi p),
    lintegral_mul_const _ (hw p)]

omit [DecidableEq ι] in
theorem measurable_sampleChoice_eval {B : Type*} [MeasurableSpace B] (hold : Measurable old)
    (n : ℕ) (f : (ι × Bool) → A → B) (hf : ∀ p, Measurable (f p)) :
    Measurable (fun z : ι → A => f (R.sampleChoice η old z n) (z (R.sampleChoice η old z n).1)) := by
  intro s hs
  have he : (fun z : ι → A => f (R.sampleChoice η old z n) (z (R.sampleChoice η old z n).1))
      ⁻¹' s = ⋃ p : ι × Bool, {z | R.sampleChoice η old z n = p} ∩
        (fun z : ι → A => f p (z p.1)) ⁻¹' s := by
    ext z
    simp only [mem_preimage, mem_iUnion, mem_inter_iff, mem_ofPred_eq]
    exact ⟨fun h => ⟨_, rfl, h⟩, fun ⟨_, hp, hh⟩ => hp ▸ hh⟩
  rw [he]
  exact MeasurableSet.iUnion fun p => (R.measurableSet_sampleChoice_eq η old hold n p).inter
    ((hf p).comp (measurable_pi_apply p.1) hs)

private noncomputable def sampleProduct (f : (ι × Bool) → A → ℝ≥0∞)
    (n : ℕ) (z : ι → A) : ℝ≥0∞ :=
  ∏ k ∈ Finset.range n, f (R.sampleChoice η old z k) (z (R.sampleChoice η old z k).1)

omit [DecidableEq ι] in
private theorem measurable_sampleProduct (hold : Measurable old)
    (f : (ι × Bool) → A → ℝ≥0∞) (hf : ∀ p, Measurable (f p)) (n : ℕ) :
    Measurable (R.sampleProduct η old f n) :=
  Finset.measurable_prod _ fun k _ => R.measurable_sampleChoice_eval η old hold k f hf

omit [MeasurableSpace A] in
private theorem sampleProduct_update (a : A) (f : (ι × Bool) → A → ℝ≥0∞)
    (z : ι → A) (n : ℕ) (hn : n < Fintype.card ι) :
    R.sampleProduct η old f n (Function.update z (R.sampleChoice η old z n).1 a) =
      R.sampleProduct η old f n z := by
  unfold sampleProduct
  apply Finset.prod_congr rfl
  intro k hk
  have hkn := Finset.mem_range.mp hk
  rw [R.sampleChoice_update η old z a n hn rfl hkn.le, Function.update_of_ne]
  exact (R.index_ne_of_lt η (old ∘ z) hkn hn).symm

/-- Uniform one-step bounds multiply for the factors encountered in a predictable reading. -/
theorem lintegral_sampleProduct_le
    (hold : Measurable old) (μ : Measure A) [IsProbabilityMeasure μ] (a : A)
    (f : (ι × Bool) → A → ℝ≥0∞) (hf : ∀ p, Measurable (f p)) (c : ℝ≥0∞)
    (hc : ∀ p, (∫⁻ y, f p y ∂μ) ≤ c) {n : ℕ} (hn : n ≤ Fintype.card ι) :
    (∫⁻ z, ∏ k ∈ Finset.range n, f (R.sampleChoice η old z k) (z (R.sampleChoice η old z k).1)
        ∂(Measure.pi fun _ : ι => μ)) ≤ c ^ n := by
  change (∫⁻ z, R.sampleProduct η old f n z ∂(Measure.pi fun _ : ι => μ)) ≤ c ^ n
  induction n with
  | zero => simp [sampleProduct]
  | succ n ih =>
    have hn' : n < Fintype.card ι := hn
    simp only [sampleProduct, Finset.prod_range_succ, pow_succ]
    change (∫⁻ z, R.sampleProduct η old f n z * _ ∂(Measure.pi fun _ : ι => μ)) ≤ _
    rw [R.lintegral_mul_sampleChoice η old hold μ a hn' _ (R.measurable_sampleProduct η old hold f hf n)
      (fun z => R.sampleProduct_update η old a f z n hn') f hf]
    calc
      _ ≤ ∫⁻ z, R.sampleProduct η old f n z * c ∂(Measure.pi fun _ : ι => μ) :=
        lintegral_mono fun z => mul_le_mul_right (hc (R.sampleChoice η old z n)) _
      _ ≤ _ := by
        rw [lintegral_mul_const _ (R.measurable_sampleProduct η old hold f hf n)]
        exact mul_le_mul_left (ih hn'.le) _

private noncomputable def remaining (z : ι → A) (n : ℕ) : Finset ι :=
  Finset.univ \ (Finset.range n).image (fun k => (R.sampleChoice η old z k).1)

private theorem measurableSet_mem_remaining (hold : Measurable old) (n : ℕ) (i : ι) :
    MeasurableSet {z : ι → A | i ∈ R.remaining η old z n} := by
  have he : {z : ι → A | i ∈ R.remaining η old z n} =
      (⋃ k : Fin n, ⋃ b : Bool, {z | R.sampleChoice η old z k = (i, b)})ᶜ := by
    ext z
    simp only [remaining, Finset.mem_sdiff, Finset.mem_univ, true_and, Finset.mem_image,
      Finset.mem_range, mem_ofPred_eq, mem_compl_iff, mem_iUnion, Prod.ext_iff]
    apply not_congr
    exact ⟨fun ⟨k, hk, hi⟩ => ⟨⟨k, hk⟩, _, hi, rfl⟩, fun ⟨k, _, hi, _⟩ => ⟨k, k.isLt, hi⟩⟩
  rw [he]
  exact (MeasurableSet.iUnion fun k : Fin n => MeasurableSet.iUnion fun b =>
    R.measurableSet_sampleChoice_eq η old hold k (i, b)).compl

omit [MeasurableSpace A] in
private theorem remaining_succ (z : ι → A) (n : ℕ) :
    R.remaining η old z (n + 1) = (R.remaining η old z n).erase (R.sampleChoice η old z n).1 := by
  simp only [remaining, Finset.range_add_one, Finset.image_insert, Finset.sdiff_insert]

omit [MeasurableSpace A] in
private theorem sampleChoice_mem_remaining (z : ι → A) {n : ℕ} (hn : n < Fintype.card ι) :
    (R.sampleChoice η old z n).1 ∈ R.remaining η old z n := by
  simp only [remaining, Finset.mem_sdiff, Finset.mem_univ, true_and, Finset.mem_image,
    Finset.mem_range, not_exists, not_and]
  exact fun k hk h => R.index_ne_of_lt η (old ∘ z) hk hn h.symm

omit [MeasurableSpace A] in
private theorem remaining_update_succ (a : A) (z : ι → A) (n : ℕ)
    (hn : n < Fintype.card ι) :
    R.remaining η old (Function.update z (R.sampleChoice η old z n).1 a) (n + 1) =
      R.remaining η old z (n + 1) := by
  unfold remaining
  congr 1
  apply Finset.image_congr
  intro k hk
  exact congrArg Prod.fst (R.sampleChoice_update η old z a n hn rfl (by
    simpa only [Finset.mem_coe, Finset.mem_range, Nat.lt_succ_iff] using hk))

omit [MeasurableSpace A] in
private theorem remaining_card (z : ι → A) : R.remaining η old z (Fintype.card ι) = ∅ := by
  apply Finset.eq_empty_iff_forall_notMem.mpr
  intro i hi
  obtain ⟨k, hk⟩ := R.index_surjective_fin η (old ∘ z) i
  exact (Finset.mem_sdiff.mp hi).2 (Finset.mem_image.mpr ⟨k, Finset.mem_range.mpr k.isLt, hk⟩)

private theorem measurable_remainingProduct (hold : Measurable old) (c : ι → ℝ≥0∞) (n : ℕ) :
    Measurable (fun z => ∏ i ∈ R.remaining η old z n, c i) := by
  have he (z : ι → A) : (∏ i ∈ R.remaining η old z n, c i) =
      ∏ i : ι, if i ∈ R.remaining η old z n then c i else 1 := by
    rw [← Finset.prod_filter]
    congr 1
    ext i
    simp
  simp_rw [he]
  exact Finset.measurable_prod _ fun i _ =>
    measurable_const.ite (R.measurableSet_mem_remaining η old hold n i) measurable_const

/-- If each factor has a mean that depends only on the chosen index, the full product has
expectation equal to the product of those means. -/
theorem lintegral_sampleProduct_eq
    (hold : Measurable old) (μ : Measure A) [IsProbabilityMeasure μ] (a : A)
    (f : (ι × Bool) → A → ℝ≥0∞) (hf : ∀ p, Measurable (f p)) (c : ι → ℝ≥0∞)
    (hc : ∀ p, (∫⁻ y, f p y ∂μ) = c p.1) :
    (∫⁻ z, ∏ k ∈ Finset.range (Fintype.card ι),
      f (R.sampleChoice η old z k) (z (R.sampleChoice η old z k).1)
        ∂(Measure.pi fun _ : ι => μ)) = ∏ i, c i := by
  let W (n : ℕ) (z : ι → A) := R.sampleProduct η old f n z * ∏ i ∈ R.remaining η old z n, c i
  have hW (n : ℕ) (hn : n ≤ Fintype.card ι) :
      (∫⁻ z, W n z ∂(Measure.pi fun _ : ι => μ)) = ∏ i, c i := by
    induction n with
    | zero => simp [W, sampleProduct, remaining]
    | succ n ih =>
      have hn' : n < Fintype.card ι := hn
      let g (z : ι → A) :=
        R.sampleProduct η old f n z * ∏ i ∈ R.remaining η old z (n + 1), c i
      have hg : Measurable g := (R.measurable_sampleProduct η old hold f hf n).mul
        (R.measurable_remainingProduct η old hold c (n + 1))
      have hfix (z : ι → A) : g (Function.update z (R.sampleChoice η old z n).1 a) = g z := by
        dsimp only [g]
        rw [R.sampleProduct_update η old a f z n hn', R.remaining_update_succ η old a z n hn']
      calc
        _ = ∫⁻ z, g z * f (R.sampleChoice η old z n) (z (R.sampleChoice η old z n).1)
            ∂(Measure.pi fun _ : ι => μ) := by
          congr 1
          funext z
          simp only [W, g, sampleProduct, Finset.prod_range_succ]
          ac_rfl
        _ = ∫⁻ z, g z * c (R.sampleChoice η old z n).1 ∂(Measure.pi fun _ : ι => μ) := by
          rw [R.lintegral_mul_sampleChoice η old hold μ a hn' g hg hfix f hf]
          simp_rw [hc]
        _ = ∫⁻ z, W n z ∂(Measure.pi fun _ : ι => μ) := by
          congr 1
          funext z
          simp only [g, W, R.remaining_succ η old z n, mul_assoc]
          congr 1
          rw [mul_comm, Finset.mul_prod_erase _ _ (R.sampleChoice_mem_remaining η old z hn')]
        _ = _ := ih hn'.le
  simpa only [W, R.remaining_card η old, Finset.prod_empty, mul_one, sampleProduct] using
    hW (Fintype.card ι) le_rfl

end FPPLattice.ParamReadRule
