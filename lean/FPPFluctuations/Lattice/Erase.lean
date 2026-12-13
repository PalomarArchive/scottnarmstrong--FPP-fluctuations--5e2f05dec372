module

public import FPPFluctuations.Lattice.Erase.Integrated
import FPPFluctuations.Lattice.LocTest.Certificate
import FPPFluctuations.Lattice.LocTest.Tail
import FPPFluctuations.Lattice.Crude.ContactRoute
import Mathlib.MeasureTheory.OuterMeasure.BorelCantelli
public import CurvatureVariance.Statements.Percolation.BondCriticalProb

/-! Contact erasure and the largest failing dyadic scale bound. -/

public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal

namespace FPPLattice

open CurvatureVariance

private theorem erase_eventually_dyadic_tail {c ξ : ℝ} (hc : 0 < c) (hξ : 0 < ξ) :
    ∃ S : ℝ, ∀ {d : ℕ}, S ≤ (2 : ℝ) ^ d →
      ENNReal.ofReal (Real.exp (-(c * ((2 : ℝ) ^ d) ^ ξ))) ≤ ((4 : ℝ≥0∞)⁻¹) ^ d := by
  obtain ⟨S, hS⟩ := eventually_atTop.mp (locTest_eventually_power_mul_exp_le hξ hc 2)
  refine ⟨S, fun {d} hd => ?_⟩
  have hp := hS ((2 : ℝ) ^ d) hd
  have hpos : 0 < ((2 : ℝ) ^ d) ^ 2 := by positivity
  have h : Real.exp (-(c * ((2 : ℝ) ^ d) ^ ξ)) ≤ 1 / ((2 : ℝ) ^ d) ^ 2 :=
    (le_div_iff₀ hpos).mpr (by rw [mul_comm]; exact hp)
  have heq : (1 / ((2 : ℝ) ^ d) ^ 2) = ((4 : ℝ)⁻¹) ^ d := by
    rw [one_div, pow_right_comm, ← inv_pow]
    norm_num
  rw [heq] at h
  refine (ENNReal.ofReal_le_ofReal h).trans_eq ?_
  rw [ENNReal.ofReal_pow (by positivity), ENNReal.ofReal_inv_of_pos (by norm_num)]
  norm_num

