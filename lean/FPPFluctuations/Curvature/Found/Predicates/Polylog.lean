module

public import FPPFluctuations.Curvature.Found.Defs.Predicates

/-! Closure and polynomial bounds for polylogarithmic families. -/

public section

namespace FPPCurvature

private theorem found_log_two_le {n : ℕ} (hn : 2 ≤ n) :
    Real.log 2 ≤ Real.log (n : ℝ) :=
  Real.log_le_log (by norm_num) (by exact_mod_cast hn)

private theorem found_log_pos {n : ℕ} (hn : 2 ≤ n) : 0 < Real.log (n : ℝ) :=
  (Real.log_pos (by norm_num : (1 : ℝ) < 2)).trans_le (found_log_two_le hn)

private theorem found_log_rpow_le {n : ℕ} (hn : 2 ≤ n) {a b : ℝ} (hab : a ≤ b) :
    Real.log (n : ℝ) ^ a ≤ Real.log 2 ^ (a - b) * Real.log (n : ℝ) ^ b := by
  calc
    Real.log (n : ℝ) ^ a = Real.log (n : ℝ) ^ (a - b) * Real.log (n : ℝ) ^ b := by
      rw [← Real.rpow_add (found_log_pos hn), sub_add_cancel]
    _ ≤ _ := mul_le_mul_of_nonneg_right
      (Real.rpow_le_rpow_of_nonpos (Real.log_pos (by norm_num)) (found_log_two_le hn)
        (sub_nonpos.mpr hab)) (by positivity)

theorem IsPolylogFamily.of_isPolylog {ι : Type*} {f : ℕ → ℝ} (hf : IsPolylog f) :
    IsPolylogFamily (fun _ : ι => f) := by
  obtain ⟨C, B, hC, hB, h⟩ := hf
  exact ⟨C, B, hC, hB, fun _ => h⟩

theorem IsPolylogFamily.add {ι : Type*} {f g : ι → ℕ → ℝ} (hf : IsPolylogFamily f)
    (hg : IsPolylogFamily g) : IsPolylogFamily (fun i => f i + g i) := by
  obtain ⟨C₁, B₁, hC₁, hB₁, hf⟩ := hf
  obtain ⟨C₂, B₂, hC₂, _hB₂, hg⟩ := hg
  let B := max B₁ B₂
  let K₁ := Real.log 2 ^ (B₁ - B)
  let K₂ := Real.log 2 ^ (B₂ - B)
  have hK₁ : 0 < K₁ := Real.rpow_pos_of_pos (Real.log_pos (by norm_num)) _
  have hK₂ : 0 < K₂ := Real.rpow_pos_of_pos (Real.log_pos (by norm_num)) _
  refine ⟨C₁ * K₁ + C₂ * K₂, B, by positivity, hB₁.trans_le (le_max_left _ _), ?_⟩
  intro i n hn
  change |f i n + g i n| ≤ (C₁ * K₁ + C₂ * K₂) * Real.log (n : ℝ) ^ B
  calc
    |f i n + g i n| ≤ |f i n| + |g i n| := abs_add_le _ _
    _ ≤ C₁ * Real.log (n : ℝ) ^ B₁ + C₂ * Real.log (n : ℝ) ^ B₂ :=
      add_le_add (hf i n hn) (hg i n hn)
    _ ≤ C₁ * (K₁ * Real.log (n : ℝ) ^ B) + C₂ * (K₂ * Real.log (n : ℝ) ^ B) :=
      add_le_add
        (mul_le_mul_of_nonneg_left (found_log_rpow_le hn (le_max_left B₁ B₂)) hC₁.le)
        (mul_le_mul_of_nonneg_left (found_log_rpow_le hn (le_max_right B₁ B₂)) hC₂.le)
    _ = _ := by rw [add_mul, mul_assoc, mul_assoc]

theorem IsPolylogFamily.mul {ι : Type*} {f g : ι → ℕ → ℝ} (hf : IsPolylogFamily f)
    (hg : IsPolylogFamily g) : IsPolylogFamily (fun i => f i * g i) := by
  obtain ⟨C₁, B₁, hC₁, hB₁, hf⟩ := hf
  obtain ⟨C₂, B₂, hC₂, hB₂, hg⟩ := hg
  refine ⟨C₁ * C₂, B₁ + B₂, mul_pos hC₁ hC₂, add_pos hB₁ hB₂, ?_⟩
  intro i n hn
  change |f i n * g i n| ≤ C₁ * C₂ * Real.log (n : ℝ) ^ (B₁ + B₂)
  rw [abs_mul, Real.rpow_add (found_log_pos hn), mul_mul_mul_comm C₁ C₂]
  exact mul_le_mul (hf i n hn) (hg i n hn) (abs_nonneg _)
    (mul_nonneg hC₁.le (Real.rpow_nonneg (found_log_pos hn).le _))

theorem IsPolylogFamily.of_abs_le {ι : Type*} {f g : ι → ℕ → ℝ} (hg : IsPolylogFamily g)
    (h : ∀ i n, 2 ≤ n → |f i n| ≤ |g i n|) : IsPolylogFamily f := by
  obtain ⟨C, B, hC, hB, hg⟩ := hg
  exact ⟨C, B, hC, hB, fun i n hn => (h i n hn).trans (hg i n hn)⟩

