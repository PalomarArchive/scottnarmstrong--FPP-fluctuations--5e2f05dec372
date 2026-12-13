module

public import FPPFluctuations.Curvature.Exchange.YDefs.Frame
import FPPFluctuations.Curvature.Exchange.Sep.Walks
import FPPFluctuations.Curvature.Approach.Defs.Cut
import FPPFluctuations.Curvature.Found.Layers.Walks
import FPPFluctuations.Curvature.Identity.Compact.CutCosts
import CurvatureVariance.Infra.FPP.Walks
import Mathlib.Tactic.Linarith

/-! Exterior comparisons to the original sample's witnesses (pl:4817). -/

public section

namespace FPPCurvature

open CurvatureVariance FPPLattice SimpleGraph

/-- Complete the layer containing a mark and then connect to a later cut using its cut minimum. -/
theorem hit_connect_to_cut (μ : PtNorm 1) (t : ℝ) (L : ℕ) {R P E δ : ℝ}
    (ω : Config 1) (hends : LayerEndsAt μ t L R P E ω) {i j : ℤ} (hij : i + 1 ≤ j)
    (x : Vertex 1) (hx : |(x.1 : ℝ)| ≤ R) (hy : |(x.2 0 : ℝ)| ≤ R)
    (hxl : i * L ≤ x.1) (hxr : x.1 ≤ (i + 1) * L) (y : ℤ) {S : ℝ}
    (hδ : 0 < δ)
    (hcut : cutReduced μ t L ω (i + 1) j
      (round ((x.2 0 : ℝ) + t * ((i + 1) * L - x.1))) y = (S : EReal))
    (htangent : ∀ z, kernelPrice μ t z = tangentLine μ t (deriv (slopeCost μ) t) z) :
    ∃ p : (latticeGraph 1).Walk x (cutSite L j y),
      IsLayeredWalk L i j p ∧ kernelCost μ t ω p ≤ P + S + δ := by
  obtain ⟨p, hp, hpCost, _⟩ := (hends i x hx hy hxl hxr).2
  obtain ⟨q, hq, hqCost⟩ := compact_exists_walk_lt_cutReduced_add μ t ω hcut hδ
  refine ⟨p.append q, hp.append (by omega) hij hq, ?_⟩
  rw [sep_kernelCost_append, sep_kernelCost_eq_reducedCost μ t ω p htangent,
    sep_kernelCost_eq_reducedCost μ t ω q htangent]
  linarith only [hpCost, hqCost]

/-- Connect from an earlier cut to a mark using the cut minimum and the initial end of the
layer containing the mark. -/
theorem hit_connect_from_cut (μ : PtNorm 1) (t : ℝ) (L : ℕ) {R P E δ : ℝ}
    (ω : Config 1) (hends : LayerEndsAt μ t L R P E ω) {i j : ℤ} (hji : j ≤ i)
    (x : Vertex 1) (hx : |(x.1 : ℝ)| ≤ R) (hy : |(x.2 0 : ℝ)| ≤ R)
    (hxl : i * L ≤ x.1) (hxr : x.1 ≤ (i + 1) * L) (y : ℤ) {S : ℝ}
    (hδ : 0 < δ)
    (hcut : cutReduced μ t L ω j i y
      (round ((x.2 0 : ℝ) - t * (x.1 - i * L))) = (S : EReal))
    (htangent : ∀ z, kernelPrice μ t z = tangentLine μ t (deriv (slopeCost μ) t) z) :
    ∃ p : (latticeGraph 1).Walk (cutSite L j y) x,
      IsLayeredWalk L j (i + 1) p ∧ kernelCost μ t ω p ≤ S + P + δ := by
  obtain ⟨p, hp, hpCost⟩ := compact_exists_walk_lt_cutReduced_add μ t ω hcut hδ
  obtain ⟨q, hq, hqCost, _⟩ := (hends i x hx hy hxl hxr).1
  refine ⟨p.append q, hp.append hji (by omega) hq, ?_⟩
  rw [sep_kernelCost_append, sep_kernelCost_eq_reducedCost μ t ω p htangent,
    sep_kernelCost_eq_reducedCost μ t ω q htangent]
  linarith only [hpCost, hqCost]

private theorem hit_append_overlapping_layer {L : ℕ} {a i b : ℤ} {u v w : Vertex 1}
    (p : (latticeGraph 1).Walk u v) (q : (latticeGraph 1).Walk v w)
    (hp : IsLayeredWalk L a (i + 1) p) (hq : IsLayeredWalk L i b q)
    (ha : a ≤ i) (hb : i + 1 ≤ b) :
    IsLayeredWalk L a b (p.append q) := by
  constructor
  · intro d hd
    rw [Walk.darts_append, List.mem_append] at hd
    exact hd.elim ((hp.mono le_rfl hb).1 d) ((hq.mono ha le_rfl).1 d)
  · rw [Walk.darts_append, List.map_append, List.pairwise_append]
    refine ⟨hp.2, hq.2, ?_⟩
    simp only [List.mem_map, forall_exists_index, and_imp]
    rintro _ x hx rfl _ y hy rfl
    exact (Int.lt_add_one_iff.mp (hp.1 x hx).2.2).trans (hq.1 y hy).2.1