/-- The largest failing dyadic scale estimate, with the regularity estimates supplied explicitly. -/
theorem lintegral_not_regAbove_contacts_le_of_inputs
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
    (κ : ℝ) (hκ : 0 < κ) (v : ℝ≥0) (θ aS C c₁ Cs c ξ r₀ : ℝ)
    (hθ : 0 < θ) (haS : 1 / 2 < aS) (haS₁ : aS < 0.6)
    (hC : 0 < C) (hc₁ : 0 < c₁) (hCs : 0 < Cs) (hc : 0 < c) (hξ : 0 < ξ) (_hr₀ : 0 < r₀)
    (htest : ∀ (N : ℤ), 2 ≤ N → ∀ (p : Vertex 1) (R : ℝ), r₀ ≤ R →
      P {ω | ¬ LocGood μ v θ aS C c₁ Cs N p R ω} ≤ ENNReal.ofReal (C * Real.exp (-(c * R ^ ξ)))) :
    ∃ B R₀ : ℝ, 1 ≤ B ∧ 1 ≤ R₀ ∧
      ∀ (K : StripCompetition) (a b : ℤ), 2 ≤ K.N → ApertureOrderedStarts K a b →
      (∀ j k : ℤ, |K.G₁ j - K.G₁ k| ≤ (μ.1 (pt2 0 1) - κ) * |(j : ℝ) - k|) →
      (∀ j k : ℤ, |K.G₂ j - K.G₂ k| ≤ (μ.1 (pt2 0 1) - κ) * |(j : ℝ) - k|) →
      (∀ j k : ℤ, |K.F j - K.F k| ≤ (μ.1 (pt2 0 1) - κ) * |(j : ℝ) - k|) →
      ∀ (h l : ℝ), 1 ≤ h → h ≤ l → R₀ ≤ l →
      (∫⁻ c : ℝ, ∑' p : Vertex 1, P {ω | K.IsContact ω c h p ∧
        ¬ RegAbove μ v θ aS C c₁ Cs K.N p l ω}) ≤
        ∑' d : ℕ, if l ≤ (2 : ℝ) ^ d then
          ENNReal.ofReal (B * Real.exp (-(c * ((2 : ℝ) ^ d) ^ ξ))) *
            (ENNReal.ofReal (((2 : ℝ) ^ d) ^ 3) + K.contactMass P (B * (2 : ℝ) ^ d))
        else 0 := by
  classical
  obtain ⟨B₀, R₁, hB₀, hR₁, herase⟩ :=
    lintegral_apertureErase_le_of_inputs h_exists_regAbove_estimates F hexp hzero P hP μ hμ κ hκ
      v θ aS C c₁ Cs hθ haS haS₁ hC hc₁ hCs
  obtain ⟨S, hS⟩ := erase_eventually_dyadic_tail hc hξ
  let R₀ := max R₁ (max S r₀)
  let B := max B₀ (B₀ * C)
  refine ⟨B, R₀, hB₀.trans (le_max_left _ _), hR₁.trans (le_max_left _ _), ?_⟩
  intro K a b hN hstarts hG₁ hG₂ hF h l hh hhl hl
  let R (d : ℕ) := (2 : ℝ) ^ d
  let ε (d : ℕ) := ENNReal.ofReal (C * Real.exp (-(c * (R d) ^ ξ)))
  let E (d : ℕ) (p : Vertex 1) : Set (Config 1) :=
    {ω | l ≤ R d ∧ ¬ LocGood μ v θ aS C c₁ Cs K.N p (R d) ω}
  have hm (d : ℕ) (p : Vertex 1) : MeasurableSet (E d p) := by
    by_cases hd : l ≤ R d
    · have heq : E d p = {ω | LocGood μ v θ aS C c₁ Cs K.N p (R d) ω}ᶜ := by
        ext ω
        simp only [E, mem_ofPred_eq, mem_compl_iff, hd, true_and]
      rw [heq]
      exact (measurableSet_locGood μ v θ aS C c₁ Cs K.N p (R d)).compl
    · simp [E, hd]
  have hRr {d : ℕ} (hd : l ≤ R d) : r₀ ≤ R d :=
    (le_max_of_le_right (le_max_right S r₀)).trans (hl.trans hd)
  have hRS {d : ℕ} (hd : l ≤ R d) : S ≤ R d :=
    (le_max_of_le_right (le_max_left S r₀)).trans (hl.trans hd)
  have hprob (d : ℕ) (p : Vertex 1) : P (E d p) ≤ ε d := by
    by_cases hd : l ≤ R d
    · simpa only [E, hd, true_and] using htest K.N hN p (R d) (hRr hd)
    · simp [E, hd]
  have hfinite (p : Vertex 1) : ∀ᵐ ω ∂P, {d | ω ∈ E d p}.Finite := by
    apply ae_finite_setOfPred_mem
    have hbound (d : ℕ) : P (E d p) ≤ ENNReal.ofReal C * ((4 : ℝ≥0∞)⁻¹) ^ d := by
      by_cases hd : l ≤ R d
      · refine (hprob d p).trans ?_
        dsimp only [ε]
        rw [ENNReal.ofReal_mul hC.le]
        exact mul_le_mul_right (hS (hRS hd)) _
      · simp [E, hd]
    have htsum : (∑' d : ℕ, ENNReal.ofReal C * ((4 : ℝ≥0∞)⁻¹) ^ d) < ⊤ := by
      rw [ENNReal.tsum_mul_left]
      exact ENNReal.mul_lt_top ENNReal.ofReal_lt_top
        (tsum_geometric_lt_top.mpr (by norm_num))
    exact ((ENNReal.tsum_le_tsum hbound).trans_lt htsum).ne
  let f (d : ℕ) (p : Vertex 1) (c' : ℝ) := P {ω | K.IsContact ω c' h p ∧
    RegAbove μ v θ aS C c₁ Cs K.N p (2 * R d) ω ∧ ω ∈ E d p}
  have hfm (d : ℕ) (p : Vertex 1) : Measurable (f d p) :=
    measurable_measure_prodMk_left ((K.crude_measurableSet_isContact h p).inter
      (measurable_snd ((measurableSet_erase_regAbove μ v θ aS C c₁ Cs K.N p (2 * R d)).inter (hm d p))))
  have hstep (c' : ℝ) (p : Vertex 1) :
      P {ω | K.IsContact ω c' h p ∧ ¬ RegAbove μ v θ aS C c₁ Cs K.N p l ω} ≤
        ∑' d, f d p c' := by
    let A (d : ℕ) : Set (Config 1) := {ω | K.IsContact ω c' h p ∧
      RegAbove μ v θ aS C c₁ Cs K.N p (2 * R d) ω ∧ ω ∈ E d p}
    refine (measure_mono_ae (t := ⋃ d, A d) ?_).trans (measure_iUnion_le A)
    filter_upwards [hfinite p] with ω hω hbad
    have hne : {d | ω ∈ E d p}.Nonempty := by
      have hb := hbad.2
      unfold RegAbove at hb
      push Not at hb
      exact hb
    let d := sSup {d | ω ∈ E d p}
    have hd : ω ∈ E d p := hne.csSup_mem hω
    refine mem_iUnion.mpr ⟨d, hbad.1, ?_, hd⟩
    intro k hk
    by_contra hn
    have hld := hd.1
    have hdk : d < k := by
      by_contra! hle
      have h := pow_le_pow_right₀ (show (1 : ℝ) ≤ 2 by norm_num) hle
      have hr : 0 < R d := by positivity
      exact (by linarith only [h, hk, hr] : False)
    have hkl : l ≤ R k := hld.trans (pow_le_pow_right₀ (show (1 : ℝ) ≤ 2 by norm_num) hdk.le)
    exact hdk.not_ge (le_csSup hω.bddAbove (show ω ∈ E k p from ⟨hkl, hn⟩))
  have hsum (d : ℕ) : (∫⁻ c' : ℝ, ∑' p, f d p c') ≤
      if l ≤ R d then ENNReal.ofReal (B * Real.exp (-(c * (R d) ^ ξ))) *
        (ENNReal.ofReal ((R d) ^ 3) + K.contactMass P (B * R d)) else 0 := by
    by_cases hd : l ≤ R d
    · simp only [hd, ite_true]
      have hε (p : Vertex 1) : ∀ᵐ ω ∂P,
          P {fresh | apertureRefill (apertureTestEdges Cs p (R d)) ω fresh ∈ E d p} ≤ ε d := by
        apply Eventually.of_forall
        intro ω
        refine (measure_mono (t := E d p) fun fresh hf => ?_).trans (hprob d p)
        refine ⟨hd, ?_⟩
        intro hf'
        exact hf.2 ((locGood_congr μ v θ aS C c₁ Cs K.N p (R d)
          (fun e he => apertureRefill_apply_mem (apertureTestEdges Cs p (R d)) ω fresh
            (show e ∈ apertureTestEdges Cs p (R d) from he))).mpr hf')
      have hR₀ : R₁ ≤ R d := (le_max_left _ _).trans (hl.trans hd)
      refine (herase K a b hN hstarts hG₁ hG₂ hF d h hR₀ hh (hhl.trans hd)
        (E d) (ε d) (hm d) hε).trans ?_
      apply mul_le_mul'
      · dsimp only [ε]
        rw [← ENNReal.ofReal_mul (by positivity : 0 ≤ B₀)]
        exact ENNReal.ofReal_le_ofReal (by
          rw [← mul_assoc]
          exact mul_le_mul_of_nonneg_right (le_max_right _ _) (Real.exp_nonneg _))
      · apply add_le_add_right
        exact erase_contactMass_mono K P (mul_le_mul_of_nonneg_right (le_max_left _ _) (by positivity))
    · simp only [hd, ite_false]
      have hfzero (p : Vertex 1) (c' : ℝ) : f d p c' = 0 := by simp [f, E, hd]
      simp only [hfzero, tsum_zero, lintegral_zero, le_refl]
  calc
    _ ≤ ∫⁻ c' : ℝ, ∑' p, ∑' d, f d p c' := lintegral_mono fun c' => ENNReal.tsum_le_tsum (hstep c')
    _ = ∑' d, ∫⁻ c' : ℝ, ∑' p, f d p c' := by
      have hswap (c' : ℝ) : ∑' p, ∑' d, f d p c' = ∑' d, ∑' p, f d p c' :=
        ENNReal.tsum_comm
      simp_rw [hswap]
      exact lintegral_tsum (fun d => (Measurable.tsum (hfm d)).aemeasurable)
    _ ≤ _ := ENNReal.tsum_le_tsum hsum

end FPPLattice
