module

public import FPPFluctuations.Lattice.Erase.Defs
public import CurvatureVariance.Statements.Weights.IsIIDWeights
public import CurvatureVariance.Statements.TimeConstant.IsTimeConstant
import FPPFluctuations.Lattice.Erase.Finish
import FPPFluctuations.Lattice.Erase.Pointwise
import FPPFluctuations.Lattice.LocTest.Certificate
import FPPFluctuations.Lattice.LocTest.Probability
import FPPFluctuations.Lattice.LocTest.Tail
import FPPFluctuations.Lattice.Classical.Paths
import FPPFluctuations.Lattice.PowTransfer.Integral
import Mathlib.MeasureTheory.OuterMeasure.BorelCantelli
public import FPPFluctuations.Lattice.StripCompare.Boxes
import FPPFluctuations.Lattice.PowTransfer.Measurable
import FPPFluctuations.Lattice.StripCompare.Crossing
import FPPFluctuations.Lattice.StrictCmp.HighEdges

/-! The local one-step repair charge from aperture.tex, lines 287–294. -/

public section

open CurvatureVariance MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology BigOperators

namespace FPPLattice

/-- All strip edges with both endpoints within Euclidean distance ten of p. -/
@[expose] noncomputable def apertureMoveEdges (N : ℤ) (p : Vertex 1) : Finset (Edge 1) := by
  classical
  let vertices := (stripCompare_box p 10).filter fun z => ‖point z - point p‖ ≤ 10
  let edges := vertices.sym2.filter fun e => e ∈ (latticeGraph 1).edgeSet
  exact (edges.attach.image fun e => (⟨e.1, Finset.mem_filter.mp e.2 |>.2⟩ : Edge 1)).filter
    (· ∈ stripEdgeSet 0 N)

/-- The one-step repair cost H_p. -/
@[expose] noncomputable def apertureMoveCost (N : ℤ) (ω : Config 1) (p : Vertex 1) : ℝ≥0 :=
  1 + ∑ e ∈ apertureMoveEdges N p, ω e

/-- The integrated shift charge is finite almost everywhere by the charge bound. -/
@[expose] noncomputable def StripCompetition.moveCharge (K : StripCompetition) (c : ℝ)
    (ω : Config 1) : ℝ≥0∞ :=
  ∑' p : Vertex 1,
    Set.indicator {q : Vertex 1 | K.IsContact ω c (apertureMoveCost K.N ω q) q}
      (fun q => (apertureMoveCost K.N ω q : ℝ≥0∞)) p

theorem measurable_apertureMoveCost (N : ℤ) (p : Vertex 1) :
    Measurable (fun ω : Config 1 => apertureMoveCost N ω p) :=
  measurable_const.add (Finset.measurable_sum _ fun e _ => measurable_pi_apply e)

theorem StripCompetition.measurable_moveCharge (K : StripCompetition) :
    Measurable (Function.uncurry K.moveCharge) := by
  classical
  refine Measurable.tsum fun p => ?_
  let H : ℝ × Config 1 → ℝ≥0 := fun q => apertureMoveCost K.N q.2 p
  have hH : Measurable H := (measurable_apertureMoveCost K.N p).comp measurable_snd
  simpa only [Set.indicator, Set.mem_ofPred_eq] using
    hH.coe_nnreal_ennreal.ite
      (powTransfer_measurableSet_contact K _ hH.coe_nnreal_real p) measurable_const

theorem mem_apertureMoveEdges {N : ℤ} {p : Vertex 1} {e : Edge 1} :
    e ∈ apertureMoveEdges N p ↔
      e ∈ stripEdgeSet 0 N ∧ ∀ z ∈ e.val, ‖point z - point p‖ ≤ 10 := by
  classical
  constructor
  · intro he
    obtain ⟨he, hs⟩ := Finset.mem_filter.mp he
    obtain ⟨d, _, hd⟩ := Finset.mem_image.mp he
    have hm := Finset.mem_sym2_iff.mp (Finset.mem_filter.mp d.property).1
    refine ⟨hs, fun z hz => (Finset.mem_filter.mp (hm z ?_)).2⟩
    rwa [congrArg Subtype.val hd]
  · rintro ⟨hs, hb⟩
    refine Finset.mem_filter.mpr ⟨Finset.mem_image.mpr ?_, hs⟩
    have he : e.val ∈ ((stripCompare_box p 10).filter
        fun z => ‖point z - point p‖ ≤ 10).sym2.filter
        fun d => d ∈ (latticeGraph 1).edgeSet := by
      exact Finset.mem_filter.mpr ⟨Finset.mem_sym2_iff.mpr fun z hz =>
        Finset.mem_filter.mpr ⟨stripCompare_mem_box (by simpa using hb z hz), hb z hz⟩,
        e.property⟩
    exact ⟨⟨e.val, he⟩, Finset.mem_attach _ _, Subtype.ext rfl⟩

