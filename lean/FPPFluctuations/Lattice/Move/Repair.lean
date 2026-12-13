module

public import FPPFluctuations.Lattice.Move.Charge
public import FPPFluctuations.Lattice.Drop.Lower
import FPPFluctuations.Lattice.Move.Copy
import FPPFluctuations.Lattice.Contact.Bounds
import FPPFluctuations.Lattice.Contact.PlanarCosts
import FPPFluctuations.Lattice.Contact.Prefixes
import FPPFluctuations.Lattice.Exploration.Offers
import FPPFluctuations.Lattice.PowTransfer.Copy
import FPPFluctuations.Lattice.Strip.Fields
import FPPFluctuations.Lattice.Strip.Geometry
import FPPFluctuations.Lattice.Strip.PassageTime
import FPPFluctuations.Lattice.ThmD
import CurvatureVariance.Infra.FPP.ConcentrationRestricted
public import CurvatureVariance.Statements.Percolation.BondCriticalProb

/-! Shift the winning path and charge each edge with a different donor to its
initial vertex (lattice.tex, lines 265–278, and aperture.tex, lines 287–294). -/

public section

open CurvatureVariance CurvatureVariance.Infra.FPP CurvatureVariance.Infra.Percolation
open MeasureTheory ProbabilityTheory Filter Set SimpleGraph
open scoped NNReal ENNReal Topology BigOperators

namespace FPPLattice

/-- The unrestricted shifted test minimum, with starts on the whole left face. -/
@[expose] noncomputable def StripCompetition.unrestrictedCost (K : StripCompetition)
    (ω : Config 1) (c : ℝ) : EReal :=
  ⨅ i : ℤ, ⨅ j : ℤ,
    ((min (K.G₁ i) (K.G₂ i + c) : ℝ) : EReal) +
      (stripTime 0 K.N ω (vtx 0 i) (vtx K.N j) : EReal) + (K.F j : EReal)

private theorem apertureMove_walk_cast (ω : Config 1) {u v : Vertex 1}
    (γ : (latticeGraph 1).Walk u v) :
    (((walkCost ω γ : ℝ≥0∞) : EReal)) = ((walkCost ω γ : ℝ) : EReal) := by
  rw [← EReal.coe_ennreal_toReal ENNReal.coe_ne_top, ENNReal.coe_toReal]

private theorem apertureMove_arrival_le (K : StripCompetition) (ω : Config 1) (c : ℝ)
    (typ : Bool) {i : ℤ} (hi : i ∈ (if typ then K.I₁ else K.I₂)) {p : Vertex 1}
    (γ : (latticeGraph 1).Walk (vtx 0 i) p) (hγ : IsStripWalk 0 K.N γ) :
    (if typ then K.A₁ ω p else K.A₂ ω c p) ≤
      (K.offered typ c i : EReal) + ((walkCost ω γ : ℝ) : EReal) := by
  have hd := EReal.coe_ennreal_le_coe_ennreal_iff.mpr (stripTime_le_walkCost 0 K.N ω γ hγ)
  rw [apertureMove_walk_cast] at hd
  cases typ with
  | false =>
    exact (famArrival_le_offer K.N ω (fun k => K.G₂ k + c) hi p).trans (add_le_add_right hd _)
  | true =>
    exact (famArrival_le_offer K.N ω K.G₁ hi p).trans (add_le_add_right hd _)

private theorem apertureMove_D_le_arrival (K : StripCompetition) (ω : Config 1) (c : ℝ)
    (typ : Bool) (p : Vertex 1) :
    K.D ω c p ≤ (if typ then K.A₁ ω p else K.A₂ ω c p) := by
  cases typ
  · exact min_le_right _ _
  · exact min_le_left _ _