theorem IsPolylogFamily.isLittleO_rpow {ι : Type*} {f : ι → ℕ → ℝ} (hf : IsPolylogFamily f)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧ ∀ i : ι, ∀ n : ℕ, 2 ≤ n → |f i n| ≤ C * (n : ℝ) ^ ε := by
  obtain ⟨C, B, hC, hB, hf⟩ := hf
  let δ := ε / B
  have hδ : 0 < δ := div_pos hε hB
  refine ⟨C * δ⁻¹ ^ B, mul_pos hC (Real.rpow_pos_of_pos (inv_pos.mpr hδ) _), ?_⟩
  intro i n hn
  rw [mul_assoc]
  refine (hf i n hn).trans (mul_le_mul_of_nonneg_left ?_ hC.le)
  calc
    Real.log (n : ℝ) ^ B ≤ ((n : ℝ) ^ δ / δ) ^ B :=
      Real.rpow_le_rpow (found_log_pos hn).le (Real.log_le_rpow_div (by positivity) hδ) hB.le
    _ = δ⁻¹ ^ B * (n : ℝ) ^ ε := by
      rw [div_eq_mul_inv, Real.mul_rpow (by positivity) (inv_nonneg.mpr hδ.le),
        ← Real.rpow_mul (by positivity)]
      dsimp only [δ]
      rw [div_mul_cancel₀ _ hB.ne', mul_comm]

private theorem found_isPolylog_of_unit_family {f : ℕ → ℝ}
    (h : IsPolylogFamily (fun _ : Unit => f)) : IsPolylog f := by
  obtain ⟨C, B, hC, hB, hf⟩ := h
  exact ⟨C, B, hC, hB, hf ()⟩

theorem IsPolylog.add {f g : ℕ → ℝ} (hf : IsPolylog f) (hg : IsPolylog g) :
    IsPolylog (f + g) :=
  found_isPolylog_of_unit_family ((IsPolylogFamily.of_isPolylog hf).add (IsPolylogFamily.of_isPolylog hg))

theorem IsPolylog.mul {f g : ℕ → ℝ} (hf : IsPolylog f) (hg : IsPolylog g) :
    IsPolylog (f * g) :=
  found_isPolylog_of_unit_family ((IsPolylogFamily.of_isPolylog hf).mul (IsPolylogFamily.of_isPolylog hg))

theorem IsPolylog.const (c : ℝ) : IsPolylog (fun _ => c) := by
  have hlog : 0 < Real.log 2 := Real.log_pos (by norm_num)
  refine ⟨(|c| + 1) / Real.log 2, 1, div_pos (by positivity) hlog, one_pos, ?_⟩
  intro n hn
  rw [Real.rpow_one]
  calc
    |c| ≤ |c| + 1 := le_add_of_nonneg_right zero_le_one
    _ = (|c| + 1) / Real.log 2 * Real.log 2 := (div_mul_cancel₀ _ hlog.ne').symm
    _ ≤ _ := mul_le_mul_of_nonneg_left (found_log_two_le hn) (by positivity)

theorem IsPolylog.log_rpow (B : ℝ) : IsPolylog (fun n => Real.log n ^ B) := by
  have hlog : 0 < Real.log 2 := Real.log_pos (by norm_num)
  refine ⟨Real.log 2 ^ (B - max B 1), max B 1, Real.rpow_pos_of_pos hlog _,
    one_pos.trans_le (le_max_right _ _), ?_⟩
  intro n hn
  rw [abs_of_nonneg (Real.rpow_nonneg (found_log_pos hn).le _)]
  exact found_log_rpow_le hn (le_max_left B 1)

theorem IsPolylog.of_abs_le {f g : ℕ → ℝ} (hg : IsPolylog g)
    (h : ∀ n, 2 ≤ n → |f n| ≤ |g n|) : IsPolylog f := by
  obtain ⟨C, B, hC, hB, hg⟩ := hg
  exact ⟨C, B, hC, hB, fun n hn => (h n hn).trans (hg n hn)⟩

theorem IsPolylog.isLittleO_rpow {f : ℕ → ℝ} (hf : IsPolylog f) {ε : ℝ} (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧ ∀ n : ℕ, 1 ≤ n → |f n| ≤ C * (n : ℝ) ^ ε := by
  have hf' : IsPolylogFamily (fun _ : Unit => f) := IsPolylogFamily.of_isPolylog hf
  obtain ⟨C, hC, h⟩ := hf'.isLittleO_rpow hε
  refine ⟨max C |f 1|, hC.trans_le (le_max_left _ _), ?_⟩
  intro n hn
  by_cases hn' : 2 ≤ n
  · exact (h () n hn').trans (mul_le_mul_of_nonneg_right (le_max_left _ _) (by positivity))
  · have heq : n = 1 := by omega
    simpa only [heq, Nat.cast_one, Real.one_rpow, mul_one] using
      (le_max_right C |f 1|)

theorem IsPolylog.pow {f : ℕ → ℝ} (hf : IsPolylog f) (k : ℕ) : IsPolylog (f ^ k) := by
  induction k with
  | zero =>
      rw [pow_zero]
      exact IsPolylog.const 1
  | succ k ih =>
      rw [pow_succ]
      exact ih.mul hf

end FPPCurvature
