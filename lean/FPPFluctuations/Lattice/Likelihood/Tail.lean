module

public import FPPFluctuations.Lattice.Likelihood.Experiment
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Probability.Moments.SubGaussian
import Mathlib.MeasureTheory.Integral.Lebesgue.Markov

/-! A Chernoff bound for the sum of the one-edge density scores. -/

@[expose] public section

namespace FPPLattice

open MeasureTheory Set ProbabilityTheory Filter
open scoped NNReal ENNReal BigOperators

variable {H ι : Type*} [MeasurableSpace H] [Fintype ι] [DecidableEq ι]

/-- The sum bounding the logarithm of the likelihood ratio. -/
noncomputable def likelihoodRisk (ν : Measure ℝ≥0) (R : ParamReadRule H ι) (ε : ℝ)
    (η : H) (z : ι → LikelihoodSample) : ℝ :=
  ∑ i : ι, ε * likelihoodScore ν (sampleLabel R η z i) (loweredSamples R ε η z i)

omit [DecidableEq ι] in
theorem measurable_likelihoodRisk (ν : Measure ℝ≥0) [IsProbabilityMeasure ν]
    (R : ParamReadRule H ι) (ε : ℝ) :
    Measurable (fun q : H × (ι → LikelihoodSample) => likelihoodRisk ν R ε q.1 q.2) := by
  refine Finset.measurable_sum _ fun i _ => ?_
  refine measurable_sampleLabel_eval R i (fun b q =>
    ε * likelihoodScore ν b (loweredSamples R ε q.1 q.2 i)) fun b => ?_
  exact ((measurable_likelihoodScore ν b).comp
    ((measurable_pi_apply i).comp (measurable_loweredSamples R ε ν))).const_mul ε

omit [DecidableEq ι] in
theorem exp_neg_likelihoodRisk_le_weight (ν : Measure ℝ≥0)
    (R : ParamReadRule H ι) (ε : ℝ)
    (η : H) (z : ι → LikelihoodSample) :
    ENNReal.ofReal (Real.exp (-likelihoodRisk ν R ε η z)) ≤ likelihoodWeight ν R ε η z := by
  rw [likelihoodRisk, ← Finset.sum_neg_distrib, Real.exp_sum,
    ENNReal.ofReal_prod_of_nonneg (fun _ _ => Real.exp_nonneg _), likelihoodWeight]
  apply Finset.prod_le_prod
  intro i _
  rw [Real.exp_neg, ENNReal.ofReal_inv_of_pos (Real.exp_pos _)]
  exact ENNReal.inv_le_inv.mpr (ENNReal.ofReal_le_ofReal (by
    simpa only [likelihoodDensity, add_comm] using Real.add_one_le_exp _))

private theorem lintegral_exp_likelihoodScore (ν : Measure ℝ≥0) [IsProbabilityMeasure ν]
    {ε : ℝ} (hε : 0 ≤ ε) (hh : ε ≤ 1 / 2) (t : ℝ) (b : Bool) :
    (∫⁻ z, ENNReal.ofReal (Real.exp (t * (ε * likelihoodScore ν b (likelihoodLower ε b z))))
        ∂likelihoodSampleLaw ν) ≤ ENNReal.ofReal (Real.exp (((t + 1) * ε) ^ 2 / 2)) := by
  let f (y : ℝ≥0) := likelihoodScore ν b y
  let g (y : ℝ≥0) := ENNReal.ofReal (Real.exp (t * (ε * f y)))
  have hf : Measurable f := measurable_likelihoodScore ν b
  have hg : Measurable g := (((hf.const_mul ε).const_mul t).exp).ennreal_ofReal
  change (∫⁻ z, g (likelihoodLower ε b z) ∂likelihoodSampleLaw ν) ≤ _
  rw [← lintegral_map hg (measurable_likelihoodLower ε b), map_likelihoodLower ν hε hh,
    lintegral_withDensity_eq_lintegral_mul _
      (measurable_likelihoodDensity ν ε b).ennreal_ofReal hg]
  have hsub := hasSubgaussianMGF_of_mem_Icc_of_integral_eq_zero hf.aemeasurable
    (Eventually.of_forall (likelihoodScore_mem_Icc ν b)) (integral_likelihoodScore ν b)
  calc
    _ ≤ ∫⁻ y, ENNReal.ofReal (Real.exp (((t + 1) * ε) * f y)) ∂ν := by
      apply lintegral_mono
      intro y
      change ENNReal.ofReal (1 + ε * f y) * ENNReal.ofReal (Real.exp (t * (ε * f y))) ≤
        ENNReal.ofReal (Real.exp ((t + 1) * ε * f y))
      rw [show (t + 1) * ε * f y = ε * f y + t * (ε * f y) by ring, Real.exp_add,
        ENNReal.ofReal_mul (Real.exp_nonneg _)]
      exact mul_le_mul_left (ENNReal.ofReal_le_ofReal (by simpa only [add_comm] using Real.add_one_le_exp _)) _
    _ = ENNReal.ofReal (mgf f ν ((t + 1) * ε)) := by
      rw [mgf, ofReal_integral_eq_lintegral_ofReal (hsub.integrable_exp_mul _) 
        (Eventually.of_forall fun _ => Real.exp_nonneg _)]
    _ ≤ _ := by
      apply ENNReal.ofReal_le_ofReal
      have hc : ((‖(1 : ℝ) - -1‖₊ / 2) ^ 2 : ℝ≥0) = 1 := by
        norm_num [show (1 : ℝ) - -1 = 2 by norm_num]
      simpa only [hc, NNReal.coe_one, one_mul] using hsub.mgf_le ((t + 1) * ε)

