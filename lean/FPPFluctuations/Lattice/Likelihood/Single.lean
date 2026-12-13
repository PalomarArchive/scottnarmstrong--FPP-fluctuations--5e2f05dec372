module

public import Mathlib.MeasureTheory.Constructions.UnitInterval
public import Mathlib.MeasureTheory.Constructions.BorelSpace.Real
public import Mathlib.MeasureTheory.Measure.Prod
import Mathlib.MeasureTheory.Measure.Decomposition.RadonNikodym

/-! The density of a single probabilistically lowered weight, including for laws with atoms. -/

public section

namespace FPPLattice

open MeasureTheory Set Filter
open scoped NNReal ENNReal

/-- The old weight, independent uniform coin, and independent proposal at one edge. -/
abbrev LikelihoodSample := ℝ≥0 × unitInterval × ℝ≥0

/-- The common law of the samples at the individual edges. -/
@[expose] noncomputable def likelihoodSampleLaw (ν : Measure ℝ≥0) : Measure LikelihoodSample :=
  ν.prod ((volume : Measure unitInterval).prod ν)

instance (ν : Measure ℝ≥0) [IsProbabilityMeasure ν] :
    IsProbabilityMeasure (likelihoodSampleLaw ν) := by
  unfold likelihoodSampleLaw
  infer_instance

/-- Lower a single sample using the given label and the coin threshold. -/
@[expose] noncomputable def likelihoodLower (ε : ℝ) (b : Bool) (z : LikelihoodSample) : ℝ≥0 :=
  if b = true ∧ (z.2.1 : ℝ) < ε then min z.1 z.2.2 else z.1

theorem measurable_likelihoodLower (ε : ℝ) (b : Bool) :
    Measurable (likelihoodLower ε b) := by
  apply (measurable_fst.min measurable_snd.snd).ite _ measurable_fst
  exact (MeasurableSet.const _).inter ((measurable_subtype_coe.comp measurable_snd.fst)
    measurableSet_Iio)

/-- The law of the minimum of two independent weights. -/
private noncomputable def likelihoodMinLaw (ν : Measure ℝ≥0) : Measure ℝ≥0 :=
  (ν.prod ν).map (fun z => min z.1 z.2)

private theorem likelihoodMinLaw_le (ν : Measure ℝ≥0) [IsProbabilityMeasure ν] :
    likelihoodMinLaw ν ≤ (2 : ℝ≥0∞) • ν := by
  refine Measure.le_iff.mpr fun s hs => ?_
  rw [likelihoodMinLaw, Measure.map_apply (measurable_fst.min measurable_snd) hs]
  calc
    _ ≤ (ν.prod ν) (Prod.fst ⁻¹' s ∪ Prod.snd ⁻¹' s) := by
      apply measure_mono
      intro z hz
      change min z.1 z.2 ∈ s at hz
      by_cases h : z.1 ≤ z.2
      · exact Or.inl (by simpa only [mem_preimage, min_eq_left h] using hz)
      · exact Or.inr (by simpa only [mem_preimage, min_eq_right (le_of_not_ge h)] using hz)
    _ ≤ (ν.prod ν) (Prod.fst ⁻¹' s) + (ν.prod ν) (Prod.snd ⁻¹' s) := measure_union_le _ _
    _ = _ := by
      rw [← Measure.map_apply measurable_fst hs, ← Measure.map_apply measurable_snd hs,
        Measure.map_fst_prod, Measure.map_snd_prod]
      simp [two_mul]

private theorem isProbabilityMeasure_likelihoodMinLaw (ν : Measure ℝ≥0) [IsProbabilityMeasure ν] :
    IsProbabilityMeasure (likelihoodMinLaw ν) :=
  Measure.isProbabilityMeasure_map_iff (measurable_fst.min measurable_snd).aemeasurable |>.mpr inferInstance

/-- A bounded density of the law of the minimum with respect to the weight law. -/
private noncomputable def likelihoodMinDensity (ν : Measure ℝ≥0) (y : ℝ≥0) : ℝ≥0∞ :=
  2 * min 1 ((likelihoodMinLaw ν).rnDeriv ((2 : ℝ≥0∞) • ν) y)

private theorem measurable_likelihoodMinDensity (ν : Measure ℝ≥0) : Measurable (likelihoodMinDensity ν) :=
  measurable_const.mul (measurable_const.min (Measure.measurable_rnDeriv _ _))

private theorem likelihoodMinDensity_le (ν : Measure ℝ≥0) (y : ℝ≥0) : likelihoodMinDensity ν y ≤ 2 := by
  simpa only [likelihoodMinDensity, mul_one] using mul_le_mul_right (min_le_left (1 : ℝ≥0∞) ((likelihoodMinLaw ν).rnDeriv
    ((2 : ℝ≥0∞) • ν) y)) (2 : ℝ≥0∞)

