module

public import FPPFluctuations.Curvature.Found.Useful.Defs
public import FPPFluctuations.Lattice.CorRate.Defs
public import FPPFluctuations.Lattice.CorSavings.Cover
public import FPPFluctuations.Frozen.Lattice.Defs.MinWeight
import FPPFluctuations.Curvature.Contact.Tilt.Close
import FPPFluctuations.Lattice.CorChart.Coordinates
import FPPFluctuations.Lattice.CorSavings.Repeat
import FPPFluctuations.Lattice.CorSavings.Thinning
import FPPFluctuations.Lattice.RegPredictable.Heavy

/-! Thinning within a deterministic edge set and repeating the resulting cheap block. -/

public section

open MeasureTheory ProbabilityTheory Filter Set CurvatureVariance CurvatureVariance.Infra.FPP FPPLattice
open scoped NNReal ENNReal Topology

namespace FPPCurvature

private theorem tilt_trial_and_saving {c p κ M C x α : ℝ}
    (hc : 0 < c) (hp : 0 < p) (hκ : 0 < κ) (hM : 0 ≤ M)
    (hC : 1 ≤ C) (hCt : 8 / (c * p ^ 2) ≤ C) (hCs : (2 + 4 * M) / κ ≤ C)
    (hx : 1 ≤ x) (hα : C * x ^ (-(2 / 5 : ℝ)) ≤ α) :
    0 < α ∧ 8 ≤ (c * x) * (α * p) ^ 2 ∧
      x ^ (3 / 5 : ℝ) ≤ κ * α * x / 2 ∧ M ≤ κ * α * x / 4 := by
  have hx₀ : 0 < x := zero_lt_one.trans_le hx
  have hC₀ : 0 < C := zero_lt_one.trans_le hC
  have hα₀ : 0 < α := (mul_pos hC₀ (Real.rpow_pos_of_pos hx₀ _)).trans_le hα
  have hscale : C ≤ α * x ^ (2 / 5 : ℝ) := by
    rwa [Real.rpow_neg hx₀.le, ← div_eq_mul_inv, div_le_iff₀ (Real.rpow_pos_of_pos hx₀ _)] at hα
  have hroot : C ≤ α * Real.sqrt x := by
    rw [Real.sqrt_eq_rpow]
    exact hscale.trans (mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hx (by norm_num)) hα₀.le)
  have hsq : C ≤ (α * Real.sqrt x) ^ 2 :=
    (by nlinarith only [mul_nonneg hC₀.le (sub_nonneg.mpr hC)] : C ≤ C ^ 2).trans
      (pow_le_pow_left₀ hC₀.le hroot _)
  have htrials : 8 ≤ (c * x) * (α * p) ^ 2 := by
    have hh := (div_le_iff₀ (mul_pos hc (sq_pos_of_pos hp))).mp hCt
    calc
      8 ≤ C * (c * p ^ 2) := hh
      _ ≤ (α * Real.sqrt x) ^ 2 * (c * p ^ 2) :=
        mul_le_mul_of_nonneg_right hsq (by positivity)
      _ = (c * x) * (α * p) ^ 2 := by
        rw [mul_pow, Real.sq_sqrt hx₀.le]
        ring
  have hs : (2 + 4 * M) * x ^ (3 / 5 : ℝ) ≤ κ * α * x := by
    calc
      _ ≤ (C * κ) * x ^ (3 / 5 : ℝ) :=
        mul_le_mul_of_nonneg_right ((div_le_iff₀ hκ).mp hCs) (Real.rpow_nonneg hx₀.le _)
      _ ≤ (α * x ^ (2 / 5 : ℝ) * κ) * x ^ (3 / 5 : ℝ) :=
        mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hscale hκ.le) (Real.rpow_nonneg hx₀.le _)
      _ = κ * α * x := by
        rw [show (α * x ^ (2 / 5 : ℝ) * κ) * x ^ (3 / 5 : ℝ) =
            κ * α * (x ^ (2 / 5 : ℝ) * x ^ (3 / 5 : ℝ)) by ring,
          ← Real.rpow_add hx₀, show (2 / 5 + 3 / 5 : ℝ) = 1 by norm_num, Real.rpow_one]
  have hxpow : 1 ≤ x ^ (3 / 5 : ℝ) := Real.one_le_rpow hx (by norm_num)
  refine ⟨hα₀, htrials, ?_, ?_⟩
  · linarith only [hs, mul_nonneg hM (Real.rpow_nonneg hx₀.le (3 / 5 : ℝ))]
  · linarith only [hs, mul_le_mul_of_nonneg_left hxpow (show 0 ≤ 2 + 4 * M by linarith only [hM])]

