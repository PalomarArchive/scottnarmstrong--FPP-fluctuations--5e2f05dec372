module

public import FPPFluctuations.Lattice.Erase.Defs
import FPPFluctuations.Lattice.Strip.Geometry
import CurvatureVariance.Infra.FPP.Walks
import FPPFluctuations.Lattice.StripCompare.Crossing
import Mathlib.Combinatorics.SimpleGraph.Walk.Decomp

/-! Short confined strip paths in the intersection of the strip and a test square. -/

public section

namespace FPPLattice

open CurvatureVariance CurvatureVariance.Infra.FPP SimpleGraph

theorem erase_point_dist_le_coordinates (x y : Vertex 1) :
    ‖point y - point x‖ ≤ |((y.1 - x.1 : ℤ) : ℝ)| + |((y.2 0 - x.2 0 : ℤ) : ℝ)| := by
  obtain ⟨γ, _, hlen⟩ := exists_isPath_length_eq_l1Dist x y
  have hn := norm_point_sub_le_length γ
  rw [norm_sub_rev, hlen] at hn
  simpa only [l1Dist, Fin.sum_univ_one, Nat.cast_add, Nat.cast_natAbs, Int.cast_abs,
    abs_sub_comm x.1 y.1, abs_sub_comm (x.2 0) (y.2 0)] using hn

private theorem erase_abs_sub_le_of_between {x y z p r : ℝ} (hx : |x - p| ≤ r)
    (hy : |y - p| ≤ r) (hl : min x y ≤ z) (hu : z ≤ max x y) : |z - p| ≤ r := by
  obtain ⟨hxl, hxu⟩ := abs_le.mp hx
  obtain ⟨hyl, hyu⟩ := abs_le.mp hy
  have hlo : p - r ≤ min x y := le_min (by linarith) (by linarith)
  have hhi : max x y ≤ p + r := max_le (by linarith) (by linarith)
  exact abs_le.mpr ⟨by linarith only [hlo, hl], by linarith only [hhi, hu]⟩

private theorem erase_longitudinal_path {Cs R : ℝ} {p x : Vertex 1} {N c : ℤ}
    (hx : InStrip 0 N x) (hxs : InTestSquare Cs p R x) (hc : 0 ≤ c ∧ c ≤ N)
    (hcs : |((c - p.1 : ℤ) : ℝ)| ≤ Cs * R) :
    ∃ γ : (latticeGraph 1).Walk x (c, x.2), IsStripWalk 0 N γ ∧
      (∀ z ∈ γ.support, InTestSquare Cs p R z) ∧ (γ.length : ℤ) = |x.1 - c| := by
  obtain ⟨γ, hlen, hs⟩ := exists_longitudinal_walk x c
  have hcoord {z : Vertex 1} (hz : z ∈ γ.support) : 0 ≤ z.1 ∧ z.1 ≤ N :=
    ⟨(le_min hx.1 hc.1).trans (hs _ hz).2.1, (hs _ hz).2.2.trans (max_le hx.2 hc.2)⟩
  refine ⟨γ, ?_, ?_, hlen⟩
  · intro d hd
    have hu := γ.dart_fst_mem_support_of_mem_darts hd
    have hv := γ.dart_snd_mem_support_of_mem_darts hd
    refine ⟨fun z hz => (Sym2.mem_iff.mp hz).elim (fun h => h ▸ hcoord hu)
      (fun h => h ▸ hcoord hv), ?_⟩
    rintro ⟨k, _, hk⟩
    apply d.adj.ne
    exact Prod.ext ((hk _ (Sym2.mem_mk_left _ _)).trans (hk _ (Sym2.mem_mk_right _ _)).symm)
      ((hs _ hu).1.trans (hs _ hv).1.symm)
  · intro z hz
    obtain ⟨hy, hlo, hhi⟩ := hs z hz
    have hlo' : min (x.1 : ℝ) (c : ℝ) ≤ z.1 := by exact_mod_cast hlo
    have hhi' : (z.1 : ℝ) ≤ max (x.1 : ℝ) (c : ℝ) := by exact_mod_cast hhi
    refine ⟨?_, ?_⟩
    · simp only [Int.cast_sub] at hcs ⊢
      exact erase_abs_sub_le_of_between (by simpa only [Int.cast_sub] using hxs.1) hcs hlo' hhi'
    · rw [hy]
      exact hxs.2

