module

public import FPPFluctuations.Lattice.Erase.Defs
public import FPPFluctuations.Lattice.Erase.RefillLaw
public import CurvatureVariance.Statements.TimeConstant.IsTimeConstant
public import FPPFluctuations.Frozen.Lattice.Defs.MinWeight
public import FPPFluctuations.Frozen.Lattice.Defs.Pt2
import FPPFluctuations.Lattice.Erase.ContactTransfer
import FPPFluctuations.Lattice.Erase.FreshSquare
import FPPFluctuations.Lattice.LocTest.Certificate
import FPPFluctuations.Lattice.Crude.ContactRoute
import FPPFluctuations.Lattice.Strip.Geodesic
import FPPFluctuations.Lattice.Strip.PassageTime
import FPPFluctuations.Lattice.ThmD
import CurvatureVariance.Infra.FPP.TimeConstantNorm
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
public import CurvatureVariance.Statements.Percolation.BondCriticalProb

/-! Pointwise erasure at a regular center, allowing lag-dependent exceptions. -/

public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

namespace FPPLattice

open CurvatureVariance CurvatureVariance.Infra.FPP

theorem measurableSet_erase_regAbove (μ : PtNorm 1) (v : ℝ≥0) (θ aS C c₁ Cs : ℝ)
    (N : ℤ) (p : Vertex 1) (l : ℝ) :
    MeasurableSet {ω | RegAbove μ v θ aS C c₁ Cs N p l ω} := by
  have heq : {ω | RegAbove μ v θ aS C c₁ Cs N p l ω} =
      ⋂ (k : ℕ) (_ : l ≤ (2 : ℝ) ^ k), {ω | LocGood μ v θ aS C c₁ Cs N p ((2 : ℝ) ^ k) ω} := by
    ext ω
    simp only [mem_iInter, mem_ofPred_eq, RegAbove]
  rw [heq]
  exact MeasurableSet.iInter fun k => MeasurableSet.iInter fun _ =>
    measurableSet_locGood μ v θ aS C c₁ Cs N p _

