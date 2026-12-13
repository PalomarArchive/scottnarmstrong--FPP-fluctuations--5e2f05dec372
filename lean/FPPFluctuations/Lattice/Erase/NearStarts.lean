module

public import FPPFluctuations.Lattice.Erase.StartBounds
import FPPFluctuations.Lattice.Erase.Witnesses
import FPPFluctuations.Lattice.Crude.Minima

/-! Strict witnesses from two test starts on either side of the change in preference. -/

public section

open scoped ENNReal NNReal

namespace FPPLattice

open CurvatureVariance

private theorem erase_ord_gap_of_endpoint {p : Vertex 1} {a b i : ℤ} {D J R : ℝ} {n : ℕ}
    (hi : i ∈ Finset.Icc a b) (hi₀ : ‖point (vtx 0 i) - point p‖ ≤ D * R)
    (hn : (n : ℝ) ≤ J * R) (he : ¬ apertureEraseEnd a b (D + J) R p) :
    i - (n : ℤ) ∈ Finset.Icc a b ∧ i + (n : ℤ) ∈ Finset.Icc a b := by
  obtain ⟨ha, hb⟩ := Finset.mem_Icc.mp hi
  have ha' : a ≤ i - (n : ℤ) := by
    by_contra! h
    apply he
    left
    have hn' : (i : ℝ) - a ≤ n := by exact_mod_cast (show i - a ≤ (n : ℤ) by omega)
    rw [norm_sub_rev]
    have hdist := norm_sub_le_norm_sub_add_norm_sub (point (vtx 0 a)) (point (vtx 0 i)) (point p)
    rw [erase_vtx_vertical_norm, abs_sub_comm (a : ℝ) (i : ℝ),
      abs_of_nonneg (sub_nonneg.mpr (by exact_mod_cast ha))] at hdist
    linarith only [hn', hdist, hi₀, hn]
  have hb' : i + (n : ℤ) ≤ b := by
    by_contra! h
    apply he
    right
    have hn' : (b : ℝ) - i ≤ n := by exact_mod_cast (show b - i ≤ (n : ℤ) by omega)
    rw [norm_sub_rev]
    have hdist := norm_sub_le_norm_sub_add_norm_sub (point (vtx 0 b)) (point (vtx 0 i)) (point p)
    rw [erase_vtx_vertical_norm, abs_of_nonneg (sub_nonneg.mpr (by exact_mod_cast hb))] at hdist
    linarith only [hn', hdist, hi₀, hn]
  exact ⟨Finset.mem_Icc.mpr ⟨ha', by omega⟩, Finset.mem_Icc.mpr ⟨by omega, hb'⟩⟩

theorem erase_near_witnesses {μ : PtNorm 1} {N a b i₀ i₁ i₂ : ℤ} {p : Vertex 1}
    {old new : Config 1} {G H : ℤ → ℝ} {R δ κ D J Q M : ℝ}
    (hN : 2 ≤ N) (hR : 1 ≤ R) (hδ : 0 ≤ δ) (hκ : 0 < κ) (hδκ : 24 * δ ≤ κ)
    (hJ : 1 ≤ J) (hJD : D ≤ J) (hJQ : 2 * Q ≤ J) (hJM : 8 * M ≤ κ * J)
    (hG : ∀ i j : ℤ, |G i - G j| ≤ (μ.1 (pt2 0 1) - κ) * |(i : ℝ) - j|)
    (hH : ∀ i j : ℤ, |H i - H j| ≤ (μ.1 (pt2 0 1) - κ) * |(i : ℝ) - j|)
    (hm : StrictMonoOn (fun i => G i - H i) (↑(Finset.Icc a b) : Set ℤ))
    (hi₀ : i₀ ∈ Finset.Icc a b) (hi₁ : i₁ ∈ Finset.Icc a b) (hi₂ : i₂ ∈ Finset.Icc a b)
    (hnear : ‖point (vtx 0 i₀) - point p‖ ≤ D * R)
    (h₁ : |(i₁ : ℝ) - i₀| ≤ Q * R) (h₂ : |(i₂ : ℝ) - i₀| ≤ Q * R)
    (hp₁ : G i₁ < H i₁) (hp₂ : H i₂ < G i₂)
    (he : ¬ apertureEraseEnd a b (D + (J + 1)) R p)
    (hpert : ∀ i j : ℤ, contactDist N old (vtx 0 i) (vtx 0 j) ≤
      contactDist N new (vtx 0 i) (vtx 0 j) + M * R)
    (hl : ∀ i j : ℤ, μ.1 (point (vtx 0 j) - point (vtx 0 i)) ≤
      contactDist N old (vtx 0 i) (vtx 0 j) +
      δ * (2 * R + ‖point (vtx 0 i) - point p‖ + ‖point (vtx 0 j) - point p‖)) :
    ∃ x y : Vertex 1, InStrip 0 N x ∧ InStrip 0 N y ∧
      ‖point x - point p‖ ≤ (D + J + 1) * R ∧
      ‖point y - point p‖ ≤ (D + J + 1) * R ∧
      famArrival N new (Finset.Icc a b) G x < famArrival N new (Finset.Icc a b) H x ∧
      famArrival N new (Finset.Icc a b) H y < famArrival N new (Finset.Icc a b) G y := by
  let n := ⌈J * R⌉₊
  let j₁ := i₀ - (n : ℤ)
  let j₂ := i₀ + (n : ℤ)
  have hn := Nat.le_ceil (J * R)
  have hR₀ := zero_le_one.trans hR
  have hJR := mul_le_mul_of_nonneg_right hJ hR₀
  have hnR : R ≤ (n : ℝ) := (show R ≤ J * R by simpa only [one_mul] using hJR).trans hn
  have hnD := (mul_le_mul_of_nonneg_right hJD hR₀).trans hn
  have hnQ : Q * R ≤ (n : ℝ) / 2 := by
    linarith only [mul_le_mul_of_nonneg_right hJQ hR₀, hn]
  have hnM : 8 * M * R ≤ κ * n := by
    linarith only [mul_le_mul_of_nonneg_right hJM hR₀, mul_le_mul_of_nonneg_left hn hκ.le]
  have hnU : (n : ℝ) ≤ (J + 1) * R := by
    linarith only [Nat.ceil_lt_add_one (show 0 ≤ J * R by positivity), hR]
  obtain ⟨hj₁, hj₂⟩ := erase_ord_gap_of_endpoint hi₀ hnear hnU he
  have hc₁ : (j₁ : ℝ) = i₀ - n := by simp only [j₁, Int.cast_sub, Int.cast_natCast]
  have hc₂ : (j₂ : ℝ) = i₀ + n := by simp only [j₂, Int.cast_add, Int.cast_natCast]
  have hnj₁ : |(j₁ : ℝ) - i₀| = n := by
    rw [hc₁, sub_right_comm, sub_self, zero_sub, abs_neg, abs_of_nonneg (Nat.cast_nonneg _)]
  have hnj₂ : |(j₂ : ℝ) - i₀| = n := by
    rw [hc₂, add_sub_cancel_left, abs_of_nonneg (Nat.cast_nonneg _)]
  have hrad (j : ℤ) (hj : |(j : ℝ) - i₀| = n) :
      ‖point (vtx 0 j) - point p‖ ≤ (D + J + 1) * R := by
    have htri := norm_sub_le_norm_sub_add_norm_sub (point (vtx 0 j)) (point (vtx 0 i₀)) (point p)
    rw [erase_vtx_vertical_norm, hj] at htri
    linarith only [htri, hnear, hnU]
  refine ⟨vtx 0 j₁, vtx 0 j₂, crude_inStrip_vtx_left (by omega) _, crude_inStrip_vtx_left
    (by omega) _, hrad _ hnj₁, hrad _ hnj₂, ?_, ?_⟩
  · have hleft := (abs_le.mp h₁).1
    have hj₁i₁ : j₁ < i₁ := by
      exact_mod_cast (show (j₁ : ℝ) < i₁ by linarith only [hc₁, hleft, hnQ, hnR, hR])
    have hstrict : G j₁ < H j₁ := by linarith only [hm hj₁ hi₁ hj₁i₁, hp₁]
    refine erase_strict_at_start_of_offer_gap hN ⟨i₀, hi₀⟩ G H hj₁ ?_ hstrict
    intro i hi hwrong
    have hi₁i : i₁ ≤ i := by
      by_contra! h
      linarith only [hm hi hi₁ h, hp₁, hwrong]
    have hd : (n : ℝ) / 2 ≤ |(i : ℝ) - j₁| := by
      linarith only [hc₁, hleft, hnQ, (show (i₁ : ℝ) ≤ i by exact_mod_cast hi₁i),
        (le_abs_self ((i : ℝ) - j₁))]
    exact erase_distant_offer_lt (by linarith only [hR]) hδ hκ hδκ hnR hnD hnj₁ hnear hd
      hnM (hH i j₁) (hpert i j₁) (hl i j₁)
  · have hright := (abs_le.mp h₂).2
    have hi₂j₂ : i₂ < j₂ := by
      exact_mod_cast (show (i₂ : ℝ) < j₂ by linarith only [hc₂, hright, hnQ, hnR, hR])
    have hstrict : H j₂ < G j₂ := by linarith only [hm hi₂ hj₂ hi₂j₂, hp₂]
    refine erase_strict_at_start_of_offer_gap hN ⟨i₀, hi₀⟩ H G hj₂ ?_ hstrict
    intro i hi hwrong
    have hii₂ : i ≤ i₂ := by
      by_contra! h
      linarith only [hm hi₂ hi h, hp₂, hwrong]
    have hd : (n : ℝ) / 2 ≤ |(i : ℝ) - j₂| := by
      linarith only [hc₂, hright, hnQ, (show (i : ℝ) ≤ i₂ by exact_mod_cast hii₂),
        (neg_le_abs ((i : ℝ) - j₂))]
    exact erase_distant_offer_lt (by linarith only [hR]) hδ hκ hδκ hnR hnD hnj₂ hnear hd
      hnM (hG i j₂) (hpert i j₂) (hl i j₂)

end FPPLattice
