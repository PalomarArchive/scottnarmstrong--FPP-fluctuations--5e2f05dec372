module

public import FPPFluctuations.Lattice.Erase.SquarePaths
public import CurvatureVariance.Statements.Weights.IsIIDWeights
import FPPFluctuations.Lattice.Classical.Paths
import FPPFluctuations.Lattice.LocTest.Tail
import FPPFluctuations.Lattice.LocTest.Square
import FPPFluctuations.Lattice.Strip.PassageTime
import CurvatureVariance.Infra.FPP.Walks
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics

/-! A fresh square has uniformly bounded confined passage times with probability at least one half. -/

@[expose] public section

open MeasureTheory Filter Set
open scoped NNReal ENNReal Topology

namespace FPPLattice

open CurvatureVariance CurvatureVariance.Infra.FPP SimpleGraph

/-- All the strip vertices in the test square can be joined inside it with cost at most `M`. -/
def EraseSquareGood (Cs R : ℝ) (N : ℤ) (p : Vertex 1) (M : ℝ≥0∞) (ω : Config 1) : Prop :=
  ∀ x y, InStrip 0 N x → InStrip 0 N y → InTestSquare Cs p R x → InTestSquare Cs p R y →
    squareTime Cs p R N true ω x y ≤ M

theorem measurableSet_eraseSquareGood (Cs R : ℝ) (N : ℤ) (p : Vertex 1) (M : ℝ≥0∞) :
    MeasurableSet {ω | EraseSquareGood Cs R N p M ω} := by
  classical
  have hset : {ω | EraseSquareGood Cs R N p M ω} =
      ⋂ x : Vertex 1, ⋂ y : Vertex 1, {ω : Config 1 |
        InStrip 0 N x → InStrip 0 N y → InTestSquare Cs p R x → InTestSquare Cs p R y →
          squareTime Cs p R N true ω x y ≤ M} := by
    ext ω
    simp only [mem_iInter, mem_ofPred_eq, EraseSquareGood]
  rw [hset]
  refine MeasurableSet.iInter fun x => MeasurableSet.iInter fun y => ?_
  by_cases h : InStrip 0 N x ∧ InStrip 0 N y ∧ InTestSquare Cs p R x ∧ InTestSquare Cs p R y
  · have hm : Measurable fun ω => squareTime Cs p R N true ω x y :=
      Measurable.iInf fun γ => Measurable.iInf fun _ => (measurable_walkCost γ).coe_nnreal_ennreal
    simpa only [h.1, h.2.1, h.2.2.1, h.2.2.2, true_implies] using
      measurableSet_le hm (measurable_const (a := M))
  · have heq : {ω : Config 1 | InStrip 0 N x → InStrip 0 N y →
        InTestSquare Cs p R x → InTestSquare Cs p R y → squareTime Cs p R N true ω x y ≤ M} =
        univ := eq_univ_of_forall fun _ _ _ _ _ => (h ⟨‹_›, ‹_›, ‹_›, ‹_›⟩).elim
    rw [heq]
    exact MeasurableSet.univ

theorem eraseSquareGood_refill {Cs R : ℝ} {N : ℤ} {p : Vertex 1} {M : ℝ≥0∞}
    {old fresh : Config 1} (h : EraseSquareGood Cs R N p M fresh) :
    EraseSquareGood Cs R N p M (apertureRefill (apertureTestEdges Cs p R) old fresh) := by
  intro x y hxs hys hx hy
  have heq : squareTime Cs p R N true (apertureRefill (apertureTestEdges Cs p R) old fresh) x y =
      squareTime Cs p R N true fresh x y := by
    refine iInf_congr fun γ => iInf_congr fun hγ => congrArg ((↑) : ℝ≥0 → ℝ≥0∞) ?_
    apply walkCost_congr
    intro e he
    rw [Walk.edges, List.mem_map] at he
    obtain ⟨d, hd, heq⟩ := he
    apply apertureRefill_apply_mem
    intro z hz
    rw [← heq] at hz
    rcases Sym2.mem_iff.mp hz with rfl | rfl
    · exact hγ.1 _ (γ.dart_fst_mem_support_of_mem_darts hd)
    · exact hγ.1 _ (γ.dart_snd_mem_support_of_mem_darts hd)
  rw [heq]
  exact h x y hxs hys hx hy

