module

public import FPPFluctuations.Lattice.Drop.Lower
public import FPPFluctuations.Lattice.LocTest.Defs
public import CurvatureVariance.Statements.Weights.IsIIDWeights
public import CurvatureVariance.Statements.TimeConstant.IsTimeConstant
import FPPFluctuations.Lattice.Contact.Bounds
import FPPFluctuations.Lattice.Contact.PlanarCosts
import FPPFluctuations.Lattice.Crude.Balls
import FPPFluctuations.Lattice.Crude.Minima
import FPPFluctuations.Lattice.Crude.Radius
import FPPFluctuations.Lattice.Dirs.Estimates
import FPPFluctuations.Lattice.Strip.Geometry
import FPPFluctuations.Lattice.Strip.PassageTime
import CurvatureVariance.Infra.FPP.Walks
import CurvatureVariance.Infra.FPP.TimeConstantNorm
import Mathlib.Algebra.Order.Floor.Semiring
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
public import CurvatureVariance.Statements.Percolation.BondCriticalProb

/-! Last-arrival labels after a successful drop (lattice.tex, lines 398–425). -/

public section

namespace FPPLattice

open CurvatureVariance CurvatureVariance.Infra.FPP MeasureTheory ProbabilityTheory Filter Set
open SimpleGraph
open scoped NNReal ENNReal

/-- Route allowance m, witness allowance h. -/
@[expose] def StripCompetition.IsContactAt (K : StripCompetition) (ω : Config 1) (c : ℝ)
    (m : ℕ) (h : ℝ) (p : Vertex 1) : Prop :=
  K.D ω c p + K.V ω p ≤ K.U ω c + ((m : ℝ) : EReal) ∧ K.HasStrictWitnesses ω c h p

/-- A center within A l of the last arrival at the given route allowance. The ball clause
records a Euclidean area bound in the modified field. -/
@[expose] def StripCompetition.IsLastContact (K : StripCompetition) (ω : Config 1) (c : ℝ)
    (m : ℕ) (h l A B L : ℝ) (p : Vertex 1) : Prop :=
  K.IsContactAt ω c m h p ∧
    (∀ q : Vertex 1, K.IsContactAt ω c m h q →
      K.D ω c q ≤ K.D ω c p + ((A * l : ℝ) : EReal)) ∧
    (∀ q : Vertex 1, stripTime 0 K.N ω p q ≤ ENNReal.ofReal (B * l) →
      ‖point q - point p‖ ≤ L * l)

theorem StripCompetition.IsContactAt.isContact {K : StripCompetition} {ω : Config 1} {c : ℝ}
    {m : ℕ} {h H : ℝ} {p : Vertex 1} (hp : K.IsContactAt ω c m h p)
    (hm : (m : ℝ) ≤ H) (hh : h ≤ H) :
    K.IsContact ω c H p := by
  obtain ⟨hr, ⟨x, hx, hx'⟩, ⟨y, hy, hy'⟩⟩ := hp
  exact ⟨hr.trans (add_le_add_right (EReal.coe_le_coe_iff.mpr hm) _),
    ⟨x, hx.trans (ENNReal.ofReal_le_ofReal hh), hx'⟩,
    ⟨y, hy.trans (ENNReal.ofReal_le_ofReal hh), hy'⟩⟩

private theorem drop_last_finiteBall {N : ℤ} {old new : Config 1}
    (hball : ∀ x : Vertex 1, ∀ r : ℝ≥0∞, r < ⊤ → {y | stripTime 0 N old x y ≤ r}.Finite)
    {M : ℝ≥0∞} (hM : M < ⊤)
    (hb : ∀ x y, InStrip 0 N x → InStrip 0 N y → stripTime 0 N old x y ≤ stripTime 0 N new x y + M)
    {x : Vertex 1} (hx : InStrip 0 N x) (r : ℝ≥0∞) (hr : r < ⊤) :
    {y | stripTime 0 N new x y ≤ r}.Finite := by
  refine (hball x (r + M) (ENNReal.add_lt_top.mpr ⟨hr, hM⟩)).subset fun y hy => ?_
  exact (hb x y hx (contact_inStrip_of_dist_lt_top hx (hy.trans_lt hr))).trans
    (add_le_add_left hy _)