private theorem withDensity_likelihoodMinDensity (ν : Measure ℝ≥0) [IsProbabilityMeasure ν] :
    ν.withDensity (likelihoodMinDensity ν) = likelihoodMinLaw ν := by
  let : IsProbabilityMeasure (likelihoodMinLaw ν) := isProbabilityMeasure_likelihoodMinLaw ν
  let : IsFiniteMeasure ((2 : ℝ≥0∞) • ν) := ν.smul_finite (by norm_num)
  let r := (likelihoodMinLaw ν).rnDeriv ((2 : ℝ≥0∞) • ν)
  have hc : (fun y => min 1 (r y)) =ᵐ[(2 : ℝ≥0∞) • ν] r := by
    filter_upwards [Measure.rnDeriv_le_one_of_le (likelihoodMinLaw_le ν)] with y hy
    exact min_eq_right hy
  change ν.withDensity ((2 : ℝ≥0∞) • fun y => min 1 (r y)) = likelihoodMinLaw ν
  rw [withDensity_smul _ (measurable_const.min (Measure.measurable_rnDeriv _ _)),
    ← withDensity_smul_measure, withDensity_congr_ae hc,
    Measure.withDensity_rnDeriv_eq _ _ (likelihoodMinLaw_le ν).absolutelyContinuous]

/-- The centered part of the one-edge density, with values in [-1,1]. -/
noncomputable def likelihoodScore (ν : Measure ℝ≥0) (b : Bool) (y : ℝ≥0) : ℝ :=
  if b = true then (likelihoodMinDensity ν y).toReal - 1 else 0

theorem measurable_likelihoodScore (ν : Measure ℝ≥0) (b : Bool) :
    Measurable (likelihoodScore ν b) := by
  change Measurable (fun y => likelihoodScore ν b y)
  cases b
  · simpa only [likelihoodScore, Bool.false_eq_true, ite_false] using
      (measurable_const : Measurable (fun _ : ℝ≥0 => (0 : ℝ)))
  · simpa only [likelihoodScore, ite_true] using (measurable_likelihoodMinDensity ν).ennreal_toReal.sub_const 1

theorem likelihoodScore_mem_Icc (ν : Measure ℝ≥0) (b : Bool) (y : ℝ≥0) :
    likelihoodScore ν b y ∈ Icc (-1 : ℝ) 1 := by
  have h := ENNReal.toReal_mono (by norm_num : (2 : ℝ≥0∞) ≠ ∞) (likelihoodMinDensity_le ν y)
  norm_num at h
  cases b <;> simp only [likelihoodScore, Bool.false_eq_true, ite_false, ite_true, mem_Icc] <;>
    constructor <;> linarith [ENNReal.toReal_nonneg (a := likelihoodMinDensity ν y)]

theorem integral_likelihoodScore (ν : Measure ℝ≥0) [IsProbabilityMeasure ν] (b : Bool) :
    ∫ y, likelihoodScore ν b y ∂ν = 0 := by
  cases b
  · simp [likelihoodScore]
  · have hfin : ∀ y, likelihoodMinDensity ν y < ∞ := fun y =>
      (likelihoodMinDensity_le ν y).trans_lt (by norm_num)
    have h := integral_withDensity_eq_integral_toReal_smul (μ := ν)
      (measurable_likelihoodMinDensity ν) (Eventually.of_forall hfin) (fun _ : ℝ≥0 => (1 : ℝ))
    rw [withDensity_likelihoodMinDensity] at h
    let : IsProbabilityMeasure (likelihoodMinLaw ν) := isProbabilityMeasure_likelihoodMinLaw ν
    have hi : Integrable (fun y => (likelihoodMinDensity ν y).toReal) ν := by
      refine Integrable.of_bound (measurable_likelihoodMinDensity ν).ennreal_toReal.aestronglyMeasurable 2
        (Eventually.of_forall fun y => ?_)
      rw [Real.norm_eq_abs, abs_of_nonneg ENNReal.toReal_nonneg]
      simpa using ENNReal.toReal_mono (by norm_num : (2 : ℝ≥0∞) ≠ ∞) (likelihoodMinDensity_le ν y)
    have hm : (∫ y, (likelihoodMinDensity ν y).toReal ∂ν) = 1 := by simpa using h.symm
    simp only [likelihoodScore, ite_true]
    rw [integral_sub hi (integrable_const _), hm]
    simp

/-- Density of the proposed weight with respect to the ordinary weight law. -/
@[expose] noncomputable def likelihoodDensity (ν : Measure ℝ≥0) (ε : ℝ) (b : Bool) (y : ℝ≥0) : ℝ :=
  1 + ε * likelihoodScore ν b y

theorem measurable_likelihoodDensity (ν : Measure ℝ≥0) (ε : ℝ) (b : Bool) :
    Measurable (likelihoodDensity ν ε b) :=
  measurable_const.add ((measurable_likelihoodScore ν b).const_mul ε)