theorem EraseSquareGood.stripTime_le {Cs R : ℝ} {N : ℤ} {p : Vertex 1} {M : ℝ≥0∞}
    {ω : Config 1} (h : EraseSquareGood Cs R N p M ω) {x y : Vertex 1}
    (hxs : InStrip 0 N x) (hys : InStrip 0 N y) (hx : InTestSquare Cs p R x)
    (hy : InTestSquare Cs p R y) : stripTime 0 N ω x y ≤ M := by
  refine le_trans ?_ (h x y hxs hys hx hy)
  exact le_iInf₂ fun γ hγ => stripTime_le_walkCost _ _ _ _ (hγ.2 rfl)

theorem erase_exists_measure_squareGood_ge_half (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ t : ℝ, 0 < t ∧ Integrable (fun x : ℝ≥0 => Real.exp (t * x)) F)
    (Cs : ℝ) (hCs : 0 < Cs) :
    ∃ M R₀ : ℝ, 1 ≤ M ∧ 1 ≤ R₀ ∧ ∀ (P : Measure (Config 1)) [IsProbabilityMeasure P],
      IsIIDWeights P F → ∀ (N : ℤ), 2 ≤ N → ∀ p : Vertex 1, InStrip 0 N p →
      ∀ R : ℝ, R₀ ≤ R →
        (1 / 2 : ℝ≥0∞) ≤ P {ω | EraseSquareGood Cs R N p (ENNReal.ofReal (M * R)) ω} := by
  obtain ⟨C, c, hC, hc, htail⟩ := measure_walkCost_gt_le F hexp
  let k := max 1 Cs
  have hk : 1 ≤ k := le_max_left _ _
  have hCk : Cs ≤ k := le_max_right _ _
  let M := 6 * C * Cs + 1
  have hM : 1 ≤ M := le_add_of_nonneg_left (by positivity)
  have hlim : Tendsto (fun R : ℝ => R ^ (4 : ℕ) * Real.exp (-c * R)) atTop (𝓝 0) := by
    simpa only [Real.rpow_natCast] using tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero (4 : ℕ) c hc
  have ht : Tendsto (fun R : ℝ => (7 * k) ^ 4 * C * (R ^ (4 : ℕ) * Real.exp (-c * R)))
      atTop (𝓝 0) := by
    simpa only [mul_zero] using hlim.const_mul ((7 * k) ^ 4 * C)
  obtain ⟨r, hr⟩ := eventually_atTop.mp
    (ht.eventually (gt_mem_nhds (show (0 : ℝ) < 1 / 2 by norm_num)))
  let R₀ := max 1 (max r (1 / Cs))
  refine ⟨M, R₀, hM, le_max_left _ _, ?_⟩
  intro P _ hP N hN p hp R hR
  have hR₁ : 1 ≤ R := (le_max_left _ _ : 1 ≤ R₀).trans hR
  have hR₀ : 0 ≤ R := by linarith
  have hCsR : 1 ≤ Cs * R := by
    rw [mul_comm, ← div_le_iff₀ hCs]
    exact (le_max_of_le_right (le_max_right r (1 / Cs))).trans hR
  let Bad (x y : Vertex 1) : Set (Config 1) :=
    {ω | InStrip 0 N x ∧ InStrip 0 N y ∧ InTestSquare Cs p R x ∧
      InTestSquare Cs p R y ∧ ENNReal.ofReal (M * R) < squareTime Cs p R N true ω x y}
  have hprob (x y : Vertex 1) : P (Bad x y) ≤ ENNReal.ofReal (C * Real.exp (-(c * R))) := by
    by_cases h : InStrip 0 N x ∧ InStrip 0 N y ∧ InTestSquare Cs p R x ∧ InTestSquare Cs p R y
    · obtain ⟨γ, hg, hpath, hs, hlen⟩ :=
        erase_exists_square_strip_path hCsR hN hp h.1 h.2.1 h.2.2.1 h.2.2.2
      refine (measure_mono ?_).trans ((htail P hP γ hpath.isTrail R hR₀).trans ?_)
      · intro ω hω
        have hω' := hω.2.2.2.2
        have hwalk := squareTime_le_walkCost (strip := true) ω γ hs (fun _ => hg)
        have hw : M * R < (walkCost ω γ : ℝ) := by
          have ha : ENNReal.ofReal (M * R) < ENNReal.ofReal (walkCost ω γ : ℝ) := by
            rw [ENNReal.ofReal_coe_nnreal]
            exact hω'.trans_le hwalk
          exact (ENNReal.ofReal_lt_ofReal_iff'.mp ha).1
        have hl := mul_le_mul_of_nonneg_left hlen hC.le
        change C * γ.length + R < (walkCost ω γ : ℝ)
        dsimp [M] at hw
        linarith only [hl, hw]
      · apply ENNReal.ofReal_le_ofReal
        gcongr C * Real.exp ?_
        apply neg_le_neg
        exact mul_le_mul_of_nonneg_left (le_add_of_nonneg_left (Nat.cast_nonneg _)) hc.le
    · have heq : Bad x y = ∅ := by
        apply Set.eq_empty_iff_forall_notMem.mpr
        exact fun _ hω => h ⟨hω.1, hω.2.1, hω.2.2.1, hω.2.2.2.1⟩
      rw [heq, measure_empty]
      exact zero_le
  let G := {ω | EraseSquareGood Cs R N p (ENNReal.ofReal (M * R)) ω}
  have hbad : P Gᶜ ≤ 1 / 2 := by
    refine (measure_mono (t := {ω | ∃ x y : Vertex 1, ‖point x - point p‖ ≤ 2 * (k * R) ∧
      ‖point y - point p‖ ≤ 2 * (k * R) ∧ ω ∈ Bad x y}) ?_).trans ?_
    · intro ω hω
      change ¬ EraseSquareGood Cs R N p (ENNReal.ofReal (M * R)) ω at hω
      unfold EraseSquareGood at hω
      push Not at hω
      obtain ⟨x, y, hxs, hys, hx, hy, hcost⟩ := hω
      have hball (z : Vertex 1) (hz : InTestSquare Cs p R z) :
          ‖point z - point p‖ ≤ 2 * (k * R) := by
        have hnorm := (erase_point_dist_le_coordinates p z).trans (add_le_add hz.1 hz.2)
        linarith only [hnorm, mul_le_mul_of_nonneg_right hCk hR₀]
      exact ⟨x, y, hball x hx, hball y hy, hxs, hys, hx, hy, hcost⟩
    · refine (locTest_measure_bad_pairs_le P p (R := k * R)
        (le_trans hR₁ (by simpa only [one_mul] using mul_le_mul_of_nonneg_right hk hR₀))
        Bad (fun x y _ _ => hprob x y)).trans ?_
      rw [← ENNReal.ofReal_mul (by positivity)]
      have hsmall := hr R ((le_max_of_le_right (le_max_left r (1 / Cs))).trans hR)
      have hrw : (7 * (k * R)) ^ 4 * (C * Real.exp (-(c * R))) =
          (7 * k) ^ 4 * C * (R ^ 4 * Real.exp (-c * R)) := by rw [neg_mul]; ring
      rw [hrw]
      calc
        _ ≤ ENNReal.ofReal (1 / 2) := ENNReal.ofReal_le_ofReal hsmall.le
        _ = _ := by
          rw [ENNReal.ofReal_div_of_pos (by norm_num : (0 : ℝ) < 2)]
          norm_num
  have hG : MeasurableSet G := measurableSet_eraseSquareGood _ _ _ _ _
  have hsum : P G + P Gᶜ = 1 := by rw [measure_add_measure_compl hG, measure_univ]
  have hfin : P Gᶜ ≠ ⊤ := (measure_lt_top P _).ne
  calc
    (1 / 2 : ℝ≥0∞) = 1 - 1 / 2 := by norm_num
    _ ≤ 1 - P Gᶜ := tsub_le_tsub_left hbad _
    _ = P G := by rw [← hsum, ENNReal.add_sub_cancel_right hfin]

end FPPLattice