private theorem drop_last_geodesic {N : ℤ} (hN : 2 ≤ N) (ω : Config 1)
    {x y : Vertex 1} (hx : InStrip 0 N x) (hy : InStrip 0 N y)
    (hball : ∀ r : ℝ≥0∞, r < ⊤ → {z | stripTime 0 N ω x z ≤ r}.Finite) :
    ∃ γ : (latticeGraph 1).Walk x y, IsStripWalk 0 N γ ∧
      (walkCost ω γ : ℝ≥0∞) = stripTime 0 N ω x y := by
  classical
  obtain ⟨w, hw, _, _⟩ := exists_isStripWalk_isPath_length_le (by simpa only [zero_add] using hN) hx hy
  let V := (hball (walkCost ω w) ENNReal.coe_lt_top).toFinset
  let candidates := ((latticeGraph 1).finsetWalkLengthLT V.card x y).filter (IsStripWalk 0 N)
  have hc (γ : (latticeGraph 1).Walk x y) (hγ : IsStripWalk 0 N γ) (hcost : walkCost ω γ ≤ walkCost ω w) :
      γ.bypass ∈ candidates := by
    have hsub : γ.bypass.support.toFinset ⊆ V := by
      intro z hz
      have hzs := List.mem_toFinset.mp hz
      let pre := γ.bypass.takeUntil z hzs
      let post := γ.bypass.dropUntil z hzs
      have hp : IsStripWalk 0 N pre := fun d hd =>
        hγ.bypass d (γ.bypass.darts_takeUntil_subset_darts hzs hd)
      have hs : pre.append post = γ.bypass := γ.bypass.take_spec hzs
      have hcost' : walkCost ω pre ≤ walkCost ω γ.bypass := by
        rw [← hs, walkCost_append]
        exact le_self_add
      change z ∈ (hball (walkCost ω w) ENNReal.coe_lt_top).toFinset
      rw [Set.Finite.mem_toFinset]
      exact (stripTime_le_walkCost _ _ _ _ hp).trans
        (ENNReal.coe_le_coe.mpr (hcost'.trans ((walkCost_bypass_le ω γ).trans hcost)))
    have hlen := Finset.card_le_card hsub
    rw [List.toFinset_card_of_nodup γ.bypass_isPath.support_nodup, Walk.length_support] at hlen
    exact Finset.mem_filter.mpr ⟨mem_finsetWalkLengthLT_iff.mpr (Nat.lt_of_succ_le hlen), hγ.bypass⟩
  have hw' := hc w hw le_rfl
  obtain ⟨γ, hγ, hmin⟩ := candidates.exists_min_image (walkCost ω) ⟨_, hw'⟩
  have hγs := (Finset.mem_filter.mp hγ).2
  refine ⟨γ, hγs, le_antisymm (le_iInf₂ fun δ hδ => ?_) (stripTime_le_walkCost _ _ _ _ hγs)⟩
  apply ENNReal.coe_le_coe.mpr
  by_cases hd : walkCost ω δ ≤ walkCost ω w
  · exact (hmin _ (hc δ hδ hd)).trans (walkCost_bypass_le ω δ)
  · exact (hmin _ hw').trans ((walkCost_bypass_le ω w).trans (le_of_not_ge hd))

private theorem drop_last_dist_le {N : ℤ} (hN : 2 ≤ N) {old new : Config 1}
    {M : ℝ} (hM : 0 ≤ M) {x y : Vertex 1} (hx : InStrip 0 N x) (hy : InStrip 0 N y)
    (hb : stripTime 0 N old x y ≤ stripTime 0 N new x y + ENNReal.ofReal M) :
    contactDist N old x y ≤ contactDist N new x y + M := by
  rw [← EReal.coe_le_coe_iff, EReal.coe_add, contactDist_coe hN old hx hy,
    contactDist_coe hN new hx hy, ← max_eq_left hM, ← EReal.coe_ennreal_ofReal]
  rw [← EReal.coe_ennreal_add]
  exact EReal.coe_ennreal_le_coe_ennreal_iff.mpr hb

private theorem drop_last_term (K : StripCompetition) (hN : 2 ≤ K.N) {old new : Config 1}
    {M : ℝ} (hM : 0 ≤ M) {x : Vertex 1} (hx : InStrip 0 K.N x)
    (hv : ((K.V old x).toReal : EReal) = K.V old x)
    (hb : ∀ y, InStrip 0 K.N y → stripTime 0 K.N old x y ≤ stripTime 0 K.N new x y + ENNReal.ofReal M) :
    ((K.V new x).toReal : EReal) = K.V new x ∧
      (K.V old x).toReal ≤ (K.V new x).toReal + M := by
  have hj (j : ℤ) := crude_inStrip_vtx_right (by omega : 0 ≤ K.N) j
  have hl : (((K.V old x).toReal - M : ℝ) : EReal) ≤ K.V new x := by
    refine le_iInf fun j => ?_
    have h := iInf_le
      (fun j => (stripTime 0 K.N old x (vtx K.N j) : EReal) + (K.F j : EReal)) j
    rw [← contactDist_coe hN old hx (hj j), ← EReal.coe_add] at h
    change K.V old x ≤ _ at h
    rw [← hv, EReal.coe_le_coe_iff] at h
    rw [← contactDist_coe hN new hx (hj j), ← EReal.coe_add, EReal.coe_le_coe_iff]
    linarith only [h, drop_last_dist_le hN hM hx (hj j) (hb _ (hj j))]
  have hu : K.V new x < ⊤ := by
    refine (iInf_le _ 0 : K.V new x ≤ _).trans_lt ?_
    rw [← contactDist_coe hN new hx (hj 0), ← EReal.coe_add]
    exact EReal.coe_lt_top _
  have he := EReal.coe_toReal hu.ne (ne_bot_of_le_ne_bot (EReal.coe_ne_bot _) hl)
  rw [← he, EReal.coe_le_coe_iff] at hl
  exact ⟨he, by linarith only [hl]⟩

private theorem drop_last_term_walk (K : StripCompetition) (hN : 2 ≤ K.N) (ω : Config 1)
    {x : Vertex 1} (hx : InStrip 0 K.N x)
    (hv : ((K.V ω x).toReal : EReal) = K.V ω x) {h : ℝ} (hh : 0 < h) :
    ∃ (j : ℤ) (w : (latticeGraph 1).Walk x (vtx K.N j)),
      IsStripWalk 0 K.N w ∧ (walkCost ω w : ℝ) + K.F j < (K.V ω x).toReal + h := by
  let T := (K.V ω x).toReal + h
  have hlt : K.V ω x < (T : EReal) := by
    rw [← hv, EReal.coe_lt_coe_iff]
    exact lt_add_of_pos_right _ hh
  have hj : ∃ j : ℤ, (stripTime 0 K.N ω x (vtx K.N j) : EReal) + (K.F j : EReal) < (T : EReal) := by
    by_contra! h
    exact hlt.not_ge (le_iInf h)
  obtain ⟨j, hj⟩ := hj
  have hs := crude_inStrip_vtx_right (by omega : 0 ≤ K.N) j
  rw [← contactDist_coe hN ω hx hs, ← EReal.coe_add, EReal.coe_lt_coe_iff] at hj
  have hT : 0 < T - K.F j := by
    have := ENNReal.toReal_nonneg (a := stripTime 0 K.N ω x (vtx K.N j))
    change 0 ≤ contactDist K.N ω x (vtx K.N j) at this
    linarith only [this, hj]
  have hdist : stripTime 0 K.N ω x (vtx K.N j) < ENNReal.ofReal (T - K.F j) := by
    rw [← ENNReal.toReal_lt_toReal (contact_stripTime_lt_top hN ω hx hs).ne ENNReal.ofReal_ne_top,
      ENNReal.toReal_ofReal hT.le]
    change contactDist K.N ω x (vtx K.N j) < _
    linarith only [hj]
  have hex : ∃ w : (latticeGraph 1).Walk x (vtx K.N j), IsStripWalk 0 K.N w ∧
      (walkCost ω w : ℝ≥0∞) < ENNReal.ofReal (T - K.F j) := by
    by_contra! hn
    exact hdist.not_ge (le_iInf₂ hn)
  obtain ⟨w, hw, hc⟩ := hex
  rw [← ENNReal.toReal_lt_toReal ENNReal.coe_ne_top ENNReal.ofReal_ne_top,
    ENNReal.coe_toReal, ENNReal.toReal_ofReal hT.le] at hc
  exact ⟨j, w, hw, by linarith only [hc]⟩

private theorem drop_last_prefix (K : StripCompetition) (hN : 2 ≤ K.N)
    (h₁ : K.I₁.Nonempty) (h₂ : K.I₂.Nonempty) (ω : Config 1) (c : ℝ) (typ : Bool)
    {x : Vertex 1}
    (hstrict : if typ then K.A₂ ω c x < K.A₁ ω x else K.A₁ ω x < K.A₂ ω c x)
    (hgeo : ∀ y, InStrip 0 K.N y → ∃ γ : (latticeGraph 1).Walk y x,
      IsStripWalk 0 K.N γ ∧ (walkCost ω γ : ℝ≥0∞) = stripTime 0 K.N ω y x) :
    ∃ (i : ℤ) (_ : i ∈ if typ then K.I₂ else K.I₁)
      (γ : (latticeGraph 1).Walk (vtx 0 i) x),
      IsStripWalk 0 K.N γ ∧
      ((K.offered (!typ) c i + (walkCost ω γ : ℝ) : ℝ) : EReal) = K.D ω c x := by
  have haux {I : Finset ℤ} (hI : I.Nonempty) (G : ℤ → ℝ) :
      ∃ (i : ℤ) (_ : i ∈ I) (γ : (latticeGraph 1).Walk (vtx 0 i) x),
        IsStripWalk 0 K.N γ ∧
        ((G i + (walkCost ω γ : ℝ) : ℝ) : EReal) = famArrival K.N ω I G x := by
    obtain ⟨i, hi, he⟩ := exists_famArrival_eq_offer K.N ω hI G x
    obtain ⟨γ, hγ, hcost⟩ := hgeo _ (crude_inStrip_vtx_left (by omega) i)
    refine ⟨i, hi, γ, hγ, ?_⟩
    rw [he, ← hcost, EReal.coe_add, EReal.coe_nnreal_eq_coe_real]
  cases typ
  · rw [StripCompetition.D, min_eq_left hstrict.le]
    exact haux h₁ K.G₁
  · rw [StripCompetition.D, min_eq_right hstrict.le]
    exact haux h₂ (fun i => K.G₂ i + c)

private theorem drop_last_U_le_walk (K : StripCompetition) (ω : Config 1) (c : ℝ) (typ : Bool)
    {i j : ℤ} (hi : i ∈ if typ then K.I₂ else K.I₁)
    (w : (latticeGraph 1).Walk (vtx 0 i) (vtx K.N j)) (hw : IsStripWalk 0 K.N w) :
    K.U ω c ≤ ((K.offered (!typ) c i + (walkCost ω w : ℝ) + K.F j : ℝ) : EReal) := by
  rw [EReal.coe_add, EReal.coe_add, ← EReal.coe_nnreal_eq_coe_real]
  have hd := EReal.coe_ennreal_le_coe_ennreal_iff.mpr (stripTime_le_walkCost _ _ ω w hw)
  cases typ
  · exact (min_le_left _ _).trans ((iInf₂_le_of_le i hi (iInf_le _ j)).trans
      (add_le_add_left (add_le_add_right hd _) _))
  · exact (min_le_right _ _).trans ((iInf₂_le_of_le i hi (iInf_le _ j)).trans
      (add_le_add_left (add_le_add_right hd _) _))

private theorem drop_last_arrival_bound (K : StripCompetition) {old new : Config 1}
    (hN : 2 ≤ K.N) (h₁ : K.I₁.Nonempty) (h₂ : K.I₂.Nonempty)
    {c h l B u : ℝ} (hh : 0 < h) {p : Vertex 1} (hp : InStrip 0 K.N p)
    (hu : K.U old c = (u : EReal)) (hD : K.D new c p = K.D old c p)
    (hv : ∀ x, InStrip 0 K.N x → ((K.V old x).toReal : EReal) = K.V old x)
    (hv' : ∀ x, InStrip 0 K.N x → ((K.V new x).toReal : EReal) = K.V new x)
    (hlocal : ∀ z, InStrip 0 K.N z → (∃ e : Edge 1, z ∈ (e : Sym2 (Vertex 1)) ∧ new e ≠ old e) →
      (K.V old p).toReal + h ≤ (K.V new z).toReal + B * l)
    (typ : Bool)
    (hprefix : ∀ (i : ℤ) (_ : i ∈ if typ then K.I₂ else K.I₁) (x : Vertex 1)
      (γ : (latticeGraph 1).Walk (vtx 0 i) x), IsStripWalk 0 K.N γ →
      (if typ then K.A₂ new c x < K.A₁ new x else K.A₁ new x < K.A₂ new c x) →
      ((K.offered (!typ) c i + (walkCost new γ : ℝ) : ℝ) : EReal) = K.D new c x →
      ∀ e : Edge 1, (e : Sym2 (Vertex 1)) ∈ γ.edges → new e = old e)
    (hgeo : ∀ y x, InStrip 0 K.N y → InStrip 0 K.N x →
      ∃ γ : (latticeGraph 1).Walk y x, IsStripWalk 0 K.N γ ∧
        (walkCost new γ : ℝ≥0∞) = stripTime 0 K.N new y x)
    {q : Vertex 1} (hq : InStrip 0 K.N q) (hw : K.HasStrictWitnesses new c h q)
    (hr : (K.D new c q).toReal + (K.V new q).toReal ≤ u - 5 * h) :
    K.D new c q ≤ K.D new c p + ((B * l : ℝ) : EReal) := by
  obtain ⟨x, hqx, hstrict⟩ : ∃ x : Vertex 1, stripTime 0 K.N new q x ≤ ENNReal.ofReal h ∧
      (if typ then K.A₂ new c x < K.A₁ new x else K.A₁ new x < K.A₂ new c x) := by
    cases typ
    · exact hw.1
    · exact hw.2
  have hx := contact_inStrip_of_dist_lt_top hq (hqx.trans_lt ENNReal.ofReal_lt_top)
  have hd := (contactDist_le_iff hN new hq hx hh.le).mpr hqx
  have hdx := StripCompetition.contactD_le_add_dist (K := K) hN h₁ new c hq hx
  have hdq := StripCompetition.contactD_le_add_dist (K := K) hN h₁ new c hx hq
  rw [contactDist_symm K.N new x q] at hdq
  have hV := K.V_le_V_add hN new hx hq
  rw [← hv' x hx, ← hv' q hq, ← contactDist_coe hN new hx hq,
    ← EReal.coe_add, EReal.coe_le_coe_iff, contactDist_symm K.N new x q] at hV
  obtain ⟨i, hi, γ, hγ, hγeq⟩ :=
    drop_last_prefix K hN h₁ h₂ new c typ hstrict (fun y hy => hgeo y x hy hx)
  obtain ⟨j, w, hws, hcost⟩ := drop_last_term_walk K hN new hx (hv' x hx) hh
  have hγr := congrArg EReal.toReal hγeq
  rw [EReal.toReal_coe] at hγr
  have hroute : K.offered (!typ) c i + (walkCost new γ : ℝ) +
      (walkCost new w : ℝ) + K.F j < u := by
    linarith only [hγr, hr, hdx, hd, hV, hcost, hh]
  have hγunch := walkCost_congr new γ (hprefix i hi x γ hγ hstrict hγeq)
  have hchanged : ∃ e : Edge 1, (e : Sym2 (Vertex 1)) ∈ w.edges ∧ new e ≠ old e := by
    by_contra! h
    have hu' := drop_last_U_le_walk K old c typ hi (γ.append w) (hγ.append hws)
    rw [hu, EReal.coe_le_coe_iff, walkCost_append, NNReal.coe_add, ← hγunch,
      ← walkCost_congr new w h] at hu'
    linarith only [hu', hroute]
  obtain ⟨z, y, hadj, pre, post, hwe, _, hne⟩ := drop_exists_first_changed w hchanged
  let tail := post.cons hadj
  have htail : IsStripWalk 0 K.N tail := fun d hd =>
    hws d (by rw [hwe, Walk.darts_append]; exact List.mem_append_right _ hd)
  have hzs : InStrip 0 K.N z := by
    apply contact_support_inStrip w hws hx
    rw [hwe, Walk.mem_support_append_iff]
    exact Or.inl pre.end_mem_support
  have hnear := hlocal z hzs ⟨⟨s(z, y), hadj⟩, Sym2.mem_mk_left _ _, hne⟩
  have htailcost := crude_termCost_le_walkCost K.N new K.F tail htail
  change K.V new z ≤ _ at htailcost
  rw [← hv' z hzs, EReal.coe_le_coe_iff] at htailcost
  have hcosteq : (walkCost new w : ℝ) = (walkCost new pre : ℝ) + (walkCost new tail : ℝ) := by
    change _ = _ + (walkCost new (post.cons hadj) : ℝ)
    rw [hwe, walkCost_append, NNReal.coe_add]
  have hold := K.U_le_D_add_V hN h₁ h₂ old c hp
  rw [hu, ← K.contactD_coe hN h₁ old c hp, ← hv p hp, ← EReal.coe_add, EReal.coe_le_coe_iff,
    ← hD] at hold
  rw [← K.contactD_coe hN h₁ new c hq, ← K.contactD_coe hN h₁ new c hp,
    ← EReal.coe_add, EReal.coe_le_coe_iff]
  linarith only [htailcost, hcosteq, hγr, hroute, hdq, hd, hold, hnear,
    NNReal.coe_nonneg (walkCost new pre)]

private theorem drop_last_allowance {d v u u' h M : ℝ} (hh : 1 ≤ h)
    (hl : u' ≤ d + v) (hg : d + v ≤ u - 20 * h) (hb : u ≤ u' + M) :
    ∃ m : ℕ, (m : ℝ) ≤ M ∧ d + v ≤ u' + m ∧ u' + m ≤ u - 5 * h := by
  have hpos : 0 ≤ u - u' - 5 * h := by linarith only [hh, hl, hg]
  let m := ⌊u - u' - 5 * h⌋₊
  have hm := Nat.floor_le hpos
  have hm' := Nat.lt_floor_add_one (u - u' - 5 * h)
  exact ⟨m, by linarith only [hm, hb, hh], by linarith only [hm', hg, hh],
    by linarith only [hm]⟩

/-- A successful drop places its center within a bounded time of the last contact. -/
theorem exists_isLastContact_of_apertureDrop_gain (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hzero : F {0} < ENNReal.ofReal (bondCriticalProb 1)) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ)
    (κ : ℝ) (hκ : 0 < κ) (v : ℝ≥0) (θ aS C c₁ Cs A : ℝ)
    (hθ : 0 < θ) (haS : 1 / 2 < aS) (haS₁ : aS < 0.6)
    (hC : 0 < C) (hc₁ : 0 < c₁) (hCs : 0 < Cs) (hA : 1 ≤ A) :
    ∃ B L l₀ : ℝ, 1 ≤ B ∧ 1 ≤ L ∧ 1 ≤ l₀ ∧ ∀ (K : StripCompetition),
      2 ≤ K.N → K.I₁.Nonempty → K.I₂.Nonempty →
      (∀ j k : ℤ, |K.F j - K.F k| ≤ (μ.1 (pt2 0 1) - κ) * |(j : ℝ) - k|) →
      ∀ᵐ ω ∂P, ∀ (c h l : ℝ) (p : Vertex 1), l₀ ≤ l → 1 ≤ h → h ≤ l →
        K.IsContact ω c h p → RegAbove μ v θ aS C c₁ Cs K.N p l ω →
        OfferNoTies 0 K.N ω (K.I₁.image (vtx 0)) (fun x => K.G₁ (vtxY x))
          (K.I₂.image (vtx 0)) (fun x => K.G₂ (vtxY x) + c) →
        ∀ (S : Finset (Edge 1)) (ε : ℝ) (typ : Bool) (q : (S → unitInterval) × (S → ℝ≥0)),
          (∀ e ∈ S, ∀ x ∈ (e : Sym2 (Vertex 1)), ‖point x - point p‖ ≤ 3 * l) →
          let ω' := K.dropConfig S ε ω c typ q
          K.D ω' c p = K.D ω c p → K.HasStrictWitnesses ω' c h p →
          K.U ω c ≤ K.U ω' c + ((A * l : ℝ) : EReal) →
          (∀ x y : Vertex 1, InStrip 0 K.N x → InStrip 0 K.N y →
            stripTime 0 K.N ω x y ≤ stripTime 0 K.N ω' x y + ENNReal.ofReal (A * l)) →
          K.D ω' c p + K.V ω' p ≤ K.U ω c - ((20 * h : ℝ) : EReal) →
          ∃ m : ℕ, (m : ℝ) ≤ A * l ∧
            K.IsLastContact ω' c m h l B ((B + 10 * (A + 1)) : ℝ) L p := by
  obtain ⟨T, l₁, hT, hl₁, hreg⟩ := exists_regAbove_estimates μ v θ aS C c₁ Cs hθ haS haS₁ hC hc₁ hCs
  obtain ⟨k, _, hk, _, hnorm⟩ := PtNorm.exists_bounds μ
  have hexponent : 0 ≤ aS ∧ aS < 1 := ⟨by linarith only [haS], by linarith only [haS₁]⟩
  have hevent : ∀ᶠ t : ℝ in atTop, T * t ^ aS ≤ (k / 2) * t := by
    filter_upwards [(tendsto_rpow_atTop (sub_pos.mpr hexponent.2)).eventually_ge_atTop (T / (k / 2)),
      eventually_gt_atTop (0 : ℝ)] with t ht ht₀
    have hh := mul_le_mul_of_nonneg_right ((div_le_iff₀ (half_pos hk)).mp ht)
      (Real.rpow_nonneg ht₀.le aS)
    rwa [mul_comm _ (k / 2), mul_assoc, ← Real.rpow_add ht₀, sub_add_cancel, Real.rpow_one] at hh
  obtain ⟨l₂, hl₂⟩ := eventually_atTop.mp hevent
  let B := A + 6 * T + 1
  let L := 1 + 2 * (B + 10 * (A + 1) + A) / k
  let l₀ := max l₁ l₂
  have hB : 1 ≤ B := by dsimp [B]; linarith only [hA, hT]
  have hL : 1 ≤ L := by
    dsimp [L]
    have h := div_nonneg (show 0 ≤ 2 * (B + 10 * (A + 1) + A) by linarith only [hA, hB]) hk.le
    linarith only [h]
  refine ⟨B, L, l₀, hB, hL, hl₁.trans (le_max_left _ _), ?_⟩
  intro K hN h₁ h₂ hF
  filter_upwards [ae_finite_stripBall F hexp hzero P hP,
    ae_exists_termCost_eq_of_vertical_gap F hexp hzero P hP μ hμ κ hκ] with ω hball hterm
  intro c h l p hl hh hhl hp hgood hno S ε typ q hS
  dsimp only
  intro hD hw hU hb hg
  let new := K.dropConfig S ε ω c typ q
  change K.D new c p = K.D ω c p at hD
  change K.HasStrictWitnesses new c h p at hw
  change K.U ω c ≤ K.U new c + ((A * l : ℝ) : EReal) at hU
  change K.D new c p + K.V new p ≤ K.U ω c - ((20 * h : ℝ) : EReal) at hg
  have hp' := K.contact_inStrip ω hp
  have hl₁' : l₁ ≤ l := (le_max_left _ _).trans hl
  have hlone := hl₁.trans hl₁'
  have hlpos : 0 < l := zero_lt_one.trans_le hlone
  have hAl := mul_nonneg (zero_le_one.trans hA) hlpos.le
  have ht := hterm K.N hN K.F hF
  have hv (x : Vertex 1) (hx : InStrip 0 K.N x) : ((K.V ω x).toReal : EReal) = K.V ω x := by
    obtain ⟨_, _, _, _, he⟩ := ht x hx
    change K.V ω x = _ at he
    rw [he, EReal.toReal_coe]
  have hvnew (x : Vertex 1) (hx : InStrip 0 K.N x) :
      ((K.V new x).toReal : EReal) = K.V new x ∧
        (K.V ω x).toReal ≤ (K.V new x).toReal + A * l :=
    drop_last_term K hN hAl hx (hv x hx) (fun y hy => hb x y hx hy)
  obtain ⟨_, _, _, _, _, _, hu₁⟩ := crude_exists_famMin_eq ω h₁ K.G₁ K.F
    (fun i _ => ht _ (crude_inStrip_vtx_left (by omega) i))
  obtain ⟨_, _, _, _, _, _, hu₂⟩ := crude_exists_famMin_eq ω h₂ (fun i => K.G₂ i + c) K.F
    (fun i _ => ht _ (crude_inStrip_vtx_left (by omega) i))
  have hu : K.U ω c = ((K.U ω c).toReal : EReal) := by
    unfold StripCompetition.U
    rw [hu₁, hu₂, min_def]
    split <;> rw [EReal.toReal_coe]
  have hlower := K.U_le_D_add_V hN h₁ h₂ new c hp'
  have huntop : K.U new c ≠ ⊤ := by
    rw [← K.contactD_coe hN h₁ new c hp', ← (hvnew p hp').1, ← EReal.coe_add] at hlower
    exact (hlower.trans_lt (EReal.coe_lt_top _)).ne
  have hunbot : K.U new c ≠ ⊥ := by
    intro he
    rw [he, EReal.bot_add, hu] at hU
    exact (EReal.coe_ne_bot _) (le_bot_iff.mp hU)
  have hun := EReal.coe_toReal huntop hunbot
  rw [← hun, ← K.contactD_coe hN h₁ new c hp', ← (hvnew p hp').1,
    ← EReal.coe_add, EReal.coe_le_coe_iff] at hlower
  rw [hu, ← hun, ← EReal.coe_add, EReal.coe_le_coe_iff] at hU
  rw [hu, ← K.contactD_coe hN h₁ new c hp', ← (hvnew p hp').1,
    ← EReal.coe_add, ← EReal.coe_sub, EReal.coe_le_coe_iff] at hg
  obtain ⟨m, hm, hmr, hmt⟩ := drop_last_allowance hh hlower hg hU
  have hzero : ‖point p - point p‖ ≤ 3 * l := by
    rw [sub_self, norm_zero]
    positivity
  have hgeo (x y : Vertex 1) (hx : InStrip 0 K.N x) (hy : InStrip 0 K.N y) :=
    drop_last_geodesic hN new hx hy
      (drop_last_finiteBall (hball 0 K.N) ENNReal.ofReal_lt_top hb hx)
  refine ⟨m, hm, ⟨?_, hw⟩, ?_, ?_⟩
  · rw [← K.contactD_coe hN h₁ new c hp', ← (hvnew p hp').1, ← hun,
      ← EReal.coe_add, ← EReal.coe_add, EReal.coe_le_coe_iff]
    exact hmr
  · intro x hx
    have hx' := K.contact_inStrip new (hx.isContact (le_add_of_nonneg_right (zero_le_one.trans hh))
      (le_add_of_nonneg_left (Nat.cast_nonneg m)))
    have hr := hx.1
    rw [← K.contactD_coe hN h₁ new c hx', ← (hvnew x hx').1, ← hun,
      ← EReal.coe_add, ← EReal.coe_add, EReal.coe_le_coe_iff] at hr
    refine drop_last_arrival_bound K hN h₁ h₂ (zero_lt_one.trans_le hh) hp' hu hD hv
      (fun z hz => (hvnew z hz).1) ?_ typ
      (walk_eq_of_opposite_minimizing_prefix K S ε c ω typ q hN h₁ h₂ hno)
      hgeo hx' hx.2 (hr.trans hmt)
    intro z hz hchanged
    obtain ⟨e, hez, hne⟩ := hchanged
    have he : e ∈ S := by
      by_contra hn
      exact hne (K.dropConfig_eq_of_not_mem S ε ω c typ q hn)
    have hzp := hS e he z hez
    have hV := K.V_le_V_add hN ω hp' hz
    rw [← hv p hp', ← hv z hz, ← contactDist_coe hN ω hp' hz,
      ← EReal.coe_add, EReal.coe_le_coe_iff] at hV
    have hcost := ((hreg K.N hN p l hl₁' ω hgood (3 * l) (by linarith only [hlpos])
      p z hzero hzp).2.2.2 hp' hz).1
    change contactDist K.N ω p z ≤ _ at hcost
    have hpw : (3 * l) ^ aS ≤ 3 * l := by
      have hr := Real.rpow_le_rpow_of_exponent_le (show 1 ≤ 3 * l by linarith only [hlone]) hexponent.2.le
      rwa [Real.rpow_one] at hr
    have hcost' : contactDist K.N ω p z ≤ 6 * T * l := by
      nlinarith only [hcost, mul_le_mul_of_nonneg_left (add_le_add hzp hpw) (zero_le_one.trans hT)]
    dsimp only [B]
    linarith only [hcost', hV, (hvnew z hz).2, hhl]
  · intro z hz
    have hzs := contact_inStrip_of_dist_lt_top hp' (hz.trans_lt ENNReal.ofReal_lt_top)
    have hbudget : 0 ≤ (B + 10 * (A + 1)) * l := by positivity
    have hdist := drop_last_dist_le hN hAl hp' hzs (hb p z hp' hzs)
    have hdist' := (contactDist_le_iff hN new hp' hzs hbudget).mpr hz
    by_contra! hfar
    let r := ‖point z - point p‖
    have hrl : l ≤ r := (le_mul_of_one_le_left hlpos.le hL).trans hfar.le
    have hlarge := hl₂ r ((le_max_right _ _).trans (hl.trans hrl))
    have hshape := (abs_le.mp (hreg K.N hN p l hl₁' ω hgood r hrl p z
      (by rw [sub_self, norm_zero]; exact norm_nonneg _) le_rfl).1).1
    have hfree := ENNReal.toReal_mono (contact_stripTime_lt_top hN ω hp' hzs).ne
      (passageTime_le_stripTime 0 K.N ω p z)
    rw [ENNReal.coe_toReal] at hfree
    change (passageTime ω p z : ℝ) ≤ contactDist K.N ω p z at hfree
    have hfar' := mul_lt_mul_of_pos_left hfar (half_pos hk)
    have heq : k / 2 * (L * l) = k / 2 * l + (B + 10 * (A + 1) + A) * l := by
      dsimp only [L]
      field_simp [hk.ne']
    rw [heq] at hfar'
    have hco := (hnorm (point z - point p)).1
    change k * r ≤ _ at hco
    change _ < k / 2 * r at hfar'
    linarith only [hfar', hco, hshape, hlarge, hfree, hdist, hdist', mul_nonneg (half_pos hk).le hlpos.le]

end FPPLattice
