module

public import FPPFluctuations.Lattice.Erase.Bypass
public import FPPFluctuations.Lattice.Contact.PlanarCosts
import FPPFluctuations.Lattice.Contact.Bounds
import FPPFluctuations.Lattice.Crude.Minima

/-! Changes in strip route and arrival costs under square replacement. -/

public section

open scoped ENNReal NNReal

namespace FPPLattice

open CurvatureVariance

theorem erase_contactDist_le_add_of_exterior {Cs R M : ℝ} {p x y : Vertex 1} {N : ℤ}
    {old new : Config 1} (hM : 0 ≤ M) (hN : 2 ≤ N)
    (hout : ∀ e ∉ apertureTestEdges Cs p R, old e = new e)
    (hnew : ∀ x y, InStrip 0 N x → InStrip 0 N y → InTestSquare Cs p R x →
      InTestSquare Cs p R y → contactDist N new x y ≤ M)
    (hx : InStrip 0 N x) (hy : InStrip 0 N y) :
    contactDist N new x y ≤ contactDist N old x y + M := by
  have hb := erase_stripTime_le_add_of_exterior hout
    (fun x y hxs hys hx hy =>
      (contactDist_le_iff hN new hxs hys hM).mp (hnew x y hxs hys hx hy)) (y := y) hx
  have ht := (contact_stripTime_lt_top hN old hx hy).ne
  change _ ≤ (stripTime 0 N old x y).toReal + M
  rw [← ENNReal.toReal_ofReal hM, ← ENNReal.toReal_add ht ENNReal.ofReal_ne_top]
  exact ENNReal.toReal_mono (ENNReal.add_ne_top.mpr ⟨ht, ENNReal.ofReal_ne_top⟩) hb

theorem erase_famArrival_real_eq_offer {N : ℤ} (hN : 2 ≤ N) (ω : Config 1)
    {I : Finset ℤ} (hI : I.Nonempty) (G : ℤ → ℝ) {x : Vertex 1} (hx : InStrip 0 N x) :
    ∃ i ∈ I, famArrival N ω I G x = ((G i + contactDist N ω (vtx 0 i) x : ℝ) : EReal) := by
  obtain ⟨i, hi, he⟩ := exists_famArrival_eq_offer N ω hI G x
  have hs := crude_inStrip_vtx_left (by omega : 0 ≤ N) i
  exact ⟨i, hi, by rw [he, EReal.coe_add, contactDist_coe hN ω hs hx]⟩

theorem erase_famArrival_coe {N : ℤ} (hN : 2 ≤ N) (ω : Config 1)
    {I : Finset ℤ} (hI : I.Nonempty) (G : ℤ → ℝ) {x : Vertex 1} (hx : InStrip 0 N x) :
    ((famArrival N ω I G x).toReal : EReal) = famArrival N ω I G x := by
  obtain ⟨i, _, he⟩ := erase_famArrival_real_eq_offer hN ω hI G hx
  rw [he, EReal.toReal_coe]

theorem erase_famArrival_le_offer_real {N : ℤ} (hN : 2 ≤ N) (ω : Config 1)
    {I : Finset ℤ} (G : ℤ → ℝ) {i : ℤ} (hi : i ∈ I) {x : Vertex 1} (hx : InStrip 0 N x) :
    (famArrival N ω I G x).toReal ≤ G i + contactDist N ω (vtx 0 i) x := by
  have hs := crude_inStrip_vtx_left (by omega : 0 ≤ N) i
  rw [← EReal.coe_le_coe_iff, erase_famArrival_coe hN ω ⟨i, hi⟩ G hx,
    EReal.coe_add, contactDist_coe hN ω hs hx]
  exact famArrival_le_offer N ω G hi x

private theorem erase_iInf_add_coe {ι : Sort*} (f : ι → EReal) (a : ℝ) :
    (⨅ i, f i + (a : EReal)) = (⨅ i, f i) + (a : EReal) := by
  refine le_antisymm ?_ (le_iInf fun i => add_le_add_left (iInf_le f i) _)
  apply (EReal.sub_le_iff_le_add (Or.inl (EReal.coe_ne_bot a))
    (Or.inl (EReal.coe_ne_top a))).mp
  refine le_iInf fun i => ?_
  apply (EReal.sub_le_iff_le_add (Or.inl (EReal.coe_ne_bot a))
    (Or.inl (EReal.coe_ne_top a))).mpr
  exact iInf_le _ i

