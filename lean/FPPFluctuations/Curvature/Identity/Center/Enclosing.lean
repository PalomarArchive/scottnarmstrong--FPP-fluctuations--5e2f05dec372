module

public import FPPFluctuations.Curvature.Identity.Defs.Tests
import Mathlib.Combinatorics.SimpleGraph.Walk.Operations

/-! Transporting the compactness bounds from an enclosing portion to its original walk indices. -/

public section

namespace FPPCurvature

open CurvatureVariance FPPLattice SimpleGraph

private theorem center_take_drop_getVert {x y : Vertex 1} (π : (latticeGraph 1).Walk x y)
    {i j m : ℕ} (him : i ≤ m) (hmj : m ≤ j) :
    ((π.drop i).take (j - i)).getVert (m - i) = π.getVert m := by
  rw [Walk.take_getVert, min_eq_right (by omega), Walk.drop_getVert, Nat.add_sub_of_le him]

private theorem center_take_drop_segmentReduced (μ : PtNorm 1) (t : ℝ) (ω : Config 1)
    {x y : Vertex 1} (π : (latticeGraph 1).Walk x y)
    {i j m m' : ℕ} (him : i ≤ m) (hmm : m ≤ m') (hmj : m' ≤ j) :
    segmentReduced μ t ω ((π.drop i).take (j - i)) (m - i) (m' - i) =
      segmentReduced μ t ω π m m' := by
  rw [segmentReduced, segmentReduced, center_take_drop_getVert π him (hmm.trans hmj),
    center_take_drop_getVert π (him.trans hmm) hmj]
  unfold segmentCost
  rw [Walk.darts_take, Walk.darts_drop, List.drop_take, List.drop_drop, List.take_take]
  rw [show i + (m - i) = m by omega, show m' - i - (m - i) = m' - m by omega,
    min_eq_left (by omega)]

/-- Applying the walk part of l:compact to an enclosing portion gives the three estimates
at any subset of the original walk's indices contained in that portion. -/
theorem center_transfer_compact (μ : PtNorm 1) (t : ℝ) (ω : Config 1)
    {x y o : Vertex 1} (π : (latticeGraph 1).Walk x y) (i j : ℕ) (hj : j ≤ π.length)
    (r L C : ℝ) (OnSide : ℕ → Prop) (hinside : ∀ m, OnSide m → i ≤ m ∧ m ≤ j)
    (hcompact :
      let p := (π.drop i).take (j - i)
      (∀ v ∈ p.support, |scaledY μ t o r v| ≤ C) ∧
      (∀ m m' : ℕ, m ≤ m' → m' ≤ p.length →
        |segmentReduced μ t ω p m m'| ≤ C * scaleR μ r t) ∧
      (∀ m m' : ℕ, m ≤ p.length → m' ≤ p.length → ∀ v : ℝ, v ≤ 1 →
        |scaledU o r (p.getVert m') - scaledU o r (p.getVert m)| ≤ v →
          |scaledY μ t o r (p.getVert m') - scaledY μ t o r (p.getVert m)| ≤
            C * (v + L / r) ^ (1 / 20 : ℝ))) :
    (∀ m, OnSide m → |scaledY μ t o r (π.getVert m)| ≤ C) ∧
    (∀ m m', OnSide m → OnSide m' → m ≤ m' →
      |segmentReduced μ t ω π m m'| ≤ C * scaleR μ r t) ∧
    (∀ m m', OnSide m → OnSide m' → ∀ v : ℝ, v ≤ 1 →
      |scaledU o r (π.getVert m') - scaledU o r (π.getVert m)| ≤ v →
        |scaledY μ t o r (π.getVert m') - scaledY μ t o r (π.getVert m)| ≤
          C * (v + L / r) ^ (1 / 20 : ℝ)) := by
  let p := (π.drop i).take (j - i)
  have hpLen : p.length = j - i := by
    dsimp only [p]
    rw [Walk.take_length, Walk.drop_length, min_eq_left (Nat.sub_le_sub_right hj i)]
  have hpVert (m : ℕ) (hm : OnSide m) : p.getVert (m - i) = π.getVert m :=
    center_take_drop_getVert π (hinside m hm).1 (hinside m hm).2
  obtain ⟨hy, hc, hm⟩ := hcompact
  refine ⟨?_, ?_, ?_⟩
  · intro m h
    rw [← hpVert m h]
    exact hy _ (p.getVert_mem_support _)
  · intro m m' h h' hmm
    have hlen : m' - i ≤ p.length := by
      rw [hpLen]
      exact Nat.sub_le_sub_right (hinside m' h').2 i
    have hc' := hc (m - i) (m' - i) (Nat.sub_le_sub_right hmm i) hlen
    rwa [center_take_drop_segmentReduced μ t ω π (hinside m h).1 hmm (hinside m' h').2] at hc'
  · intro m m' h h' v hv huv
    have hlen (a : ℕ) (ha : OnSide a) : a - i ≤ p.length := by
      rw [hpLen]
      exact Nat.sub_le_sub_right (hinside a ha).2 i
    have hmotion := hm (m - i) (m' - i) (hlen m h) (hlen m' h') v hv
    rw [hpVert m h, hpVert m' h'] at hmotion
    exact hmotion huv

end FPPCurvature