/-- Pointwise in the lag, with the regularity estimates supplied explicitly. -/
theorem exists_measure_apertureErase_le_of_inputs
    (h_exists_regAbove_estimates : ∀ (μ : PtNorm 1) (v : ℝ≥0) (θ aS C c₁ Cs : ℝ)
    (_hθ : 0 < θ) (_haS : 1 / 2 < aS) (_haS₁ : aS < 0.6)
    (_hC : 0 < C) (_hc₁ : 0 < c₁) (_hCs : 0 < Cs),
    ∃ A l₀ : ℝ, 1 ≤ A ∧ 1 ≤ l₀ ∧ ∀ (N : ℤ), 2 ≤ N →
      ∀ (p : Vertex 1) (l : ℝ), l₀ ≤ l → ∀ ω : Config 1,
      RegAbove μ v θ aS C c₁ Cs N p l ω →
      ∀ R : ℝ, l ≤ R → ∀ x y : Vertex 1,
        ‖point x - point p‖ ≤ R → ‖point y - point p‖ ≤ R →
        |(passageTime ω x y : ℝ) - μ.1 (point y - point x)| ≤ A * R ^ aS ∧
        (∀ γ : (latticeGraph 1).Walk x y, γ.IsPath → walkCost ω γ = passageTime ω x y →
          (γ.length : ℝ) ≤ A * (‖point y - point x‖ + R ^ aS)) ∧
        (∀ γ : (latticeGraph 1).Walk x y, γ.IsPath →
          A * R ^ aS ≤ (γ.length : ℝ) → (γ.length : ℝ) ≤ A * R →
          θ * γ.length ≤ heavyCount v ω γ) ∧
        (InStrip 0 N x → InStrip 0 N y →
          (stripTime 0 N ω x y).toReal ≤ A * (‖point y - point x‖ + R ^ aS) ∧
          ((A * R) ^ (0.9 : ℝ) ≤ N →
            |(stripTime 0 N ω x y).toReal - μ.1 (point y - point x)| ≤ A * R ^ (0.85 : ℝ))))
    (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hzero : F {0} < ENNReal.ofReal (bondCriticalProb 1)) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (_hμ : IsTimeConstant P μ)
    (κ : ℝ) (hκ : 0 < κ) (v : ℝ≥0) (θ aS C c₁ Cs : ℝ)
    (hθ : 0 < θ) (haS : 1 / 2 < aS) (haS₁ : aS < 0.6)
    (hC : 0 < C) (hc₁ : 0 < c₁) (hCs : 0 < Cs) :
    ∃ B L R₀ : ℝ, 1 ≤ B ∧ 1 ≤ L ∧ 1 ≤ R₀ ∧
      ∀ (K : StripCompetition) (a b : ℤ), 2 ≤ K.N → ApertureOrderedStarts K a b →
      (∀ j k : ℤ, |K.G₁ j - K.G₁ k| ≤ (μ.1 (pt2 0 1) - κ) * |(j : ℝ) - k|) →
      (∀ j k : ℤ, |K.G₂ j - K.G₂ k| ≤ (μ.1 (pt2 0 1) - κ) * |(j : ℝ) - k|) →
      (∀ j k : ℤ, |K.F j - K.F k| ≤ (μ.1 (pt2 0 1) - κ) * |(j : ℝ) - k|) →
      ∀ (d : ℕ) (h c : ℝ) (p : Vertex 1), let R := (2 : ℝ) ^ d
      R₀ ≤ R → 1 ≤ h → h ≤ R → ¬ apertureEraseEnd a b L R p →
      ∀ {Ω : Type*} [MeasurableSpace Ω] (ν : Measure Ω) [IsProbabilityMeasure ν]
        (E : Set (Config 1 × Ω)) (ε : ℝ≥0∞), MeasurableSet E →
        (∀ᵐ ω ∂P, (P.prod ν) {q | (apertureRefill (apertureTestEdges Cs p R) ω q.1, q.2) ∈ E} ≤ ε) →
        (P.prod ν) {q | K.IsContact q.1 c h p ∧
          RegAbove μ v θ aS C c₁ Cs K.N p (2 * R) q.1 ∧ q ∈ E} ≤
            2 * ε * P {ω | K.IsContact ω c (B * R) p} := by
  obtain ⟨A, l₀, hA, hl₀, hest⟩ :=
    h_exists_regAbove_estimates μ v θ aS C c₁ Cs hθ haS haS₁ hC hc₁ hCs
  obtain ⟨M₁, R₁, hM₁, hR₁, hfresh⟩ := erase_exists_measure_squareGood_ge_half F hexp Cs hCs
  obtain ⟨m, _, hm, _, hnorm⟩ := PtNorm.exists_bounds μ
  let δ := min (m / 2) (κ / 24)
  let M := max M₁ (A * (2 + 8 * Cs))
  have hδ : 0 < δ := lt_min (by positivity) (by positivity)
  have hδm : δ < m := (min_le_left _ _).trans_lt (by linarith)
  have hδκ : 24 * δ ≤ κ := by linarith only [min_le_right (m / 2) (κ / 24)]
  have hM : 1 ≤ M := hM₁.trans (le_max_left _ _)
  have ha₀ : 0 ≤ aS := by linarith
  have ha₁ : aS < 1 := by linarith
  obtain ⟨s₀, hs₀⟩ := eventually_atTop.mp
    ((tendsto_rpow_atTop (show 0 < 1 - aS by linarith)).eventually_ge_atTop (A / δ))
  have hpow (s : ℝ) (hs : 1 ≤ s) (hss : s₀ ≤ s) : A * s ^ aS ≤ δ * s := by
    have hh := (div_le_iff₀ hδ).mp (hs₀ s hss)
    have hs' : 0 < s := by linarith
    have hprod : s ^ (1 - aS) * s ^ aS = s := by
      rw [← Real.rpow_add hs', sub_add_cancel, Real.rpow_one]
    calc
      _ ≤ (s ^ (1 - aS) * δ) * s ^ aS := mul_le_mul_of_nonneg_right hh (by positivity)
      _ = _ := by rw [mul_comm _ δ, mul_assoc, hprod]
  obtain ⟨B, L, hB, hL, htransfer⟩ :=
    erase_exists_contact_of_exterior hA hM hδ.le hδm hκ hδκ (fun w => (hnorm w).1)
  let R₀ := max R₁ (max l₀ s₀)
  refine ⟨B, L, R₀, hB, hL, hR₁.trans (le_max_left _ _), ?_⟩
  intro K a b hN hstarts hG₁ hG₂ _ d h c p R hR hh hhr hend Ω _ ν _ E ε hE hε
  have hRone : 1 ≤ R := (hR₁.trans (le_max_left _ _)).trans hR
  by_cases hp : InStrip 0 K.N p
  · have hgeo := ae_exists_isStripWalk_isPath_walkCost_eq_stripTime F
        hzero P hP
    obtain ⟨Z, hZsub, hZm, hZnull⟩ := exists_measurable_superset_of_null (ae_iff.mp hgeo)
    let T : Set (Config 1) := {ω | K.IsContact ω c h p ∧
      RegAbove μ v θ aS C c₁ Cs K.N p (2 * R) ω ∧ ω ∉ Z}
    have hT : MeasurableSet T := by
      have hm : MeasurableSet {ω : Config 1 | K.IsContact ω c h p} :=
        measurable_prodMk_left (K.crude_measurableSet_isContact h p)
      exact hm.inter ((measurableSet_erase_regAbove μ v θ aS C c₁ Cs K.N p (2 * R)).inter hZm.compl)
    have hCtc : MeasurableSet {ω : Config 1 | K.IsContact ω c (B * R) p} :=
      measurable_prodMk_left (K.crude_measurableSet_isContact (B * R) p)
    have hconull : ∀ᵐ ω ∂P, ω ∉ Z := ae_iff.mpr (by simpa only [not_not, ofPred_mem_eq] using hZnull)
    have heq : (P.prod ν) {q | K.IsContact q.1 c h p ∧
        RegAbove μ v θ aS C c₁ Cs K.N p (2 * R) q.1 ∧ q ∈ E} =
        (P.prod ν) {q | q.1 ∈ T ∧ q ∈ E} := by
      apply measure_congr
      filter_upwards [(Measure.quasiMeasurePreserving_fst (μ := P) (ν := ν)).ae hconull] with q hq
      exact propext ⟨fun h => ⟨⟨h.1, h.2.1, hq⟩, h.2.2⟩, fun h => ⟨h.1.1, h.1.2.1, h.2⟩⟩
    rw [heq]
    refine apertureRefill_measure_inter_le (apertureTestEdges Cs p R) hP ν hT hCtc hE
      (hfresh P hP K.N hN p hp R ((le_max_left _ _).trans hR)) hε ?_
    intro exterior oldFill hold fresh hgood
    let ω := apertureRefill (apertureTestEdges Cs p R) exterior oldFill
    let ω' := apertureRefill (apertureTestEdges Cs p R) exterior fresh
    have hout : ∀ e ∉ apertureTestEdges Cs p R, ω e = ω' e := by
      intro e he
      simp only [ω, ω', apertureRefill_apply_notMem _ _ _ he]
    have hnZ := hold.2.2
    have hGω : ∀ x y, InStrip 0 K.N x → InStrip 0 K.N y →
        ∃ w : (latticeGraph 1).Walk x y, IsStripWalk 0 K.N w ∧
          (walkCost ω w : ℝ≥0∞) = stripTime 0 K.N ω x y := by
      have hgoodω : ∀ a b : ℤ, a + 2 ≤ b → ∀ u v : Vertex 1, InStrip a b u → InStrip a b v →
          ∃ w : (latticeGraph 1).Walk u v, IsStripWalk a b w ∧ w.IsPath ∧
            (walkCost ω w : ℝ≥0∞) = stripTime a b ω u v := by
        by_contra hn
        exact hnZ (hZsub hn)
      intro x y hx hy
      obtain ⟨w, hw, _, hc⟩ := hgoodω 0 K.N (by simpa only [zero_add] using hN) x y hx hy
      exact ⟨w, hw, hc⟩
    have hRlarge : l₀ ≤ 2 * R := by
      have h := (le_max_of_le_right (le_max_left l₀ s₀)).trans hR
      linarith only [h, hRone]
    have hu (x y : Vertex 1) (hx : InStrip 0 K.N x) (hy : InStrip 0 K.N y) :
        contactDist K.N ω x y ≤ A * (2 * R + 2 * (‖point x - point p‖ + ‖point y - point p‖)) := by
      let S := 2 * R + ‖point x - point p‖ + ‖point y - point p‖
      have hS (z : Vertex 1) : 0 ≤ ‖point z - point p‖ := norm_nonneg _
      have hS₁ : 1 ≤ S := by dsimp [S]; linarith only [hRone, hS x, hS y]
      have h := (hest K.N hN p (2 * R) hRlarge ω hold.2.1 S
        (by dsimp [S]; linarith only [hS x, hS y]) x y
        (by dsimp [S]; linarith only [hRone, hS y]) (by dsimp [S]; linarith only [hRone, hS x])).2.2.2 hx hy
      have hrpow : S ^ aS ≤ S := by
        simpa only [Real.rpow_one] using Real.rpow_le_rpow_of_exponent_le hS₁ ha₁.le
      have hd := norm_sub_le_norm_sub_add_norm_sub (point y) (point p) (point x)
      rw [norm_sub_rev (point p) (point x)] at hd
      exact h.1.trans (mul_le_mul_of_nonneg_left
        (by dsimp [S] at hrpow; linarith only [hrpow, hd]) (zero_le_one.trans hA))
    have hl (x y : Vertex 1) (hx : InStrip 0 K.N x) (hy : InStrip 0 K.N y) :
        μ.1 (point y - point x) ≤ contactDist K.N ω x y +
          δ * (2 * R + ‖point x - point p‖ + ‖point y - point p‖) := by
      let S := 2 * R + ‖point x - point p‖ + ‖point y - point p‖
      have hS (z : Vertex 1) : 0 ≤ ‖point z - point p‖ := norm_nonneg _
      have hS₁ : 1 ≤ S := by dsimp [S]; linarith only [hRone, hS x, hS y]
      have hss₀ : s₀ ≤ S := by
        have h := (le_max_of_le_right (le_max_right l₀ s₀)).trans hR
        dsimp [S]
        linarith only [h, hRone, hS x, hS y]
      have h := (hest K.N hN p (2 * R) hRlarge ω hold.2.1 S
        (by dsimp [S]; linarith only [hS x, hS y]) x y
        (by dsimp [S]; linarith only [hRone, hS y]) (by dsimp [S]; linarith only [hRone, hS x])).1
      have hd : (passageTime ω x y : ℝ) ≤ contactDist K.N ω x y := by
        have hd := ENNReal.toReal_mono (contact_stripTime_lt_top hN ω hx hy).ne
          (passageTime_le_stripTime _ _ _ _ _)
        rwa [ENNReal.coe_toReal] at hd
      have herr := (neg_le_abs _).trans h
      have hpowS := hpow S hS₁ hss₀
      change _ ≤ _ + δ * S
      linarith only [hd, herr, hpowS]
    have hball (x : Vertex 1) (hx : InTestSquare Cs p R x) : ‖point x - point p‖ ≤ 2 * (Cs * R) :=
      (erase_point_dist_le_coordinates p x).trans ((add_le_add hx.1 hx.2).trans_eq (by ring))
    have hsqOld (x y : Vertex 1) (hx : InStrip 0 K.N x) (hy : InStrip 0 K.N y)
        (hxs : InTestSquare Cs p R x) (hys : InTestSquare Cs p R y) :
        contactDist K.N ω x y ≤ M * R := by
      have h₁ := mul_le_mul_of_nonneg_left (add_le_add (hball x hxs) (hball y hys))
        (show 0 ≤ 2 * A by positivity)
      have h₂ := mul_le_mul_of_nonneg_right (le_max_right M₁ (A * (2 + 8 * Cs))) (zero_le_one.trans hRone)
      nlinarith only [hu x y hx hy, h₁, h₂]
    have hsqNew (x y : Vertex 1) (hx : InStrip 0 K.N x) (hy : InStrip 0 K.N y)
        (hxs : InTestSquare Cs p R x) (hys : InTestSquare Cs p R y) :
        contactDist K.N ω' x y ≤ M * R := by
      refine (contactDist_le_iff hN ω' hx hy (by positivity)).mpr ?_
      exact (eraseSquareGood_refill (old := exterior) hgood).stripTime_le hx hy hxs hys |>.trans
        (ENNReal.ofReal_le_ofReal (mul_le_mul_of_nonneg_right (le_max_left _ _) (zero_le_one.trans hRone)))
    have hcenter : InTestSquare Cs p R p := by
      simp only [InTestSquare, sub_self, Int.cast_zero, abs_zero, and_self]
      positivity
    exact htransfer K a b hN hstarts hG₁ hG₂ Cs R h c p ω ω' hCs hRone (zero_le_one.trans hh) hhr
      hend hout hu hl
      (fun x y hx hy => erase_contactDist_le_add_of_exterior (by positivity) hN
        (fun e he => (hout e he).symm) hsqOld hx hy)
      (fun x y hx hy => erase_contactDist_le_add_of_exterior (by positivity) hN hout hsqNew hx hy)
      (fun x hx hxs => hsqOld x p hx hp hxs hcenter) hGω hold.1
  · have heq : {q : Config 1 × Ω | K.IsContact q.1 c h p ∧
        RegAbove μ v θ aS C c₁ Cs K.N p (2 * R) q.1 ∧ q ∈ E} = ∅ :=
      Set.eq_empty_iff_forall_notMem.mpr fun _ hq => hp (K.contact_inStrip _ hq.1)
    rw [heq, measure_empty]
    exact zero_le

end FPPLattice