/-- Perturbing all strip distances by at most `M` loses at most `3 * M` in the
contact's route allowance. -/
theorem erase_route_le_of_dist {K : StripCompetition} {old new : Config 1}
    {h c M : ℝ} {p : Vertex 1} (hN : 2 ≤ K.N) (hp : InStrip 0 K.N p)
    (hf : ∀ x y, InStrip 0 K.N x → InStrip 0 K.N y →
      contactDist K.N new x y ≤ contactDist K.N old x y + M)
    (hb : ∀ x y, InStrip 0 K.N x → InStrip 0 K.N y →
      contactDist K.N old x y ≤ contactDist K.N new x y + M)
    (hroute : K.D old c p + K.V old p ≤ K.U old c + (h : EReal)) :
    K.D new c p + K.V new p ≤ K.U new c + ((h + 3 * M : ℝ) : EReal) := by
  have translate {α β : Config 1} (h : ∀ x y, InStrip 0 K.N x → InStrip 0 K.N y →
      contactDist K.N α x y ≤ contactDist K.N β x y + M)
      {x y : Vertex 1} (hx : InStrip 0 K.N x) (hy : InStrip 0 K.N y) :
      (stripTime 0 K.N α x y : EReal) ≤ (stripTime 0 K.N β x y : EReal) + (M : EReal) := by
    rw [← contactDist_coe hN α hx hy, ← contactDist_coe hN β hx hy, ← EReal.coe_add,
      EReal.coe_le_coe_iff]
    exact h x y hx hy
  have hs := crude_inStrip_vtx_left (by omega : 0 ≤ K.N)
  have he := crude_inStrip_vtx_right (by omega : 0 ≤ K.N)
  have hadd (a b : EReal) :
      min (a + (M : EReal)) (b + (M : EReal)) = min a b + (M : EReal) := by
    rcases le_total a b with h | h
    · rw [min_eq_left h, min_eq_left (add_le_add_left h _)]
    · rw [min_eq_right h, min_eq_right (add_le_add_left h _)]
  have hA (I : Finset ℤ) (G : ℤ → ℝ) :
      famArrival K.N new I G p ≤ famArrival K.N old I G p + (M : EReal) := by
    unfold famArrival
    simp_rw [← erase_iInf_add_coe]
    refine iInf_mono fun i => iInf_mono fun _ => ?_
    rw [add_assoc]
    exact add_le_add_right (translate hf (hs i) hp) _
  have hD : K.D new c p ≤ K.D old c p + (M : EReal) := by
    unfold StripCompetition.D StripCompetition.A₁ StripCompetition.A₂
    rw [← hadd]
    exact le_min (le_trans (min_le_left _ _) (hA _ _)) (le_trans (min_le_right _ _) (hA _ _))
  have hV : K.V new p ≤ K.V old p + (M : EReal) := by
    unfold StripCompetition.V termCost
    rw [← erase_iInf_add_coe]
    refine iInf_mono fun j => ?_
    rw [add_right_comm _ (K.F j : EReal)]
    exact add_le_add_left (translate hf hp (he j)) _
  have hF (I : Finset ℤ) (G : ℤ → ℝ) :
      famMin K.N old I G K.F ≤ famMin K.N new I G K.F + (M : EReal) := by
    unfold famMin
    simp_rw [← erase_iInf_add_coe]
    refine iInf_mono fun i => iInf_mono fun _ => iInf_mono fun j => ?_
    calc
      _ ≤ (G i : EReal) + ((stripTime 0 K.N new (vtx 0 i) (vtx K.N j) : EReal) + (M : EReal)) +
          (K.F j : EReal) :=
        add_le_add_left (add_le_add_right (translate hb (hs i) (he j)) _) _
      _ = _ := by ac_rfl
  have hU : K.U old c ≤ K.U new c + (M : EReal) := by
    unfold StripCompetition.U
    rw [← hadd]
    exact le_min (le_trans (min_le_left _ _) (hF _ _)) (le_trans (min_le_right _ _) (hF _ _))
  calc
    _ ≤ (K.D old c p + (M : EReal)) + (K.V old p + (M : EReal)) := add_le_add hD hV
    _ = (K.D old c p + K.V old p) + (M : EReal) + (M : EReal) := by ac_rfl
    _ ≤ (K.U old c + (h : EReal)) + (M : EReal) + (M : EReal) :=
      add_le_add_left (add_le_add_left hroute _) _
    _ ≤ ((K.U new c + (M : EReal)) + (h : EReal)) + (M : EReal) + (M : EReal) :=
      add_le_add_left (add_le_add_left (add_le_add_left hU _) _) _
    _ = _ := by
      rw [show h + 3 * M = M + h + M + M by ring, EReal.coe_add, EReal.coe_add,
        EReal.coe_add]
      ac_rfl