/-- A retained ordinary prefix can finish the layer of its endpoint and follow the original
witness to the right. The original level minimum bounds its resulting normalized cost. -/
theorem hit_ordinary_prefix_floor (μ : PtNorm 1) (t : ℝ) {L : ℕ} (hL : 1 ≤ L)
    (pr : LayerProblem) (J : Cls) (o : Site) (z : RSample) (π : Cls → FullWalk L pr.m)
    (hbot : levelMin μ t L pr J (primaryField z) ≠ ⊥)
    (htop : levelMin μ t L pr J (primaryField z) ≠ ⊤)
    {i c y : ℤ} (hi : 0 ≤ i) (hic : i + 1 ≤ c) (hc : c ≤ pr.m)
    (hy : y ∈ pr.grp J) (v : Vertex 1)
    (p : (latticeGraph 1).Walk (cutSite L 0 y) v) (hp : IsLayeredWalk L 0 (i + 1) p)
    (q : (latticeGraph 1).Walk v (cutSite L c (walkCutHeight L c (π J).walk)))
    (hq : IsLayeredWalk L i c q) (E B : ℝ)
    (hcost : kernelCost μ t (primaryField z) q ≤ E)
    (hZ : witZ μ t L pr o z π J c ≤ B) :
    -(E + B) ≤ pr.price J y + (pr.q - deriv (slopeCost μ) t) * (y : ℝ) +
      kernelCost μ t (primaryField z) p - (levelMin μ t L pr J (primaryField z)).toReal +
      witC0 μ t L pr o z π := by
  let ω := primaryField z
  have hc' : 0 ≤ c := by omega
  obtain ⟨l, r, hπ, hl, hr⟩ :=
    exists_append_walkCutHeight hL hc' hc (π J).walk (π J).layered
  let V : FullWalk L pr.m :=
    ⟨y, (π J).y₁, (p.append q).append r,
      (hit_append_overlapping_layer p q hp hq hi hic).append hc' hc hr⟩
  have hv := (sep_real_slack hL μ t pr J ω V hy hbot htop).1
  have hR := sep_witSuffix_append μ t ω (π J) l r hl hr hπ
  unfold witZ at hZ
  change witSuffix μ t L pr ω (π J) c - witC0 μ t L pr o z π ≤ B at hZ
  rw [hR] at hZ
  simp only [sepRealValue, V, sep_kernelCost_append] at hv
  change kernelCost μ t ω q ≤ E at hcost
  change _ ≤ _ + kernelCost μ t ω p - _ + _
  linarith only [hv, hcost, hZ]

/-- The left witness reaches an ordinary retained suffix via a connector in the original field. -/
theorem hit_ordinary_suffix_floor (μ : PtNorm 1) (t : ℝ) {L : ℕ} (hL : 1 ≤ L)
    (pr : LayerProblem) (J : Cls) (o : Site) (z : RSample) (π : Cls → FullWalk L pr.m)
    (hbot : levelMin μ t L pr J (primaryField z) ≠ ⊥)
    (htop : levelMin μ t L pr J (primaryField z) ≠ ⊤)
    (hstart : (π J).y₀ ∈ pr.grp J)
    {i c y : ℤ} (hc : 0 ≤ c) (hci : c ≤ i) (hi : i + 1 ≤ pr.m)
    (v : Vertex 1) (p : (latticeGraph 1).Walk (cutSite L c (walkCutHeight L c (π J).walk)) v)
    (hp : IsLayeredWalk L c (i + 1) p)
    (q : (latticeGraph 1).Walk v (cutSite L pr.m y)) (hq : IsLayeredWalk L i pr.m q)
    (E B : ℝ) (hcost : kernelCost μ t (primaryField z) p ≤ E)
    (hX : witX μ t L pr o z π J c ≤ B) :
    -(E + B) ≤ kernelCost μ t (primaryField z) q -
      (pr.q - deriv (slopeCost μ) t) * (y : ℝ) - witC0 μ t L pr o z π := by
  let ω := primaryField z
  have hc' : c ≤ pr.m := by omega
  obtain ⟨l, r, hπ, hl, hr⟩ :=
    exists_append_walkCutHeight hL hc hc' (π J).walk (π J).layered
  let V : FullWalk L pr.m :=
    ⟨(π J).y₀, y, l.append (p.append q),
      hl.append hc hc' (hit_append_overlapping_layer p q hp hq hci hi)⟩
  have hv := (sep_real_slack hL μ t pr J ω V hstart hbot htop).1
  have hkernel : kernelCost μ t ω ((π J).walk.take (cutIndex L c (π J).walk)) =
      kernelCost μ t ω l := by
    have h := sep_kernelCost_append μ t ω ((π J).walk.take (cutIndex L c (π J).walk))
      ((π J).walk.drop (cutIndex L c (π J).walk))
    rw [Walk.append_take_drop_eq] at h
    have hr' := sep_witSuffix_append μ t ω (π J) l r hl hr hπ
    simp only [witSuffix] at hr'
    have hfull : kernelCost μ t ω (π J).walk = kernelCost μ t ω l + kernelCost μ t ω r := by
      conv_lhs => rw [hπ]
      exact sep_kernelCost_append μ t ω l r
    rw [hfull] at h
    linarith only [h, hr']
  unfold witX witPrefix at hX
  rw [hkernel] at hX
  simp only [sepRealValue, V, sep_kernelCost_append] at hv
  change kernelCost μ t ω p ≤ E at hcost
  change _ ≤ kernelCost μ t ω q - _ - _
  linarith only [hv, hcost, hX]

end FPPCurvature
