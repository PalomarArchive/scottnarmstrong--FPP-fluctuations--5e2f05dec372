module

public import FPPFluctuations.Strip.Defs
import IsotropicVariance.Paper.Proofs.Localization.LocalSteps

/-! # Planar coordinates and the Euclidean excess of a detour -/

@[expose] public section

noncomputable section

open IsotropicVariance IsotropicVariance.Paper Set Metric
open IsotropicVariance.Paper.Proofs
open FPPFluctuations.Strip

namespace FPPFluctuations.Tube

@[simp] theorem tube_lon_pt (x y : ℝ) : Pt.lon (pt x y) = x := rfl

@[simp] theorem tube_trv_pt (x y : ℝ) : trv (pt x y) = y := by
  simp [trv, pt]

theorem tube_pt_eta (p : Pt 1) : pt (Pt.lon p) (trv p) = p := by
  apply Profiles.pt_ext (by simp)
  ext i
  fin_cases i
  simp [pt, trv]

theorem tube_trv_sub (p q : Pt 1) : trv (p - q) = trv p - trv q := by
  simp [trv, Pt.tr_sub]

theorem tube_norm_tr (p : Pt 1) : ‖Pt.tr p‖ = |trv p| := by
  rw [EuclideanSpace.norm_eq, Fin.sum_univ_one, Real.sqrt_sq_eq_abs, Real.norm_eq_abs,
    abs_abs]
  rfl

theorem tube_abs_trv_le_norm (p : Pt 1) : |trv p| ≤ ‖p‖ := by
  rw [← tube_norm_tr]
  exact Profiles.norm_tr_le_norm p

theorem tube_dist_bounds (p q : Pt 1) :
    |Pt.lon p - Pt.lon q| ≤ dist p q ∧
    |trv p - trv q| ≤ dist p q ∧
    dist p q ≤ |Pt.lon p - Pt.lon q| + |trv p - trv q| := by
  rw [dist_eq_norm, ← Pt.lon_sub, ← tube_trv_sub]
  exact ⟨Profiles.abs_lon_le_norm _, tube_abs_trv_le_norm _,
    by simpa only [tube_norm_tr] using Localization.Pt.lon_tr_norm_le (p - q)⟩

theorem tube_dist_same_lon (x y z : ℝ) : dist (pt x y) (pt x z) = |y - z| := by
  obtain ⟨_, hl, hu⟩ := tube_dist_bounds (pt x y) (pt x z)
  simp only [tube_lon_pt, tube_trv_pt, sub_self, abs_zero, zero_add] at hl hu
  exact le_antisymm hu hl

theorem tube_dist_axis (x y : ℝ) : dist (pt x 0) (pt y 0) = |x - y| := by
  obtain ⟨hl, _, hu⟩ := tube_dist_bounds (pt x 0) (pt y 0)
  simp only [tube_lon_pt, tube_trv_pt, sub_self, abs_zero, add_zero] at hl hu
  exact le_antisymm hu hl

theorem tube_lineMap_pt (x y x' y' t : ℝ) :
    AffineMap.lineMap (pt x y) (pt x' y') t = pt ((1 - t) * x + t * x')
      ((1 - t) * y + t * y') := by
  rw [AffineMap.lineMap_apply_module]
  apply Profiles.pt_ext
  · simp
  · ext i
    fin_cases i
    change trv ((1 - t) • pt x y + t • pt x' y') = trv (pt _ _)
    simp [trv, pt, Pt.tr_add, Pt.tr_smul]

theorem tube_mem_line_axis (g : Pt 1 ≃ᵃⁱ[ℝ] Pt 1) {r : ℝ} (hr : 0 < r) (x : ℝ) :
    g (pt x 0) ∈ (line[ℝ, g (pt 0 0), g (pt r 0)] : Set (Pt 1)) := by
  change g (pt x 0) ∈ line[ℝ, g (pt 0 0), g (pt r 0)]
  rw [mem_affineSpan_pair_iff_exists_lineMap_eq]
  refine ⟨x / r, ?_⟩
  have he := g.toAffineEquiv.toAffineMap.apply_lineMap (pt 0 0) (pt r 0) (x / r)
  change g (AffineMap.lineMap (pt 0 0) (pt r 0) (x / r)) =
    AffineMap.lineMap (g (pt 0 0)) (g (pt r 0)) (x / r) at he
  rw [tube_lineMap_pt] at he
  simpa only [mul_zero, zero_add, div_mul_cancel₀ _ hr.ne', add_zero] using he.symm

theorem tube_infDist_line_le (g : Pt 1 ≃ᵃⁱ[ℝ] Pt 1) {r : ℝ} (hr : 0 < r) (z : Pt 1) :
    Metric.infDist (g z) (line[ℝ, g (pt 0 0), g (pt r 0)] : Set (Pt 1)) ≤ |trv z| := by
  refine (infDist_le_dist_of_mem (tube_mem_line_axis g hr (Pt.lon z))).trans ?_
  rw [g.dist_map, ← tube_pt_eta z]
  simp only [tube_lon_pt, tube_trv_pt, tube_dist_same_lon, sub_zero, le_refl]

/-- Comparing a chord to its positive longitudinal projection gives an upper excess bound. -/
theorem tube_dist_sub_lon_le {p q : Pt 1} (h : 0 < Pt.lon q - Pt.lon p) :
    dist p q - (Pt.lon q - Pt.lon p) ≤
      (trv q - trv p) ^ 2 / (2 * (Pt.lon q - Pt.lon p)) := by
  rw [dist_comm, dist_eq_norm, ← Pt.lon_sub, ← tube_trv_sub]
  simpa only [tube_norm_tr, sq_abs] using
    Localization.norm_sub_lon_le (v := q - p) (by simpa only [Pt.lon_sub] using h)

/-- The quadratic lower excess bound when a chord is no longer than `D`. -/
theorem tube_lon_add_le_dist {p q : Pt 1} {D : ℝ} (h : 0 < Pt.lon q - Pt.lon p)
    (hD : dist p q ≤ D) :
    Pt.lon q - Pt.lon p + (trv q - trv p) ^ 2 / (2 * D) ≤ dist p q := by
  have hp : 0 < dist p q := h.trans_le <|
    (le_abs_self _).trans ((abs_sub_comm _ _).le.trans (tube_dist_bounds p q).1)
  have he := Localization.lon_add_le_norm (v := q - p) (by simpa only [Pt.lon_sub] using h)
  rw [Pt.lon_sub, tube_norm_tr, tube_trv_sub, sq_abs, ← dist_eq_norm, dist_comm q p] at he
  have hdiv : (trv q - trv p) ^ 2 / (2 * D) ≤
      (trv q - trv p) ^ 2 / (2 * dist p q) :=
    div_le_div_of_nonneg_left (sq_nonneg _) (by positivity) (by linarith)
  exact (add_le_add_right hdiv _).trans he

end FPPFluctuations.Tube
