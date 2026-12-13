module

public import FPPFluctuations.Lattice.Erase.Defs
import FPPFluctuations.Lattice.Strip.PassageTime
import FPPFluctuations.Lattice.Strip.Geometry
import CurvatureVariance.Infra.FPP.Walks

/-! Replacing the segment between the first and last visits to a square. -/

public section

open scoped NNReal ENNReal

namespace FPPLattice

open CurvatureVariance CurvatureVariance.Infra.FPP SimpleGraph

private theorem erase_walkCost_congr_of_darts {Cs R : ℝ} {p x y : Vertex 1}
    {old new : Config 1}
    (hout : ∀ e ∉ apertureTestEdges Cs p R, old e = new e)
    (γ : (latticeGraph 1).Walk x y)
    (hγ : ∀ d ∈ γ.darts, ¬ InTestSquare Cs p R d.fst) :
    walkCost old γ = walkCost new γ := by
  apply walkCost_congr
  intro e he
  rw [Walk.edges, List.mem_map] at he
  obtain ⟨d, hd, heq⟩ := he
  apply hout
  intro he
  exact hγ d hd (he d.fst (heq ▸ Sym2.mem_mk_left _ _))

private theorem erase_exists_first_visit (S : Vertex 1 → Prop) {x y : Vertex 1}
    (γ : (latticeGraph 1).Walk x y) (h : ∃ z ∈ γ.support, S z) :
    ∃ z, S z ∧ ∃ (pre : (latticeGraph 1).Walk x z) (post : (latticeGraph 1).Walk z y),
      pre.append post = γ ∧ ∀ d ∈ pre.darts, ¬ S d.fst := by
  classical
  induction γ with
  | nil =>
    obtain ⟨z, hz, hzS⟩ := h
    simp only [Walk.support_nil, List.mem_singleton] at hz
    subst z
    exact ⟨_, hzS, .nil, .nil, rfl, by simp⟩
  | @cons x u y hadj tail ih =>
    by_cases hx : S x
    · exact ⟨x, hx, .nil, .cons hadj tail, rfl, by simp⟩
    · have htail : ∃ z ∈ tail.support, S z := by
        obtain ⟨z, hz, hzS⟩ := h
        rw [Walk.support_cons, List.mem_cons] at hz
        exact hz.elim (fun h => False.elim (hx (h ▸ hzS))) (fun h => ⟨z, h, hzS⟩)
      obtain ⟨z, hz, pre, post, heq, hpre⟩ := ih htail
      refine ⟨z, hz, .cons hadj pre, post, ?_, ?_⟩
      · rw [Walk.cons_append, heq]
      · intro d hd
        rw [Walk.darts_cons, List.mem_cons] at hd
        rcases hd with rfl | hd
        · exact hx
        · exact hpre d hd

private theorem erase_inStrip_of_mem_support {N : ℤ} {x y z : Vertex 1}
    (hx : InStrip 0 N x) (γ : (latticeGraph 1).Walk x y) (hγ : IsStripWalk 0 N γ)
    (hz : z ∈ γ.support) : InStrip 0 N z := by
  induction γ with
  | nil =>
    simp only [Walk.support_nil, List.mem_singleton] at hz
    exact hz ▸ hx
  | @cons x u y hadj tail ih =>
    rw [Walk.support_cons, List.mem_cons] at hz
    rcases hz with rfl | hz
    · exact hx
    · have hu := (hγ ⟨(x, u), hadj⟩ (by rw [Walk.darts_cons]; exact List.mem_cons_self)).1 _
        (Sym2.mem_mk_right _ _)
      exact ih hu (fun d hd => hγ d (List.mem_cons_of_mem _ hd)) hz