private theorem apertureMove_V_le (K : StripCompetition) (ω : Config 1)
    {p : Vertex 1} {j : ℤ} (γ : (latticeGraph 1).Walk p (vtx K.N j))
    (hγ : IsStripWalk 0 K.N γ) :
    K.V ω p ≤ ((walkCost ω γ : ℝ) : EReal) + (K.F j : EReal) := by
  refine (iInf_le _ j : K.V ω p ≤ _).trans ?_
  rw [← apertureMove_walk_cast]
  exact add_le_add_left
    (EReal.coe_ennreal_le_coe_ennreal_iff.mpr (stripTime_le_walkCost 0 K.N ω γ hγ)) _

private theorem apertureMove_on_minimizer (K : StripCompetition) (ω : Config 1) (c : ℝ)
    (typ : Bool) {i j : ℤ} (hi : i ∈ (if typ then K.I₁ else K.I₂))
    (γ : (latticeGraph 1).Walk (vtx 0 i) (vtx K.N j)) (hγ : IsStripWalk 0 K.N γ)
    (hmin : ((K.offered typ c i + (walkCost ω γ : ℝ) + K.F j : ℝ) : EReal) = K.U ω c)
    {p : Vertex 1} (hp : p ∈ γ.support) :
    K.D ω c p + K.V ω p ≤ K.U ω c := by
  classical
  let pre := γ.takeUntil p hp
  let post := γ.dropUntil p hp
  have hpre : IsStripWalk 0 K.N pre := fun d hd => hγ d (γ.darts_takeUntil_subset_darts hp hd)
  have hpost : IsStripWalk 0 K.N post := fun d hd => hγ d (γ.darts_dropUntil_subset_darts hp hd)
  have hs : walkCost ω pre + walkCost ω post = walkCost ω γ := by
    rw [← walkCost_append]
    exact congrArg (walkCost ω) (γ.take_spec hp)
  have hD := (apertureMove_D_le_arrival K ω c typ p).trans
    (apertureMove_arrival_le K ω c typ hi pre hpre)
  refine (add_le_add hD (apertureMove_V_le K ω post hpost)).trans_eq ?_
  simp only [← EReal.coe_add]
  rw [show K.offered typ c i + (walkCost ω pre : ℝ) + ((walkCost ω post : ℝ) + K.F j) =
    K.offered typ c i + ((walkCost ω pre : ℝ) + (walkCost ω post : ℝ)) + K.F j by ring,
    ← NNReal.coe_add, hs, hmin]

private theorem apertureMove_strict (K : StripCompetition) (hN : 2 ≤ K.N)
    (hI₁ : K.I₁.Nonempty) (hI₂ : K.I₂.Nonempty) (ω : Config 1) (c : ℝ)
    (typ : Bool) {i j : ℤ} (hi : i ∈ (if typ then K.I₁ else K.I₂))
    (γ : (latticeGraph 1).Walk (vtx 0 i) (vtx K.N j)) (hγ : IsStripWalk 0 K.N γ)
    (hmin : ((K.offered typ c i + (walkCost ω γ : ℝ) + K.F j : ℝ) : EReal) = K.U ω c)
    (hnt : K.A₁ ω (vtx K.N j) ≠ K.A₂ ω c (vtx K.N j)) :
    ∀ p ∈ γ.support, if typ then K.A₁ ω p < K.A₂ ω c p else K.A₂ ω c p < K.A₁ ω p := by
  let x := vtx K.N j
  have hx : InStrip 0 K.N x := ⟨by change 0 ≤ K.N; omega, le_rfl⟩
  have hV : K.V ω x ≤ (K.F j : EReal) := by
    refine (iInf_le _ j : K.V ω x ≤ _).trans_eq ?_
    change (stripTime 0 K.N ω x x : EReal) + (K.F j : EReal) = _
    rw [stripTime_self, EReal.coe_ennreal_zero, zero_add]
  have hD := (K.U_le_D_add_V hN hI₁ hI₂ ω c hx).trans (add_le_add_right hV _)
  rw [← hmin, EReal.coe_add, EReal.coe_add] at hD
  have hd := (EReal.addLECancellable_coe (K.F j)).add_le_add_iff_right.mp hD
  have ha := apertureMove_arrival_le K ω c typ hi γ hγ
  have heq : (K.offered typ c i : EReal) + ((walkCost ω γ : ℝ) : EReal) =
      (if typ then K.A₁ ω x else K.A₂ ω c x) :=
    le_antisymm (hd.trans (apertureMove_D_le_arrival K ω c typ x)) ha
  have heqD := le_antisymm (apertureMove_D_le_arrival K ω c typ x) (heq ▸ hd)
  rw [← apertureMove_walk_cast] at heq
  intro p hp
  cases typ with
  | false =>
    have hle : K.A₂ ω c x ≤ K.A₁ ω x := heqD.symm.trans_le (min_le_left _ _)
    exact K.A₂_lt_A₁_of_mem_support ω c hi γ hγ heq (hle.lt_of_ne hnt.symm) hp
  | true =>
    have hle : K.A₁ ω x ≤ K.A₂ ω c x := heqD.symm.trans_le (min_le_right _ _)
    exact K.A₁_lt_A₂_of_mem_support ω c hi γ hγ heq (hle.lt_of_ne hnt) hp

