module

public import FPPFluctuations.Lattice.Likelihood.Product
public import FPPFluctuations.Lattice.Likelihood.Single
import Mathlib.MeasureTheory.Measure.WithDensity
import Mathlib.Algebra.BigOperators.Fin

/-! The reference marginal for an array lowered by a predictable rule. -/

@[expose] public section

namespace FPPLattice

open MeasureTheory Set
open scoped NNReal ENNReal BigOperators

variable {H ι : Type*} [MeasurableSpace H] [Fintype ι] [DecidableEq ι]

/-- Separate the three component arrays in the experiment. -/
def splitLikelihoodSamples (z : ι → LikelihoodSample) :
    (ι → ℝ≥0) × (ι → unitInterval) × (ι → ℝ≥0) :=
  (fun i => (z i).1, fun i => (z i).2.1, fun i => (z i).2.2)

omit [DecidableEq ι] in
theorem measurePreserving_splitLikelihoodSamples (ν : Measure ℝ≥0) [IsProbabilityMeasure ν] :
    MeasurePreserving (splitLikelihoodSamples (ι := ι))
      (Measure.pi fun _ : ι => likelihoodSampleLaw ν)
      ((Measure.pi fun _ : ι => ν).prod
        ((Measure.pi fun _ : ι => (volume : Measure unitInterval)).prod (Measure.pi fun _ : ι => ν))) := by
  have h₁ := measurePreserving_arrowProdEquivProdArrow ℝ≥0 (unitInterval × ℝ≥0) ι
    (fun _ => ν) (fun _ => (volume : Measure unitInterval).prod ν)
  have h₂ := measurePreserving_arrowProdEquivProdArrow unitInterval ℝ≥0 ι
    (fun _ => (volume : Measure unitInterval)) (fun _ => ν)
  exact ((MeasurePreserving.id _).prod h₂).comp h₁

/-- The lowered array as a function of the samples indexed by edge. -/
noncomputable def loweredSamples (R : ParamReadRule H ι) (ε : ℝ) (η : H)
    (z : ι → LikelihoodSample) : ι → ℝ≥0 :=
  R.lower ε η (splitLikelihoodSamples z).1 (splitLikelihoodSamples z).2.1
    (splitLikelihoodSamples z).2.2

omit [DecidableEq ι] in
theorem measurable_loweredSamples (R : ParamReadRule H ι) (ε : ℝ)
    (ν : Measure ℝ≥0) [IsProbabilityMeasure ν] :
    Measurable (fun q : H × (ι → LikelihoodSample) => loweredSamples R ε q.1 q.2) :=
  (R.measurable_lower ε).comp (measurable_fst.prodMk
    ((measurePreserving_splitLikelihoodSamples ν).measurable.comp measurable_snd))

/-- The label of the edge in the original rule. -/
noncomputable def sampleLabel (R : ParamReadRule H ι) (η : H) (z : ι → LikelihoodSample) (i : ι) :
    Bool := by
  classical
  exact decide (i ∈ R.eligible η (fun j => (z j).1))

omit [DecidableEq ι] in
theorem sampleLabel_at_choice (R : ParamReadRule H ι) (η : H) (z : ι → LikelihoodSample)
    {k : ℕ} (hk : k < Fintype.card ι) :
    sampleLabel R η z (R.sampleChoice η Prod.fst z k).1 = (R.sampleChoice η Prod.fst z k).2 := by
  classical
  apply Bool.eq_iff_iff.mpr
  unfold sampleLabel
  rw [decide_eq_true_eq]
  exact R.eligible_index_iff η (fun j => (z j).1) hk

omit [DecidableEq ι] in
theorem loweredSamples_apply (R : ParamReadRule H ι) (ε : ℝ) (η : H) (z : ι → LikelihoodSample)
    (i : ι) :
    loweredSamples R ε η z i = likelihoodLower ε (sampleLabel R η z i) (z i) := by
  classical
  unfold loweredSamples ParamReadRule.lower likelihoodLower
  apply ite_cond_congr
  change (i ∈ R.eligible η (fun j => (z j).1) ∧ (z i).2.1.val < ε) =
    (sampleLabel R η z i = true ∧ (z i).2.1.val < ε)
  unfold sampleLabel
  rw [decide_eq_true_eq]

