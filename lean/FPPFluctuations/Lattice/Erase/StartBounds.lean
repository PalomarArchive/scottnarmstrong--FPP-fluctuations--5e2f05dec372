module

public import FPPFluctuations.Frozen.Lattice.Defs.Pt2
public import FPPFluctuations.Lattice.Erase.Costs
public import FPPFluctuations.Lattice.Erase.SquarePaths
import FPPFluctuations.Lattice.StripCompare.Crossing
import FPPFluctuations.Lattice.Crude.Minima
import CurvatureVariance.Infra.FPP.Lattice

/-! The vertical offer gap controls the starts of nearby witnesses. -/

public section

namespace FPPLattice

open CurvatureVariance CurvatureVariance.Infra.FPP

theorem erase_vertical_separation_le_norm (x y : Vertex 1) :
    |(x.2 0 : ℝ) - y.2 0| ≤ ‖point x - point y‖ :=
  stripCompare_abs_snd_le_norm (point x - point y)

theorem erase_horizontal_separation_le_norm (x y : Vertex 1) :
    |(x.1 : ℝ) - y.1| ≤ ‖point x - point y‖ :=
  stripCompare_abs_fst_le_norm (point x - point y)

theorem erase_vtx_vertical_norm (i j : ℤ) :
    ‖point (vtx 0 i) - point (vtx 0 j)‖ = |(i : ℝ) - j| := by
  refine le_antisymm ?_ (erase_vertical_separation_le_norm (vtx 0 i) (vtx 0 j))
  simpa only [vtx, Int.cast_sub, sub_zero, Int.cast_zero, abs_zero, zero_add] using
    erase_point_dist_le_coordinates (vtx 0 j) (vtx 0 i)

theorem erase_norm_vertical_lower (μ : PtNorm 1) (x : Vertex 1) (i : ℤ) :
    μ.1 (pt2 0 1) * |(x.2 0 : ℝ) - i| ≤
      μ.1 (point x - point (vtx 0 i)) + μ.1 (pt2 1 0) * |(x.1 : ℝ)| := by
  have heq : ((x.2 0 : ℝ) - i) • pt2 0 1 =
      (point x - point (vtx 0 i)) + (-(x.1 : ℝ)) • pt2 1 0 := by
    apply pt_ext
    · simp [point, pt2, vtx]
    · ext j
      fin_cases j
      simp [point, pt2, vtx]
  have h := map_add_le_add μ.1 (point x - point (vtx 0 i)) (-(x.1 : ℝ) • pt2 1 0)
  rw [← heq, map_smul_eq_mul, map_smul_eq_mul, Real.norm_eq_abs, Real.norm_eq_abs, abs_neg] at h
  simpa only [mul_comm] using h

/-- A nearby comparison start bounds the ordinate of any minimizing start for the same family. -/
theorem erase_start_ordinate_le {μ : PtNorm 1} {N : ℤ} {ω : Config 1}
    {p x : Vertex 1} {i i₀ : ℤ} {R δ κ W D A : ℝ} {G : ℤ → ℝ}
    (hδ : 0 ≤ δ) (hgap : δ ≤ κ / 2)
    (hx : ‖point x - point p‖ ≤ W * R) (hi₀ : ‖point (vtx 0 i₀) - point p‖ ≤ D * R)
    (hG : |G i - G i₀| ≤ (μ.1 (pt2 0 1) - κ) * |(i : ℝ) - i₀|)
    (hmin : G i + contactDist N ω (vtx 0 i) x ≤ G i₀ + contactDist N ω (vtx 0 i₀) x)
    (hu : contactDist N ω (vtx 0 i₀) x ≤ A * R)
    (hl : μ.1 (point x - point (vtx 0 i)) ≤ contactDist N ω (vtx 0 i) x +
      δ * (2 * R + ‖point (vtx 0 i) - point p‖ + ‖point x - point p‖)) :
    κ / 2 * |(i : ℝ) - i₀| ≤
      (A + (μ.1 (pt2 0 1) + μ.1 (pt2 1 0) + δ) * (W + D) + 2 * δ) * R := by
  have hv := apply_nonneg μ.1 (pt2 0 1)
  have hh := apply_nonneg μ.1 (pt2 1 0)
  have hxi₀ : ‖point x - point (vtx 0 i₀)‖ ≤ (W + D) * R := by
    have hh := norm_sub_le_norm_sub_add_norm_sub (point x) (point p) (point (vtx 0 i₀))
    rw [norm_sub_rev (point p) (point (vtx 0 i₀))] at hh
    linarith only [hh, hx, hi₀]
  have xh : |(x.1 : ℝ)| ≤ (W + D) * R := by
    simpa only [vtx, Int.cast_zero, sub_zero] using
      (erase_horizontal_separation_le_norm x (vtx 0 i₀)).trans hxi₀
  have xv : |(x.2 0 : ℝ) - i₀| ≤ (W + D) * R :=
    (erase_vertical_separation_le_norm x (vtx 0 i₀)).trans hxi₀
  have htr : |(i : ℝ) - i₀| ≤ |(x.2 0 : ℝ) - i| + (W + D) * R := by
    simpa only [abs_sub_comm (i : ℝ) (x.2 0 : ℝ), sub_add_sub_cancel] using
      (abs_add_le ((i : ℝ) - x.2 0) ((x.2 0 : ℝ) - i₀)).trans (add_le_add_right xv _)
  have hdist : ‖point (vtx 0 i) - point p‖ ≤ |(i : ℝ) - i₀| + D * R := by
    exact (norm_sub_le_norm_sub_add_norm_sub _ (point (vtx 0 i₀)) _).trans
      (add_le_add (erase_vtx_vertical_norm i i₀).le hi₀)
  have herror := mul_le_mul_of_nonneg_right (add_le_add (add_le_add_right hdist (2 * R)) hx) hδ
  have hnorm := erase_norm_vertical_lower μ x i
  have hvtr := mul_le_mul_of_nonneg_right htr hv
  have hxhh := mul_le_mul_of_nonneg_right xh hh
  have hκδ := mul_le_mul_of_nonneg_right hgap (abs_nonneg ((i : ℝ) - i₀))
  have hdG := (neg_le_abs (G i - G i₀)).trans hG
  nlinarith only [herror, hnorm, hvtr, hxhh, hκδ, hdG, hu, hl, hmin]