private theorem erase_transverse_path {Cs R : ℝ} {p x y : Vertex 1} {N c : ℤ}
    (hc : 0 < c ∧ c < N) (hcs : |((c - p.1 : ℤ) : ℝ)| ≤ Cs * R)
    (hx : InTestSquare Cs p R x) (hy : InTestSquare Cs p R y) :
    ∃ γ : (latticeGraph 1).Walk (c, x.2) (c, y.2), IsStripWalk 0 N γ ∧
      (∀ z ∈ γ.support, InTestSquare Cs p R z) ∧ (γ.length : ℤ) = |x.2 0 - y.2 0| := by
  let k := |x.2 0 - y.2 0|
  have hk : 0 ≤ k := abs_nonneg _
  obtain ⟨γ, hlen, hs⟩ := exists_transverse_walk y.2 k.toNat ((c, x.2) : Vertex 1)
    (by simp only [Fin.sum_univ_one, Int.toNat_of_nonneg hk, k])
  rw [Int.toNat_of_nonneg hk] at hlen
  refine ⟨γ, ?_, ?_, hlen⟩
  · intro d hd
    have hu := hs _ (γ.dart_fst_mem_support_of_mem_darts hd)
    have hv := hs _ (γ.dart_snd_mem_support_of_mem_darts hd)
    refine ⟨fun z hz => (Sym2.mem_iff.mp hz).elim (fun h => h ▸ hu.symm ▸ ⟨hc.1.le, hc.2.le⟩)
      (fun h => h ▸ hv.symm ▸ ⟨hc.1.le, hc.2.le⟩), ?_⟩
    rintro ⟨a, ha, heq⟩
    have h := (heq _ (Sym2.mem_mk_left _ _)).symm.trans hu
    rcases ha with ha | ha
    · change a = 0 at ha
      omega
    · change a = N at ha
      omega
  · intro z hz
    refine ⟨by rw [hs _ hz]; exact hcs, ?_⟩
    let pre := γ.takeUntil z hz
    let post := γ.dropUntil z hz
    have hdpre := (stripCompare_abs_snd_le_norm _).trans (norm_point_sub_le_length pre)
    have hdpost := (stripCompare_abs_snd_le_norm _).trans (norm_point_sub_le_length post)
    change |(x.2 0 : ℝ) - z.2 0| ≤ (pre.length : ℝ) at hdpre
    change |(z.2 0 : ℝ) - y.2 0| ≤ (post.length : ℝ) at hdpost
    have hl : (pre.length : ℝ) + post.length = |(x.2 0 : ℝ) - y.2 0| := by
      have hh := congrArg Walk.length (γ.take_spec hz)
      simp only [Walk.length_append] at hh
      have hh' : pre.length + post.length = γ.length := hh
      have hh'' : (pre.length : ℤ) + (post.length : ℤ) = |x.2 0 - y.2 0| := by
        exact (Int.natCast_add pre.length post.length).symm.trans
          ((congrArg (fun n : ℕ => (n : ℤ)) hh').trans hlen)
      exact_mod_cast hh'' 
    have hbetween : min (x.2 0 : ℝ) (y.2 0 : ℝ) ≤ z.2 0 ∧
        (z.2 0 : ℝ) ≤ max (x.2 0 : ℝ) (y.2 0 : ℝ) := by
      have hsum := (add_le_add hdpre hdpost).trans_eq hl
      have h₁ := le_abs_self ((x.2 0 : ℝ) - z.2 0)
      have h₂ := neg_le_abs ((x.2 0 : ℝ) - z.2 0)
      have h₃ := le_abs_self ((z.2 0 : ℝ) - y.2 0)
      have h₄ := neg_le_abs ((z.2 0 : ℝ) - y.2 0)
      rcases le_total (x.2 0 : ℝ) (y.2 0 : ℝ) with h | h
      · rw [min_eq_left h, max_eq_right h]
        rw [abs_of_nonpos (sub_nonpos.mpr h)] at hsum
        exact ⟨by linarith only [hsum, h₁, h₄], by linarith only [hsum, h₂, h₃]⟩
      · rw [min_eq_right h, max_eq_left h]
        rw [abs_of_nonneg (sub_nonneg.mpr h)] at hsum
        exact ⟨by linarith only [hsum, h₁, h₄], by linarith only [hsum, h₂, h₃]⟩
    rw [Int.cast_sub]
    exact erase_abs_sub_le_of_between (by simpa only [Int.cast_sub] using hx.2)
      (by simpa only [Int.cast_sub] using hy.2) hbetween.1 hbetween.2

theorem erase_exists_square_strip_path {Cs R : ℝ} {N : ℤ} {p x y : Vertex 1}
    (hR : 1 ≤ Cs * R) (hN : 2 ≤ N) (hp : InStrip 0 N p)
    (hx : InStrip 0 N x) (hy : InStrip 0 N y)
    (hxs : InTestSquare Cs p R x) (hys : InTestSquare Cs p R y) :
    ∃ γ : (latticeGraph 1).Walk x y, IsStripWalk 0 N γ ∧ γ.IsPath ∧
      (∀ z ∈ γ.support, InTestSquare Cs p R z) ∧ (γ.length : ℝ) ≤ 6 * (Cs * R) := by
  let c := max 1 (min p.1 (N - 1))
  have hc : 0 < c ∧ c < N := by
    dsimp [c]
    omega
  have hcp : |c - p.1| ≤ 1 := by
    obtain ⟨hl, hu⟩ := hp
    dsimp [c]
    rw [abs_le]
    omega
  have hcs : |((c - p.1 : ℤ) : ℝ)| ≤ Cs * R :=
    (show |((c - p.1 : ℤ) : ℝ)| ≤ 1 by exact_mod_cast hcp).trans hR
  obtain ⟨a, ha, has, hale⟩ := erase_longitudinal_path hx hxs ⟨hc.1.le, hc.2.le⟩ hcs
  obtain ⟨b, hb, hbs, hble⟩ := erase_transverse_path hc hcs hxs hys
  obtain ⟨d, hd, hds, hdle⟩ := erase_longitudinal_path hy hys ⟨hc.1.le, hc.2.le⟩ hcs
  let w := (a.append b).append d.reverse
  have hw : IsStripWalk 0 N w := (ha.append hb).append hd.reverse
  refine ⟨w.bypass, hw.bypass, w.bypass_isPath, ?_, ?_⟩
  · intro z hz
    have hm := w.support_bypass_subset_support hz
    simp only [w, Walk.mem_support_append_iff, Walk.support_reverse, List.mem_reverse] at hm
    exact hm.elim (fun h => h.elim (has z) (hbs z)) (hds z)
  · have htri (u v t : ℤ) : |((u - v : ℤ) : ℝ)| ≤ |((u - t : ℤ) : ℝ)| + |((v - t : ℤ) : ℝ)| := by
      push_cast
      rw [abs_sub_comm (v : ℝ) (t : ℝ), ← sub_add_sub_cancel (u : ℝ) (t : ℝ) (v : ℝ)]
      exact abs_add_le _ _
    have hla : (a.length : ℝ) = |((x.1 - c : ℤ) : ℝ)| := by exact_mod_cast hale
    have hlb : (b.length : ℝ) = |((x.2 0 - y.2 0 : ℤ) : ℝ)| := by exact_mod_cast hble
    have hld : (d.length : ℝ) = |((y.1 - c : ℤ) : ℝ)| := by exact_mod_cast hdle
    have h₁ := (htri x.1 c p.1).trans (add_le_add hxs.1 hcs)
    have h₂ := (htri (x.2 0) (y.2 0) (p.2 0)).trans (add_le_add hxs.2 hys.2)
    have h₃ := (htri y.1 c p.1).trans (add_le_add hys.1 hcs)
    have hlen : (w.bypass.length : ℝ) ≤ w.length := by exact_mod_cast w.length_bypass_le_length
    simp only [w, Walk.length_append, Walk.length_reverse, Nat.cast_add, hla, hlb, hld] at hlen
    linarith only [hlen, h₁, h₂, h₃]

end FPPLattice