private theorem apertureMoveEdges_card_le (N : ℤ) (p : Vertex 1) :
    (apertureMoveEdges N p).card ≤ 21 ^ 4 := by
  classical
  unfold apertureMoveEdges
  refine (Finset.card_filter_le ..).trans ((Finset.card_image_le).trans ?_)
  rw [Finset.card_attach]
  refine (Finset.card_filter_le _ (fun e => e ∈ (latticeGraph 1).edgeSet)).trans ?_
  rw [Finset.card_sym2]
  have h := (Finset.card_filter_le (stripCompare_box p 10) (fun z => ‖point z - point p‖ ≤ 10)).trans
    (stripCompare_card_box_le p 10)
  exact (Nat.choose_le_choose 2 (Nat.add_le_add_right h 1)).trans (by norm_num [Nat.choose_two_right])

private theorem apertureMoveCost_tail (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (P : Measure (Config 1)) [IsProbabilityMeasure P] (hP : IsIIDWeights P F) :
    ∃ (D d R : ℝ), 0 < D ∧ 0 < d ∧
      ∀ (N : ℤ) (p : Vertex 1) (r : ℝ), R ≤ r →
        P {ω | r / 2 < (apertureMoveCost N ω p : ℝ)} ≤
          ENNReal.ofReal (D * Real.exp (-(d * r))) := by
  obtain ⟨D, d, hD, hd, htail⟩ := measure_sum_weight_gt_le F hexp
  refine ⟨D, d / 4, 4 * (1 + D * 21 ^ 4), hD, by positivity, ?_⟩
  intro N p r hr
  let S := apertureMoveEdges N p
  have hcard : (S.card : ℝ) ≤ 21 ^ 4 := by exact_mod_cast apertureMoveEdges_card_le N p
  have hs : 0 ≤ r / 4 := by linarith only [hr, show 0 ≤ D * 21 ^ 4 by positivity]
  refine (measure_mono (t := {ω | D * S.card + r / 4 < ∑ e ∈ S, (ω e : ℝ)}) ?_).trans
    ((htail P hP S (r / 4) hs).trans (ENNReal.ofReal_le_ofReal ?_))
  · intro ω hω
    change r / 2 < (apertureMoveCost N ω p : ℝ) at hω
    rw [apertureMoveCost, NNReal.coe_add, NNReal.coe_one, NNReal.coe_sum] at hω
    change D * S.card + r / 4 < ∑ e ∈ S, (ω e : ℝ)
    linarith only [hr, hω, mul_le_mul_of_nonneg_left hcard hD.le]
  · apply mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr _) hD.le
    linarith only [mul_nonneg hd.le (Nat.cast_nonneg S.card : (0 : ℝ) ≤ S.card)]

private theorem apertureMoveCost_refill {Cs R : ℝ} (hR : 10 ≤ Cs * R)
    (N : ℤ) (p : Vertex 1) (ω fresh : Config 1) :
    apertureMoveCost N (apertureRefill (apertureTestEdges Cs p R) ω fresh) p =
      apertureMoveCost N fresh p := by
  unfold apertureMoveCost
  congr 1
  apply Finset.sum_congr rfl
  intro e he
  apply apertureRefill_apply_mem
  intro z hz
  have hn := (mem_apertureMoveEdges.mp he).2 z hz
  have h₁ := (stripCompare_abs_fst_le_norm (point z - point p)).trans (hn.trans hR)
  have h₂ := (stripCompare_abs_snd_le_norm (point z - point p)).trans (hn.trans hR)
  change |(z.1 : ℝ) - p.1| ≤ _ at h₁
  change |(z.2 0 : ℝ) - p.2 0| ≤ _ at h₂
  simpa only [InTestSquare, Int.cast_sub] using And.intro h₁ h₂

private def apertureMoveExceptional (μ : PtNorm 1) (v : ℝ≥0)
    (θ aS C c₁ Cs : ℝ) (N : ℤ) (R : ℝ) (p : Vertex 1) : Set (Config 1) :=
  {ω | R / 2 < (apertureMoveCost N ω p : ℝ) ∨ ¬ LocGood μ v θ aS C c₁ Cs N p R ω}