private theorem lintegral_exp_likelihoodRisk (ν : Measure ℝ≥0) [IsProbabilityMeasure ν]
    (R : ParamReadRule H ι) {ε : ℝ} (hε : 0 ≤ ε) (hh : ε ≤ 1 / 2) (η : H) (t : ℝ) :
    (∫⁻ z, ENNReal.ofReal (Real.exp (t * likelihoodRisk ν R ε η z))
        ∂(Measure.pi fun _ : ι => likelihoodSampleLaw ν)) ≤
      ENNReal.ofReal (Real.exp ((Fintype.card ι : ℝ) * (((t + 1) * ε) ^ 2 / 2))) := by
  let f (p : ι × Bool) (z : LikelihoodSample) :=
    ENNReal.ofReal (Real.exp (t * (ε * likelihoodScore ν p.2 (likelihoodLower ε p.2 z))))
  have hf (p : ι × Bool) : Measurable (f p) := by
    have hm := (measurable_likelihoodScore ν p.2).comp (measurable_likelihoodLower ε p.2)
    exact (((hm.const_mul ε).const_mul t).exp).ennreal_ofReal
  have h := R.lintegral_sampleProduct_le η Prod.fst measurable_fst (likelihoodSampleLaw ν)
    (0, ⟨0, by norm_num, by norm_num⟩, 0) f hf
    (ENNReal.ofReal (Real.exp (((t + 1) * ε) ^ 2 / 2)))
    (fun p => lintegral_exp_likelihoodScore ν hε hh t p.2) (n := Fintype.card ι) le_rfl
  rw [Real.exp_nat_mul, ENNReal.ofReal_pow (Real.exp_nonneg _)]
  refine le_trans (le_of_eq ?_) h
  apply lintegral_congr
  intro z
  let e : Fin (Fintype.card ι) ≃ ι :=
    Equiv.ofBijective (fun k => R.index η (Prod.fst ∘ z) k)
      ⟨R.index_injective_fin η _, R.index_surjective_fin η _⟩
  let g (i : ι) := ENNReal.ofReal (Real.exp
    (t * (ε * likelihoodScore ν (sampleLabel R η z i) (loweredSamples R ε η z i))))
  rw [likelihoodRisk, Finset.mul_sum, Real.exp_sum,
    ENNReal.ofReal_prod_of_nonneg (fun _ _ => Real.exp_nonneg _)]
  change (∏ i, g i) = _
  rw [← e.prod_comp g, Finset.prod_range]
  apply Finset.prod_congr rfl
  intro k _
  have he : e k = (R.sampleChoice η Prod.fst z k).1 := rfl
  change g (e k) = _
  rw [he]
  simp only [g, f, loweredSamples_apply, sampleLabel_at_choice R η z k.isLt]

