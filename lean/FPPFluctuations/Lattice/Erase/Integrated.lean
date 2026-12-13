module

public import FPPFluctuations.Lattice.Erase.Pointwise
import FPPFluctuations.Lattice.Crude.Radius
import FPPFluctuations.Lattice.Crude.ContactRoute
import FPPFluctuations.Lattice.Contact.Lag
import FPPFluctuations.Lattice.StripCompare.Boxes
public import CurvatureVariance.Statements.Percolation.BondCriticalProb

/-! Integration over lags with the endpoint centers included. -/

public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal BigOperators

namespace FPPLattice

open CurvatureVariance

private theorem erase_lag_integral_le (K : StripCompetition) (P : Measure (Config 1))
    [IsProbabilityMeasure P] {p : Vertex 1} {h : ℝ} (hh : 0 ≤ h)
    (hfin : ∀ᵐ ω ∂P, ∃ a b : ℝ, famMin K.N ω K.I₁ K.G₁ K.F = (a : EReal) ∧
      famMin K.N ω K.I₂ K.G₂ K.F = (b : EReal))
    {E : Set (Config 1)} (hE : MeasurableSet E) :
    (∫⁻ c : ℝ, P {ω | K.IsContact ω c h p ∧ ω ∈ E}) ≤ ENNReal.ofReal (6 * h) * P E := by
  let A : Set (ℝ × Config 1) := {q | K.IsContact q.2 q.1 h p ∧ q.2 ∈ E}
  have hA : MeasurableSet A := (K.crude_measurableSet_isContact h p).inter (measurable_snd hE)
  change (∫⁻ c : ℝ, P (Prod.mk c ⁻¹' A)) ≤ _
  rw [← Measure.prod_apply hA, Measure.prod_apply_symm hA]
  calc
    _ ≤ ∫⁻ ω, E.indicator (fun _ => ENNReal.ofReal (6 * h)) ω ∂P := by
      apply lintegral_mono_ae
      filter_upwards [hfin] with ω ⟨a, b, ha, hb⟩
      by_cases he : ω ∈ E
      · rw [indicator_of_mem he]
        exact (measure_mono (t := {c : ℝ | ∃ z, K.IsContact ω c h z}) fun c hc => ⟨p, hc.1⟩).trans
          (K.volume_setOf_exists_isContact_le ω hh (ha.symm ▸ EReal.coe_ne_bot a)
            (ha.symm ▸ EReal.coe_ne_top a) (hb.symm ▸ EReal.coe_ne_bot b) (hb.symm ▸ EReal.coe_ne_top b))
      · rw [indicator_of_notMem he]
        have hempty : (fun c : ℝ => (c, ω)) ⁻¹' A = ∅ :=
          Set.eq_empty_iff_forall_notMem.mpr fun _ hc => he hc.2
        rw [hempty, measure_empty]
    _ = _ := lintegral_indicator_const hE _

theorem erase_contactMass_mono (K : StripCompetition) (P : Measure (Config 1)) :
    Monotone (K.contactMass P) := by
  intro h h' hh
  apply lintegral_mono
  intro c
  apply ENNReal.tsum_le_tsum
  intro p
  apply measure_mono
  rintro ω ⟨hr, ⟨x, hx, h₁⟩, ⟨y, hy, h₂⟩⟩
  exact ⟨hr.trans (add_le_add_right (EReal.coe_le_coe_iff.mpr hh) _),
    ⟨x, hx.trans (ENNReal.ofReal_le_ofReal hh), h₁⟩, ⟨y, hy.trans (ENNReal.ofReal_le_ofReal hh), h₂⟩⟩

private theorem erase_prod_fst_apply {α β : Type*} [MeasurableSpace α] [MeasurableSpace β]
    (P : Measure α) (ν : Measure β) [IsProbabilityMeasure ν] {A : Set α} (hA : MeasurableSet A) :
    (P.prod ν) (Prod.fst ⁻¹' A) = P A := by
  rw [← Measure.map_apply measurable_fst hA, Measure.map_fst_prod, measure_univ, one_smul]

private theorem erase_endpoint_card_le (a b : ℤ) {L R : ℝ} (hL : 1 ≤ L) (hR : 1 ≤ R) :
    ∃ B : Finset (Vertex 1), (∀ p, apertureEraseEnd a b L R p → p ∈ B) ∧
      (B.card : ℝ) ≤ 2 * (2 * L + 3) ^ 2 * R ^ 2 := by
  classical
  let n := ⌈L * R⌉₊
  let B₁ := stripCompare_box (vtx 0 a) n
  let B₂ := stripCompare_box (vtx 0 b) n
  refine ⟨B₁ ∪ B₂, ?_, ?_⟩
  · intro p hp
    exact Finset.mem_union.mpr (hp.imp (fun h => stripCompare_mem_box (h.trans (Nat.le_ceil _)))
      (fun h => stripCompare_mem_box (h.trans (Nat.le_ceil _))))
  · have hb (p : Vertex 1) : ((stripCompare_box p n).card : ℝ) ≤ (2 * (n : ℝ) + 1) ^ 2 := by
      exact_mod_cast stripCompare_card_box_le p n
    have hu : ((B₁ ∪ B₂).card : ℝ) ≤ (B₁.card : ℝ) + B₂.card := by
      exact_mod_cast Finset.card_union_le B₁ B₂
    have hn : 2 * (n : ℝ) + 1 ≤ (2 * L + 3) * R := by
      linarith only [Nat.ceil_lt_add_one (show 0 ≤ L * R by positivity), hR]
    have hpow : (2 * (n : ℝ) + 1) ^ 2 ≤ ((2 * L + 3) * R) ^ 2 := by gcongr
    nlinarith only [hu, hb (vtx 0 a), hb (vtx 0 b), hpow]

/-- Integrated erasure, with the regularity estimates supplied explicitly. -/
theorem lintegral_apertureErase_le_of_inputs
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
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ)
    (κ : ℝ) (hκ : 0 < κ) (v : ℝ≥0) (θ aS C c₁ Cs : ℝ)
    (hθ : 0 < θ) (haS : 1 / 2 < aS) (haS₁ : aS < 0.6)
    (hC : 0 < C) (hc₁ : 0 < c₁) (hCs : 0 < Cs) :
    ∃ B R₀ : ℝ, 1 ≤ B ∧ 1 ≤ R₀ ∧
      ∀ (K : StripCompetition) (a b : ℤ), 2 ≤ K.N → ApertureOrderedStarts K a b →
      (∀ j k : ℤ, |K.G₁ j - K.G₁ k| ≤ (μ.1 (pt2 0 1) - κ) * |(j : ℝ) - k|) →
      (∀ j k : ℤ, |K.G₂ j - K.G₂ k| ≤ (μ.1 (pt2 0 1) - κ) * |(j : ℝ) - k|) →
      (∀ j k : ℤ, |K.F j - K.F k| ≤ (μ.1 (pt2 0 1) - κ) * |(j : ℝ) - k|) →
      ∀ (d : ℕ) (h : ℝ), let R := (2 : ℝ) ^ d
      R₀ ≤ R → 1 ≤ h → h ≤ R →
      ∀ (E : Vertex 1 → Set (Config 1)) (ε : ℝ≥0∞),
        (∀ p, MeasurableSet (E p)) →
        (∀ p, ∀ᵐ ω ∂P, P {fresh | apertureRefill (apertureTestEdges Cs p R) ω fresh ∈ E p} ≤ ε) →
        (∫⁻ c : ℝ, ∑' p : Vertex 1,
          P {ω | K.IsContact ω c h p ∧ RegAbove μ v θ aS C c₁ Cs K.N p (2 * R) ω ∧ ω ∈ E p}) ≤
          ENNReal.ofReal B * ε * (ENNReal.ofReal (R ^ 3) + K.contactMass P (B * R)) := by
  classical
  obtain ⟨B₀, L, R₀, hB₀, hL, hR₀, hpoint⟩ :=
    exists_measure_apertureErase_le_of_inputs.{0} h_exists_regAbove_estimates F hexp hzero P hP μ hμ
      κ hκ v θ aS C c₁ Cs hθ haS haS₁ hC hc₁ hCs
  let B := max B₀ (max 2 (12 * (2 * L + 3) ^ 2))
  have hB : 1 ≤ B := hB₀.trans (le_max_left _ _)
  have hB2 : (2 : ℝ) ≤ B := le_max_of_le_right (le_max_left _ _)
  refine ⟨B, R₀, hB, hR₀, ?_⟩
  intro K a b hN hstarts hG₁ hG₂ hF d h R hR hh hhr E ε hE hε
  have hR₁ : 1 ≤ R := hR₀.trans hR
  have hh₀ := zero_le_one.trans hh
  obtain ⟨hI₁, hI₂⟩ := apertureOrderedStarts_nonempty hstarts
  have hfw := ae_exists_famMin_eq_of_vertical_gap F hexp hzero P hP μ hμ κ hκ
  have hfin : ∀ᵐ ω ∂P, ∃ a b : ℝ, famMin K.N ω K.I₁ K.G₁ K.F = (a : EReal) ∧
      famMin K.N ω K.I₂ K.G₂ K.F = (b : EReal) := by
    filter_upwards [hfw] with ω hw
    obtain ⟨i, _, j, γ, _, _, h₁⟩ := hw K.N hN K.I₁ hI₁ K.G₁ K.F hF
    obtain ⟨k, _, l, β, _, _, h₂⟩ := hw K.N hN K.I₂ hI₂ K.G₂ K.F hF
    exact ⟨_, _, h₁, h₂⟩
  obtain ⟨Q, hQ, hcard⟩ := erase_endpoint_card_le a b hL hR₁
  let f (p : Vertex 1) (c : ℝ) := P {ω | K.IsContact ω c h p ∧
    RegAbove μ v θ aS C c₁ Cs K.N p (2 * R) ω ∧ ω ∈ E p}
  have hfm (p : Vertex 1) : Measurable (f p) :=
    measurable_measure_prodMk_left ((K.crude_measurableSet_isContact h p).inter
      (measurable_snd ((measurableSet_erase_regAbove μ v θ aS C c₁ Cs K.N p (2 * R)).inter (hE p))))
  have hout (p : Vertex 1) (hp : p ∉ Q) (c : ℝ) :
      f p c ≤ 2 * ε * P {ω | K.IsContact ω c (B₀ * R) p} := by
    let ν : Measure PUnit := Measure.dirac PUnit.unit
    have hEp : MeasurableSet (Prod.fst ⁻¹' E p : Set (Config 1 × PUnit)) := measurable_fst (hE p)
    have hεp : ∀ᵐ ω ∂P, (P.prod ν) {q | (apertureRefill (apertureTestEdges Cs p R) ω q.1, q.2) ∈
        (Prod.fst ⁻¹' E p : Set (Config 1 × PUnit))} ≤ ε := by
      filter_upwards [hε p] with ω hω
      have hm : MeasurableSet {fresh | apertureRefill (apertureTestEdges Cs p R) ω fresh ∈ E p} :=
        ((measurable_apertureRefill _).comp (measurable_const.prodMk measurable_id)) (hE p)
      exact (erase_prod_fst_apply P ν hm).trans_le hω
    have hp' : ¬ apertureEraseEnd a b L R p := fun h => hp (hQ p h)
    have hi := hpoint K a b hN hstarts hG₁ hG₂ hF d h c p hR hh hhr hp' ν _ ε hEp hεp
    have hfset : MeasurableSet {ω | K.IsContact ω c h p ∧
        RegAbove μ v θ aS C c₁ Cs K.N p (2 * R) ω ∧ ω ∈ E p} :=
      (measurable_prodMk_left (K.crude_measurableSet_isContact h p)).inter
        ((measurableSet_erase_regAbove μ v θ aS C c₁ Cs K.N p (2 * R)).inter (hE p))
    exact (erase_prod_fst_apply P ν hfset).symm.trans_le hi
  have hin (p : Vertex 1) : (∫⁻ c : ℝ, f p c) ≤ ENNReal.ofReal (6 * h) * ε := by
    refine (lintegral_mono (g := fun c => P {ω | K.IsContact ω c h p ∧ ω ∈ E p})
      (fun c => measure_mono fun _ hw => ⟨hw.1, hw.2.2⟩)).trans ?_
    exact (erase_lag_integral_le K P hh₀ hfin (hE p)).trans
      (mul_le_mul_right (apertureRefill_measure_le _ hP (hE p) (hε p)) _)
  let fin (p : Vertex 1) (c : ℝ) := if p ∈ Q then f p c else 0
  let fout (p : Vertex 1) (c : ℝ) := if p ∈ Q then 0 else f p c
  have hmIn (p : Vertex 1) : Measurable (fin p) := by
    by_cases hp : p ∈ Q
    · simpa only [fin, hp, ite_true] using hfm p
    · simp only [fin, hp, ite_false]; exact measurable_const
  have hsplit (c : ℝ) : ∑' p, f p c = (∑' p, fin p c) + ∑' p, fout p c := by
    rw [← ENNReal.tsum_add]
    refine tsum_congr fun p => ?_
    by_cases hp : p ∈ Q <;> simp only [fin, fout, hp, ite_true, ite_false, zero_add, add_zero]
  have hIn : (∫⁻ c : ℝ, ∑' p, fin p c) ≤
      ENNReal.ofReal B * ε * ENNReal.ofReal (R ^ 3) := by
    rw [lintegral_tsum (fun p => (hmIn p).aemeasurable),
      tsum_eq_sum (s := Q) (fun p hp => by simp only [fin, hp, ite_false, lintegral_zero])]
    have hc : (Q.card : ℝ) * (6 * h) ≤ B * R ^ 3 := by
      have h₁ := mul_le_mul_of_nonneg_right hcard (by positivity : 0 ≤ 6 * h)
      have h₂ := mul_le_mul_of_nonneg_left hhr (by positivity : 0 ≤ 12 * (2 * L + 3) ^ 2 * R ^ 2)
      have h₃ := mul_le_mul_of_nonneg_right
        (le_max_of_le_right (le_max_right 2 (12 * (2 * L + 3) ^ 2)) : 12 * (2 * L + 3) ^ 2 ≤ B)
        (by positivity : 0 ≤ R ^ 3)
      nlinarith only [h₁, h₂, h₃]
    calc
      _ ≤ ∑ _p ∈ Q, ENNReal.ofReal (6 * h) * ε := Finset.sum_le_sum fun p hp => by
        simpa only [fin, hp, ite_true] using hin p
      _ = ENNReal.ofReal ((Q.card : ℝ) * (6 * h)) * ε := by
        rw [Finset.sum_const, nsmul_eq_mul, ← mul_assoc, ENNReal.ofReal_mul (Nat.cast_nonneg _),
          ENNReal.ofReal_natCast]
      _ ≤ ENNReal.ofReal (B * R ^ 3) * ε := mul_le_mul_left (ENNReal.ofReal_le_ofReal hc) _
      _ = _ := by rw [ENNReal.ofReal_mul (by positivity : 0 ≤ B), mul_right_comm]
  have hOut : (∫⁻ c : ℝ, ∑' p, fout p c) ≤ ENNReal.ofReal B * ε * K.contactMass P (B * R) := by
    have hmon (c : ℝ) : ∑' p, fout p c ≤ 2 * ε * ∑' p, P {ω | K.IsContact ω c (B₀ * R) p} := by
      rw [← ENNReal.tsum_mul_left]
      exact ENNReal.tsum_le_tsum fun p => by
        by_cases hp : p ∈ Q
        · simp only [fout, hp, ite_true]; exact zero_le
        · simpa only [fout, hp, ite_false] using hout p hp c
    calc
      _ ≤ ∫⁻ c : ℝ, 2 * ε * ∑' p, P {ω | K.IsContact ω c (B₀ * R) p} := lintegral_mono hmon
      _ = 2 * ε * K.contactMass P (B₀ * R) := by
        have hgm : Measurable (fun c : ℝ => ∑' p, P {ω | K.IsContact ω c (B₀ * R) p}) :=
          Measurable.tsum fun p =>
            measurable_measure_prodMk_left (K.crude_measurableSet_isContact (B₀ * R) p)
        exact lintegral_const_mul _ hgm
      _ ≤ _ := by
        have h₂ : (2 : ℝ≥0∞) ≤ ENNReal.ofReal B := by exact_mod_cast ENNReal.ofReal_le_ofReal hB2
        exact mul_le_mul' (mul_le_mul_left h₂ _) (erase_contactMass_mono K P
          (mul_le_mul_of_nonneg_right (le_max_left _ _) (zero_le_one.trans hR₁)))
  change (∫⁻ c : ℝ, ∑' p, f p c) ≤ _
  simp_rw [hsplit]
  rw [lintegral_add_left (Measurable.tsum hmIn), mul_add]
  exact add_le_add hIn hOut

end FPPLattice