omit [DecidableEq ι] in
theorem measurable_sampleLabel_eval (R : ParamReadRule H ι) (i : ι) {B : Type*} [MeasurableSpace B]
    (f : Bool → H × (ι → LikelihoodSample) → B) (hf : ∀ b, Measurable (f b)) :
    Measurable (fun q => f (sampleLabel R q.1 q.2 i) q) := by
  classical
  have hx : Measurable (fun q : H × (ι → LikelihoodSample) => (q.1, Prod.fst ∘ q.2)) :=
    measurable_fst.prodMk (measurable_pi_iff.mpr fun i =>
      measurable_fst.comp ((measurable_pi_apply i).comp measurable_snd))
  have hs : MeasurableSet {q : H × (ι → LikelihoodSample) |
      i ∈ R.eligible q.1 (fun j => (q.2 j).1)} := hx (R.measurableSet_eligible i)
  have hite : Measurable (fun q : H × (ι → LikelihoodSample) =>
      if i ∈ R.eligible q.1 (fun j => (q.2 j).1) then f true q else f false q) :=
    (hf true).ite hs (hf false)
  convert hite using 1
  funext q
  by_cases h : i ∈ R.eligible q.1 (fun j => (q.2 j).1) <;> simp [sampleLabel, h]

/-- The product of inverse proposal densities along the exploration. -/
noncomputable def likelihoodWeight (ν : Measure ℝ≥0) (R : ParamReadRule H ι) (ε : ℝ)
    (η : H) (z : ι → LikelihoodSample) : ℝ≥0∞ :=
  ∏ i : ι, (ENNReal.ofReal
    (likelihoodDensity ν ε (sampleLabel R η z i) (loweredSamples R ε η z i)))⁻¹

omit [DecidableEq ι] in
theorem measurable_likelihoodWeight (ν : Measure ℝ≥0) [IsProbabilityMeasure ν]
    (R : ParamReadRule H ι) (ε : ℝ) :
    Measurable (fun q : H × (ι → LikelihoodSample) => likelihoodWeight ν R ε q.1 q.2) := by
  refine Finset.measurable_prod _ fun i _ => ?_
  refine measurable_sampleLabel_eval R i (fun b q => (ENNReal.ofReal
    (likelihoodDensity ν ε b (loweredSamples R ε q.1 q.2 i)))⁻¹) fun b => ?_
  exact (((measurable_likelihoodDensity ν ε b).comp
    ((measurable_pi_apply i).comp (measurable_loweredSamples R ε ν))).ennreal_ofReal).inv

private theorem lintegral_likelihoodLower_indicator (ν : Measure ℝ≥0) [IsProbabilityMeasure ν]
    {ε : ℝ} (hε : 0 ≤ ε) (hh : ε ≤ 1 / 2) (b : Bool) (s : Set ℝ≥0) (hs : MeasurableSet s) :
    (∫⁻ z, s.indicator (fun y => (ENNReal.ofReal (likelihoodDensity ν ε b y))⁻¹)
        (likelihoodLower ε b z) ∂likelihoodSampleLaw ν) = ν s := by
  have hm := (measurable_likelihoodDensity ν ε b).ennreal_ofReal
  let g := s.indicator (fun y => (ENNReal.ofReal (likelihoodDensity ν ε b y))⁻¹)
  have hg : Measurable g := hm.inv.indicator hs
  calc
    _ = ∫⁻ y, g y ∂(likelihoodSampleLaw ν).map (likelihoodLower ε b) :=
      (lintegral_map hg (measurable_likelihoodLower ε b)).symm
    _ = ν s := ?_
  rw [map_likelihoodLower ν hε hh, lintegral_withDensity_eq_lintegral_mul _ hm hg,
    ← lintegral_indicator_one hs]
  dsimp only [g]
  apply lintegral_congr
  intro y
  by_cases hy : y ∈ s
  · rw [Pi.mul_apply, indicator_of_mem hy, indicator_of_mem hy, Pi.one_apply]
    exact ENNReal.mul_inv_cancel (by simpa using likelihoodDensity_pos ν hε hh b y)
      ENNReal.ofReal_ne_top
  · simp only [Pi.mul_apply, indicator_of_notMem hy, mul_zero]

