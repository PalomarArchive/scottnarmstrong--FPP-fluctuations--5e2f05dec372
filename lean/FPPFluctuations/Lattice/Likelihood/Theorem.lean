module

public import FPPFluctuations.Lattice.Likelihood.Defs
public import Mathlib.MeasureTheory.Measure.Prod
public import Mathlib.Topology.Instances.ENNReal.Lemmas
public import Mathlib.Analysis.SpecialFunctions.Exp
import FPPFluctuations.Lattice.Likelihood.Tail
import Mathlib.MeasureTheory.Measure.WithDensity

/-! The likelihood estimate for predictable lowering of a finite array. -/

public section

namespace FPPLattice

open MeasureTheory Set
open scoped NNReal ENNReal

private theorem one_le_two_mul_likelihoodWeight {H ι : Type*} [MeasurableSpace H] [Fintype ι]
    (ν : Measure ℝ≥0) (R : ParamReadRule H ι) (ε : ℝ) (η : H) (z : ι → LikelihoodSample)
    (hz : likelihoodRisk ν R ε η z ≤ Real.log 2) : 1 ≤ 2 * likelihoodWeight ν R ε η z := by
  have hl : -Real.log 2 ≤ -likelihoodRisk ν R ε η z := neg_le_neg hz
  have hl' := (ENNReal.ofReal_le_ofReal (Real.exp_le_exp.mpr hl)).trans
    (exp_neg_likelihoodRisk_le_weight ν R ε η z)
  have hhalf : ENNReal.ofReal (Real.exp (-Real.log 2)) = (2 : ℝ≥0∞)⁻¹ := by
    rw [Real.exp_neg, Real.exp_log (by norm_num), ENNReal.ofReal_inv_of_pos (by norm_num)]
    norm_num
  rw [hhalf] at hl'
  calc
    1 = 2 * (2 : ℝ≥0∞)⁻¹ := (ENNReal.mul_inv_cancel (by norm_num) (by norm_num)).symm
    _ ≤ _ := mul_le_mul_right hl' _

private theorem likelihood_measure_le_twice_setLIntegral {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) (w : Ω → ℝ≥0∞) (hw : Measurable w) {S T : Set Ω}
    (hS : MeasurableSet S) (hST : S ⊆ T) (hb : ∀ z ∈ S, 1 ≤ 2 * w z) :
    μ S ≤ 2 * ∫⁻ z in T, w z ∂μ := by
  calc
    μ S = ∫⁻ z in S, 1 ∂μ := (setLIntegral_one S).symm
    _ ≤ ∫⁻ z in S, 2 * w z ∂μ := setLIntegral_mono' hS hb
    _ ≤ ∫⁻ z in T, 2 * w z ∂μ := lintegral_mono_set hST
    _ = _ := lintegral_const_mul 2 hw

private theorem measure_good_loweredSamples_le {H ι : Type*} [MeasurableSpace H] [Fintype ι]
    [DecidableEq ι] (ν : Measure ℝ≥0) [IsProbabilityMeasure ν] (R : ParamReadRule H ι)
    {ε : ℝ} (hε : 0 ≤ ε) (hh : ε ≤ 1 / 2) (η : H) (s : Set (ι → ℝ≥0))
    (hs : MeasurableSet s) :
    (Measure.pi fun _ : ι => likelihoodSampleLaw ν)
      {z | loweredSamples R ε η z ∈ s ∧ likelihoodRisk ν R ε η z ≤ Real.log 2} ≤
      2 * (Measure.pi fun _ : ι => ν) s := by
  let μ := Measure.pi fun _ : ι => likelihoodSampleLaw ν
  let w := likelihoodWeight ν R ε η
  let g := loweredSamples R ε η
  let S := {z | g z ∈ s ∧ likelihoodRisk ν R ε η z ≤ Real.log 2}
  let T := g ⁻¹' s
  have hg : Measurable g :=
    (measurable_loweredSamples R ε ν).comp (measurable_prodMk_left (x := η))
  have hw : Measurable w := by
    have hm := (measurable_likelihoodWeight ν R ε).comp
      (measurable_prodMk_left (β := ι → LikelihoodSample) (x := η))
    simpa only [Function.comp_def, Prod.fst, Prod.snd, w] using hm
  have hr : Measurable (likelihoodRisk ν R ε η) :=
    (measurable_likelihoodRisk ν R ε).comp (measurable_prodMk_left (x := η))
  have hT : MeasurableSet T := hg hs
  have hS : MeasurableSet S := hT.inter (hr measurableSet_Iic)
  have hmap : (μ.withDensity w).map g = (Measure.pi fun _ : ι => ν) :=
    map_loweredSamples_withDensity ν R hε hh η
  have hmass : (Measure.pi fun _ : ι => ν) s = ∫⁻ z in T, w z ∂μ := by
    calc
      _ = (μ.withDensity w).map g s :=
        congrArg (fun m : Measure (ι → ℝ≥0) => m s) hmap.symm
      _ = (μ.withDensity w) T :=
        Measure.map_apply (μ := μ.withDensity w) hg hs
      _ = _ := withDensity_apply (μ := μ) w hT
  have hbound : μ S ≤ 2 * ∫⁻ z in T, w z ∂μ :=
    likelihood_measure_le_twice_setLIntegral μ w hw hS (fun _ hz => hz.1)
      (fun z hz => one_le_two_mul_likelihoodWeight ν R ε η z hz.2)
  change μ S ≤ 2 * (Measure.pi fun _ : ι => ν) s
  rw [hmass]
  exact hbound

