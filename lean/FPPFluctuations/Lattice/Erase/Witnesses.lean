module

public import FPPFluctuations.Lattice.Erase.Costs
import FPPFluctuations.Lattice.Crude.Minima
import FPPFluctuations.Lattice.Strip.PassageTime
import CurvatureVariance.Infra.FPP.Walks

/-! Witnesses on incoming prefixes whose arrivals precede the replaced square. -/

public section

open scoped ENNReal NNReal

namespace FPPLattice

open CurvatureVariance CurvatureVariance.Infra.FPP SimpleGraph

private theorem erase_walk_crosses_radius {p x y : Vertex 1} {r : ℝ}
    (γ : (latticeGraph 1).Walk x y) (hx : ‖point x - point p‖ ≤ r)
    (hy : r < ‖point y - point p‖) :
    ∃ z ∈ γ.support, r < ‖point z - point p‖ ∧ ‖point z - point p‖ ≤ r + 1 := by
  induction γ with
  | nil => exact (hy.not_ge hx).elim
  | @cons x u y hadj tail ih =>
    by_cases hu : ‖point u - point p‖ ≤ r
    · obtain ⟨z, hz, hl, hh⟩ := ih hu hy
      exact ⟨z, List.mem_cons_of_mem _ hz, hl, hh⟩
    · have hstep := norm_point_sub_le_length (Walk.cons hadj Walk.nil)
      have hd : ‖point u - point x‖ ≤ 1 := by
        simpa only [norm_sub_rev (point u) (point x), Walk.length_cons, Walk.length_nil,
          zero_add, Nat.cast_one] using hstep
      exact ⟨u, List.mem_cons_of_mem _ tail.start_mem_support, lt_of_not_ge hu,
        (norm_sub_le_norm_sub_add_norm_sub _ (point x) _).trans (by linarith only [hx, hd])⟩

theorem erase_prefix_before_square {K : StripCompetition} {ω : Config 1}
    {c h t r g : ℝ} {s p x : Vertex 1}
    (hN : 2 ≤ K.N) (hI₁ : K.I₁.Nonempty)
    (hs : InStrip 0 K.N s) (hp : InStrip 0 K.N p) (hx : InStrip 0 K.N x)
    (hd : contactDist K.N ω p x ≤ h) (hrx : ‖point x - point p‖ ≤ r)
    (hrs : r < ‖point s - point p‖)
    (w : (latticeGraph 1).Walk s x) (hw : IsStripWalk 0 K.N w)
    (hcost : (walkCost ω w : ℝ≥0∞) = stripTime 0 K.N ω s x)
    (hmin : K.D ω c x = (g : EReal) + (stripTime 0 K.N ω s x : EReal))
    (hoffer : ∀ y, K.D ω c y ≤ (g : EReal) + (stripTime 0 K.N ω s y : EReal))
    (hfar : ∀ z, InStrip 0 K.N z → r < ‖point z - point p‖ →
      (K.D ω c p).toReal + 2 * h - contactDist K.N ω p z < t) :
    ∃ z ∈ w.support, InStrip 0 K.N z ∧ ‖point z - point p‖ ≤ r + 1 ∧
      (K.D ω c z).toReal < t := by
  obtain ⟨z, hz, hzl, hzu⟩ := erase_walk_crosses_radius w.reverse hrx hrs
  rw [Walk.support_reverse, List.mem_reverse] at hz
  have hzs := contact_support_inStrip w hw hs hz
  exact ⟨z, hz, hzs, hzu,
    (StripCompetition.contactD_prefix_bound hN hI₁ ω hs hp hx hd w hw hcost hmin hoffer hz).trans_lt
      (hfar z hzs hzl)⟩

theorem erase_strict_famArrival_of_cap {N : ℤ} {old new : Config 1} {I J : Finset ℤ}
    (hN : 2 ≤ N) (hI : I.Nonempty) (hJ : J.Nonempty) (G H : ℤ → ℝ)
    {z : Vertex 1} (hz : InStrip 0 N z) {t : ℝ}
    (hcapI : min t (famArrival N new I G z).toReal = min t (famArrival N old I G z).toReal)
    (hcapJ : min t (famArrival N new J H z).toReal = min t (famArrival N old J H z).toReal)
    (hlt : famArrival N old I G z < famArrival N old J H z)
    (ht : (famArrival N old I G z).toReal < t) :
    famArrival N new I G z < famArrival N new J H z := by
  have hop : (famArrival N old I G z).toReal < (famArrival N old J H z).toReal := by
    rw [← EReal.coe_lt_coe_iff, erase_famArrival_coe hN old hI G hz,
      erase_famArrival_coe hN old hJ H hz]
    exact hlt
  rw [← erase_famArrival_coe hN new hI G hz, ← erase_famArrival_coe hN new hJ H hz,
    EReal.coe_lt_coe_iff]
  have hstrict : min t (famArrival N new I G z).toReal < min t (famArrival N new J H z).toReal := by
    rw [hcapI, hcapJ, min_eq_right ht.le]
    exact lt_min ht hop
  have ht' : (famArrival N new I G z).toReal < t := by
    by_contra! hn
    rw [min_eq_left hn] at hstrict
    exact hstrict.not_ge (min_le_left _ _)
  rw [min_eq_right ht'.le] at hstrict
  exact hstrict.trans_le (min_le_right _ _)

/-- Test-start criterion for the first family to be strict at its own start. -/
theorem erase_strict_at_start_of_offer_gap {N : ℤ} {ω : Config 1} {I : Finset ℤ}
    (hN : 2 ≤ N) (hI : I.Nonempty) (G H : ℤ → ℝ) {j : ℤ} (hj : j ∈ I)
    (hgap : ∀ i ∈ I, H i ≤ G i →
      H j < H i + contactDist N ω (vtx 0 i) (vtx 0 j)) (hj' : G j < H j) :
    famArrival N ω I G (vtx 0 j) < famArrival N ω I H (vtx 0 j) := by
  have hz := crude_inStrip_vtx_left (by omega : 0 ≤ N) j
  have hG := erase_famArrival_le_offer_real hN ω G hj hz
  rw [show contactDist N ω (vtx 0 j) (vtx 0 j) = 0 by
    simp only [contactDist, stripTime_self, ENNReal.toReal_zero], add_zero] at hG
  obtain ⟨i, hi, hH⟩ := erase_famArrival_real_eq_offer hN ω hI H hz
  rw [← erase_famArrival_coe hN ω hI G hz, hH, EReal.coe_lt_coe_iff]
  by_cases h : H i ≤ G i
  · exact hG.trans_lt (hj'.trans (hgap i hi h))
  · exact (erase_famArrival_le_offer_real hN ω G hi hz).trans_lt
      (add_lt_add_left (lt_of_not_ge h) _)

end FPPLattice