theorem map_loweredSamples_withDensity (ν : Measure ℝ≥0) [IsProbabilityMeasure ν]
    (R : ParamReadRule H ι) {ε : ℝ} (hε : 0 ≤ ε) (hh : ε ≤ 1 / 2) (η : H) :
    ((Measure.pi fun _ : ι => likelihoodSampleLaw ν).withDensity (likelihoodWeight ν R ε η)).map
      (loweredSamples R ε η) = Measure.pi fun _ : ι => ν := by
  symm
  refine Measure.pi_eq (μ := fun _ : ι => ν) fun s hs => ?_
  have hme : Measurable (loweredSamples R ε η) :=
    (measurable_loweredSamples R ε ν).comp (measurable_const.prodMk measurable_id)
  rw [Measure.map_apply hme (MeasurableSet.univ_pi hs), withDensity_apply _ (hme (MeasurableSet.univ_pi hs)),
    ← lintegral_indicator (hme (MeasurableSet.univ_pi hs))]
  let f (p : ι × Bool) (z : LikelihoodSample) :=
    (s p.1).indicator (fun y => (ENNReal.ofReal (likelihoodDensity ν ε p.2 y))⁻¹)
      (likelihoodLower ε p.2 z)
  have hf (p : ι × Bool) : Measurable (f p) :=
    (((measurable_likelihoodDensity ν ε p.2).ennreal_ofReal.inv).indicator (hs p.1)).comp
      (measurable_likelihoodLower ε p.2)
  rw [← R.lintegral_sampleProduct_eq η Prod.fst measurable_fst (likelihoodSampleLaw ν)
    (0, ⟨0, by norm_num, by norm_num⟩, 0) f hf (fun i => ν (s i))
      (fun p => lintegral_likelihoodLower_indicator ν hε hh p.2 _ (hs p.1))]
  apply lintegral_congr
  intro z
  let e : Fin (Fintype.card ι) ≃ ι :=
    Equiv.ofBijective (fun k => R.index η (Prod.fst ∘ z) k)
      ⟨R.index_injective_fin η _, R.index_surjective_fin η _⟩
  let w (i : ι) := (s i).indicator (fun y => (ENNReal.ofReal
    (likelihoodDensity ν ε (sampleLabel R η z i) y))⁻¹) (loweredSamples R ε η z i)
  have hw :
      (∏ k ∈ Finset.range (Fintype.card ι), f (R.sampleChoice η Prod.fst z k)
        (z (R.sampleChoice η Prod.fst z k).1)) = ∏ i, w i := by
    rw [← e.prod_comp w, Finset.prod_range]
    apply Finset.prod_congr rfl
    intro k _
    have he : e k = (R.sampleChoice η Prod.fst z k).1 := rfl
    rw [he]
    simp only [w, f, loweredSamples_apply, sampleLabel_at_choice R η z k.isLt]
  rw [hw]
  by_cases hz : loweredSamples R ε η z ∈ univ.pi s
  · refine (indicator_of_mem (show z ∈ loweredSamples R ε η ⁻¹' univ.pi s from hz) _).trans ?_
    unfold likelihoodWeight
    apply Finset.prod_congr rfl
    intro i _
    exact (indicator_of_mem (hz i (mem_univ i))
      (fun y => (ENNReal.ofReal (likelihoodDensity ν ε (sampleLabel R η z i) y))⁻¹)).symm
  · refine (indicator_of_notMem (show z ∉ loweredSamples R ε η ⁻¹' univ.pi s from hz) _).trans ?_
    rw [mem_univ_pi, not_forall] at hz
    obtain ⟨i, hi⟩ := hz
    exact (Finset.prod_eq_zero (Finset.mem_univ i) (indicator_of_notMem hi _)).symm

end FPPLattice