theorem likelihoodDensity_pos (ν : Measure ℝ≥0) {ε : ℝ} (hε : 0 ≤ ε) (hhalf : ε ≤ 1 / 2)
    (b : Bool) (y : ℝ≥0) : 0 < likelihoodDensity ν ε b y := by
  have h := mul_le_mul_of_nonneg_left (likelihoodScore_mem_Icc ν b y).1 hε
  dsimp only [likelihoodDensity]
  linarith

private theorem map_likelihoodLower_true (ν : Measure ℝ≥0) [IsProbabilityMeasure ν]
    {ε : ℝ} (hε : 0 ≤ ε) (h₁ : ε ≤ 1) :
    (likelihoodSampleLaw ν).map (likelihoodLower ε true) =
      ENNReal.ofReal (1 - ε) • ν + ENNReal.ofReal ε • likelihoodMinLaw ν := by
  let u : Measure unitInterval := volume
  let e (z : LikelihoodSample) : unitInterval × ℝ≥0 × ℝ≥0 :=
    (z.2.1, z.1, z.2.2)
  have he : MeasurePreserving e (likelihoodSampleLaw ν) (u.prod (ν.prod ν)) :=
    (measurePreserving_prodAssoc u ν ν).comp
      ((Measure.measurePreserving_swap (μ := ν) (ν := u)).prod (MeasurePreserving.id ν)) |>.comp
        ((measurePreserving_prodAssoc ν u ν).symm (MeasurableEquiv.prodAssoc))
  let t : unitInterval := ⟨ε, hε, h₁⟩
  let g (z : unitInterval × ℝ≥0 × ℝ≥0) : ℝ≥0 :=
    if z.1 < t then min z.2.1 z.2.2 else z.2.1
  have hg : Measurable g :=
    (measurable_snd.fst.min measurable_snd.snd).ite (measurable_fst measurableSet_Iio)
      measurable_snd.fst
  have hg' : g ∘ e = likelihoodLower ε true := by
    funext z
    simp only [Function.comp_apply, g, e, likelihoodLower, true_and]
    rfl
  rw [← hg', ← Measure.map_map hg he.measurable, he.map_eq]
  ext s hs
  rw [Measure.map_apply hg hs, Measure.add_apply]
  have hsplit : g ⁻¹' s = (Ici t ×ˢ ((Prod.fst : ℝ≥0 × ℝ≥0 → ℝ≥0) ⁻¹' s)) ∪
      (Iio t ×ˢ ((fun p : ℝ≥0 × ℝ≥0 => min p.1 p.2) ⁻¹' s)) := by
    ext z
    by_cases hz : z.1 < t
    · simp [g, hz, not_le_of_gt hz]
    · simp [g, hz, le_of_not_gt hz]
  rw [hsplit, measure_union, Measure.prod_prod, Measure.prod_prod,
    ← Measure.map_apply measurable_fst hs, Measure.map_fst_prod,
    ← Measure.map_apply (measurable_fst.min measurable_snd) hs]
  · simp [u, t, likelihoodMinLaw]
  · exact Disjoint.mono (fun _ hz => hz.1) (fun _ hz => hz.1)
      (disjoint_left.mpr fun _ h₁ h₂ => not_lt_of_ge h₁ h₂)
  · exact measurableSet_Iio.prod ((measurable_fst.min measurable_snd) hs)

theorem map_likelihoodLower (ν : Measure ℝ≥0) [IsProbabilityMeasure ν]
    {ε : ℝ} (hε : 0 ≤ ε) (hhalf : ε ≤ 1 / 2) (b : Bool) :
    (likelihoodSampleLaw ν).map (likelihoodLower ε b) =
      ν.withDensity (fun y => ENNReal.ofReal (likelihoodDensity ν ε b y)) := by
  cases b
  · have hl : likelihoodLower ε false = Prod.fst := by
      funext z
      simp [likelihoodLower]
    rw [hl, likelihoodSampleLaw, Measure.map_fst_prod]
    simp [likelihoodDensity, likelihoodScore]
  · rw [map_likelihoodLower_true ν hε (by linarith), ← withDensity_likelihoodMinDensity ν,
      ← withDensity_smul _ (measurable_likelihoodMinDensity ν), ← withDensity_const,
      ← withDensity_add_left measurable_const]
    congr 1
    funext y
    have ht : likelihoodMinDensity ν y ≠ ∞ := ((likelihoodMinDensity_le ν y).trans_lt (by norm_num)).ne
    simp only [likelihoodDensity, likelihoodScore, ite_true, Pi.add_apply, Pi.smul_apply,
      smul_eq_mul]
    rw [show 1 + ε * ((likelihoodMinDensity ν y).toReal - 1) =
      (1 - ε) + ε * (likelihoodMinDensity ν y).toReal by ring,
      ENNReal.ofReal_add (by linarith) (mul_nonneg hε ENNReal.toReal_nonneg),
      ENNReal.ofReal_mul hε, ENNReal.ofReal_toReal ht]

end FPPLattice