/-- All arrivals below the first possible visit to the square survive a refill. -/
theorem erase_min_famArrival_real_eq_of_exterior {Cs R t : ℝ} {p x : Vertex 1} {N : ℤ}
    {old new : Config 1} {I : Finset ℤ} (hN : 2 ≤ N) (hx : InStrip 0 N x)
    (hI : I.Nonempty) (G : ℤ → ℝ)
    (hout : ∀ e ∉ apertureTestEdges Cs p R, old e = new e)
    (hfirst : ∀ i ∈ I, ∀ z, InStrip 0 N z → InTestSquare Cs p R z →
      t ≤ G i + contactDist N old (vtx 0 i) z) :
    min t (famArrival N new I G x).toReal = min t (famArrival N old I G x).toReal := by
  have cap (i : ℤ) (hi : i ∈ I) :
      min t (G i + contactDist N new (vtx 0 i) x) =
        min t (G i + contactDist N old (vtx 0 i) x) := by
    have hs := crude_inStrip_vtx_left (by omega : 0 ≤ N) i
    by_cases hit : t ≤ G i
    · have hbound (ω : Config 1) : t ≤ G i + contactDist N ω (vtx 0 i) x :=
        hit.trans (le_add_of_nonneg_right ENNReal.toReal_nonneg)
      rw [min_eq_left (hbound new), min_eq_left (hbound old)]
    · have hpos : 0 ≤ t - G i := sub_nonneg.mpr (le_of_not_ge hit)
      have hd := erase_min_stripTime_eq_of_exterior
        (M := ENNReal.ofReal (t - G i)) (y := x) hout hs
        (fun z hz hsq => by
          rw [← ENNReal.ofReal_toReal (contact_stripTime_lt_top hN old hs hz).ne]
          exact ENNReal.ofReal_le_ofReal (sub_le_iff_le_add'.mpr (hfirst i hi z hz hsq)))
      have hr := congrArg ENNReal.toReal hd
      rw [ENNReal.toReal_min ENNReal.ofReal_ne_top (contact_stripTime_lt_top hN new hs hx).ne,
        ENNReal.toReal_min ENNReal.ofReal_ne_top (contact_stripTime_lt_top hN old hs hx).ne,
        ENNReal.toReal_ofReal hpos] at hr
      have shift (d : ℝ) : min t (G i + d) = G i + min (t - G i) d := by
        rw [add_min, add_sub_cancel]
      exact (shift _).trans ((congrArg (G i + ·) hr).trans (shift _).symm)
  obtain ⟨i, hi, hnew⟩ := erase_famArrival_real_eq_offer hN new hI G hx
  obtain ⟨j, hj, hold⟩ := erase_famArrival_real_eq_offer hN old hI G hx
  refine le_antisymm ?_ ?_
  · rw [hold, EReal.toReal_coe, ← cap j hj]
    exact min_le_min_left _ (erase_famArrival_le_offer_real hN new G hj hx)
  · rw [hnew, EReal.toReal_coe, cap i hi]
    exact min_le_min_left _ (erase_famArrival_le_offer_real hN old G hi hx)


end FPPLattice
