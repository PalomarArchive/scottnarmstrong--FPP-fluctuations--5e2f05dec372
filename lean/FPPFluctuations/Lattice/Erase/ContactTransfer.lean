module

public import FPPFluctuations.Lattice.Erase.StartBounds
import FPPFluctuations.Lattice.Erase.NearStarts
import FPPFluctuations.Lattice.Erase.Witnesses
import FPPFluctuations.Lattice.Contact.Bounds
import FPPFluctuations.Lattice.Contact.Prefixes
import FPPFluctuations.Lattice.Crude.Minima

/-! Deterministic transfer of a regular contact to a fresh filling. -/

public section

open scoped ENNReal NNReal

namespace FPPLattice

open CurvatureVariance

theorem erase_exists_contact_of_exterior {μ : PtNorm 1} {A M δ m κ : ℝ}
    (hA : 1 ≤ A) (hM : 1 ≤ M) (hδ : 0 ≤ δ) (hmδ : δ < m) (hκ : 0 < κ)
    (hδκ : 24 * δ ≤ κ) (hm : ∀ w : Pt 1, m * ‖w‖ ≤ μ.1 w) :
    ∃ B L : ℝ, 1 ≤ B ∧ 1 ≤ L ∧ ∀ (K : StripCompetition) (a b : ℤ),
      2 ≤ K.N → ApertureOrderedStarts K a b →
      (∀ j k : ℤ, |K.G₁ j - K.G₁ k| ≤ (μ.1 (pt2 0 1) - κ) * |(j : ℝ) - k|) →
      (∀ j k : ℤ, |K.G₂ j - K.G₂ k| ≤ (μ.1 (pt2 0 1) - κ) * |(j : ℝ) - k|) →
      ∀ (Cs R h c : ℝ) (p : Vertex 1) (old new : Config 1), 0 < Cs → 1 ≤ R → 0 ≤ h → h ≤ R →
      ¬ apertureEraseEnd a b L R p →
      (∀ e ∉ apertureTestEdges Cs p R, old e = new e) →
      (∀ x y, InStrip 0 K.N x → InStrip 0 K.N y →
        contactDist K.N old x y ≤ A * (2 * R + 2 * (‖point x - point p‖ + ‖point y - point p‖))) →
      (∀ x y, InStrip 0 K.N x → InStrip 0 K.N y →
        μ.1 (point y - point x) ≤ contactDist K.N old x y +
          δ * (2 * R + ‖point x - point p‖ + ‖point y - point p‖)) →
      (∀ x y, InStrip 0 K.N x → InStrip 0 K.N y →
        contactDist K.N old x y ≤ contactDist K.N new x y + M * R) →
      (∀ x y, InStrip 0 K.N x → InStrip 0 K.N y →
        contactDist K.N new x y ≤ contactDist K.N old x y + M * R) →
      (∀ x, InStrip 0 K.N x → InTestSquare Cs p R x → contactDist K.N old x p ≤ M * R) →
      (∀ x y, InStrip 0 K.N x → InStrip 0 K.N y →
        ∃ w : (latticeGraph 1).Walk x y, IsStripWalk 0 K.N w ∧
          (walkCost old w : ℝ≥0∞) = stripTime 0 K.N old x y) →
      K.IsContact old c h p → K.IsContact new c (B * R) p := by
  let W := (1 + 2 * δ) / (m - δ)
  let T := W + (M + 3 + 2 * δ) / (m - δ) + 1
  let U := A * (2 + 2 * (T + W))
  let V := μ.1 (pt2 0 1)
  let X := μ.1 (pt2 1 0)
  let Q := 2 * (U + (V + X + δ) * (W + T) + 2 * δ) / κ
  let J := 1 + T + 2 * Q + 8 * M / κ
  let L := T + (J + 1)
  let B := 1 + 3 * M + A * (2 + 2 * L) + M
  have hmδ' : 0 < m - δ := sub_pos.mpr hmδ
  have hW : 0 ≤ W := by dsimp [W]; positivity
  have haux : 0 ≤ (M + 3 + 2 * δ) / (m - δ) :=
    div_nonneg (by linarith only [hM, hδ]) hmδ'.le
  have hT : 1 ≤ T := by dsimp [T]; linarith only [hW, haux]
  have hWT : W ≤ T := by dsimp [T]; linarith only [haux]
  have hTmul : M + 3 + 2 * δ ≤ (m - δ) * T := by
    have hh : (m - δ) * ((M + 3 + 2 * δ) / (m - δ)) = M + 3 + 2 * δ := by field_simp
    dsimp [T]
    nlinarith only [hh, mul_nonneg hmδ'.le hW, hmδ']
  have hWmul : (m - δ) * W = 1 + 2 * δ := by dsimp [W]; field_simp
  have hU : 0 ≤ U := by dsimp [U]; positivity
  have hV : 0 ≤ V := apply_nonneg μ.1 _
  have hX : 0 ≤ X := apply_nonneg μ.1 _
  have hQ : 0 ≤ Q := by dsimp [Q]; positivity
  have hJtail : 0 ≤ 8 * M / κ := by positivity
  have hJ : 1 ≤ J := by dsimp [J]; linarith only [hT, hQ, hJtail]
  have hJT : T ≤ J := by dsimp [J]; linarith only [hQ, hJtail]
  have hJQ : 2 * Q ≤ J := by dsimp [J]; linarith only [hT, hJtail]
  have hJM : 8 * M ≤ κ * J := by
    have hh : κ * (8 * M / κ) = 8 * M := by field_simp
    dsimp [J]
    have hn := mul_nonneg hκ.le (show 0 ≤ T by linarith)
    nlinarith only [hh, hκ, hn, mul_nonneg hκ.le hQ]
  have hL : 1 ≤ L := by dsimp [L]; linarith only [hT, hJ]
  have hB : 1 ≤ B := by
    dsimp [B]
    have h : 0 ≤ A * (2 + 2 * L) := by positivity
    linarith only [h, hM]
  refine ⟨B, L, hB, hL, ?_⟩
  intro K a b hN hstarts hG₁ hG₂ Cs R h c p old new _ hR hh hhr hend hout hup hlo hb hf hsq hg hc
  obtain ⟨hI₁, hI₂⟩ := apertureOrderedStarts_nonempty hstarts
  have hp := K.contact_inStrip old hc
  have hR₀ := zero_le_one.trans hR
  let H := fun i => K.G₂ i + c
  have hH (i j : ℤ) : |H i - H j| ≤ (V - κ) * |(i : ℝ) - j| := by
    dsimp [H]
    rw [add_sub_add_right_eq_sub]
    exact hG₂ i j
  have hlower (z : Vertex 1) (hz : InStrip 0 K.N z) :
      (m - δ) * ‖point z - point p‖ ≤ contactDist K.N old p z + 2 * δ * R := by
    have lo := hlo p z hp hz
    rw [sub_self, norm_zero, add_zero] at lo
    nlinarith only [lo, hm (point z - point p)]
  have hwitness (x : Vertex 1) (hd : stripTime 0 K.N old p x ≤ ENNReal.ofReal h) :
      InStrip 0 K.N x ∧ contactDist K.N old p x ≤ h ∧ ‖point x - point p‖ ≤ W * R := by
    have hx := contact_inStrip_of_dist_lt_top hp (hd.trans_lt ENNReal.ofReal_lt_top)
    have hd' := (contactDist_le_iff hN old hp hx hh).mpr hd
    refine ⟨hx, hd', ?_⟩
    apply le_of_mul_le_mul_left ?_ hmδ'
    nlinarith only [hlower x hx, hd', hhr, congrArg (· * R) hWmul]
  obtain ⟨hr, ⟨x₁, hd₁, htype₁⟩, ⟨x₂, hd₂, htype₂⟩⟩ := hc
  obtain ⟨hx₁, hd₁', hw₁⟩ := hwitness x₁ hd₁
  obtain ⟨hx₂, hd₂', hw₂⟩ := hwitness x₂ hd₂
  obtain ⟨i₁, hi₁, hmin₁⟩ := exists_famArrival_eq_offer K.N old hI₁ K.G₁ x₁
  obtain ⟨i₂, hi₂, hmin₂⟩ := exists_famArrival_eq_offer K.N old hI₂ H x₂
  have hs := crude_inStrip_vtx_left (by omega : 0 ≤ K.N)
  have ho₁ (y : Vertex 1) : K.D old c y ≤
      (K.G₁ i₁ : EReal) + (stripTime 0 K.N old (vtx 0 i₁) y : EReal) :=
    (min_le_left _ _).trans (famArrival_le_offer _ _ _ hi₁ _)
  have ho₂ (y : Vertex 1) : K.D old c y ≤
      (H i₂ : EReal) + (stripTime 0 K.N old (vtx 0 i₂) y : EReal) :=
    (min_le_right _ _).trans (famArrival_le_offer _ _ _ hi₂ _)
  have hnewDist {x : Vertex 1} (hx : InStrip 0 K.N x)
      (hx' : ‖point x - point p‖ ≤ L * R) : stripTime 0 K.N new p x ≤ ENNReal.ofReal (B * R) := by
    refine (contactDist_le_iff hN new hp hx (by positivity)).mp ?_
    have oldU := hup p x hp hx
    rw [sub_self, norm_zero, zero_add] at oldU
    have hMul := mul_le_mul_of_nonneg_left hx' (show 0 ≤ 2 * A by positivity)
    dsimp [B]
    nlinarith only [oldU, hf p x hp hx, hMul, hR₀, mul_nonneg (zero_le_one.trans hM) hR₀]
  refine ⟨(erase_route_le_of_dist hN hp hf hb hr).trans ?_, ?_⟩
  · apply add_le_add_right
    apply EReal.coe_le_coe_iff.mpr
    dsimp [B]
    have : 0 ≤ A * (2 + 2 * L) * R := by positivity
    nlinarith only [this, hhr, mul_nonneg (zero_le_one.trans hM) hR₀]
  by_cases hfar : T * R < ‖point (vtx 0 i₁) - point p‖ ∧
      T * R < ‖point (vtx 0 i₂) - point p‖
  · let t := (K.D old c p).toReal - M * R
    have hfirst (I : Finset ℤ) (G : ℤ → ℝ)
        (hI : ∀ y, K.D old c y ≤ famArrival K.N old I G y) (i : ℤ) (hi : i ∈ I)
        (z : Vertex 1) (hz : InStrip 0 K.N z) (hzsq : InTestSquare Cs p R z) :
        t ≤ G i + contactDist K.N old (vtx 0 i) z := by
      have hD := StripCompetition.contactD_le_add_dist hN hI₁ old c hz hp
      have hoff := (hI z).trans (famArrival_le_offer _ _ G hi z)
      rw [← StripCompetition.contactD_coe hN hI₁ old c hz, ← contactDist_coe hN old (hs i) hz,
        ← EReal.coe_add, EReal.coe_le_coe_iff] at hoff
      dsimp [t]
      linarith only [hD, hoff, hsq z hz hzsq]
    have hcap₁ {z : Vertex 1} (hz : InStrip 0 K.N z) :=
      erase_min_famArrival_real_eq_of_exterior hN hz hI₁ K.G₁ hout
        (hfirst _ _ (fun _ => min_le_left _ _))
    have hcap₂ {z : Vertex 1} (hz : InStrip 0 K.N z) :=
      erase_min_famArrival_real_eq_of_exterior hN hz hI₂ H hout
        (hfirst _ _ (fun _ => min_le_right _ _))
    have hfar' (z : Vertex 1) (hz : InStrip 0 K.N z) (hzr : T * R < ‖point z - point p‖) :
        (K.D old c p).toReal + 2 * h - contactDist K.N old p z < t := by
      have h₁ := mul_lt_mul_of_pos_left hzr hmδ'
      have h₂ := mul_le_mul_of_nonneg_right hTmul hR₀
      dsimp [t]
      nlinarith only [h₁, h₂, hlower z hz, hhr, hR]
    obtain ⟨w₁, hws₁, hwc₁⟩ := hg _ _ (hs i₁) hx₁
    obtain ⟨w₂, hws₂, hwc₂⟩ := hg _ _ (hs i₂) hx₂
    have hDc₁ : K.D old c x₁ = _ := (min_eq_left htype₁.le).trans hmin₁
    have hDc₂ : K.D old c x₂ = _ := (min_eq_right htype₂.le).trans hmin₂
    have hWT' := mul_le_mul_of_nonneg_right hWT hR₀
    obtain ⟨z₁, hz₁, hzs₁, hzr₁, hzt₁⟩ := erase_prefix_before_square hN hI₁ (hs i₁) hp hx₁ hd₁'
      (hw₁.trans hWT') hfar.1 w₁ hws₁ hwc₁ hDc₁ ho₁ hfar'
    obtain ⟨z₂, hz₂, hzs₂, hzr₂, hzt₂⟩ := erase_prefix_before_square hN hI₁ (hs i₂) hp hx₂ hd₂'
      (hw₂.trans hWT') hfar.2 w₂ hws₂ hwc₂ hDc₂ ho₂ hfar'
    have hst₁ := K.A₁_lt_A₂_of_mem_support old c hi₁ w₁ hws₁ (by rw [hwc₁]; exact hmin₁.symm) htype₁ hz₁
    have hst₂ := K.A₂_lt_A₁_of_mem_support old c hi₂ w₂ hws₂ (by rw [hwc₂]; exact hmin₂.symm) htype₂ hz₂
    have hrL : T * R + 1 ≤ L * R := by
      have hJR := mul_nonneg (show 0 ≤ J by linarith) hR₀
      dsimp [L]
      nlinarith only [hR, hJR]
    refine ⟨⟨z₁, hnewDist hzs₁ (hzr₁.trans hrL), ?_⟩, ⟨z₂, hnewDist hzs₂ (hzr₂.trans hrL), ?_⟩⟩
    · exact erase_strict_famArrival_of_cap hN hI₁ hI₂ K.G₁ H hzs₁ (hcap₁ hzs₁) (hcap₂ hzs₁)
        hst₁ (by
          rw [show famArrival K.N old K.I₁ K.G₁ z₁ = K.D old c z₁ from (min_eq_left hst₁.le).symm]
          exact hzt₁)
    · exact erase_strict_famArrival_of_cap hN hI₂ hI₁ H K.G₁ hzs₂ (hcap₂ hzs₂) (hcap₁ hzs₂)
        hst₂ (by
          rw [show famArrival K.N old K.I₂ H z₂ = K.D old c z₂ from (min_eq_right hst₂.le).symm]
          exact hzt₂)
  · have hnot : ‖point (vtx 0 i₁) - point p‖ ≤ T * R ∨
        ‖point (vtx 0 i₂) - point p‖ ≤ T * R := by simpa only [not_and_or, not_lt] using hfar
    rcases hstarts.2 with ⟨hIa, hIeq, hmono⟩ | ⟨_, hIa, hIb⟩
    · rw [hIeq, hIa] at hi₂
      rw [hIa] at hi₁
      obtain ⟨i₀, hi₀, hnear⟩ : ∃ i₀ ∈ Finset.Icc a b, ‖point (vtx 0 i₀) - point p‖ ≤ T * R :=
        hnot.elim (fun h => ⟨i₁, hi₁, h⟩) (fun h => ⟨i₂, hi₂, h⟩)
      have hi₀₁ : i₀ ∈ K.I₁ := hIa ▸ hi₀
      have hi₀₂ : i₀ ∈ K.I₂ := hIeq ▸ hi₀₁
      have hord {x : Vertex 1} {i : ℤ} {I : Finset ℤ} {G : ℤ → ℝ}
          (hi₀I : i₀ ∈ I) (hx : InStrip 0 K.N x) (hxr : ‖point x - point p‖ ≤ W * R)
          (hG : |G i - G i₀| ≤ (V - κ) * |(i : ℝ) - i₀|)
          (hmin : famArrival K.N old I G x =
            (G i : EReal) + (stripTime 0 K.N old (vtx 0 i) x : EReal)) :
          |(i : ℝ) - i₀| ≤ Q * R := by
        have hmin' := famArrival_le_offer K.N old G hi₀I x
        rw [hmin, ← contactDist_coe hN old (hs i) hx, ← contactDist_coe hN old (hs i₀) hx,
          ← EReal.coe_add, ← EReal.coe_add, EReal.coe_le_coe_iff] at hmin'
        have hu : contactDist K.N old (vtx 0 i₀) x ≤ U * R := by
          have h := mul_le_mul_of_nonneg_left (add_le_add hnear hxr) (show 0 ≤ 2 * A by positivity)
          dsimp [U]
          nlinarith only [hup _ _ (hs i₀) hx, h]
        have hlo' := erase_start_ordinate_le (μ := μ) hδ (by linarith only [hδκ, hδ])
          hxr hnear hG hmin' hu (hlo _ _ (hs i) hx)
        have hQeq : κ * (2 * (U + (V + X + δ) * (W + T) + 2 * δ) / κ) =
            2 * (U + (V + X + δ) * (W + T) + 2 * δ) := by field_simp
        apply le_of_mul_le_mul_left _ hκ
        change _ ≤ κ * (Q * R)
        rw [← mul_assoc, show κ * Q = _ from hQeq]
        change _ ≤ (2 * (U + (V + X + δ) * (W + T) + 2 * δ)) * R
        change κ / 2 * |(i : ℝ) - i₀| ≤ (U + (V + X + δ) * (W + T) + 2 * δ) * R at hlo'
        linarith only [hlo']
      have hpref₁ : K.G₁ i₁ < H i₁ := by
        by_contra! h
        have ha := famArrival_le_offer K.N old H (show i₁ ∈ K.I₂ by rwa [hIeq, hIa]) x₁
        exact htype₁.not_ge (ha.trans ((add_le_add_left (EReal.coe_le_coe_iff.mpr h) _).trans_eq hmin₁.symm))
      have hpref₂ : H i₂ < K.G₁ i₂ := by
        by_contra! h
        have ha := famArrival_le_offer K.N old K.G₁ (show i₂ ∈ K.I₁ by rwa [hIa]) x₂
        exact htype₂.not_ge (ha.trans ((add_le_add_left (EReal.coe_le_coe_iff.mpr h) _).trans_eq hmin₂.symm))
      have hmono' : StrictMonoOn (fun i => K.G₁ i - H i) (↑(Finset.Icc a b) : Set ℤ) := by
        rw [← hIa]
        intro i hi j hj hij
        dsimp [H]
        linarith only [hmono hi hj hij]
      obtain ⟨x, y, hx, hy, hxR, hyR, hxy₁, hxy₂⟩ := erase_near_witnesses hN hR hδ hκ hδκ
        hJ hJT hJQ hJM hG₁ hH hmono' hi₀ hi₁ hi₂ hnear
        (hord hi₀₁ hx₁ hw₁ (hG₁ i₁ i₀) hmin₁) (hord hi₀₂ hx₂ hw₂ (hH i₂ i₀) hmin₂)
        hpref₁ hpref₂ hend (fun i j => hb _ _ (hs i) (hs j)) (fun i j => hlo _ _ (hs i) (hs j))
      have hL' : (T + J + 1) * R = L * R := by dsimp [L]; ring
      rw [hL'] at hxR hyR
      have hxy₁' : K.A₁ new x < K.A₂ new c x := by
        change famArrival K.N new K.I₁ K.G₁ x < famArrival K.N new K.I₂ H x
        rw [hIeq, hIa]
        exact hxy₁
      have hxy₂' : K.A₂ new c y < K.A₁ new y := by
        change famArrival K.N new K.I₂ H y < famArrival K.N new K.I₁ K.G₁ y
        rw [hIeq, hIa]
        exact hxy₂
      exact ⟨⟨x, hnewDist hx hxR, hxy₁'⟩, ⟨y, hnewDist hy hyR, hxy₂'⟩⟩
    · exfalso
      have hTL := mul_le_mul_of_nonneg_right (show T ≤ L by dsimp [L]; linarith) hR₀
      rw [hIa, Finset.mem_singleton] at hi₁
      rw [hIb, Finset.mem_singleton] at hi₂
      exact hend (hnot.elim (fun h => Or.inl (by rw [← hi₁, norm_sub_rev]; exact h.trans hTL))
        (fun h => Or.inr (by rw [← hi₂, norm_sub_rev]; exact h.trans hTL)))

end FPPLattice
