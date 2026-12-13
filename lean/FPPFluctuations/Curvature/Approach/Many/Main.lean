module

public import FPPFluctuations.Curvature.Approach.ODefs.Defs
public import FPPFluctuations.Curvature.Found.Useful.Defs
public import FPPFluctuations.Curvature.Identity.Defs.Tests
public import CurvatureVariance.Statements.TimeConstant.IsTimeConstant
public import CurvatureVariance.Statements.Weights.IsIIDWeights
public import Mathlib.MeasureTheory.Integral.Lebesgue.Basic
import FPPFluctuations.Curvature.Found.Cond.Outside
import FPPFluctuations.Curvature.Approach.Many.Grid
import FPPFluctuations.Curvature.Approach.Many.Tests
import FPPFluctuations.Curvature.Approach.Many.Tail
import FPPFluctuations.Curvature.Approach.Defs.Measurable
import FPPFluctuations.Curvature.Approach.Moment.Project
import FPPFluctuations.Curvature.Approach.ODefs.API
import FPPFluctuations.Curvature.Approach.Renew.Scales
import FPPFluctuations.Curvature.Identity.Freq.ShellGeometry
import FPPFluctuations.Curvature.Natural.Swap.Finw08
import CurvatureVariance.Infra.FPP.Model
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics

/-! The many-failing-radii estimate using the finite cylinder-grid chains (pl:4219–4234). -/

public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology BigOperators

namespace FPPCurvature

open CurvatureVariance FPPLattice