/-- The tilt estimate (pl:542–545). -/
theorem corRate_tilt_le_of_useful (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hU : UsefulLaw F) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ)
    (v : ℝ≥0) (hv : minWeight F < v) (C₀ c₂ : ℝ) (_hC₀ : 0 < C₀) (hc₂ : 0 < c₂) :
    ∃ c₃ C : ℝ, 0 < c₃ ∧ 0 < C ∧
      ∀ (k : ℤ), |k| ≤ 1 → ∀ (d : {z : Vertex 1 // z ≠ 0}) (n : ℕ), 1 ≤ n → ∀ w : Vertex 1,
        ‖point w - ((n : ℝ) / corRadius k d.1) • point d.1‖ ≤ 1 →
        ∀ (E : Finset (Edge 1)) (H : ℝ), 0 ≤ H →
          ENNReal.ofReal (Real.exp (-H)) ≤
            P (corSavingsPaths w v (C₀ * n) (c₂ * n)
              (μ.1 (point w) + (n : ℝ) ^ (3 / 5 : ℝ)) ↑E) →
          ∀ α : ℝ, C * (n : ℝ) ^ (-(2 / 5 : ℝ)) ≤ α → α ≤ 1 →
            corRate P μ k d (c₃ * α) ≤
              ((C * (1 + H + (E.card : ℝ) * α ^ 2) / n : ℝ) : EReal) := by
  let u := (minWeight F + v) / 2
  have hv' := NNReal.coe_lt_coe.mpr hv
  have hu₁ : minWeight F < u := by
    apply NNReal.coe_lt_coe.mp
    change (minWeight F : ℝ) < ((minWeight F : ℝ) + v) / 2
    linarith only [hv']
  have hu₂ : u < v := by
    apply NNReal.coe_lt_coe.mp
    change ((minWeight F : ℝ) + v) / 2 < (v : ℝ)
    linarith only [hv']
  let p := F.real (Iic u)
  have hp : 0 < p := reg_measure_Iic_pos_of_minWeight_lt F hu₁
  let κ := ((v : ℝ) - u) * c₂ * p / 2
  have hκ : 0 < κ := by
    have hgap := sub_pos.mpr (NNReal.coe_lt_coe.mpr hu₂)
    dsimp only [κ]
    positivity
  let L : ℝ := 4 * weightMean F + 1
  let M : ℝ := L + 2 * weightMean F
  have hM : 0 ≤ M := by
    dsimp only [M, L]
    linarith only [weightMean_nonneg F]
  let C := 3 + 8 / (c₂ * p ^ 2) + (2 + 4 * M) / κ
  have hCt₀ : 0 ≤ 8 / (c₂ * p ^ 2) := by positivity
  have hCs₀ : 0 ≤ (2 + 4 * M) / κ := by positivity
  have hC₃ : 3 ≤ C := by dsimp only [C]; linarith only [hCt₀, hCs₀]
  refine ⟨κ / 4, C, by positivity, by linarith only [hC₃], ?_⟩
  intro k _hk d n hn w hnear E H hH hmass α hα hα₁
  have hn₁ : 1 ≤ (n : ℝ) := by exact_mod_cast hn
  obtain ⟨hα₀, htrial, herr, hbudget⟩ :=
    tilt_trial_and_saving hc₂ hp hκ hM (by linarith only [hC₃])
      (by dsimp only [C]; linarith only [hCs₀])
      (by dsimp only [C]; linarith only [hCt₀]) hn₁ hα
  let s : Icc (0 : ℝ≥0) 1 := ⟨⟨α, hα₀.le⟩, ⟨bot_le, by exact_mod_cast hα₁⟩⟩
  let τ := μ.1 (point w) + (n : ℝ) ^ (3 / 5 : ℝ)
  let S := κ * α * n
  have hsave : S ≤ ((v : ℝ) - u) * ((c₂ * n) * ((s.1 : ℝ) * p) / 2) := by
    change κ * α * n ≤ ((v : ℝ) - u) * (c₂ * n * (α * p) / 2)
    apply le_of_eq
    dsimp only [κ]
    ring
  have hthin := corSavings_thin_given_cover F P hP E s w v u hu₂.le
    (length := C₀ * n) (cost := τ) (H := S) (mul_pos hα₀ hp) htrial hsave
  have hhalf : ENNReal.ofReal (Real.exp (-Real.log 2)) = (2 : ℝ≥0∞)⁻¹ := by
    rw [Real.exp_neg, Real.exp_log (by norm_num : (0 : ℝ) < 2), ENNReal.ofReal_inv_of_pos]
    · norm_num
    · norm_num
  have hprob : ENNReal.ofReal (Real.exp (-(H + Real.log 2))) ≤
      corThinLaw F E s (corFreeEvent 0 w (τ - S)) := by
    rw [neg_add, Real.exp_add, ENNReal.ofReal_mul (Real.exp_nonneg _), hhalf]
    exact (mul_le_mul' hmass le_rfl).trans hthin
  let B := 2 * (H + Real.log 2) + (E.card : ℝ) * α ^ 2
  have hbase := corSavings_undo_thinning F P hP E s _ (corFreeEvent_measurable 0 w _) hprob
  have hblock : ENNReal.ofReal (Real.exp (-B)) ≤ P (corFreeEvent 0 w (μ.1 (point w) - S / 2)) :=
    hbase.trans (measure_mono (corFreeEvent_mono _ _ (by dsimp only [τ, S]; linarith only [herr])))
  obtain ⟨hwcost, hwclose⟩ := tilt_cost_and_close F hU.exp_moment P hP μ hμ d.1 w n
    (corRadius k d.1) (corRadius_pos k d.2) hnear
  have hcost : μ.1 (point w) + L + (S / 2) / 2 ≤
      (n : ℝ) / corRadius k d.1 * μ.1 (point d.1) + S / 2 := by
    dsimp only [M] at hbudget
    dsimp only [S]
    linarith only [hwcost, hbudget]
  have hrate := corSavings_rate_of_block hP μ k d (⟨n, hn⟩ : ℕ+) w hcost hblock hwclose
  have hn₀ : 0 < (n : ℝ) := zero_lt_one.trans_le hn₁
  change corRate P μ k d ((S / 2) / (2 * n)) ≤ ((B + Real.log 2) / n : ℝ) at hrate
  have hlag : (S / 2) / (2 * n) = κ / 4 * α := by
    dsimp only [S]
    field_simp
    ring
  rw [hlag] at hrate
  refine hrate.trans (EReal.coe_le_coe_iff.mpr (div_le_div_of_nonneg_right ?_ hn₀.le))
  have hV : 0 ≤ (E.card : ℝ) * α ^ 2 := by positivity
  have hlog : Real.log 2 ≤ 1 := by
    have h := Real.log_le_sub_one_of_pos (by norm_num : (0 : ℝ) < 2)
    norm_num at h
    exact h
  calc
    B + Real.log 2 ≤ 3 * (1 + H + (E.card : ℝ) * α ^ 2) := by
      dsimp only [B]
      linarith only [hlog, hH, hV]
    _ ≤ _ := mul_le_mul_of_nonneg_right hC₃ (by positivity)

end FPPCurvature
