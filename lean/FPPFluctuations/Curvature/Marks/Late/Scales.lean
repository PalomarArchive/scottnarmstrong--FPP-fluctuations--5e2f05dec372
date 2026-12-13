module

public import FPPFluctuations.Curvature.Brownian.Defs.Response
import FPPFluctuations.Curvature.Marks.Repair.Asymptotic
import Mathlib.Tactic.Ring

/-! Scale comparisons for the late-layer argument (pl:4343–4357). -/

public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

namespace FPPCurvature

open CurvatureVariance FPPLattice

theorem late_respLayers_lower {k : ℕ} (hk : 1 ≤ k) (ζ : ℝ) :
    ((k : ℝ) ^ 20) ^ (1 + ζ) ≤ (respLayers ζ k : ℝ) * (k : ℝ) ^ 19 := by
  have hk' : (0 : ℝ) < k := by exact_mod_cast (show 0 < k by omega)
  apply (div_le_iff₀ (pow_pos hk' _)).mp
  unfold respLayers
  exact Nat.le_ceil _

theorem late_respLayers_large {k : ℕ} (hk : 1 ≤ k) {ζ : ℝ} (hζ : 0 ≤ ζ) :
    k ≤ respLayers ζ k := by
  have hkR : 1 ≤ (k : ℝ) := by exact_mod_cast hk
  have hL : 0 < (k : ℝ) ^ 19 := pow_pos (zero_lt_one.trans_le hkR) _
  have hn : 1 ≤ (k : ℝ) ^ 20 := one_le_pow₀ hkR
  have h : (k : ℝ) ≤ (((k : ℝ) ^ 20) ^ (1 + ζ)) / (k : ℝ) ^ 19 := by
    rw [le_div_iff₀ hL, ← pow_succ' (k : ℝ) 19]
    exact (Real.rpow_one ((k : ℝ) ^ 20)).symm.le.trans
      (Real.rpow_le_rpow_of_exponent_le hn (by linarith))
  have hr : (k : ℝ) ≤ (respLayers ζ k : ℝ) := h.trans (Nat.le_ceil _)
  exact_mod_cast hr

theorem late_respLayers_upper {ζ : ℝ} (hζ : 0 < ζ) :
    ∃ k₀ : ℕ, ∀ k ≥ k₀, 2 * (respLayers ζ k : ℝ) * (k : ℝ) ^ 19 ≤
      3 * ((k : ℝ) ^ 20) ^ (1 + ζ) := by
  obtain ⟨k₁, hk₁⟩ := repair_eventually_pow_nat (p := 20) (by decide)
    ((tendsto_rpow_atTop hζ).eventually_ge_atTop (2 : ℝ))
  refine ⟨max 1 k₁, fun k hk => ?_⟩
  have hkR : 1 ≤ (k : ℝ) := by exact_mod_cast (le_max_left 1 k₁ |>.trans hk)
  have hL : 0 < (k : ℝ) ^ 19 := pow_pos (zero_lt_one.trans_le hkR) _
  have hLn : (k : ℝ) ^ 19 ≤ (k : ℝ) ^ 20 := pow_le_pow_right₀ hkR (by decide)
  have hceil : (respLayers ζ k : ℝ) < ((k : ℝ) ^ 20) ^ (1 + ζ) / (k : ℝ) ^ 19 + 1 := by
    unfold respLayers
    exact Nat.ceil_lt_add_one (by positivity)
  have h := mul_lt_mul_of_pos_right hceil hL
  rw [add_mul, div_mul_cancel₀ _ hL.ne', one_mul] at h
  have hscale := mul_le_mul_of_nonneg_left (hk₁ k ((le_max_right 1 k₁).trans hk))
    (by positivity : 0 ≤ (k : ℝ) ^ 20)
  have hpow : (k : ℝ) ^ 20 * ((k : ℝ) ^ 20) ^ ζ = ((k : ℝ) ^ 20) ^ (1 + ζ) := by
    rw [Real.rpow_add (by positivity), Real.rpow_one]
  rw [hpow] at hscale
  linarith only [h, hscale, hLn]

/-- Fixed polylogarithms fit inside the slack of the long-strip estimate. -/
theorem late_tolerance {h₀ c C : ℝ} (hh₀ : 0 < h₀) 
    (hc : 0 < c) (hC : 0 < C) (A B : ℝ) :
    ∀ᶠ n : ℝ in atTop,
      Real.log n ^ A * n ^ (h₀ / 40000) + Real.log n ^ B * (C * n ^ (-(1 / 200 : ℝ))) ≤
        n ^ (-(h₀ / 100 / 40)) * (c * n ^ (h₀ / 100 / 10)) := by
  let e := h₀ / 100 / 40
  let g := h₀ / 100 / 10 - e
  have hA : 0 < g - h₀ / 40000 := by dsimp [g, e]; linarith
  have hB : 0 < g + 1 / 200 := by dsimp [g, e]; linarith
  filter_upwards [repair_eventually_log_rpow_le A hA (show 0 < c / 2 by positivity),
    repair_eventually_log_rpow_le B hB (show 0 < c / (2 * C) by positivity),
    eventually_ge_atTop (1 : ℝ)] with n ha hb hn
  have hn' := zero_lt_one.trans_le hn
  have ha' := mul_le_mul_of_nonneg_right ha (Real.rpow_nonneg hn'.le (h₀ / 40000))
  have hb' := mul_le_mul_of_nonneg_right hb (mul_nonneg hC.le (Real.rpow_nonneg hn'.le (-(1 / 200 : ℝ))))
  rw [mul_assoc, ← Real.rpow_add hn', sub_add_cancel] at ha'
  have hb'' : c / (2 * C) * n ^ (g + 1 / 200) * (C * n ^ (-(1 / 200 : ℝ))) = c / 2 * n ^ g := by
    rw [mul_mul_mul_comm, ← Real.rpow_add hn', add_neg_cancel_right]
    congr 1
    field_simp
  rw [hb''] at hb'
  have he : n ^ (-(h₀ / 100 / 40)) * (c * n ^ (h₀ / 100 / 10)) = c * n ^ g := by
    rw [mul_left_comm, ← Real.rpow_add hn']
    congr 2
    dsimp [g, e]
    ring
  rw [he]
  linarith only [ha', hb']

end FPPCurvature