private theorem apertureMoveExceptional_measurable (μ : PtNorm 1) (v : ℝ≥0)
    (θ aS C c₁ Cs : ℝ) (N : ℤ) (R : ℝ) (p : Vertex 1) :
    MeasurableSet (apertureMoveExceptional μ v θ aS C c₁ Cs N R p) :=
  (measurableSet_lt measurable_const (measurable_apertureMoveCost N p).coe_nnreal_real).union
    (measurableSet_locGood μ v θ aS C c₁ Cs N p R).compl

private theorem apertureMoveExceptional_refill {μ : PtNorm 1} {v : ℝ≥0}
    {θ aS C c₁ Cs R : ℝ} (hR : 10 ≤ Cs * R) (N : ℤ) (p : Vertex 1) (ω : Config 1) :
    {fresh | apertureRefill (apertureTestEdges Cs p R) ω fresh ∈
      apertureMoveExceptional μ v θ aS C c₁ Cs N R p} =
        apertureMoveExceptional μ v θ aS C c₁ Cs N R p := by
  ext fresh
  have hg := locGood_congr μ v θ aS C c₁ Cs N p R
    (ω := apertureRefill (apertureTestEdges Cs p R) ω fresh) (ω' := fresh)
    (fun e he => apertureRefill_apply_mem _ _ _ (e := e) he)
  simp only [Set.mem_ofPred_eq, apertureMoveExceptional, apertureMoveCost_refill hR, hg]

private theorem apertureMove_dyadic_mono {i j : ℕ} (h : i ≤ j) :
    (2 : ℝ) ^ i ≤ 2 ^ j := pow_le_pow_right₀ (by norm_num) h

private theorem apertureMove_exists_scale {μ : PtNorm 1} {v : ℝ≥0}
    {θ aS C c₁ Cs : ℝ} {N : ℤ} {J : ℕ} {ω : Config 1} {p : Vertex 1}
    (hfinite : {i : ℕ | ¬LocGood μ v θ aS C c₁ Cs N p ((2 : ℝ) ^ i) ω}.Finite)
    (hlarge : (2 : ℝ) ^ J < (apertureMoveCost N ω p : ℝ)) :
    ∃ n : ℕ, let R := (2 : ℝ) ^ (J + n)
      (apertureMoveCost N ω p : ℝ) ≤ R ∧ RegAbove μ v θ aS C c₁ Cs N p (2 * R) ω ∧
        ω ∈ apertureMoveExceptional μ v θ aS C c₁ Cs N R p := by
  classical
  have hex : ∃ j : ℕ, (apertureMoveCost N ω p : ℝ) ≤ (2 : ℝ) ^ j := by
    obtain ⟨j, hj⟩ := exists_nat_ge (apertureMoveCost N ω p : ℝ)
    exact ⟨j, hj.trans (by exact_mod_cast j.lt_two_pow_self.le)⟩
  let j := Nat.find hex
  have hj : (apertureMoveCost N ω p : ℝ) ≤ (2 : ℝ) ^ j := Nat.find_spec hex
  have hjJ : J < j := lt_of_not_ge fun h => hlarge.not_ge (hj.trans (apertureMove_dyadic_mono h))
  have hhalf : (2 : ℝ) ^ j / 2 < (apertureMoveCost N ω p : ℝ) := by
    have heq : j - 1 + 1 = j := by omega
    rw [← heq, pow_succ, mul_div_cancel_right₀ _ (by norm_num : (2 : ℝ) ≠ 0)]
    exact lt_of_not_ge (Nat.find_min hex (by omega))
  have hs (m : ℕ) (hm : j ≤ m) (hreg : RegAbove μ v θ aS C c₁ Cs N p (2 * (2 : ℝ) ^ m) ω)
      (hev : ω ∈ apertureMoveExceptional μ v θ aS C c₁ Cs N ((2 : ℝ) ^ m) p) :
      ∃ n : ℕ, let R := (2 : ℝ) ^ (J + n)
        (apertureMoveCost N ω p : ℝ) ≤ R ∧ RegAbove μ v θ aS C c₁ Cs N p (2 * R) ω ∧
          ω ∈ apertureMoveExceptional μ v θ aS C c₁ Cs N R p := by
    refine ⟨m - J, ?_⟩
    rw [show J + (m - J) = m by omega]
    exact ⟨hj.trans (apertureMove_dyadic_mono hm), hreg, hev⟩
  by_cases hreg : RegAbove μ v θ aS C c₁ Cs N p (2 * (2 : ℝ) ^ j) ω
  · exact hs j le_rfl hreg (Or.inl hhalf)
  · simp only [RegAbove, not_forall] at hreg
    obtain ⟨i, hi, hibad⟩ := hreg
    let B := hfinite.toFinset
    have hiB : i ∈ B := (Set.Finite.mem_toFinset hfinite).mpr hibad
    obtain ⟨m, hm, hmax⟩ := B.exists_max_image id ⟨i, hiB⟩
    have him : i ≤ m := hmax i hiB
    have hjm : j ≤ m := by
      by_contra! h
      have h' := (apertureMove_dyadic_mono (show i ≤ j from him.trans h.le))
      have hp : (0 : ℝ) < 2 ^ j := by positivity
      linarith only [hi, h', hp]
    refine hs m hjm (fun i' hi' => ?_) (Or.inr ((Set.Finite.mem_toFinset hfinite).mp hm))
    by_contra hbad
    have hi'B : i' ∈ B := (Set.Finite.mem_toFinset hfinite).mpr hbad
    have h := apertureMove_dyadic_mono (show i' ≤ m from hmax i' hi'B)
    have hpos : (0 : ℝ) < 2 ^ m := by positivity
    linarith only [hi', h, hpos]

private noncomputable def apertureMoveCount (K : StripCompetition) (h : ℝ)
    (B : Vertex 1 → Set (Config 1)) (z : ℝ × Config 1) : ℝ≥0∞ :=
  ∑' p : Vertex 1, ({z : ℝ × Config 1 | K.IsContact z.2 z.1 h p ∧ z.2 ∈ B p}).indicator
    (fun _ => 1) z

private theorem apertureMove_count_set_measurable (K : StripCompetition) (h : ℝ)
    (B : Vertex 1 → Set (Config 1)) (hB : ∀ p, MeasurableSet (B p)) (p : Vertex 1) :
    MeasurableSet {z : ℝ × Config 1 | K.IsContact z.2 z.1 h p ∧ z.2 ∈ B p} :=
  (powTransfer_measurableSet_contact K _ measurable_const p).inter (measurable_snd (hB p))

private theorem apertureMove_count_measurable (K : StripCompetition) (h : ℝ)
    (B : Vertex 1 → Set (Config 1)) (hB : ∀ p, MeasurableSet (B p)) :
    Measurable (apertureMoveCount K h B) :=
  Measurable.tsum fun p => measurable_const.indicator
    (apertureMove_count_set_measurable K h B hB p)

private theorem apertureMove_count_integral (P : Measure (Config 1)) (K : StripCompetition)
    (h : ℝ) (B : Vertex 1 → Set (Config 1)) (hB : ∀ p, MeasurableSet (B p)) :
    (∫⁻ c : ℝ, ∫⁻ ω, apertureMoveCount K h B (c, ω) ∂P) =
      ∫⁻ c : ℝ, ∑' p : Vertex 1, P {ω | K.IsContact ω c h p ∧ ω ∈ B p} := by
  apply lintegral_congr
  intro c
  have hm (p : Vertex 1) :
      MeasurableSet {ω | K.IsContact ω c h p ∧ ω ∈ B p} :=
    measurable_prodMk_left (apertureMove_count_set_measurable K h B hB p)
  change (∫⁻ ω, ∑' p : Vertex 1, ({ω | K.IsContact ω c h p ∧ ω ∈ B p} :
    Set (Config 1)).indicator (fun _ => 1) ω ∂P) = _
  rw [lintegral_tsum (fun p => (measurable_const.indicator (hm p)).aemeasurable)]
  exact tsum_congr fun p => (lintegral_indicator_const (hm p) 1).trans (one_mul _)

private theorem apertureMove_integral_le_series (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (K : StripCompetition) (μ : PtNorm 1) (v : ℝ≥0) (θ aS C c₁ Cs : ℝ) (J : ℕ)
    (hfinite : ∀ᵐ ω ∂P, ∀ p : Vertex 1,
      {i : ℕ | ¬LocGood μ v θ aS C c₁ Cs K.N p ((2 : ℝ) ^ i) ω}.Finite) :
    let R (n : ℕ) : ℝ := 2 ^ (J + n)
    (∫⁻ c : ℝ, ∫⁻ ω, K.moveCharge c ω ∂P) ≤
      ENNReal.ofReal (R 0) * K.contactMass P (R 0) +
        ∑' n : ℕ, ENNReal.ofReal (R n) * ∫⁻ c : ℝ, ∑' p : Vertex 1,
          P {ω | K.IsContact ω c (R n) p ∧
            RegAbove μ v θ aS C c₁ Cs K.N p (2 * R n) ω ∧
            ω ∈ apertureMoveExceptional μ v θ aS C c₁ Cs K.N (R n) p} := by
  classical
  let R (n : ℕ) : ℝ := 2 ^ (J + n)
  change _ ≤ ENNReal.ofReal (R 0) * _ + ∑' n : ℕ, ENNReal.ofReal (R n) * _
  let B (n : ℕ) (p : Vertex 1) :=
    {ω | RegAbove μ v θ aS C c₁ Cs K.N p (2 * R n) ω} ∩
      apertureMoveExceptional μ v θ aS C c₁ Cs K.N (R n) p
  let base := apertureMoveCount K (R 0) (fun _ => Set.univ)
  let tail (n : ℕ) := apertureMoveCount K (R n) (B n)
  have hB (n : ℕ) (p : Vertex 1) : MeasurableSet (B n p) :=
    (measurableSet_erase_regAbove ..).inter (apertureMoveExceptional_measurable ..)
  have hbase : Measurable base := apertureMove_count_measurable K (R 0) (fun _ => Set.univ)
    (fun _ => MeasurableSet.univ)
  have htail (n : ℕ) : Measurable (tail n) := apertureMove_count_measurable K (R n) (B n) (hB n)
  have hpoint (c : ℝ) : ∀ᵐ ω ∂P, K.moveCharge c ω ≤
      ENNReal.ofReal (R 0) * base (c, ω) + ∑' n, ENNReal.ofReal (R n) * tail n (c, ω) := by
    filter_upwards [hfinite] with ω hω
    let I (h : ℝ) (A : Vertex 1 → Set (Config 1)) (p : Vertex 1) : ℝ≥0∞ :=
      ({z : ℝ × Config 1 | K.IsContact z.2 z.1 h p ∧ z.2 ∈ A p}).indicator
        (fun _ => 1) (c, ω)
    change (∑' p : Vertex 1, if K.IsContact ω c ↑(apertureMoveCost K.N ω p) p
      then (apertureMoveCost K.N ω p : ℝ≥0∞) else 0) ≤
      ENNReal.ofReal (R 0) * (∑' p, I (R 0) (fun _ => Set.univ) p) +
        ∑' n, ENNReal.ofReal (R n) * (∑' p, I (R n) (B n) p)
    simp_rw [← ENNReal.tsum_mul_left]
    rw [ENNReal.tsum_comm (f := fun n p => ENNReal.ofReal (R n) * I (R n) (B n) p),
      ← ENNReal.tsum_add]
    apply ENNReal.tsum_le_tsum
    intro p
    split_ifs with hc
    · have hcast (n : ℕ) (h : (apertureMoveCost K.N ω p : ℝ) ≤ R n) :
          (apertureMoveCost K.N ω p : ℝ≥0∞) ≤ ENNReal.ofReal (R n) := by
        rw [← ENNReal.ofReal_coe_nnreal]
        exact ENNReal.ofReal_le_ofReal h
      by_cases hw : (apertureMoveCost K.N ω p : ℝ) ≤ R 0
      · have hb : I (R 0) (fun _ => Set.univ) p = 1 :=
          by
            apply Set.indicator_of_mem
            exact ⟨powTransfer_contact_mono K hw hc, Set.mem_univ _⟩
        exact (hcast 0 hw).trans (by rw [hb, mul_one]; exact le_self_add)
      · obtain ⟨n, hn, hreg, hev⟩ := apertureMove_exists_scale (hω p) (J := J)
          (by simpa only [R, Nat.add_zero] using lt_of_not_ge hw)
        have ht : I (R n) (B n) p = 1 :=
          by
            apply Set.indicator_of_mem
            exact ⟨powTransfer_contact_mono K hn hc, hreg, hev⟩
        calc
          _ ≤ ENNReal.ofReal (R n) * I (R n) (B n) p := by rw [ht, mul_one]; exact hcast n hn
          _ ≤ ∑' i, ENNReal.ofReal (R i) * I (R i) (B i) p :=
            ENNReal.le_tsum (f := fun i => ENNReal.ofReal (R i) * I (R i) (B i) p) n
          _ ≤ _ := le_add_self
    · exact zero_le
  have hb : Measurable (fun z => ENNReal.ofReal (R 0) * base z) := measurable_const.mul hbase
  have ht (n : ℕ) : Measurable (fun z => ENNReal.ofReal (R n) * tail n z) :=
    measurable_const.mul (htail n)
  refine (lintegral_mono fun c => lintegral_mono_ae (hpoint c)).trans ?_
  rw [← lintegral_prod (fun z : ℝ × Config 1 =>
    ENNReal.ofReal (R 0) * base z + ∑' n, ENNReal.ofReal (R n) * tail n z)
      (hb.add (Measurable.tsum ht)).aemeasurable, lintegral_add_left hb,
    lintegral_tsum (fun n => (ht n).aemeasurable), lintegral_const_mul _ hbase,
    lintegral_prod _ hbase.aemeasurable,
    apertureMove_count_integral P K _ _ (fun _ => MeasurableSet.univ)]
  simp only [Set.mem_univ, and_true]
  apply add_le_add_right
  apply ENNReal.tsum_le_tsum
  intro n
  rw [lintegral_const_mul _ (htail n), lintegral_prod _ (htail n).aemeasurable,
    apertureMove_count_integral P K _ _ (hB n)]
  exact le_rfl

private theorem apertureMove_dyadic_inv_le (J n : ℕ) :
    ENNReal.ofReal (((2 : ℝ) ^ (J + n))⁻¹) ≤ (2⁻¹ : ℝ≥0∞) ^ n := by
  have hp := apertureMove_dyadic_mono (Nat.le_add_left n J)
  refine (ENNReal.ofReal_le_ofReal (inv_anti₀ (by positivity) hp)).trans_eq ?_
  rw [← inv_pow, ENNReal.ofReal_pow (by positivity), ENNReal.ofReal_inv_of_pos (by norm_num)]
  norm_num

private theorem apertureMove_finite_failures (P : Measure (Config 1))
    (μ : PtNorm 1) (v : ℝ≥0) (θ aS C c₁ Cs : ℝ) (N : ℤ) (J : ℕ) (D : ℝ≥0∞)
    (hD : D ≠ ⊤)
    (htail : ∀ (n : ℕ) (p : Vertex 1),
      P (apertureMoveExceptional μ v θ aS C c₁ Cs N ((2 : ℝ) ^ (J + n)) p) ≤
        D * (2⁻¹ : ℝ≥0∞) ^ n) :
    ∀ᵐ ω ∂P, ∀ p : Vertex 1,
      {i : ℕ | ¬LocGood μ v θ aS C c₁ Cs N p ((2 : ℝ) ^ i) ω}.Finite := by
  refine ae_all_iff.mpr fun p => ?_
  let E (n : ℕ) := apertureMoveExceptional μ v θ aS C c₁ Cs N ((2 : ℝ) ^ (J + n)) p
  have hsum : (∑' n, P (E n)) ≤ D * 2 := by
    refine (ENNReal.tsum_le_tsum (fun n => htail n p)).trans_eq ?_
    rw [ENNReal.tsum_mul_left, ENNReal.tsum_geometric_two]
  filter_upwards [ae_eventually_notMem
    (ne_top_of_le_ne_top (ENNReal.mul_ne_top hD (by norm_num)) hsum)] with ω hω
  obtain ⟨m, hm⟩ := eventually_atTop.mp hω
  refine (Finset.range (J + m)).finite_toSet.subset ?_
  intro i hi
  apply Finset.mem_range.mpr
  by_contra! h
  apply hm (i - J) (by omega)
  change ω ∈ apertureMoveExceptional μ v θ aS C c₁ Cs N ((2 : ℝ) ^ (J + (i - J))) p
  rw [show J + (i - J) = i by omega]
  exact Or.inr hi

/-- Uniform integrability of the shift charge given a polynomial contact bound and a
vertical gap for the offers. -/
theorem exists_apertureMoveCharge_integral_bound (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ)
    (κ M : ℝ) (hκ : 0 < κ) (hM : 0 < M) :
    ∃ C : ℝ, 0 < C ∧ ∀ (K : StripCompetition) (a b : ℤ), 2 ≤ K.N →
      ApertureOrderedStarts K a b →
      (∀ j k : ℤ, |K.G₁ j - K.G₁ k| ≤ (μ.1 (pt2 0 1) - κ) * |(j : ℝ) - k|) →
      (∀ j k : ℤ, |K.G₂ j - K.G₂ k| ≤ (μ.1 (pt2 0 1) - κ) * |(j : ℝ) - k|) →
      (∀ j k : ℤ, |K.F j - K.F k| ≤ (μ.1 (pt2 0 1) - κ) * |(j : ℝ) - k|) →
      (∀ h : ℝ, 1 ≤ h → K.contactMass P h ≤ ENNReal.ofReal (M * h ^ M)) →
      (∫⁻ c : ℝ, ∫⁻ ω, K.moveCharge c ω ∂P) ≤ ENNReal.ofReal C := by
  let aS : ℝ := 0.55
  have haS : 1 / 2 < aS := by norm_num [aS]
  have haS₁ : aS < 0.6 := by norm_num [aS]
  obtain ⟨v, _, θ, A, c₁, Cs, c, ξ, Rtest, hθ, hA, hc₁, hCs, hc, hξ, _, htest⟩ :=
    exists_measure_not_locGood_le F hexp hatom aS haS haS₁
  obtain ⟨B, Rerase, hB, hRerase, herase⟩ :=
    lintegral_apertureErase_le F hexp (zero_atom_lt_bondCriticalProb_of_minWeight hatom) P hP μ hμ κ hκ v θ aS A c₁ Cs hθ haS haS₁ hA hc₁ hCs
  obtain ⟨D, d, Rweight, hD, hd, hweight⟩ := apertureMoveCost_tail F hexp P hP
  let k := max 3 ⌈M⌉₊
  obtain ⟨R₁, hR₁⟩ := eventually_atTop.mp (locTest_eventually_power_mul_exp_le hξ hc (k + 2))
  obtain ⟨R₂, hR₂⟩ := eventually_atTop.mp
    (locTest_eventually_power_mul_exp_le (q := 1) zero_lt_one hd (k + 2))
  let J := ⌈max (max Rtest Rerase) (max (max R₁ R₂) (max Rweight (10 / Cs)))⌉₊
  let R (n : ℕ) : ℝ := 2 ^ (J + n)
  have hcut (n : ℕ) : max (max Rtest Rerase) (max (max R₁ R₂) (max Rweight (10 / Cs))) ≤ R n :=
    (Nat.le_ceil _).trans (by
      change (J : ℝ) ≤ (2 : ℝ) ^ (J + n)
      exact_mod_cast (Nat.le_add_right J n).trans (J + n).lt_two_pow_self.le)
  have hR (n : ℕ) : 1 ≤ R n := one_le_pow₀ (by norm_num)
  let ε (r : ℝ) := (D + A) / r ^ (k + 2)
  let W := 1 + M * B ^ M
  have hW : 0 < W := by
    dsimp [W]
    have hb : 0 ≤ B := zero_le_one.trans hB
    positivity
  let baseBound := R 0 * (M * R 0 ^ M)
  let tailBound := B * (D + A) * W
  have hbPos : 0 < baseBound := mul_pos (zero_lt_one.trans_le (hR 0))
    (mul_pos hM (Real.rpow_pos_of_pos (zero_lt_one.trans_le (hR 0)) _))
  have htNonneg : 0 ≤ tailBound := by
    dsimp [tailBound]
    exact mul_nonneg (mul_nonneg (zero_le_one.trans hB) (add_nonneg hD.le hA.le)) hW.le
  refine ⟨baseBound + tailBound * 2, add_pos_of_pos_of_nonneg hbPos (by positivity), ?_⟩
  intro K a b hN hstarts hg₁ hg₂ hf hmass
  let E (n : ℕ) := apertureMoveExceptional μ v θ aS A c₁ Cs K.N (R n)
  have heps (n : ℕ) (p : Vertex 1) : P (E n p) ≤ ENNReal.ofReal (ε (R n)) := by
    have hcut' := hcut n
    simp only [max_le_iff] at hcut'
    have hpos : 0 < (R n) ^ (k + 2) := pow_pos (zero_lt_one.trans_le (hR n)) _
    have ha : Real.exp (-(c * R n ^ ξ)) ≤ 1 / R n ^ (k + 2) :=
      (le_div_iff₀ hpos).mpr (by rw [mul_comm]; exact hR₁ (R n) hcut'.2.1.1)
    have hd' : Real.exp (-(d * R n)) ≤ 1 / R n ^ (k + 2) :=
      (le_div_iff₀ hpos).mpr (by rw [mul_comm]; simpa only [Real.rpow_one] using hR₂ (R n) hcut'.2.1.2)
    refine (measure_union_le _ _).trans ((add_le_add
      (hweight K.N p (R n) hcut'.2.2.1)
      (htest P hP μ hμ K.N hN p (R n) hcut'.1.1)).trans ?_)
    rw [← ENNReal.ofReal_add (by positivity) (by positivity)]
    apply ENNReal.ofReal_le_ofReal
    calc
      _ ≤ D * (1 / R n ^ (k + 2)) + A * (1 / R n ^ (k + 2)) :=
        add_le_add (mul_le_mul_of_nonneg_left hd' hD.le) (mul_le_mul_of_nonneg_left ha hA.le)
      _ = ε (R n) := by dsimp [ε]; ring
  have hsmall (n : ℕ) : ENNReal.ofReal (ε (R n)) ≤
      ENNReal.ofReal (D + A) * (2⁻¹ : ℝ≥0∞) ^ n := by
    have hpow : R n ≤ R n ^ (k + 2) := by
      simpa only [pow_one] using (pow_le_pow_right₀ (hR n) (show 1 ≤ k + 2 by omega))
    have hpos := zero_lt_one.trans_le (hR n)
    calc
      _ ≤ ENNReal.ofReal ((D + A) * (R n)⁻¹) := by
        apply ENNReal.ofReal_le_ofReal
        dsimp only [ε]
        rw [div_eq_mul_inv]
        exact mul_le_mul_of_nonneg_left (inv_anti₀ hpos hpow) (add_nonneg hD.le hA.le)
      _ ≤ _ := by
        rw [ENNReal.ofReal_mul (add_nonneg hD.le hA.le)]
        exact mul_le_mul_right (apertureMove_dyadic_inv_le J n) _
  have hfinite := apertureMove_finite_failures P μ v θ aS A c₁ Cs K.N J _ ENNReal.ofReal_ne_top
    (fun n p => (heps n p).trans (hsmall n))
  refine (apertureMove_integral_le_series P K μ v θ aS A c₁ Cs J hfinite).trans ?_
  change ENNReal.ofReal (R 0) * _ + (∑' n : ℕ, ENNReal.ofReal (R n) * _) ≤ _
  rw [ENNReal.ofReal_add hbPos.le (by positivity), ENNReal.ofReal_mul htNonneg]
  rw [show ENNReal.ofReal (2 : ℝ) = 2 by norm_num]
  apply add_le_add
  · rw [ENNReal.ofReal_mul (zero_le_one.trans (hR 0))]
    exact mul_le_mul_right (hmass _ (hR 0)) _
  · rw [← ENNReal.tsum_geometric_two, ← ENNReal.tsum_mul_left]
    apply ENNReal.tsum_le_tsum
    intro n
    have hcut' := hcut n
    simp only [max_le_iff] at hcut'
    have hsupport : 10 ≤ Cs * R n := by
      simpa only [mul_comm] using (div_le_iff₀ hCs).mp hcut'.2.2.2
    have he := herase K a b hN hstarts hg₁ hg₂ hf (J + n) (R n) hcut'.1.2 (hR n) le_rfl
      (E n) (ENNReal.ofReal (ε (R n))) (fun p => apertureMoveExceptional_measurable ..)
      (fun p => ae_of_all _ fun ω => by
        rw [apertureMoveExceptional_refill hsupport]
        exact heps n p)
    have hBR := one_le_mul_of_one_le_of_one_le hB (hR n)
    refine (mul_le_mul_right (he.trans (mul_le_mul_right
      (add_le_add_right (hmass _ hBR) _) _)) _).trans ?_
    have hRp := zero_lt_one.trans_le (hR n)
    have hB₀ : 0 ≤ B := zero_le_one.trans hB
    have hε : 0 ≤ ε (R n) := div_nonneg (add_nonneg hD.le hA.le) (by positivity)
    have hpoly : R n ^ 3 + M * (B * R n) ^ M ≤ W * R n ^ k := by
      rw [Real.mul_rpow hB₀ hRp.le]
      have h₁ := pow_le_pow_right₀ (hR n) (le_max_left 3 ⌈M⌉₊)
      have h₂ : R n ^ M ≤ R n ^ k := by
        rw [← Real.rpow_natCast]
        exact Real.rpow_le_rpow_of_exponent_le (hR n) ((Nat.le_ceil M).trans
          (by exact_mod_cast le_max_right 3 ⌈M⌉₊))
      calc
        _ ≤ R n ^ k + (M * B ^ M) * R n ^ k := by
          rw [← mul_assoc]
          exact add_le_add h₁ (mul_le_mul_of_nonneg_left h₂ (by positivity))
        _ = W * R n ^ k := by dsimp [W]; ring
    rw [← ENNReal.ofReal_add (by positivity) (by positivity),
      ← ENNReal.ofReal_mul hB₀, ← ENNReal.ofReal_mul (by positivity),
      ← ENNReal.ofReal_mul hRp.le]
    refine (ENNReal.ofReal_le_ofReal (mul_le_mul_of_nonneg_left
      (mul_le_mul_of_nonneg_left hpoly (mul_nonneg hB₀ hε)) hRp.le)).trans ?_
    have hidentity : R n * (B * ε (R n) * (W * R n ^ k)) =
        tailBound * (R n)⁻¹ := by
      dsimp only [ε, tailBound]
      rw [pow_add]
      field_simp [hRp.ne']
    rw [hidentity, ENNReal.ofReal_mul htNonneg]
    exact mul_le_mul_right (apertureMove_dyadic_inv_le J n) _

end FPPLattice
