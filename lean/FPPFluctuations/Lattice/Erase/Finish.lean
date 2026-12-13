module

public import FPPFluctuations.Lattice.Erase.Defs
public import CurvatureVariance.Statements.Weights.IsIIDWeights
public import CurvatureVariance.Statements.TimeConstant.IsTimeConstant
public import FPPFluctuations.Frozen.Lattice.Defs.MinWeight
public import FPPFluctuations.Frozen.Lattice.Defs.Pt2
public import Mathlib.MeasureTheory.Measure.Prod
import FPPFluctuations.Lattice.Erase.Integrated
import FPPFluctuations.Lattice.Erase
import FPPFluctuations.Lattice.Dirs.Estimates
public import CurvatureVariance.Statements.Percolation.BondCriticalProb

/-! Contact erasure and the irregular-center bound from the dyadic regularity estimates. -/

public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal

namespace FPPLattice

open CurvatureVariance

/-- Pointwise in the lag. The event may use the old exterior and auxiliary randomness.
The conditional bound is the explicit integral after a fresh drawing of the square coordinates. -/
theorem exists_measure_apertureErase_le (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hzero : F {0} < ENNReal.ofReal (bondCriticalProb 1)) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ)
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
  exact exists_measure_apertureErase_le_of_inputs exists_regAbove_estimates F hexp hzero P hP μ hμ κ hκ
    v θ aS C c₁ Cs hθ haS haS₁ hC hc₁ hCs

/-- Integrated bound with endpoint centers included for lag-independent exceptions. -/
theorem lintegral_apertureErase_le (F : Measure ℝ≥0) [IsProbabilityMeasure F]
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
  exact lintegral_apertureErase_le_of_inputs exists_regAbove_estimates F hexp hzero P hP μ hμ κ hκ
    v θ aS C c₁ Cs hθ haS haS₁ hC hc₁ hCs

/-- The largest failing dyadic scale estimate used in the contact recurrence. -/
theorem lintegral_not_regAbove_contacts_le (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hzero : F {0} < ENNReal.ofReal (bondCriticalProb 1)) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ)
    (κ : ℝ) (hκ : 0 < κ) (v : ℝ≥0) (θ aS C c₁ Cs c ξ r₀ : ℝ)
    (hθ : 0 < θ) (haS : 1 / 2 < aS) (haS₁ : aS < 0.6)
    (hC : 0 < C) (hc₁ : 0 < c₁) (hCs : 0 < Cs) (hc : 0 < c) (hξ : 0 < ξ) (hr₀ : 0 < r₀)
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
  exact lintegral_not_regAbove_contacts_le_of_inputs exists_regAbove_estimates F hexp hzero P hP μ hμ κ hκ
    v θ aS C c₁ Cs c ξ r₀ hθ haS haS₁ hC hc₁ hCs hc hξ hr₀ htest

end FPPLattice