private theorem many_eventually_grid_scales (μ : PtNorm 1) (c A lam₁ lam₂ υ : ℝ)
    (hc : 0 < c) (h₁ : 0 < lam₁) (h₂ : lam₂ < 1 / 20) (hυ : 0 < υ)
    (T₀ ρ₀ : ℕ)
    (hg : ∀ t : ℝ, |t| ≤ 5 / 4 → ∀ r s : ℝ, 1 ≤ r → r ≤ s →
      c * (s / r) ^ (1 / 10 : ℝ) * scaleR μ r t ≤ scaleR μ s t ∧
      scaleR μ s t ≤ Real.sqrt (s / r) * scaleR μ r t ∧
      c * s ^ (1 / 4 : ℝ) ≤ scaleR μ s t) :
    ∃ k₀ ≥ 1, ∀ k ≥ k₀, ∀ t : ℝ, |t| ≤ 5 / 4 → ∀ ρ : ℕ,
      ((k ^ 20 : ℕ) : ℝ) ^ (1 - lam₂) ≤ ((ρ * k ^ 19 : ℕ) : ℝ) →
      ((ρ * k ^ 19 : ℕ) : ℝ) ≤ ((k ^ 20 : ℕ) : ℝ) ^ (1 - lam₁) →
      let L := k ^ 19
      let n : ℝ := ((k ^ 20 : ℕ) : ℝ)
      let T := T₀ + 2
      ρ₀ ≤ T * ρ ∧ 1 ≤ scaleW μ (ρ * L : ℕ) t ∧
      scaleW μ (T * ρ * L : ℕ) t ≤ (T : ℝ) * scaleW μ (ρ * L : ℕ) t ∧
      ((T * ρ * L : ℕ) : ℝ) ≤ 4 * n ^ (1.01 : ℝ) ∧
      21 * (T : ℝ) * ρ * L ≤ 2 * n ^ (1 - lam₁ + υ) := by
  obtain ⟨k₁, h₁'⟩ := renew_eventually_scale_separation μ c A lam₁ lam₂ υ hc h₂ hυ T₀ ρ₀ hg
  obtain ⟨k₂, h₂'⟩ := renew_eventually_scale_separation μ c A lam₁ lam₂ υ hc h₂ hυ
    (7 * (T₀ + 2)) ρ₀ hg
  obtain ⟨k₃, h₃⟩ := renew_eventually_scale_separation μ c A lam₁ lam₂ (lam₁ + 0.01)
    hc h₂ (by linarith) T₀ ρ₀ hg
  refine ⟨max 1 (max k₁ (max k₂ k₃)), le_max_left .., ?_⟩
  intro k hk t ht ρ hlo hhi
  simp only [max_le_iff] at hk
  obtain ⟨_, _, hρ, hW, _, _, hWs, _⟩ := h₁' k hk.2.1 t ht ρ hlo hhi
  have hr := (h₂' k hk.2.2.1 t ht ρ hlo hhi).2.2.2.2.2.2.2
  have hs := (h₃ k hk.2.2.2 t ht ρ hlo hhi).2.2.2.2.2.2.2
  push_cast at hr hs ⊢
  refine ⟨hρ.trans (Nat.le_mul_of_pos_left ρ (by omega)), ?_, ?_, ?_, ?_⟩
  · exact_mod_cast hW
  · simpa only [Nat.cast_mul, Nat.cast_add, Nat.cast_ofNat, Nat.cast_pow] using hWs
  · have hn : (0 : ℝ) ≤ (((k ^ 20 : ℕ) : ℝ) ^ (1.01 : ℝ)) := by positivity
    rw [show 1 - lam₁ + (lam₁ + 0.01) = 1.01 by ring] at hs
    push_cast at hs hn
    have hu : (0 : ℝ) ≤ (k : ℝ) ^ 19 := by positivity
    have hv : (0 : ℝ) ≤ ρ := by positivity
    nlinarith only [hs, hn, mul_nonneg hv hu]
  · have hn : (0 : ℝ) ≤ (((k ^ 20 : ℕ) : ℝ) ^ (1 - lam₁ + υ)) := by positivity
    push_cast at hn
    have hu : (0 : ℝ) ≤ (k : ℝ) ^ 19 := by positivity
    have hv : (0 : ℝ) ≤ ρ := by positivity
    nlinarith only [hr, hn, mul_nonneg hv hu]

private theorem many_floor_width {W : ℝ} (hW : 1 ≤ W) :
    W ≤ 2 * (max 1 ⌊W⌋₊ : ℕ) := by
  have hfloor : 1 ≤ ⌊W⌋₊ := Nat.le_floor (by simpa only [Nat.cast_one] using hW)
  have hlt : W < (⌊W⌋₊ : ℝ) + 1 := Nat.lt_floor_add_one _
  rw [max_eq_right hfloor]
  exact hlt.le.trans (by exact_mod_cast (show ⌊W⌋₊ + 1 ≤ 2 * ⌊W⌋₊ by omega))

open Classical in
/-- The expected number of encounters with many failed radii (o:many), from the published inputs. -/
theorem encounter_many_fail_le_of_useful_of_inputs
    (h_regular_radii_of_useful : ∀ (F : Measure ℝ≥0) [IsProbabilityMeasure F] (_hU : UsefulLaw F)
    (P : Measure (Config 1)) [IsProbabilityMeasure P] (_hP : IsIIDWeights P F)
    (μ : PtNorm 1) (_hμ : IsTimeConstant P μ) (lam₁ lam₂ υ A₀ : ℝ) (_hlam₁ : 0 < lam₁)
    (_hlam₁₂ : lam₁ < lam₂) (_hlam₂ : lam₂ < 1 / 20) (_hυ : 0 < υ) (_hυ' : υ < lam₁ / 2)
    (_hA₀ : 1 ≤ A₀) (T₀ : ℕ) (_hT₀ : 4 ≤ T₀) (D₀ : ℝ) (_hD₀ : 1 ≤ D₀),
    ∀ δ₁ : ℝ, 0 < δ₁ →
    ∃ α Creg D CD : ℝ, 0 < α ∧ 0 < Creg ∧ 10 * ((T₀ : ℝ) + 2) < D ∧ 10 * Creg < D ∧
      10 * (D₀ + 2) < D ∧ 0 < CD ∧
    ∃ C : ℝ, 0 < C ∧ ∃ k₀ : ℕ, ∀ k : ℕ, k₀ ≤ k →
      ∀ t : ℝ, |t| ≤ 5 / 4 → ∀ i₀ i₁ : ℤ, i₀ < i₁ →
      ((((i₁ - i₀) * (k ^ 19 : ℕ) : ℤ)) : ℝ) ≤ 3 * ((k ^ 20 : ℕ) : ℝ) ^ (1.01 : ℝ) →
      ∀ f g : Fin 2 → ℤ → EReal,
      (∀ J, ∀ᵐ ω ∂P, layeredValue μ t (k ^ 19) i₀ i₁ (f J) (g J) ω ≠ ⊤ ∧
        layeredValue μ t (k ^ 19) i₀ i₁ (f J) (g J) ω ≠ ⊥) →
      P {ω | ∃ ij ∈ (Finset.Icc i₀ i₁) ×ˢ (Finset.Icc (-((k ^ 20 : ℕ) : ℤ) ^ 3) (((k ^ 20 : ℕ) : ℤ) ^ 3)),
        2 * ((k ^ 20 : ℕ) : ℝ) ^ (1 - lam₁ + υ) ≤ (((ij.1 - i₀) * (k ^ 19 : ℕ) : ℤ) : ℝ) ∧
        2 * ((k ^ 20 : ℕ) : ℝ) ^ (1 - lam₁ + υ) ≤ (((i₁ - ij.1) * (k ^ 19 : ℕ) : ℤ) : ℝ) ∧
        |ij.2 * (⌊scaleW μ (k ^ 19 : ℕ) t⌋₊ : ℤ)| ≤ ((k ^ 20 : ℕ) : ℤ) ^ 3 ∧
        δ₁ * ((radiiExps (k ^ 20) (k ^ 19) lam₁ lam₂).card : ℝ) <
          (((radiiExps (k ^ 20) (k ^ 19) lam₁ lam₂).filter fun j : ℕ =>
            ¬ IsRegularRadius F μ t (k ^ 19) i₀ i₁ f g (Real.log ((k ^ 20 : ℕ) : ℝ) ^ A₀)
              (2 * ((k ^ 20 : ℕ) : ℝ) ^ (1 - lam₁ + υ)) T₀ D₀ α Creg D CD (2 ^ j) ij.1
              (ij.2 * ⌊scaleW μ (k ^ 19 : ℕ) t⌋₊) ω).card : ℝ)} ≤
        ENNReal.ofReal (C * ((k ^ 20 : ℕ) : ℝ) ^ (-20 : ℝ)))
    (h_condOutside_approach_ge_half_of_regularRadius : ∀ (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (_hU : UsefulLaw F) (P : Measure (Config 1)) [IsProbabilityMeasure P] (_hP : IsIIDWeights P F)
    (μ : PtNorm 1) (_hμ : IsTimeConstant P μ) (lam₁ lam₂ υ A₀ : ℝ) (_hlam₁ : 0 < lam₁)
    (_hlam₁₂ : lam₁ < lam₂) (_hlam₂ : lam₂ < 1 / 20) (_hυ : 0 < υ) (_hυ' : υ < lam₁ / 2)
    (_hA₀ : 1 ≤ A₀) (T₀ : ℕ) (_hT₀ : 4 ≤ T₀) (D₀ α Creg D CD : ℝ) (_hD₀ : 1 ≤ D₀) (_hα : 0 < α)
    (_hCreg : 0 < Creg) (_hD : 10 * ((T₀ : ℝ) + 2) < D) (_hDC : 10 * Creg < D) (_hCD : 0 < CD),
    ∃ C₀s : ℝ, 10 ≤ C₀s ∧ ∀ C₀ : ℝ, C₀s ≤ C₀ →
    ∀ G : ℕ → ℝ → ℕ → ℤ → ℤ → Set (Config 1),
    (∀ k t ρ κ y, MeasurableSet (G k t ρ κ y) ∧
      IsDeterminedOutside (approachBoxEdges μ t (k ^ 19) ρ κ y)ᶜ (G k t ρ κ y)) →
    (∃ k₁ ρ₁ : ℕ, ∀ k : ℕ, k₁ ≤ k → ∀ t : ℝ, |t| ≤ 5 / 4 → ∀ ρ : ℕ, ρ₁ ≤ ρ → ∀ κ y : ℤ,
      ENNReal.ofReal (9 / 10) ≤ P (G k t ρ κ y)) →
    ∃ k₀ : ℕ, ∀ k : ℕ, k₀ ≤ k →
      ∀ t : ℝ, |t| ≤ 5 / 4 → ∀ i₀ i₁ : ℤ, i₀ < i₁ →
      ((((i₁ - i₀) * (k ^ 19 : ℕ) : ℤ)) : ℝ) ≤ 3 * ((k ^ 20 : ℕ) : ℝ) ^ (1.01 : ℝ) →
      ∀ (f g : Fin 2 → ℤ → EReal) (j : ℕ),
      ((k ^ 20 : ℕ) : ℝ) ^ (1 - lam₂) ≤ ((2 ^ j * k ^ 19 : ℕ) : ℝ) →
      ((2 ^ j * k ^ 19 : ℕ) : ℝ) ≤ ((k ^ 20 : ℕ) : ℝ) ^ (1 - lam₁) →
      ∀ (i h : ℤ) (ω : Config 1),
      2 * ((k ^ 20 : ℕ) : ℝ) ^ (1 - lam₁ + υ) ≤ (((i - i₀) * (k ^ 19 : ℕ) : ℤ) : ℝ) →
      2 * ((k ^ 20 : ℕ) : ℝ) ^ (1 - lam₁ + υ) ≤ (((i₁ - i) * (k ^ 19 : ℕ) : ℤ) : ℝ) →
      (∀ J, layeredValue μ t (k ^ 19) i₀ i₁ (f J) (g J) ω ≠ ⊤ ∧
        layeredValue μ t (k ^ 19) i₀ i₁ (f J) (g J) ω ≠ ⊥) →
      IsEncounter μ t (k ^ 19) i₀ i₁ f g (Real.log ((k ^ 20 : ℕ) : ℝ) ^ A₀)
        (2 * ((k ^ 20 : ℕ) : ℝ) ^ (1 - lam₁ + υ)) i h ω →
      IsRegularRadius F μ t (k ^ 19) i₀ i₁ f g (Real.log ((k ^ 20 : ℕ) : ℝ) ^ A₀)
        (2 * ((k ^ 20 : ℕ) : ℝ) ^ (1 - lam₁ + υ)) T₀ D₀ α Creg D CD (2 ^ j) i h ω →
      (1 / 2 : ℝ≥0∞) ≤ condOutside (fun _ : Edge 1 => F)
        (resampleCylinderEdges μ t (k ^ 19) (2 ^ j) (T₀ + 2) D (gridCut (2 ^ j) i)
          (gridHeight μ t (k ^ 19) (2 ^ j) i h))
        (approachEvent μ t (k ^ 19) i₀ i₁ f g ((T₀ + 2) * 2 ^ j) C₀ (gridCut (2 ^ j) i)
            (gridHeight μ t (k ^ 19) (2 ^ j) i h) ∩
          G k t ((T₀ + 2) * 2 ^ j) (gridCut (2 ^ j) i) (gridHeight μ t (k ^ 19) (2 ^ j) i h)) ω)
    (h_approach_moment_of_useful : ∀ (F : Measure ℝ≥0) [IsProbabilityMeasure F] (_hU : UsefulLaw F)
    (P : Measure (Config 1)) [IsProbabilityMeasure P] (_hP : IsIIDWeights P F)
    (μ : PtNorm 1) (_hμ : IsTimeConstant P μ),
    ∀ C₀ : ℝ, 10 ≤ C₀ → ∀ Dstar : ℕ, 1 ≤ Dstar → ∀ j : ℕ, 1 ≤ j → ∀ ε : ℝ, 0 < ε →
    ∃ C : ℝ, 0 < C ∧ ∃ k₀ ρ₀ : ℕ, ∃ G : ℕ → ℝ → ℕ → ℤ → ℤ → Set (Config 1),
    (∀ k t ρ κ y, MeasurableSet (G k t ρ κ y) ∧
      IsDeterminedOutside (approachBoxEdges μ t (k ^ 19) ρ κ y)ᶜ (G k t ρ κ y)) ∧
    ∀ k : ℕ, k₀ ≤ k → ∀ t : ℝ, |t| ≤ 5 / 4 → ∀ ρ : ℕ, ρ₀ ≤ ρ →
      ((ρ * k ^ 19 : ℕ) : ℝ) ≤ 4 * ((k ^ 20 : ℕ) : ℝ) ^ (1.01 : ℝ) →
      (∀ κ y : ℤ, ENNReal.ofReal (1 - ε) ≤ P (G k t ρ κ y)) ∧
      ∀ (i₀ i₁ : ℤ) (Z : Finset (ℤ × ℤ)),
        (∀ z ∈ Z, i₀ + 20 * ρ ≤ z.1 ∧ z.1 + 20 * ρ ≤ i₁) →
        (∀ a c : ℝ, (Z.filter fun z => a ≤ ((z.1 * (k ^ 19 : ℕ) : ℤ) : ℝ) ∧
            ((z.1 * (k ^ 19 : ℕ) : ℤ) : ℝ) < a + ((ρ * k ^ 19 : ℕ) : ℝ) ∧
            c ≤ lineOffset t 0 (cutSite (k ^ 19) z.1 z.2) ∧
            lineOffset t 0 (cutSite (k ^ 19) z.1 z.2) < c + scaleW μ (ρ * k ^ 19 : ℕ) t).card ≤
          Dstar) →
        ∀ (x : Config 1) (f g : Fin 2 → ℤ → EReal),
        (∀ J, ∀ᵐ ξ ∂Measure.infinitePi (fun _ : Edge 1 => F),
          layeredValue μ t (k ^ 19) i₀ i₁ (f J) (g J)
              (refill (⋃ z ∈ Z, approachBoxEdges μ t (k ^ 19) ρ z.1 z.2) x ξ) ≠ ⊤ ∧
          layeredValue μ t (k ^ 19) i₀ i₁ (f J) (g J)
              (refill (⋃ z ∈ Z, approachBoxEdges μ t (k ^ 19) ρ z.1 z.2) x ξ) ≠ ⊥) →
        ∫⁻ ξ, (∑ z ∈ Z, (approachEvent μ t (k ^ 19) i₀ i₁ f g ρ C₀ z.1 z.2 ∩ G k t ρ z.1 z.2).indicator
            (fun _ => (1 : ℝ≥0∞))
            (refill (⋃ z ∈ Z, approachBoxEdges μ t (k ^ 19) ρ z.1 z.2) x ξ)) ^ j
          ∂Measure.infinitePi (fun _ : Edge 1 => F) ≤ ENNReal.ofReal C)
    (h_condOutside_crossingFail_le_of_useful : ∀ (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (_hU : UsefulLaw F) (P : Measure (Config 1)) [IsProbabilityMeasure P] (_hP : IsIIDWeights P F)
    (μ : PtNorm 1) (_hμ : IsTimeConstant P μ) (lam₁ lam₂ : ℝ) (_hlam₁ : 0 < lam₁)
    (_hlam₁₂ : lam₁ < lam₂) (_hlam₂ : lam₂ < 1 / 20) (T₀ : ℕ) (_hT₀ : 4 ≤ T₀) (τ D : ℝ)
    (_hτ : 0 < τ) (_hτ' : τ < 1 / 4) (_hD : 10 * ((T₀ : ℝ) + 2) < D),
    ∀ M₀ : ℝ, 0 < M₀ → ∀ ξ : ℝ, 0 < ξ → ∃ σ₀ : ℝ, 0 < σ₀ ∧ σ₀ ≤ 1 ∧ ∀ σ : ℝ, 0 < σ → σ ≤ σ₀ →
    ∃ k₀ : ℕ, ∀ k : ℕ, k₀ ≤ k → ∀ t : ℝ, |t| ≤ 5 / 4 → ∀ i₀ i₁ : ℤ, i₀ < i₁ →
      ((((i₁ - i₀) * (k ^ 19 : ℕ) : ℤ)) : ℝ) ≤ 3 * ((k ^ 20 : ℕ) : ℝ) ^ (1.01 : ℝ) →
      ∀ (f g : Fin 2 → ℤ → EReal) (j : ℕ),
      ((k ^ 20 : ℕ) : ℝ) ^ (1 - lam₂) ≤ ((2 ^ j * k ^ 19 : ℕ) : ℝ) →
      ((2 ^ j * k ^ 19 : ℕ) : ℝ) ≤ ((k ^ 20 : ℕ) : ℝ) ^ (1 - lam₁) →
      ∀ (κ y : ℤ) (ω : Config 1), i₀ + 3 * (T₀ + 2) * 2 ^ j ≤ κ → κ + 3 * (T₀ + 2) * 2 ^ j ≤ i₁ →
      (∀ J, ∀ᵐ ξ' ∂Measure.infinitePi (fun _ : Edge 1 => F),
        layeredValue μ t (k ^ 19) i₀ i₁ (f J) (g J)
            (refill (resampleCylinderEdges μ t (k ^ 19) (2 ^ j) (T₀ + 2) D κ y) ω ξ') ≠ ⊤ ∧
        layeredValue μ t (k ^ 19) i₀ i₁ (f J) (g J)
            (refill (resampleCylinderEdges μ t (k ^ 19) (2 ^ j) (T₀ + 2) D κ y) ω ξ') ≠ ⊥) →
      condOutside (fun _ : Edge 1 => F) (resampleCylinderEdges μ t (k ^ 19) (2 ^ j) (T₀ + 2) D κ y)
        (crossingFailSet μ t (k ^ 19) i₀ i₁ f g (2 ^ j) (T₀ + 2) T₀ D σ M₀ τ κ y) ω ≤
        ENNReal.ofReal ξ)
    (h_child_of_regularRadius : ∀ (F : Measure ℝ≥0) [IsProbabilityMeasure F] (_hU : UsefulLaw F)
    (P : Measure (Config 1)) [IsProbabilityMeasure P] (_hP : IsIIDWeights P F)
    (μ : PtNorm 1) (_hμ : IsTimeConstant P μ) (lam₁ lam₂ υ A₀ : ℝ) (_hlam₁ : 0 < lam₁)
    (_hlam₁₂ : lam₁ < lam₂) (_hlam₂ : lam₂ < 1 / 20) (_hυ : 0 < υ) (_hυ' : υ < lam₁ / 2)
    (_hA₀ : 1 ≤ A₀) (T₀ : ℕ) (_hT₀ : 4 ≤ T₀) (D₀ τ α Creg D CD : ℝ) (_hD₀ : 1 ≤ D₀) (_hτ : 0 < τ)
    (_hτ' : τ < 1 / 4) (_hα : 0 < α) (_hCreg : 0 < Creg) (_hD : 10 * ((T₀ : ℝ) + 2) < D)
    (_hDC : 10 * Creg < D) (_hDD₀ : 10 * (D₀ + 2) < D) (_hCD : 0 < CD),
    ∃ C₀s : ℝ, 10 ≤ C₀s ∧ ∀ C₀ : ℝ, C₀s ≤ C₀ →
    ∀ G : ℕ → ℝ → ℕ → ℤ → ℤ → Set (Config 1),
    (∀ k t ρ κ y, MeasurableSet (G k t ρ κ y) ∧
      IsDeterminedOutside (approachBoxEdges μ t (k ^ 19) ρ κ y)ᶜ (G k t ρ κ y)) →
    (∃ k₁ ρ₁ : ℕ, ∀ k : ℕ, k₁ ≤ k → ∀ t : ℝ, |t| ≤ 5 / 4 → ∀ ρ : ℕ, ρ₁ ≤ ρ → ∀ κ y : ℤ,
      ENNReal.ofReal (9 / 10) ≤ P (G k t ρ κ y)) →
    ∃ M₀ : ℝ, 0 < M₀ ∧ ∀ σ : ℝ, 0 < σ → σ ≤ 1 → ∃ Bstar : ℝ, 1 ≤ Bstar ∧ ∃ k₀ : ℕ,
    ∀ k : ℕ, k₀ ≤ k → ∀ t : ℝ, |t| ≤ 5 / 4 → ∀ i₀ i₁ : ℤ, i₀ < i₁ →
      ((((i₁ - i₀) * (k ^ 19 : ℕ) : ℤ)) : ℝ) ≤ 3 * ((k ^ 20 : ℕ) : ℝ) ^ (1.01 : ℝ) →
      ∀ (f g : Fin 2 → ℤ → EReal) (j j' : ℕ),
      ((k ^ 20 : ℕ) : ℝ) ^ (1 - lam₂) ≤ ((2 ^ j' * k ^ 19 : ℕ) : ℝ) →
      ((2 ^ j * k ^ 19 : ℕ) : ℝ) ≤ ((k ^ 20 : ℕ) : ℝ) ^ (1 - lam₁) →
      Bstar * 2 ^ j' ≤ 2 ^ j →
      ∀ (i h : ℤ) (ω : Config 1),
      2 * ((k ^ 20 : ℕ) : ℝ) ^ (1 - lam₁ + υ) ≤ (((i - i₀) * (k ^ 19 : ℕ) : ℤ) : ℝ) →
      2 * ((k ^ 20 : ℕ) : ℝ) ^ (1 - lam₁ + υ) ≤ (((i₁ - i) * (k ^ 19 : ℕ) : ℤ) : ℝ) →
      (∀ J, layeredValue μ t (k ^ 19) i₀ i₁ (f J) (g J) ω ≠ ⊤ ∧
        layeredValue μ t (k ^ 19) i₀ i₁ (f J) (g J) ω ≠ ⊥) →
      IsEncounter μ t (k ^ 19) i₀ i₁ f g (Real.log ((k ^ 20 : ℕ) : ℝ) ^ A₀)
        (2 * ((k ^ 20 : ℕ) : ℝ) ^ (1 - lam₁ + υ)) i h ω →
      IsRegularRadius F μ t (k ^ 19) i₀ i₁ f g (Real.log ((k ^ 20 : ℕ) : ℝ) ^ A₀)
        (2 * ((k ^ 20 : ℕ) : ℝ) ^ (1 - lam₁ + υ)) T₀ D₀ α Creg D CD (2 ^ j) i h ω →
      IsRegularRadius F μ t (k ^ 19) i₀ i₁ f g (Real.log ((k ^ 20 : ℕ) : ℝ) ^ A₀)
        (2 * ((k ^ 20 : ℕ) : ℝ) ^ (1 - lam₁ + υ)) T₀ D₀ α Creg D CD (2 ^ j') i h ω →
      ¬ RadiusPasses μ t (k ^ 19) i₀ i₁ f g σ D₀ τ T₀ (2 ^ j) (cutSite (k ^ 19) i h) ω →
      resampleCylinderEdges μ t (k ^ 19) (2 ^ j') (T₀ + 2) D (gridCut (2 ^ j') i)
          (gridHeight μ t (k ^ 19) (2 ^ j') i h) ⊆
        resampleCylinderEdges μ t (k ^ 19) (2 ^ j) (T₀ + 2) D (gridCut (2 ^ j) i)
          (gridHeight μ t (k ^ 19) (2 ^ j) i h) ∧
      (1 / 2 : ℝ≥0∞) ≤ condOutside (fun _ : Edge 1 => F)
        (resampleCylinderEdges μ t (k ^ 19) (2 ^ j') (T₀ + 2) D (gridCut (2 ^ j') i)
          (gridHeight μ t (k ^ 19) (2 ^ j') i h))
        (approachEvent μ t (k ^ 19) i₀ i₁ f g ((T₀ + 2) * 2 ^ j') C₀ (gridCut (2 ^ j') i)
            (gridHeight μ t (k ^ 19) (2 ^ j') i h) ∩
          G k t ((T₀ + 2) * 2 ^ j') (gridCut (2 ^ j') i) (gridHeight μ t (k ^ 19) (2 ^ j') i h) ∩
          crossingFailSet μ t (k ^ 19) i₀ i₁ f g (2 ^ j) (T₀ + 2) T₀ D σ M₀ τ (gridCut (2 ^ j) i)
            (gridHeight μ t (k ^ 19) (2 ^ j) i h)) ω)
    (h_setLIntegral_encounterSet_card_le_of_useful : ∀ (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (_hU : UsefulLaw F) (P : Measure (Config 1)) [IsProbabilityMeasure P] (_hP : IsIIDWeights P F)
    (μ : PtNorm 1) (_hμ : IsTimeConstant P μ) (lam₁ υ A₀ : ℝ) (_hlam₁ : 0 < lam₁) (_hlam₁' : lam₁ < 1 / 20)
    (_hυ : 0 < υ) (_hυ' : υ < lam₁ / 2) (_hA₀ : 1 ≤ A₀),
    ∀ b : ℝ, 0 < b → ∀ CB : ℝ, 0 < CB → ∃ C : ℝ, 0 < C ∧ ∃ k₀ : ℕ, ∀ k : ℕ, k₀ ≤ k →
      ∀ t : ℝ, |t| ≤ 5 / 4 → ∀ i₀ i₁ : ℤ, i₀ < i₁ →
      ((((i₁ - i₀) * (k ^ 19 : ℕ) : ℤ)) : ℝ) ≤ 3 * ((k ^ 20 : ℕ) : ℝ) ^ (1.01 : ℝ) →
      ∀ f g : Fin 2 → ℤ → EReal,
      (∀ J, ∀ᵐ ω ∂P, layeredValue μ t (k ^ 19) i₀ i₁ (f J) (g J) ω ≠ ⊤ ∧
        layeredValue μ t (k ^ 19) i₀ i₁ (f J) (g J) ω ≠ ⊥) →
      ∀ B : Set (Config 1), P B ≤ ENNReal.ofReal (CB * ((k ^ 20 : ℕ) : ℝ) ^ (-b)) →
      ∫⁻ ω in B, ((encounterSet μ t (k ^ 20) (k ^ 19) i₀ i₁ f g
          (Real.log ((k ^ 20 : ℕ) : ℝ) ^ A₀) (2 * ((k ^ 20 : ℕ) : ℝ) ^ (1 - lam₁ + υ)) ω).card : ℝ≥0∞) ∂P ≤
        ENNReal.ofReal (C * ((k ^ 20 : ℕ) : ℝ) ^ (-(b / 4))))
    (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hU : UsefulLaw F) (P : Measure (Config 1)) [IsProbabilityMeasure P] (hP : IsIIDWeights P F)
    (μ : PtNorm 1) (hμ : IsTimeConstant P μ) (lam₁ lam₂ υ A₀ : ℝ) (hlam₁ : 0 < lam₁) (hlam₁₂ : lam₁ < lam₂)
    (hlam₂ : lam₂ < 1 / 20) (hυ : 0 < υ) (hυ' : υ < lam₁ / 2) (hA₀ : 1 ≤ A₀)
    (T₀ : ℕ) (hT₀ : 4 ≤ T₀) (D₀ τ : ℝ) (hD₀ : 1 ≤ D₀) (hτ : 0 < τ) (hτ' : τ < 1 / 4) :
    ∀ δ : ℝ, 0 < δ → ∃ σ c₁ C : ℝ, 0 < σ ∧ 0 < c₁ ∧ 0 < C ∧ ∃ k₀ : ℕ, ∀ k : ℕ, k₀ ≤ k →
      ∀ t : ℝ, |t| ≤ 5 / 4 → ∀ i₀ i₁ : ℤ, i₀ < i₁ →
      ((((i₁ - i₀) * (k ^ 19 : ℕ) : ℤ)) : ℝ) ≤ 3 * ((k ^ 20 : ℕ) : ℝ) ^ (1.01 : ℝ) →
      ∀ f g : Fin 2 → ℤ → EReal,
      (∀ J, ∀ᵐ ω ∂P, layeredValue μ t (k ^ 19) i₀ i₁ (f J) (g J) ω ≠ ⊤ ∧
        layeredValue μ t (k ^ 19) i₀ i₁ (f J) (g J) ω ≠ ⊥) →
      ∫⁻ ω, (((encounterSet μ t (k ^ 20) (k ^ 19) i₀ i₁ f g
          (Real.log ((k ^ 20 : ℕ) : ℝ) ^ A₀) (2 * ((k ^ 20 : ℕ) : ℝ) ^ (1 - lam₁ + υ)) ω).filter
          fun ij => δ * ((radiiExps (k ^ 20) (k ^ 19) lam₁ lam₂).card : ℝ) <
            (((radiiExps (k ^ 20) (k ^ 19) lam₁ lam₂).filter fun j : ℕ =>
              ¬ RadiusPasses μ t (k ^ 19) i₀ i₁ f g σ D₀ τ T₀ (2 ^ j)
                (cutSite (k ^ 19) ij.1 (ij.2 * ⌊scaleW μ (k ^ 19 : ℕ) t⌋₊)) ω).card : ℝ)).card :
        ℝ≥0∞) ∂P ≤
        ENNReal.ofReal (C * ((k ^ 20 : ℕ) : ℝ) ^ (-c₁)) := by
  intro δ hδ
  let T := T₀ + 2
  have hT : 1 ≤ T := by dsimp [T]; omega
  have hDstar : 1 ≤ (T + 1) * (2 * T + 1) := Nat.succ_le_of_lt (by positivity)
  obtain ⟨α, Creg, D, CD, hα, hCreg, hD, hDC, hDD₀, hCD, CR, hCR, kR, hR⟩ :=
    h_regular_radii_of_useful F hU P hP μ hμ lam₁ lam₂ υ A₀
      hlam₁ hlam₁₂ hlam₂ hυ hυ' hA₀ T₀ hT₀ D₀ hD₀ (δ / 4) (by positivity)
  obtain ⟨C₀r, hC₀r, hRenew⟩ :=
    h_condOutside_approach_ge_half_of_regularRadius F hU P hP μ hμ lam₁ lam₂ υ A₀
      hlam₁ hlam₁₂ hlam₂ hυ hυ' hA₀ T₀ hT₀ D₀ α Creg D CD hD₀ hα hCreg hD hDC hCD
  obtain ⟨C₀p, hC₀p, hChild⟩ :=
    h_child_of_regularRadius F hU P hP μ hμ lam₁ lam₂ υ A₀
      hlam₁ hlam₁₂ hlam₂ hυ hυ' hA₀ T₀ hT₀ D₀ τ α Creg D CD hD₀ hτ hτ'
      hα hCreg hD hDC hDD₀ hCD
  let C₀ := max C₀r C₀p
  obtain ⟨C₂, hC₂, kM, ρM, G₀, hG₀, hMoment⟩ := h_approach_moment_of_useful F hU P hP μ hμ
    C₀ (hC₀r.trans (le_max_left ..)) _ hDstar 2 (by norm_num) (1 / 10) (by norm_num)
  -- Extend the box tests by the sure event beyond the length range of the moment bound.
  let admissible (k ρ : ℕ) := ((ρ * k ^ 19 : ℕ) : ℝ) ≤ 4 * ((k ^ 20 : ℕ) : ℝ) ^ (1.01 : ℝ)
  let G (k : ℕ) (t : ℝ) (ρ : ℕ) (κ y : ℤ) := if admissible k ρ then G₀ k t ρ κ y else univ
  have hG (k t ρ κ y) : MeasurableSet (G k t ρ κ y) ∧
      IsDeterminedOutside (approachBoxEdges μ t (k ^ 19) ρ κ y)ᶜ (G k t ρ κ y) := by
    by_cases h : admissible k ρ
    · simpa only [G, ite_eq_left h] using hG₀ k t ρ κ y
    · simp only [G, ite_eq_right h]
      exact ⟨MeasurableSet.univ, fun _ _ _ => Iff.rfl⟩
  have hGprob : ∃ k₁ ρ₁ : ℕ, ∀ k ≥ k₁, ∀ t : ℝ, |t| ≤ 5 / 4 →
      ∀ ρ ≥ ρ₁, ∀ κ y : ℤ, ENNReal.ofReal (9 / 10) ≤ P (G k t ρ κ y) := by
    refine ⟨kM, ρM, ?_⟩
    intro k hk t ht ρ hρ κ y
    by_cases h : admissible k ρ
    · simp only [show (9 / 10 : ℝ) = 1 - 1 / 10 by norm_num, G, ite_eq_left h]
      exact (hMoment k hk t ht ρ hρ h).1 κ y
    · simp [G, ite_eq_right h]
      norm_num
  obtain ⟨kN, hN⟩ := hRenew C₀ (le_max_left ..) G hG hGprob
  obtain ⟨M₀, hM₀, hChild⟩ := hChild C₀ (le_max_right ..) G hG hGprob
  obtain ⟨ξ, hξ, hstepConstant⟩ := many_step_constant C₂ δ hC₂
  obtain ⟨σ, hσ, hσ₁, hCross⟩ :=
    h_condOutside_crossingFail_le_of_useful F hU P hP μ hμ lam₁ lam₂ hlam₁
      hlam₁₂ hlam₂ T₀ hT₀ τ D hτ hτ' hD M₀ hM₀ ξ hξ
  obtain ⟨kB, hB⟩ := hCross σ hσ le_rfl
  obtain ⟨Bstar, _, kC, hC⟩ := hChild σ hσ hσ₁
  obtain ⟨b, hb⟩ := pow_unbounded_of_one_lt Bstar (show (1 : ℝ) < 2 by norm_num)
  let b := b + 1
  have hb₀ : 0 < b := Nat.succ_pos _
  have hbStar : Bstar ≤ (2 : ℝ) ^ b := hb.le.trans (pow_le_pow_right₀ (by norm_num) (Nat.le_succ _))
  obtain ⟨a, ha, kA, hA⟩ := freq_radiiExps_card_ge lam₁ lam₂ hlam₁ hlam₁₂ hlam₂
  obtain ⟨e, he, he20, kE, hE⟩ := many_tail_decay δ a hδ ha hb₀
  let K := 2 * Real.sqrt C₂
  have hK : 0 < K := mul_pos (by norm_num) (Real.sqrt_pos.mpr hC₂)
  let CB := CR + b * K
  have hCB : 0 < CB := add_pos_of_pos_of_nonneg hCR (by positivity)
  obtain ⟨C, hCpos, kQ, hQ⟩ :=
    h_setLIntegral_encounterSet_card_le_of_useful F hU P hP μ hμ lam₁ υ A₀
      hlam₁ (hlam₁₂.trans hlam₂) hυ hυ' hA₀ e he CB hCB
  obtain ⟨c, hc, hg⟩ := scaleR_growth F hU P hP μ hμ (5 / 4) (by norm_num)
  obtain ⟨kS, hkS, hSc⟩ := many_eventually_grid_scales μ c A₀ lam₁ lam₂ υ hc hlam₁ hlam₂ hυ T₀ ρM hg
  refine ⟨σ, e / 4, C, hσ, by positivity, hCpos,
    max kR (max kM (max kN (max kB (max kC (max kA (max kE (max kQ kS))))))), ?_⟩
  intro k hk t ht i₀ i₁ hi₀₁ hspan f g hfin
  simp only [max_le_iff] at hk
  obtain ⟨hkR, hkM, hkN, hkB, hkC, hkA, hkE, hkQ, hkS'⟩ := hk
  let n := k ^ 20
  let L := k ^ 19
  let R := radiiExps n L lam₁ lam₂
  let Pstar := Real.log (n : ℝ) ^ A₀
  let Rstar := 2 * (n : ℝ) ^ (1 - lam₁ + υ)
  let ν := fun _ : Edge 1 => F
  let M := Measure.infinitePi ν
  have hPM : P = M := CurvatureVariance.Infra.FPP.IsIIDWeights.eq_infinitePi hP
  have hf : ∀ J, ∀ᵐ ω ∂M, layeredValue μ t L i₀ i₁ (f J) (g J) ω ≠ ⊤ ∧
      layeredValue μ t L i₀ i₁ (f J) (g J) ω ≠ ⊥ := hPM ▸ hfin
  let vfinite (ω : Config 1) := ∀ J, layeredValue μ t L i₀ i₁ (f J) (g J) ω ≠ ⊤ ∧
      layeredValue μ t L i₀ i₁ (f J) (g J) ω ≠ ⊥
  have hf' : ∀ᵐ ω ∂M, vfinite ω := ae_all_iff.mpr hf
  let window := Finset.Icc i₀ i₁ ×ˢ Finset.Icc (-((n : ℤ) ^ 3)) ((n : ℤ) ^ 3)
  let height (ij : ℤ × ℤ) : ℤ := ij.2 * (⌊scaleW μ L t⌋₊ : ℕ)
  let fine := window.filter fun ij => Rstar ≤ (((ij.1 - i₀) * L : ℤ) : ℝ) ∧
    Rstar ≤ (((i₁ - ij.1) * L : ℤ) : ℝ) ∧ |height ij| ≤ (n : ℤ) ^ 3
  let center (j : ℕ) (ij : ℤ × ℤ) := (gridCut (2 ^ j) ij.1, gridHeight μ t L (2 ^ j) ij.1 (height ij))
  let Z (j : ℕ) := fine.image (center j)
  let W (j : ℕ) := scaleW μ ((2 ^ j * L : ℕ) : ℝ) t
  let A (z : ℕ × (ℤ × ℤ)) := approachEvent μ t L i₀ i₁ f g (T * 2 ^ z.1) C₀ z.2.1 z.2.2 ∩
    G k t (T * 2 ^ z.1) z.2.1 z.2.2
  let B (z : ℕ × (ℤ × ℤ)) := crossingFailSet μ t L i₀ i₁ f g (2 ^ z.1) T T₀ D σ M₀ τ z.2.1 z.2.2
  let S (z : ℕ × (ℤ × ℤ)) := resampleCylinderEdges μ t L (2 ^ z.1) T D z.2.1 z.2.2
  let box (z : ℕ × (ℤ × ℤ)) := approachBoxEdges μ t L (T * 2 ^ z.1) z.2.1 z.2.2
  let d₀ (z : ℕ × (ℤ × ℤ)) := {ω | (1 / 2 : ℝ≥0∞) ≤ condOutside ν (S z) (A z) ω}
  let d (z w : ℕ × (ℤ × ℤ)) := {ω | (1 / 2 : ℝ≥0∞) ≤ condOutside ν (S w) (A w ∩ B z) ω}
  have hmA (z) : MeasurableSet (A z) := (measurableSet_approachEvent ..).inter (hG ..).1
  have hmB (z) : MeasurableSet (B z) := measurableSet_crossingFailSet ..
  have hm₀ (z) : MeasurableSet (d₀ z) := measurableSet_le measurable_const (measurable_condOutside ν _ (hmA z))
  have hm (z w) : MeasurableSet (d z w) :=
    measurableSet_le measurable_const (measurable_condOutside ν _ ((hmA w).inter (hmB z)))
  have ht₀ (z) : IsDeterminedOutside (S z) (d₀ z) := many_threshold_determined ν _ _ _
  have htd (z w) : IsDeterminedOutside (S w) (d z w) := many_threshold_determined ν _ _ _
  have hL : 0 < L := Nat.pow_pos (by have := hkS.trans hkS'; omega)
  have hradius (j) (hj : j ∈ R) :
      (n : ℝ) ^ (1 - lam₂) ≤ ((2 ^ j * L : ℕ) : ℝ) ∧
      ((2 ^ j * L : ℕ) : ℝ) ≤ (n : ℝ) ^ (1 - lam₁) := by
    simpa only [Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat] using (Finset.mem_filter.mp hj).2
  have hsize (j) (hj : j ∈ R) :=
    hSc k hkS' t ht (2 ^ j) (hradius j hj).1 (hradius j hj).2
  have hρ (j : ℕ) : 1 ≤ (2 : ℕ) ^ j := Nat.one_le_pow _ _ (by norm_num)
  have hmargin (j) (hj : j ∈ R) (z) (hz : z ∈ Z j) :
      i₀ + 20 * T * 2 ^ j ≤ z.1 ∧ z.1 + 20 * T * 2 ^ j ≤ i₁ := by
    obtain ⟨ij, hij, rfl⟩ := Finset.mem_image.mp hz
    obtain ⟨_, hl, hr, _⟩ := Finset.mem_filter.mp hij
    exact many_grid_margin hL (hρ j) (hsize j hj).2.2.2.2 hT hl hr
  have hbox (j) (hj : j ∈ R) (z) : box (j, z) ⊆ S (j, z) :=
    approachBoxEdges_subset_resampleCylinderEdges μ t L (2 ^ j) T₀ (hρ j) D hD
      (by simpa only [Nat.cast_mul] using (hsize j hj).2.1)
      (by simpa only [Nat.cast_mul, Nat.cast_add, Nat.cast_ofNat, L] using (hsize j hj).2.2.1) z.1 z.2
  have hpacking (j) (hj : j ∈ R) (Y : Finset (ℤ × ℤ)) (hY : Y ⊆ Z j) (a c : ℝ) :
      (Y.filter fun z => a ≤ ((z.1 * L : ℤ) : ℝ) ∧
        ((z.1 * L : ℤ) : ℝ) < a + ((T * 2 ^ j * L : ℕ) : ℝ) ∧
        c ≤ lineOffset t 0 (cutSite L z.1 z.2) ∧
        lineOffset t 0 (cutSite L z.1 z.2) < c + scaleW μ (T * 2 ^ j * L : ℕ) t).card ≤
        (T + 1) * (2 * T + 1) := by
    let w := max 1 ⌊W j⌋₊
    have hw : 0 < w := (Nat.zero_lt_one.trans_le (le_max_left ..))
    have hg' (z) (hz : z ∈ Y) : ((2 : ℕ) ^ j : ℤ) ∣ z.1 ∧ (w : ℤ) ∣ z.2 := by
      obtain ⟨ij, _, rfl⟩ := Finset.mem_image.mp (hY hz)
      refine ⟨dvd_mul_right _ _, ?_⟩
      simp only [center, gridHeight, w, W, Nat.cast_mul]
      exact dvd_mul_right _ _
    have hh := (hsize j hj).2.2.1.trans
      (mul_le_mul_of_nonneg_left (many_floor_width (hsize j hj).2.1) (Nat.cast_nonneg T))
    exact many_grid_packing t hL (zero_lt_one.trans_le (hρ j)) hw Y hg' _
      (by linarith only [hh]) a c
  have hmoment (j) (hj : j ∈ R) (Y : Finset (ℤ × ℤ)) (hY : Y ⊆ Z j) :
      ∀ᵐ x ∂M, condOutsideLIntegral ν (⋃ z ∈ Y, box (j, z))
        (fun ω => (∑ z ∈ Y, (A (j, z)).indicator (fun _ => (1 : ℝ≥0∞)) ω) ^ 2) x ≤
          ENNReal.ofReal C₂ := by
    let H := ⋃ z ∈ Y, box (j, z)
    filter_upwards [ae_ae_refill ν H hf'] with x hx
    have hlen : admissible k (T * 2 ^ j) := (hsize j hj).2.2.2.1
    have hYM : ∀ z ∈ Y, i₀ + 20 * ((T * 2 ^ j : ℕ) : ℤ) ≤ z.1 ∧
        z.1 + 20 * ((T * 2 ^ j : ℕ) : ℤ) ≤ i₁ := by
      intro z hz
      simpa only [Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat, mul_assoc] using (hmargin j hj z (hY hz))
    have hm' := (hMoment k hkM t ht (T * 2 ^ j) (hsize j hj).1 hlen).2 i₀ i₁ Y
      hYM (hpacking j hj Y hY) x f g
      (fun J => hx.mono fun ω hω => hω J)
    simpa only [condOutsideLIntegral, box, A, G, ite_eq_left hlen] using hm'
  -- Condition first on the union of the test boxes and then on the parent cylinder.
  have hproj (j) (hj : j ∈ R) (Y : Finset (ℤ × ℤ)) (hY : Y ⊆ Z j)
      (S' : Set (Edge 1)) (hY' : ∀ w ∈ Y, S (j, w) ⊆ S')
      (B' : Set (Config 1)) (hmB' : MeasurableSet B') :
      ∀ᵐ x ∂M,
        ∑ w ∈ Y, condOutside ν S' {ω | (1 / 2 : ℝ≥0∞) ≤ condOutside ν (S (j, w)) (A (j, w) ∩ B') ω} x ≤
          (1 / 2 : ℝ≥0∞)⁻¹ * ENNReal.ofReal C₂ ^ (1 / 2 : ℝ) *
            condOutside ν S' B' x ^ (1 / 2 : ℝ) := by
    have hsub : (⋃ z ∈ Y, box (j, z)) ⊆ S' := by
      intro i hi
      obtain ⟨z, hz, hi⟩ := mem_iUnion₂.mp hi
      exact hY' z hz (hbox j hj z hi)
    let Sz (w : ℤ × ℤ) := if w ∈ Y then S (j, w) else ∅
    have hSz (w) : Sz w ⊆ S' := by
      by_cases hw : w ∈ Y
      · simpa only [Sz, ite_eq_left hw] using hY' w hw
      · simp only [Sz, ite_eq_right hw, empty_subset]
    filter_upwards [ae_ae_refill ν S' (hmoment j hj Y hY)] with x hx
    refine le_trans (le_of_eq ?_) (sum_condOutside_project_le ν Y (fun w => A (j, w)) (fun w => hmA (j, w))
      _ S' hsub Sz hSz (ENNReal.ofReal C₂) B' hmB' (1 / 2) (by norm_num) x hx)
    apply Finset.sum_congr rfl
    intro w hw
    simp only [Sz, ite_eq_left hw]
  -- The whole configuration space serves as the initial hole, with no crossing test.
  have hstart (j) (hj : j ∈ R) : ∑ z ∈ Z j, M (d₀ (j, z)) ≤ ENNReal.ofReal K := by
    have hh := hproj j hj (Z j) (fun _ h => h) univ (fun _ _ => subset_univ _) univ MeasurableSet.univ
    have huniv (E : Set (Config 1)) (x : Config 1) : condOutside ν univ E x = M E := by
      have heq : {ξ | refill (univ : Set (Edge 1)) x ξ ∈ E} = E := by
        ext ξ
        have h : refill (univ : Set (Edge 1)) x ξ = ξ := funext fun _ => refill_apply_of_mem _ _ (mem_univ _)
        rw [mem_ofPred_eq, h]
      exact congrArg M heq
    have hconst : (1 / 2 : ℝ≥0∞)⁻¹ * ENNReal.ofReal C₂ ^ (1 / 2 : ℝ) = ENNReal.ofReal K := by
      rw [show (1 / 2 : ℝ≥0∞)⁻¹ = ENNReal.ofReal 2 by norm_num,
        ENNReal.ofReal_rpow_of_pos hC₂, ← ENNReal.ofReal_mul (by norm_num : (0 : ℝ) ≤ 2),
        ← Real.sqrt_eq_rpow]
    simp only [inter_univ, huniv, measure_univ, ENNReal.one_rpow, mul_one, hconst] at hh
    exact eventually_const.mp hh
  have hstep (j' j) (hj' : j' ∈ R) (hj : j ∈ R) (z) (hz : z ∈ Z j) :
      ∀ᵐ ω ∂M, ∑ w ∈ (Z j').filter (fun w => S (j', w) ⊆ S (j, z)),
        condOutside ν (S (j, z)) (d (j, z) (j', w)) ω ≤
          ENNReal.ofReal (Real.exp (-(4 * Real.log 4 / δ))) := by
    let Y := (Z j').filter (fun w => S (j', w) ⊆ S (j, z))
    have hp := hproj j' hj' Y (Finset.filter_subset _ _) (S (j, z))
      (fun w hw => (Finset.mem_filter.mp hw).2) (B (j, z)) (hmB _)
    have hfin' := ae_ae_refill ν (S (j, z)) hf'
    obtain ⟨hml, hmr⟩ := hmargin j hj z hz
    have hone : (3 : ℤ) * T * 2 ^ j ≤ 20 * T * 2 ^ j := by gcongr; norm_num
    have hl : i₀ + 3 * (T₀ + 2) * 2 ^ j ≤ z.1 := by
      simpa only [T, Nat.cast_add, Nat.cast_ofNat] using (add_le_add_right hone i₀).trans hml
    have hr : z.1 + 3 * (T₀ + 2) * 2 ^ j ≤ i₁ := by
      simpa only [T, Nat.cast_add, Nat.cast_ofNat] using (add_le_add_right hone z.1).trans hmr
    filter_upwards [hp, hfin'] with x hx hfx
    have hh := hB k hkB t ht i₀ i₁ hi₀₁ hspan f g j (hradius j hj).1 (hradius j hj).2 z.1 z.2
      x hl hr (fun J => hfx.mono fun ω hω => hω J)
    refine hx.trans ?_
    rw [← hstepConstant]
    exact mul_le_mul_right (ENNReal.rpow_le_rpow hh (by norm_num : (0 : ℝ) ≤ 1 / 2)) _
  let regular (ij : ℤ × ℤ) (ω : Config 1) (j : ℕ) :=
    IsRegularRadius F μ t L i₀ i₁ f g Pstar Rstar T₀ D₀ α Creg D CD (2 ^ j) ij.1 (height ij) ω
  let Fail (ij : ℤ × ℤ) (ω : Config 1) (j : ℕ) :=
    ¬ RadiusPasses μ t L i₀ i₁ f g σ D₀ τ T₀ (2 ^ j) (cutSite L ij.1 (height ij)) ω
  let enc := encounterSet μ t n L i₀ i₁ f g Pstar Rstar
  let bad (ω : Config 1) (ij : ℤ × ℤ) := δ * (R.card : ℝ) < ((R.filter (Fail ij ω)).card : ℝ)
  let BadR : Set (Config 1) := {ω | ∃ ij ∈ fine,
    δ / 4 * (R.card : ℝ) < ((R.filter fun j => ¬ regular ij ω j).card : ℝ)}
  have hBadR : P BadR ≤ ENNReal.ofReal (CR * (n : ℝ) ^ (-20 : ℝ)) := by
    refine (measure_mono ?_).trans (hR k hkR t ht i₀ i₁ hi₀₁ hspan f g hfin)
    rintro ω ⟨ij, hij, hbad⟩
    obtain ⟨hwin, hl, hr, hh⟩ := Finset.mem_filter.mp hij
    exact ⟨ij, hwin, hl, hr, hh, hbad⟩
  let BadG : Set (Config 1) := {ω | ω ∉ BadR ∧ vfinite ω ∧ ∃ ij ∈ enc ω, bad ω ij}
  -- Only lists in a single residue class contribute to the union estimate.
  let spaced (V : Finset ℕ) := ∀ j ∈ V, ∀ j' ∈ V, j % b = j' % b
  let Elist (V : Finset ℕ) := if spaced V then manyListEvent S d₀ d Z V else univ
  have hElist (a' : ℕ) (_ha' : a' ∈ Finset.range b) (U : Finset ℕ)
      (hU : U ⊆ R.filter (fun j => j % b = a')) (hU₀ : 0 < U.card) :
      M (Elist U) ≤ ENNReal.ofReal K *
        ENNReal.ofReal (Real.exp (-(4 * Real.log 4 / δ))) ^ (U.card - 1) := by
    have hs : spaced U := fun j hj j' hj' => ((Finset.mem_filter.mp (hU hj)).2).trans
      ((Finset.mem_filter.mp (hU hj')).2).symm
    simp only [Elist, ite_eq_left hs]
    have hUR : U ⊆ R := hU.trans (Finset.filter_subset _ _)
    exact many_measure_list_le ν S d₀ d Z U hU₀ _ _ hm₀ hm ht₀ htd
      (fun j hj => hstart j (hUR hj))
      (fun j hj j' hj' _ z hz => hstep j' j (hUR hj') (hUR hj) z hz)
  have hcover (ω) (hω : ω ∈ BadG) :
      ∃ U ⊆ R, 3 * δ / 4 * R.card < (U.card : ℝ) ∧ ∀ V ⊆ U, ω ∈ Elist V := by
    obtain ⟨hnot, hval, ij, hij, hfails⟩ := hω
    obtain ⟨hwin, hl, hr, hh, hEnc⟩ := Finset.mem_filter.mp hij
    have hij' : ij ∈ fine := Finset.mem_filter.mpr ⟨hwin, hl, hr, hh⟩
    let J := R.filter (Fail ij ω)
    let U := J.filter (regular ij ω)
    have hcount' : ((R.filter fun j => ¬ regular ij ω j).card : ℝ) ≤ δ / 4 * R.card :=
      le_of_not_gt fun h => hnot ⟨ij, hij', h⟩
    have hcount : ((J.filter fun j => ¬ regular ij ω j).card : ℝ) ≤ δ / 4 * R.card := by
      refine le_trans ?_ hcount'
      exact_mod_cast Finset.card_le_card (Finset.filter_subset_filter _ (Finset.filter_subset _ _))
    have hsplit : (U.card : ℝ) + ((J.filter fun j => ¬ regular ij ω j).card : ℝ) = J.card := by
      exact_mod_cast Finset.card_filter_add_card_filter_not (s := J) (p := regular ij ω)
    have hfail : δ * (R.card : ℝ) < J.card := hfails
    refine ⟨U, (Finset.filter_subset _ _).trans (Finset.filter_subset _ _), by linarith only [hcount, hsplit, hfail], ?_⟩
    intro V hVU
    by_cases hs : spaced V
    · simp only [Elist, ite_eq_left hs]
      by_cases hV : 0 < V.card
      · simp only [manyListEvent, dite_eq_left hV, mem_ofPred_eq]
        let m := V.card - 1
        let ex (l : Fin (m + 1)) := manyDescending V (Fin.cast (Nat.sub_add_cancel hV) l)
        have hgood (l : Fin (m + 1)) :
            ex l ∈ R ∧ Fail ij ω (ex l) ∧ regular ij ω (ex l) := by
          obtain ⟨hJ, hreg⟩ := Finset.mem_filter.mp (hVU (manyDescending_mem V _))
          exact ⟨(Finset.mem_filter.mp hJ).1, (Finset.mem_filter.mp hJ).2, hreg⟩
        have hcStep (l : Fin m) :
            S (ex l.succ, center (ex l.succ) ij) ⊆ S (ex l.castSucc, center (ex l.castSucc) ij) ∧
            ω ∈ d (ex l.castSucc, center (ex l.castSucc) ij) (ex l.succ, center (ex l.succ) ij) := by
          have hd : ex l.succ < ex l.castSucc := manyDescending_strictAnti V
            (show Fin.cast (Nat.sub_add_cancel hV) l.castSucc < Fin.cast (Nat.sub_add_cancel hV) l.succ
              from l.castSucc_lt_succ)
          have hgap := many_add_le_of_mod_eq hd
            (hs _ (manyDescending_mem V _) _ (manyDescending_mem V _))
          have hpow : Bstar * (2 : ℝ) ^ ex l.succ ≤ (2 : ℝ) ^ ex l.castSucc := by
            calc
              _ ≤ (2 : ℝ) ^ b * (2 : ℝ) ^ ex l.succ :=
                mul_le_mul_of_nonneg_right hbStar (by positivity)
              _ = (2 : ℝ) ^ (ex l.succ + b) := by rw [pow_add (2 : ℝ) (ex l.succ) b, mul_comm]
              _ ≤ _ := pow_le_pow_right₀ (by norm_num) hgap
          exact hC k hkC t ht i₀ i₁ hi₀₁ hspan f g (ex l.castSucc) (ex l.succ)
            (hradius _ (hgood l.succ).1).1 (hradius _ (hgood l.castSucc).1).2 hpow
            ij.1 (height ij) ω hl hr hval hEnc (hgood l.castSucc).2.2 (hgood l.succ).2.2
            (hgood l.castSucc).2.1
        refine ⟨fun l => center (ex l) ij, (fun l => Finset.mem_image_of_mem _ hij'),
          (fun l => (hcStep l).1), ?_, fun l => (hcStep l).2⟩
        exact hN k hkN t ht i₀ i₁ hi₀₁ hspan f g (ex 0) (hradius _ (hgood 0).1).1
          (hradius _ (hgood 0).1).2 ij.1 (height ij) ω hl hr hval hEnc (hgood 0).2.2
      · simp only [manyListEvent, dite_eq_right hV, mem_univ]
    · simp only [Elist, ite_eq_right hs, mem_univ]
  obtain ⟨hlength, hdecay⟩ := hE k hkE R.card (hA k hkA)
  have hBadG : P BadG ≤ ENNReal.ofReal (b * K * (n : ℝ) ^ (-e)) := by
    rw [hPM]
    refine (many_measure_dense_union_le M R b hb₀ δ hδ hlength Elist BadG
      (ENNReal.ofReal K) hElist hcover).trans ?_
    have hb' : (b : ℝ≥0∞) = ENNReal.ofReal (b : ℝ) := by simp
    rw [hb', ← ENNReal.ofReal_mul hK.le, ← ENNReal.ofReal_mul (Nat.cast_nonneg b),
      show (b : ℝ) * (K * Real.exp (-(δ * R.card / (4 * b)) * Real.log 2)) =
        b * K * Real.exp (-(δ * R.card / (4 * b)) * Real.log 2) by ring]
    exact ENNReal.ofReal_le_ofReal (mul_le_mul_of_nonneg_left hdecay (by positivity))
  -- Integrate the encounter count over a measurable cover of the two bad events.
  let exceptional := toMeasurable P (BadR ∪ BadG)
  have hmeasure : P exceptional ≤ ENNReal.ofReal (CB * (n : ℝ) ^ (-e)) := by
    have hn : (1 : ℝ) ≤ n := by
      exact_mod_cast (Nat.one_le_pow 20 k (by have := hkS.trans hkS'; omega))
    have hrpow : (n : ℝ) ^ (-20 : ℝ) ≤ (n : ℝ) ^ (-e) :=
      Real.rpow_le_rpow_of_exponent_le hn (neg_le_neg he20)
    calc
      P exceptional = P (BadR ∪ BadG) := measure_toMeasurable ..
      _ ≤ P BadR + P BadG := measure_union_le _ _
      _ ≤ ENNReal.ofReal (CR * (n : ℝ) ^ (-e)) + ENNReal.ofReal ((b : ℝ) * K * (n : ℝ) ^ (-e)) :=
        add_le_add (hBadR.trans (ENNReal.ofReal_le_ofReal (mul_le_mul_of_nonneg_left hrpow hCR.le))) hBadG
      _ = _ := by
        rw [← ENNReal.ofReal_add (by positivity) (by positivity)]
        dsimp only [CB]
        rw [add_mul]
  have hcontain : ∀ᵐ ω ∂P, (∃ ij ∈ enc ω, bad ω ij) → ω ∈ exceptional := by
    rw [hPM]
    filter_upwards [hf'] with ω hω hbad
    apply subset_toMeasurable P (BadR ∪ BadG)
    by_cases hR : ω ∈ BadR
    · exact Or.inl hR
    · exact Or.inr ⟨hR, hω, hbad⟩
  exact (many_lintegral_filter_card_le P enc bad exceptional (measurableSet_toMeasurable ..)
    hcontain).trans (hQ k hkQ t ht i₀ i₁ hi₀₁ hspan f g hfin exceptional hmeasure)

end FPPCurvature