/-- **Lemma `likelihood`** (lattice.tex l.327–345), abstract form: for a predictable eligibility
rule on `N = card ι` coordinates and lowering probability `ε ≤ 1/2`, there is an event `L` of the
joint experiment outside which the lowered field is at most twice as likely as an ordinary field
(`lik`), and whose probability given the parameter is at most `exp(−c₁/(Nε²))` when `Nε²` is
small. -/
theorem exists_likelihood_event :
    ∃ c₀ c₁ : ℝ, 0 < c₀ ∧ 0 < c₁ ∧
      ∀ {H : Type} [MeasurableSpace H] (ρ : Measure H) [IsProbabilityMeasure ρ]
        {ι : Type} [Fintype ι] [DecidableEq ι] (ν : Measure ℝ≥0) [IsProbabilityMeasure ν]
        (R : ParamReadRule H ι) (ε : ℝ), 0 < ε → ε ≤ 1 / 2 →
        ∃ L : Set (H × (ι → ℝ≥0) × (ι → unitInterval) × (ι → ℝ≥0)), MeasurableSet L ∧
          (∀ G : Set (H × (ι → ℝ≥0)), MeasurableSet G →
            (ρ.prod ((Measure.pi fun _ : ι => ν).prod
                ((Measure.pi fun _ : ι => (volume : Measure unitInterval)).prod
                  (Measure.pi fun _ : ι => ν))))
              {q | (q.1, R.lower ε q.1 q.2.1 q.2.2.1 q.2.2.2) ∈ G ∧ q ∉ L} ≤
              2 * (ρ.prod (Measure.pi fun _ : ι => ν)) G) ∧
          (Fintype.card ι * ε ^ 2 ≤ c₀ → ∀ η : H,
            ((Measure.pi fun _ : ι => ν).prod
                ((Measure.pi fun _ : ι => (volume : Measure unitInterval)).prod
                  (Measure.pi fun _ : ι => ν)))
              {q | (η, q) ∈ L} ≤
              ENNReal.ofReal (Real.exp (-(c₁ / (Fintype.card ι * ε ^ 2))))) := by
  have hlog : 0 < Real.log 2 := Real.log_pos (by norm_num)
  refine ⟨Real.log 2 / 4, Real.log 2 ^ 2 / 4, by positivity, by positivity, ?_⟩
  intro H _ ρ _ ι _ _ ν _ R ε hε hh
  let A := (ι → ℝ≥0) × (ι → unitInterval) × (ι → ℝ≥0)
  let μ : Measure A := (Measure.pi fun _ : ι => ν).prod
    ((Measure.pi fun _ : ι => (volume : Measure unitInterval)).prod (Measure.pi fun _ : ι => ν))
  let pack (x : A) (i : ι) : LikelihoodSample := (x.1 i, x.2.1 i, x.2.2 i)
  have hp : Measurable pack := measurable_pi_iff.mpr fun i =>
    ((measurable_pi_apply i).comp measurable_fst).prodMk
      (((measurable_pi_apply i).comp measurable_snd.fst).prodMk
        ((measurable_pi_apply i).comp measurable_snd.snd))
  let risk (q : H × A) := likelihoodRisk ν R ε q.1 (pack q.2)
  have hrisk : Measurable risk :=
    (measurable_likelihoodRisk ν R ε).comp (measurable_fst.prodMk (hp.comp measurable_snd))
  let L : Set (H × A) := {q | Real.log 2 < risk q}
  have hL : MeasurableSet L := hrisk measurableSet_Ioi
  have hsplit := measurePreserving_splitLikelihoodSamples (ι := ι) ν
  have hpull (s : Set A) (hs : MeasurableSet s) :
      μ s = (Measure.pi fun _ : ι => likelihoodSampleLaw ν) (splitLikelihoodSamples ⁻¹' s) := by
    rw [← Measure.map_apply hsplit.measurable hs, hsplit.map_eq]
  refine ⟨L, hL, ?_, ?_⟩
  · intro G hG
    let B : Set (H × A) :=
      {q | (q.1, R.lower ε q.1 q.2.1 q.2.2.1 q.2.2.2) ∈ G ∧ q ∉ L}
    have hB : MeasurableSet B :=
      ((measurable_fst.prodMk (R.measurable_lower ε)) hG).inter hL.compl
    change (ρ.prod μ) B ≤ _
    rw [Measure.prod_apply hB, Measure.prod_apply hG]
    calc
      _ ≤ ∫⁻ η, 2 * (Measure.pi fun _ : ι => ν) (Prod.mk η ⁻¹' G) ∂ρ := by
        apply lintegral_mono
        intro η
        change μ (Prod.mk η ⁻¹' B) ≤ 2 * (Measure.pi fun _ : ι => ν) (Prod.mk η ⁻¹' G)
        rw [hpull _ (measurable_prodMk_left hB)]
        convert measure_good_loweredSamples_le ν R hε.le hh η
          (Prod.mk η ⁻¹' G) (measurable_prodMk_left hG) using 1
        congr 1
        ext z
        change ((η, loweredSamples R ε η z) ∈ G ∧ ¬ Real.log 2 < likelihoodRisk ν R ε η z) ↔ _
        rw [not_lt]
        rfl
      _ = _ := lintegral_const_mul _ (measurable_measure_prodMk_left hG)
  · intro hc η
    change μ (Prod.mk η ⁻¹' L) ≤ _
    rw [hpull _ (measurable_prodMk_left hL)]
    exact measure_likelihoodRisk_gt ν R hε hh η hc

end FPPLattice
