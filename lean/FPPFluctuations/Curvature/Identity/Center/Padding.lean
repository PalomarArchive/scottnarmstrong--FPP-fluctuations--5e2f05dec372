module

public import Mathlib.Analysis.Convex.Function
public import Mathlib.Basic.Real.Basic
import Mathlib.Analysis.Convex.Slope

/-! Stability of a convex tangent profile under a small extension of the time interval. -/

public section

namespace FPPCurvature

private theorem center_profile_lower_of_shrink {e : ℝ → ℝ}
    (he : ConvexOn ℝ Set.univ e) (hzero : e 0 = 0) (hn : ∀ x, 0 ≤ e x)
    {x x' a C : ℝ} (hx : 0 < x) (ha : 0 ≤ a) (hC : 1 ≤ C)
    (hx' : (1 - a) * x ≤ x') (hdouble : e (2 * x) ≤ C * e x) :
    (1 - C * a) * e x ≤ e x' := by
  have hex := hn x
  by_cases h : x ≤ x'
  · have hm : e x ≤ e x' := by
      rcases h.eq_or_lt with rfl | hlt
      · rfl
      have hh := he.secant_mono_aux1 (x := 0) (y := x) (z := x') (by trivial) (by trivial) hx hlt
      simp only [sub_zero, hzero, mul_zero, zero_add] at hh
      apply le_of_mul_le_mul_left _ hx
      nlinarith only [hh, mul_nonneg (sub_nonneg.mpr h) hex]
    exact (mul_le_of_le_one_left hex (by nlinarith only [mul_nonneg (zero_le_one.trans hC) ha])).trans hm
  · have hlt : x' < x := lt_of_not_ge h
    have hh := he.secant_mono_aux1 (x := x') (y := x) (z := 2 * x)
      (by trivial) (by trivial) hlt (by linarith only [hx])
    have hd := mul_le_mul_of_nonneg_left hdouble (sub_nonneg.mpr hlt.le)
    have hgap : x - x' ≤ a * x := by linarith only [hx']
    have herror := mul_le_mul_of_nonneg_right hgap (mul_nonneg (zero_le_one.trans hC) hex)
    have hm : x * ((1 - C * a) * e x) ≤ x * e x' := by
      nlinarith only [hh, hd, herror, mul_nonneg (sub_nonneg.mpr hlt.le) hex]
    exact le_of_mul_le_mul_left hm hx

/-- At a positive displacement `w`, extending the time by `L` and changing the displacement
by `d` incurs a relative lower-bound loss controlled by `L/l + |d|/w`.
The reversed displacement uses the tangent profile composed with negation. -/
theorem center_profile_padding_lower {e : ℝ → ℝ} (he : ConvexOn ℝ Set.univ e)
    (hzero : e 0 = 0) (hn : ∀ x, 0 ≤ e x)
    {l L w d C : ℝ} (hl : 0 < l) (hL : 0 ≤ L) (hw : 0 < w) (hC : 1 ≤ C)
    (hdouble : e (2 * (w / l)) ≤ C * e (w / l)) :
    (1 - C * (L / l + |d| / w)) * (l * e (w / l)) ≤ (l + L) * e ((w + d) / (l + L)) := by
  let a := L / l + |d| / w
  have ha : 0 ≤ a := by dsimp [a]; positivity
  have hlL : 0 < l + L := add_pos_of_pos_of_nonneg hl hL
  have hx : 0 < w / l := div_pos hw hl
  have hs : (1 - a) * (w / l) ≤ (w + d) / (l + L) := by
    apply (le_div_iff₀ hlL).mpr
    have hA : (1 - a) * (w / l) * (l + L) = w - |d| - a * (w / l) * L := by
      have hh : a * w = (L / l) * w + |d| := by
        dsimp [a]
        rw [add_mul, div_mul_cancel₀ _ hw.ne']
      calc
        _ = w + (L / l) * w - a * w - a * (w / l) * L := by
          field_simp
          ring
        _ = _ := by rw [hh]; ring
    rw [hA]
    have hn' := mul_nonneg (mul_nonneg ha hx.le) hL
    linarith only [neg_abs_le d, hn']
  have hh := center_profile_lower_of_shrink he hzero hn hx ha hC hs hdouble
  calc
    _ = l * ((1 - C * a) * e (w / l)) := by dsimp [a]; ring
    _ ≤ l * e ((w + d) / (l + L)) := mul_le_mul_of_nonneg_left hh hl.le
    _ ≤ _ := mul_le_mul_of_nonneg_right (le_add_of_nonneg_right hL) (hn _)

end FPPCurvature