/-- At a test start, a sufficiently distant offer cannot offset its vertical travel cost. -/
theorem erase_distant_offer_lt {μ : PtNorm 1} {N : ℤ} {ω old : Config 1} {p : Vertex 1}
    {i j i₀ : ℤ} {R δ κ M D n : ℝ} {H : ℤ → ℝ}
    (hR : 0 < R) (hδ : 0 ≤ δ) (hκ : 0 < κ) (hgap : 24 * δ ≤ κ)
    (hn : R ≤ n) (hD : D * R ≤ n) (hnj : |(j : ℝ) - i₀| = n)
    (hi₀ : ‖point (vtx 0 i₀) - point p‖ ≤ D * R)
    (hd : n / 2 ≤ |(i : ℝ) - j|) (hM : 8 * M * R ≤ κ * n)
    (hH : |H i - H j| ≤ (μ.1 (pt2 0 1) - κ) * |(i : ℝ) - j|)
    (hpert : contactDist N old (vtx 0 i) (vtx 0 j) ≤
      contactDist N ω (vtx 0 i) (vtx 0 j) + M * R)
    (hl : μ.1 (point (vtx 0 j) - point (vtx 0 i)) ≤
      contactDist N old (vtx 0 i) (vtx 0 j) +
      δ * (2 * R + ‖point (vtx 0 i) - point p‖ + ‖point (vtx 0 j) - point p‖)) :
    H j < H i + contactDist N ω (vtx 0 i) (vtx 0 j) := by
  let d := |(i : ℝ) - j|
  have hdpos : 0 < d := by dsimp [d]; linarith only [hR, hn, hd]
  have hnorm := erase_norm_vertical_lower μ (vtx 0 j) i
  simp only [vtx, Int.cast_zero, abs_zero, mul_zero, add_zero, abs_sub_comm (j : ℝ) (i : ℝ)] at hnorm
  change μ.1 (pt2 0 1) * |(i : ℝ) - j| ≤ μ.1 (point (vtx 0 j) - point (vtx 0 i)) at hnorm
  have hj : ‖point (vtx 0 j) - point p‖ ≤ n + D * R := by
    exact (norm_sub_le_norm_sub_add_norm_sub _ (point (vtx 0 i₀)) _).trans
      (add_le_add ((erase_vtx_vertical_norm j i₀).trans hnj).le hi₀)
  have hi : ‖point (vtx 0 i) - point p‖ ≤ d + (n + D * R) :=
    (norm_sub_le_norm_sub_add_norm_sub _ (point (vtx 0 j)) _).trans
      (add_le_add (erase_vtx_vertical_norm i j).le hj)
  have hsum : 2 * R + ‖point (vtx 0 i) - point p‖ + ‖point (vtx 0 j) - point p‖ ≤ 13 * d := by
    dsimp [d] at hi ⊢
    linarith only [hd, hn, hD, hi, hj]
  have hδd := mul_le_mul_of_nonneg_right hsum hδ
  have hgapd := mul_le_mul_of_nonneg_right hgap hdpos.le
  have hκd := mul_le_mul_of_nonneg_right hd (show 0 ≤ κ from hκ.le)
  have hstrict := mul_pos hκ hdpos
  have hoffer := (neg_le_abs (H i - H j)).trans hH
  dsimp [d] at *
  nlinarith only [hδd, hgapd, hκd, hstrict, hoffer, hnorm, hl, hpert, hM]

end FPPLattice