/-- A uniform new-field cost for joining pairs inside the square bounds the increase
of every strip distance under replacement of the square coordinates. -/
theorem erase_stripTime_le_add_of_exterior {Cs R : ℝ} {p : Vertex 1} {N : ℤ}
    {old new : Config 1} {M : ℝ≥0∞}
    (hout : ∀ e ∉ apertureTestEdges Cs p R, old e = new e)
    (hnew : ∀ x y, InStrip 0 N x → InStrip 0 N y → InTestSquare Cs p R x →
      InTestSquare Cs p R y → stripTime 0 N new x y ≤ M)
    {x y : Vertex 1} (hx : InStrip 0 N x) :
    stripTime 0 N new x y ≤ stripTime 0 N old x y + M := by
  classical
  change _ ≤ (⨅ (γ : (latticeGraph 1).Walk x y) (_ : IsStripWalk 0 N γ),
    (walkCost old γ : ℝ≥0∞)) + M
  simp only [ENNReal.iInf_add]
  refine le_iInf₂ fun γ hγ => ?_
  by_cases hvis : ∃ z ∈ γ.support, InTestSquare Cs p R z
  · obtain ⟨a, ha, pre, rest, hγeq, hpre⟩ := erase_exists_first_visit _ γ hvis
    have hrest : IsStripWalk 0 N rest := fun d hd =>
      hγ d (by rw [← hγeq, Walk.darts_append]; exact List.mem_append_right _ hd)
    have hpres : IsStripWalk 0 N pre := fun d hd =>
      hγ d (by rw [← hγeq, Walk.darts_append]; exact List.mem_append_left _ hd)
    have has := erase_inStrip_of_mem_support hx pre hpres pre.end_mem_support
    have hvisit : ∃ z ∈ rest.reverse.support, InTestSquare Cs p R z :=
      ⟨a, rest.reverse.end_mem_support, ha⟩
    obtain ⟨b, hb, postRev, midRev, hreq, hpost⟩ := erase_exists_first_visit _ rest.reverse hvisit
    have hpostS : IsStripWalk 0 N postRev := fun d hd => hrest.reverse d
      (by rw [← hreq, Walk.darts_append]; exact List.mem_append_left _ hd)
    have hbrest : b ∈ rest.support := by
      have hb' : b ∈ rest.reverse.support := by
        rw [← hreq, Walk.mem_support_append_iff]
        exact Or.inr midRev.start_mem_support
      simpa only [Walk.support_reverse, List.mem_reverse] using hb'
    have hbs := erase_inStrip_of_mem_support has rest hrest hbrest
    have hpreCost := erase_walkCost_congr_of_darts hout pre hpre
    have hpostCost := erase_walkCost_congr_of_darts hout postRev hpost
    have hcost : (walkCost old pre : ℝ≥0∞) + (walkCost old postRev : ℝ≥0∞) ≤
        (walkCost old γ : ℝ≥0∞) := by
      have hrestCost : walkCost old rest = walkCost old postRev + walkCost old midRev := by
        rw [← walkCost_reverse old rest, ← hreq, walkCost_append]
      rw [← hγeq, walkCost_append, hrestCost, ENNReal.coe_add, ENNReal.coe_add, ← add_assoc]
      exact le_self_add
    calc
      _ ≤ stripTime 0 N new x a + stripTime 0 N new a y := stripTime_triangle _ _ _ _ _ _
      _ ≤ (walkCost new pre : ℝ≥0∞) + (stripTime 0 N new a b + (walkCost new postRev : ℝ≥0∞)) :=
        add_le_add (stripTime_le_walkCost _ _ _ _ hpres)
          ((stripTime_triangle _ _ _ _ _ _).trans (add_le_add_right
            (by simpa only [walkCost_reverse] using (stripTime_le_walkCost _ _ new _ hpostS.reverse)) _))
      _ ≤ (walkCost old pre : ℝ≥0∞) + (M + (walkCost old postRev : ℝ≥0∞)) := by
        rw [← hpreCost, ← hpostCost]
        exact add_le_add_right (add_le_add_left (hnew a b has hbs ha hb) _) _
      _ ≤ _ := by
        rw [add_comm M, ← add_assoc]
        exact add_le_add_left hcost _
  · have hcost := erase_walkCost_congr_of_darts hout γ fun d hd h =>
        hvis ⟨d.fst, γ.dart_fst_mem_support_of_mem_darts hd, h⟩
    exact (stripTime_le_walkCost _ _ new _ hγ).trans (by rw [← hcost]; exact le_self_add)

/-- Before any square vertex can be reached, all distances agree up to the arrival cutoff. -/
theorem erase_min_stripTime_eq_of_exterior {Cs R : ℝ} {p : Vertex 1} {N : ℤ}
    {old new : Config 1} {M : ℝ≥0∞}
    (hout : ∀ e ∉ apertureTestEdges Cs p R, old e = new e) {x y : Vertex 1}
    (hx : InStrip 0 N x)
    (hfirst : ∀ z, InStrip 0 N z → InTestSquare Cs p R z →
      M ≤ stripTime 0 N old x z) :
    min M (stripTime 0 N new x y) = min M (stripTime 0 N old x y) := by
  classical
  have cap {α β : Config 1} (h : ∀ e ∉ apertureTestEdges Cs p R, α e = β e)
      (hfirst : ∀ z, InStrip 0 N z → InTestSquare Cs p R z → M ≤ stripTime 0 N α x z)
      (y : Vertex 1) : min M (stripTime 0 N α x y) ≤ stripTime 0 N β x y := by
    refine le_iInf₂ fun γ hγ => ?_
    by_cases hvis : ∃ z ∈ γ.support, InTestSquare Cs p R z
    · obtain ⟨z, hz, pre, rest, hγeq, hpre⟩ := erase_exists_first_visit _ γ hvis
      have hpres : IsStripWalk 0 N pre := fun d hd =>
        hγ d (by rw [← hγeq, Walk.darts_append]; exact List.mem_append_left _ hd)
      have hzs := erase_inStrip_of_mem_support hx pre hpres pre.end_mem_support
      have hcost := erase_walkCost_congr_of_darts h pre hpre
      calc
        _ ≤ M := min_le_left _ _
        _ ≤ _ := hfirst z hzs hz
        _ ≤ (walkCost α pre : ℝ≥0∞) := stripTime_le_walkCost _ _ _ _ hpres
        _ ≤ _ := by rw [hcost, ← hγeq, walkCost_append, ENNReal.coe_add]; exact le_self_add
    · have hcost := erase_walkCost_congr_of_darts h γ fun d hd h =>
        hvis ⟨d.fst, γ.dart_fst_mem_support_of_mem_darts hd, h⟩
      rw [← hcost]
      exact (min_le_right _ _).trans (stripTime_le_walkCost _ _ _ _ hγ)
  have hnew z hzs hsq : M ≤ stripTime 0 N new x z :=
    (le_min le_rfl (hfirst z hzs hsq)).trans (cap hout hfirst z)
  exact le_antisymm (le_min (min_le_left _ _) (cap (fun e he => (hout e he).symm) hnew y))
    (le_min (min_le_left _ _) (cap hout hfirst y))


end FPPLattice