theorem measure_likelihoodRisk_gt (ν : Measure ℝ≥0) [IsProbabilityMeasure ν]
    (R : ParamReadRule H ι) {ε : ℝ} (hε : 0 < ε) (hh : ε ≤ 1 / 2) (η : H)
    (hc : Fintype.card ι * ε ^ 2 ≤ Real.log 2 / 4) :
    (Measure.pi fun _ : ι => likelihoodSampleLaw ν) {z | Real.log 2 < likelihoodRisk ν R ε η z} ≤
      ENNReal.ofReal (Real.exp (-(Real.log 2 ^ 2 / 4 / (Fintype.card ι * ε ^ 2)))) := by
  have hlog : 0 < Real.log 2 := Real.log_pos (by norm_num)
  by_cases hn : Fintype.card ι = 0
  · have : IsEmpty ι := Fintype.card_eq_zero_iff.mp hn
    simp [likelihoodRisk, hlog.not_gt]
  let s : ℝ := Fintype.card ι * ε ^ 2
  have hs : 0 < s := mul_pos (Nat.cast_pos.mpr (Nat.pos_of_ne_zero hn)) (sq_pos_of_pos hε)
  let t : ℝ := Real.log 2 / s - 1
  have ht : 0 ≤ t := sub_nonneg.mpr ((le_div_iff₀ hs).mpr (by change s ≤ _ at hc; linarith))
  let μ := Measure.pi fun _ : ι => likelihoodSampleLaw ν
  let g (z : ι → LikelihoodSample) :=
    ENNReal.ofReal (Real.exp (t * (likelihoodRisk ν R ε η z - Real.log 2)))
  have hm : Measurable (likelihoodRisk ν R ε η) :=
    (measurable_likelihoodRisk ν R ε).comp (measurable_const.prodMk measurable_id)
  have hg : Measurable g := ((hm.sub_const _).const_mul t).exp.ennreal_ofReal
  calc
    μ _ ≤ ∫⁻ z, g z ∂μ := meas_le_lintegral₀ hg.aemeasurable fun z hz => by
      change 1 ≤ ENNReal.ofReal (Real.exp (t * (likelihoodRisk ν R ε η z - Real.log 2)))
      rw [← ENNReal.ofReal_one]
      exact ENNReal.ofReal_le_ofReal (Real.one_le_exp (mul_nonneg ht (sub_nonneg.mpr hz.le)))
    _ ≤ ENNReal.ofReal (Real.exp (-t * Real.log 2 + (Fintype.card ι : ℝ) * (((t + 1) * ε) ^ 2 / 2))) := by
      have hg' (z : ι → LikelihoodSample) : g z =
          ENNReal.ofReal (Real.exp (-t * Real.log 2)) *
            ENNReal.ofReal (Real.exp (t * likelihoodRisk ν R ε η z)) := by
        rw [← ENNReal.ofReal_mul (Real.exp_nonneg _), ← Real.exp_add]
        dsimp only [g]
        congr 2
        ring
      simp_rw [hg']
      rw [lintegral_const_mul _ (hm.const_mul t).exp.ennreal_ofReal, Real.exp_add,
        ENNReal.ofReal_mul (Real.exp_nonneg _)]
      exact mul_le_mul_right (lintegral_exp_likelihoodRisk ν R hε.le hh η t) _
    _ ≤ _ := by
      apply ENNReal.ofReal_le_ofReal (Real.exp_le_exp.mpr ?_)
      have ht' : t + 1 = Real.log 2 / s := by dsimp [t]; ring
      rw [ht', mul_pow]
      change -t * Real.log 2 + (Fintype.card ι : ℝ) * ((Real.log 2 / s) ^ 2 * ε ^ 2 / 2)
        ≤ -(Real.log 2 ^ 2 / 4 / s)
      rw [show (Fintype.card ι : ℝ) * ((Real.log 2 / s) ^ 2 * ε ^ 2 / 2) =
        s * (Real.log 2 / s) ^ 2 / 2 by dsimp only [s]; ring]
      rw [show -t * Real.log 2 + s * (Real.log 2 / s) ^ 2 / 2 =
        (Real.log 2 * s - Real.log 2 ^ 2 / 2) / s by dsimp only [t]; field_simp; ring,
        ← neg_div]
      apply div_le_div_of_nonneg_right _ hs.le
      nlinarith only [mul_le_mul_of_nonneg_left hc hlog.le]

end FPPLattice