private theorem apertureMove_short_connection {N : ℤ} (hN : 2 ≤ N) (ω : Config 1)
    {p z : Vertex 1} (hp : InStrip 0 N p) (hz : InStrip 0 N z)
    (hd : ‖point z - point p‖ ≤ 2) :
    stripTime 0 N ω p z ≤ ENNReal.ofReal (apertureMoveCost N ω p : ℝ) := by
  classical
  obtain ⟨γ, hγ, hpath, hlen⟩ := exists_isStripWalk_isPath_length_le
    (by simpa only [zero_add] using hN) hp hz
  have hlen' : (γ.length : ℝ) ≤ 6 := by
    have hl := stripCompare_l1Norm_le p z
    have hlenR : (γ.length : ℝ) ≤ (l1Norm (z - p) : ℝ) + 2 := by exact_mod_cast hlen
    linarith only [hd, hl, hlenR]
  refine (stripTime_le_walkCost 0 N ω γ hγ).trans ?_
  rw [← ENNReal.ofReal_coe_nnreal]
  apply ENNReal.ofReal_le_ofReal
  rw [walkCost_eq_sum_walkEdgeFinset ω γ hpath, apertureMoveCost,
    NNReal.coe_add, NNReal.coe_one, NNReal.coe_sum]
  refine (Finset.sum_le_sum_of_subset_of_nonneg (t := apertureMoveEdges N p)
    ?_ (fun _ _ _ => NNReal.coe_nonneg _)).trans ?_
  · intro e he
    obtain ⟨d, hd, rfl⟩ := List.mem_map.mp (List.mem_toFinset.mp he)
    apply mem_apertureMoveEdges.mpr
    refine ⟨hγ d hd, fun w hw => ?_⟩
    have hmem : w ∈ γ.support := (Sym2.mem_iff.mp hw).elim
      (fun h => h ▸ γ.dart_fst_mem_support_of_mem_darts hd)
      (fun h => h ▸ γ.dart_snd_mem_support_of_mem_darts hd)
    exact (norm_point_sub_le_length_of_mem γ hmem).trans (hlen'.trans (by norm_num))
  · exact le_add_of_nonneg_left zero_le_one

private theorem apertureMove_adj_vertical (x : Vertex 1) {s : ℤ} (hs : s = 1 ∨ s = -1) :
    (latticeGraph 1).Adj x (x + vtx 0 s) := by
  apply latticeGraph_adj_iff.mpr
  rcases hs with rfl | rfl
  · refine ⟨some 0, true, congrArg (x + ·) ?_⟩
    exact Prod.ext rfl (funext fun j => by have : j = 0 := Subsingleton.elim _ _; subst j; simp [vtx, unitStep])
  · refine ⟨some 0, false, congrArg (x + ·) ?_⟩
    exact Prod.ext rfl (funext fun j => by have : j = 0 := Subsingleton.elim _ _; subst j; simp [vtx, unitStep])

private theorem apertureMove_shift_injective (s : ℤ) (typ : Bool) :
    Function.Injective (shiftDest s typ) := by
  cases typ
  · exact Function.injective_id
  · exact (latticeShift (vtx 0 s)).mapEdgeSet.injective

private theorem apertureMove_donor_pair (s : ℤ) (typ : Bool)
    {e e' : Edge 1} {x y : Vertex 1} (he : e.1 = Sym2.mk x y)
    (hd : shiftDest s (!typ) e' = shiftDest s typ e) :
    let t := if typ then s else -s
    e'.1 = Sym2.mk (x + vtx 0 t) (y + vtx 0 t) := by
  cases typ
  · have hh := congrArg (fun d : Edge 1 => Sym2.map (· + vtx 0 (-s)) d.1) hd
    change Sym2.map (· + vtx 0 (-s)) (Sym2.map (· + vtx 0 s) e'.1) =
      Sym2.map (· + vtx 0 (-s)) e.1 at hh
    have hc (z : Vertex 1) : z + vtx 0 s + vtx 0 (-s) = z :=
      Prod.ext (by simp [vtx]) (funext fun j => by simp [vtx, Pi.add_apply])
    rw [Sym2.map_map, show ((· + vtx 0 (-s)) ∘ (· + vtx 0 s)) = id from funext hc,
      Sym2.map_id, he] at hh
    exact hh
  · exact (congrArg Subtype.val hd).trans
      (by simpa only [ite_true] using powTransfer_shiftDest_pair s true he)

private theorem apertureMove_donor_close {s : ℤ} (hs : s = 1 ∨ s = -1)
    {x y : Vertex 1} (hxy : (latticeGraph 1).Adj x y)
    {z : Vertex 1} (hz : z ∈ Sym2.mk (x + vtx 0 s) (y + vtx 0 s)) :
    ‖point z - point x‖ ≤ 2 := by
  rcases Sym2.mem_iff.mp hz with rfl | rfl
  · exact (norm_point_sub_point_of_adj (apertureMove_adj_vertical x hs).symm).le.trans (by norm_num)
  · refine (norm_sub_le_norm_sub_add_norm_sub _ (point y) _).trans ?_
    rw [norm_point_sub_point_of_adj (apertureMove_adj_vertical y hs).symm,
      norm_point_sub_point_of_adj hxy.symm]
    norm_num

private noncomputable def apertureMoveVertexCharge (K : StripCompetition) (ω : Config 1)
    (c : ℝ) (p : Vertex 1) : ℝ≥0∞ :=
  Set.indicator {z : Vertex 1 | K.IsContact ω c (apertureMoveCost K.N ω z) z}
    (fun z => (apertureMoveCost K.N ω z : ℝ≥0∞)) p

private theorem apertureMove_weight_le_cost (N : ℤ) (ω : Config 1) (p : Vertex 1)
    {e : Edge 1} (he : e ∈ apertureMoveEdges N p) :
    ω e ≤ apertureMoveCost N ω p := by
  classical
  exact (Finset.single_le_sum (f := ω) (fun _ _ => zero_le) he).trans le_add_self

private theorem apertureMove_edge_le (K : StripCompetition) (hN : 2 ≤ K.N)
    (ω ξ : Config 1) (c : ℝ) (typ : Bool) {σ : ℤ} (hσ : σ = 1 ∨ σ = -1)
    {label : Edge 1 → Bool} {p q : Vertex 1} (ha : (latticeGraph 1).Adj p q)
    (hlabel : label (⟨Sym2.mk p q, ha⟩ : Edge 1) = typ)
    (hcopy : ∀ e ∈ stripEdgeSet 0 K.N, ∃ e' ∈ stripEdgeSet 0 K.N,
      shiftDest σ (label e') e' = shiftDest σ (label e) e ∧
        ξ (shiftDest σ (label e) e) = ω e')
    (hwitness : ∀ e ∈ stripEdgeSet 0 K.N, ∃ z ∈ e.val, if label e then
      K.A₁ ω z < K.A₂ ω c z else K.A₂ ω c z < K.A₁ ω z)
    (he : (⟨Sym2.mk p q, ha⟩ : Edge 1) ∈ stripEdgeSet 0 K.N)
    (hp : if typ then K.A₁ ω p < K.A₂ ω c p else K.A₂ ω c p < K.A₁ ω p)
    (hDp : K.D ω c p + K.V ω p ≤ K.U ω c) :
    (ξ (shiftDest σ typ ⟨Sym2.mk p q, ha⟩) : ℝ≥0∞) ≤
      (ω ⟨Sym2.mk p q, ha⟩ : ℝ≥0∞) + apertureMoveVertexCharge K ω c p := by
  let e : Edge 1 := ⟨Sym2.mk p q, ha⟩
  obtain ⟨e', he', hd, hξ⟩ := hcopy e he
  change label e = typ at hlabel
  rw [hlabel] at hd hξ
  change (ξ (shiftDest σ typ e) : ℝ≥0∞) ≤ (ω e : ℝ≥0∞) + _
  rw [hξ]
  by_cases hs : label e' = typ
  · rw [hs] at hd
    rw [apertureMove_shift_injective σ typ hd]
    exact le_self_add
  have hlabel' : label e' = !typ := by
    cases typ <;> cases ht : label e' <;> simp_all
  rw [hlabel'] at hd
  let t := if typ then σ else -σ
  have ht : t = 1 ∨ t = -1 := by
    cases typ <;> rcases hσ with rfl | rfl <;> norm_num [t]
  have hpair : e'.val = Sym2.mk (p + vtx 0 t) (q + vtx 0 t) :=
    apertureMove_donor_pair σ typ (e := e) rfl hd
  obtain ⟨z, hz, hzopp⟩ := hwitness e' he'
  rw [hlabel'] at hzopp
  have hbound (w : Vertex 1) (hw : w ∈ e'.val) : ‖point w - point p‖ ≤ 2 :=
    apertureMove_donor_close ht ha (hpair ▸ hw)
  have he'ball : e' ∈ apertureMoveEdges K.N p :=
    mem_apertureMoveEdges.mpr ⟨he', fun w hw => (hbound w hw).trans (by norm_num)⟩
  have hzdist := apertureMove_short_connection hN ω (he.1 p (Sym2.mem_mk_left _ _))
    (he'.1 z hz) (hbound z hz)
  have hpdist : stripTime 0 K.N ω p p ≤ ENNReal.ofReal (apertureMoveCost K.N ω p : ℝ) := by
    rw [stripTime_self]
    exact zero_le
  have hcontact : K.IsContact ω c (apertureMoveCost K.N ω p : ℝ) p := by
    have hadd : K.U ω c ≤ K.U ω c + ((apertureMoveCost K.N ω p : ℝ) : EReal) := by
      simpa only [add_zero] using add_le_add_right
        (EReal.coe_nonneg.mpr (NNReal.coe_nonneg (apertureMoveCost K.N ω p))) (K.U ω c)
    refine ⟨hDp.trans hadd, ?_⟩
    cases typ
    · exact ⟨⟨z, hzdist, hzopp⟩, ⟨p, hpdist, hp⟩⟩
    · exact ⟨⟨p, hpdist, hp⟩, ⟨z, hzdist, hzopp⟩⟩
  have hcharge : apertureMoveVertexCharge K ω c p = (apertureMoveCost K.N ω p : ℝ≥0∞) := by
    unfold apertureMoveVertexCharge
    apply Set.indicator_of_mem
    exact hcontact
  rw [hcharge]
  exact (ENNReal.coe_le_coe.mpr (apertureMove_weight_le_cost K.N ω p he'ball)).trans le_add_self

private theorem apertureMove_walkCost_le {X : Config 1} (ω : Config 1)
    (w : Vertex 1 → ℝ≥0∞) {x y : Vertex 1} (γ : (latticeGraph 1).Walk x y)
    (hpath : γ.IsPath)
    (hedge : ∀ d ∈ γ.darts, (X ⟨d.edge, d.edge_mem⟩ : ℝ≥0∞) ≤
      (ω ⟨d.edge, d.edge_mem⟩ : ℝ≥0∞) + w d.fst) :
    (walkCost X γ : ℝ≥0∞) ≤ (walkCost ω γ : ℝ≥0∞) + ∑ p ∈ γ.support.toFinset, w p := by
  classical
  induction γ with
  | nil => simp [walkCost]
  | @cons u v z h γ ih =>
    have hu : u ∉ γ.support := (List.nodup_cons.mp hpath.support_nodup).1
    have hu' : u ∉ γ.support.toFinset := fun hmem => hu (List.mem_toFinset.mp hmem)
    have h₁ := hedge ⟨(u, v), h⟩ (by simp)
    have h₂ := ih hpath.of_cons (fun d hd => hedge d (by simp [hd]))
    rw [walkCost_cons, walkCost_cons, ENNReal.coe_add, ENNReal.coe_add, Walk.support_cons,
      List.toFinset_cons, Finset.sum_insert hu']
    calc
      _ ≤ ((ω ⟨Sym2.mk u v, h⟩ : ℝ≥0∞) + w u) +
          ((walkCost ω γ : ℝ≥0∞) + ∑ p ∈ γ.support.toFinset, w p) := add_le_add h₁ h₂
      _ = _ := by ac_rfl

private theorem apertureMove_translate_edge (ξ : Config 1) (σ : ℤ) (typ : Bool) (e : Edge 1) :
    translate (vtx 0 (if typ then σ else 0)) ξ e = ξ (shiftDest σ typ e) := by
  cases typ with
  | false =>
    change translate (vtx 0 0) ξ e = ξ e
    rw [show vtx 0 0 = 0 by rfl, translate_zero]
  | true => rfl

private theorem apertureMove_translate_vtx (n i t : ℤ) : vtx n i + vtx 0 t = vtx n (i + t) :=
  Prod.ext (add_zero _) rfl

private theorem apertureMove_unrestricted_le (K : StripCompetition) (ω ξ : Config 1)
    (c : ℝ) (typ : Bool) (σ : ℤ) {i j : ℤ}
    (γ : (latticeGraph 1).Walk (vtx 0 i) (vtx K.N j)) (hγ : IsStripWalk 0 K.N γ)
    (hcost : (walkCost (translate (vtx 0 (if typ then σ else 0)) ξ) γ : ℝ≥0∞) ≤
      (walkCost ω γ : ℝ≥0∞) + K.moveCharge c ω)
    (hmin : ((K.offered typ c i + (walkCost ω γ : ℝ) + K.F j : ℝ) : EReal) = K.U ω c) :
    K.unrestrictedCost ξ c ≤ K.U ω c + (K.moveCharge c ω : EReal) +
      ((if typ then K.G₁ (i + σ) - K.G₁ i + K.F (j + σ) - K.F j else 0 : ℝ) : EReal) := by
  let t := if typ then σ else 0
  have hdist : stripTime 0 K.N ξ (vtx 0 (i + t)) (vtx K.N (j + t)) ≤
      (walkCost ω γ : ℝ≥0∞) + K.moveCharge c ω := by
    have he := stripTime_translate 0 K.N ξ (vtx 0 t) (vtx 0 i) (vtx K.N j)
    rw [apertureMove_translate_vtx, apertureMove_translate_vtx,
      show (vtx 0 t).1 = 0 from rfl, add_zero, add_zero] at he
    change stripTime 0 K.N (translate (vtx 0 t) ξ) (vtx 0 i) (vtx K.N j) = _ at he
    rw [← he]
    exact (stripTime_le_walkCost 0 K.N (translate (vtx 0 t) ξ) γ hγ).trans hcost
  have hs : min (K.G₁ (i + t)) (K.G₂ (i + t) + c) ≤ K.offered typ c (i + t) := by
    cases typ
    · exact min_le_right _ _
    · exact min_le_left _ _
  refine ((iInf_le _ (i + t)).trans (iInf_le _ (j + t)) :
    K.unrestrictedCost ξ c ≤ _).trans ?_
  refine (add_le_add_left (add_le_add (EReal.coe_le_coe_iff.mpr hs)
    (EReal.coe_ennreal_le_coe_ennreal_iff.mpr hdist)) _).trans_eq ?_
  rw [EReal.coe_ennreal_add, apertureMove_walk_cast, ← hmin]
  have heq : K.offered typ c (i + t) + (walkCost ω γ : ℝ) + K.F (j + t) =
      K.offered typ c i + (walkCost ω γ : ℝ) + K.F j +
        (if typ then K.G₁ (i + σ) - K.G₁ i + K.F (j + σ) - K.F j else 0) := by
    cases typ
    · simp [t]
    · simp only [t, ite_true, StripCompetition.offered]
      ring
  calc
    _ = ((K.offered typ c (i + t) + (walkCost ω γ : ℝ) + K.F (j + t) : ℝ) : EReal) +
        (K.moveCharge c ω : EReal) := by
      simp only [EReal.coe_add]
      ac_rfl
    _ = _ := by rw [heq, EReal.coe_add, add_right_comm]

private theorem apertureMove_offer_eq (N : ℤ) (ω : Config 1) (I : Finset ℤ)
    (G : ℤ → ℝ) (x : Vertex 1) :
    offerTime 0 N ω (I.image (vtx 0)) (fun s => G (s.2 0)) x = famArrival N ω I G x := by
  classical
  apply le_antisymm
  · refine le_iInf₂ fun i hi => ?_
    exact iInf₂_le (vtx 0 i) (Finset.mem_image_of_mem _ hi)
  · refine le_iInf₂ fun v hv => ?_
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hv
    exact famArrival_le_offer N ω G hi x

/-- At almost every lag the copied field pays at most the charge to test any old
minimizer in the new field. -/
theorem ae_exists_apertureMove_coupling (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (_hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hzero : F {0} < ENNReal.ofReal (bondCriticalProb 1)) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (K : StripCompetition) (hN : 2 ≤ K.N)
    (hI₁ : K.I₁.Nonempty) (hI₂ : K.I₂.Nonempty) (σ : ℤ) (hσ : σ = 1 ∨ σ = -1) :
    ∀ᵐ c : ℝ,
      ∃ π : Measure (Config 1 × Config 1), π.map Prod.fst = P ∧ π.map Prod.snd = P ∧
        ∀ᵐ q ∂π, ∀ (typ : Bool) (i j : ℤ), i ∈ (if typ then K.I₁ else K.I₂) →
          ∀ γ : (latticeGraph 1).Walk (vtx 0 i) (vtx K.N j), γ.IsPath → IsStripWalk 0 K.N γ →
          ((K.offered typ c i + (walkCost q.1 γ : ℝ) + K.F j : ℝ) : EReal) = K.U q.1 c →
          K.unrestrictedCost q.2 c ≤ K.U q.1 c + (K.moveCharge c q.1 : EReal) +
            ((if typ then K.G₁ (i + σ) - K.G₁ i + K.F (j + σ) - K.F j else 0 : ℝ) : EReal) := by
  let SA := K.I₁.image (vtx 0)
  let SB := K.I₂.image (vtx 0)
  let oA (x : Vertex 1) := K.G₁ (x.2 0)
  let oB (x : Vertex 1) := K.G₂ (x.2 0)
  have hSA : ∀ s ∈ SA, InStrip 0 K.N s := by
    intro s hs
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hs
    exact ⟨le_rfl, by change 0 ≤ K.N; omega⟩
  have hSB : ∀ s ∈ SB, InStrip 0 K.N s := by
    intro s hs
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hs
    exact ⟨le_rfl, by change 0 ≤ K.N; omega⟩
  have hab : (0 : ℤ) + 2 ≤ K.N := by simpa only [zero_add] using hN
  have hntAE := ae_ae_offerNoTies P hab SA SB (hI₁.image _) (hI₂.image _) hSA hSB oA oB
  have h0 := hzero
  filter_upwards [hntAE] with c hnt
  obtain ⟨π, hfst, hsnd, hcopy⟩ := exists_shift_coupling_eq_of_claim F h0 P hP
    hab SA SB (hI₁.image _) (hI₂.image _) hSA hSB oA (fun x => oB x + c) hσ
  refine ⟨π, hfst, hsnd, ?_⟩
  rw [← hfst] at hnt
  filter_upwards [ae_of_ae_map measurable_fst.aemeasurable hnt, hcopy] with q hnt' hcopy'
    typ i j hi γ hpath hγ hmin
  let label := edgeLabel 0 K.N q.1 SA oA SB (fun x => oB x + c)
  have hA (x : Vertex 1) : offerTime 0 K.N q.1 SA oA x = K.A₁ q.1 x :=
    apertureMove_offer_eq K.N q.1 K.I₁ K.G₁ x
  have hB (x : Vertex 1) : offerTime 0 K.N q.1 SB (fun x => oB x + c) x = K.A₂ q.1 c x :=
    apertureMove_offer_eq K.N q.1 K.I₂ (fun i => K.G₂ i + c) x
  have hne (x : Vertex 1) (hx : InStrip 0 K.N x) : K.A₁ q.1 x ≠ K.A₂ q.1 c x := by
    rw [← hA, ← hB]
    exact hnt' x x hx hx
  have hx : InStrip 0 K.N (vtx K.N j) := ⟨by change 0 ≤ K.N; omega, le_rfl⟩
  have hstrict := apertureMove_strict K hN hI₁ hI₂ q.1 c typ hi γ hγ hmin (hne _ hx)
  have hwitness (e : Edge 1) (he : e ∈ stripEdgeSet 0 K.N) :
      ∃ z ∈ e.val, if label e then K.A₁ q.1 z < K.A₂ q.1 c z
        else K.A₂ q.1 c z < K.A₁ q.1 z := by
    obtain ⟨z, hz, h⟩ := powTransfer_label_witness (e := e) (fun x hx' =>
      hnt' x x (he.1 x hx') (he.1 x hx'))
    rw [hA, hB] at h
    exact ⟨z, hz, h⟩
  apply apertureMove_unrestricted_le K q.1 q.2 c typ σ γ hγ _ hmin
  let w := apertureMoveVertexCharge K q.1 c
  have hsum : (∑ p ∈ γ.support.toFinset, w p) ≤ K.moveCharge c q.1 := ENNReal.sum_le_tsum _
  refine (apertureMove_walkCost_le q.1 w γ hpath ?_).trans (add_le_add_right hsum _)
  intro d hd
  rw [apertureMove_translate_edge]
  have hdf := γ.dart_fst_mem_support_of_mem_darts hd
  have hds := γ.dart_snd_mem_support_of_mem_darts hd
  have hl : label (⟨d.edge, d.edge_mem⟩ : Edge 1) = typ := by
    apply powTransfer_label_eq typ
    intro x hx'
    rw [hA, hB]
    exact (Sym2.mem_iff.mp hx').elim (fun h => h ▸ hstrict _ hdf) (fun h => h ▸ hstrict _ hds)
  exact apertureMove_edge_le K hN q.1 q.2 c typ hσ d.adj hl (hcopy' hnt') hwitness (hγ d hd)
    (hstrict _ hdf) (apertureMove_on_minimizer K q.1 c typ hi γ hγ hmin hdf)

end FPPLattice
