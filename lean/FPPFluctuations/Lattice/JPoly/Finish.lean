module

public import FPPFluctuations.Lattice.Erase.Defs
public import FPPFluctuations.Frozen.Lattice.Defs.MinWeight
public import FPPFluctuations.Frozen.Lattice.Defs.SlopeCost
public import CurvatureVariance.Statements.Weights.IsIIDWeights
public import CurvatureVariance.Statements.TimeConstant.IsTimeConstant
import FPPFluctuations.Lattice.JPoly
import FPPFluctuations.Lattice.Drop.CountFin

/-! Uniform polynomial contact mass from the integrated regular-contact estimate. -/

public section

namespace FPPLattice

open CurvatureVariance MeasureTheory
open scoped NNReal ENNReal

/-- Uniform polynomial contact mass for coincident interval supports and strictly ordered offers. -/
theorem exists_contactMass_le_of_bounds (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) (t₀ : ℝ) (ht₀ : |t₀| ≤ 1)
    (d₀ D₀ b₀ δ r : ℝ) (hd₀ : 0 < d₀) (hD₀ : 0 < D₀) (hδ : 1 / 2 < δ) (hδ₁ : δ ≤ 1) (hr : 0 < r)
    (hG : ∀ v : ℝ, |v| ≤ r →
      d₀ * v ^ 2 ≤ slopeCost μ (t₀ + v) - slopeCost μ t₀ - b₀ * v ∧
        slopeCost μ (t₀ + v) - slopeCost μ t₀ - b₀ * v ≤ D₀ * |v| ^ (1 + δ))
    (α : ℝ) (hα : 0 < α) :
    ∃ C N₀ : ℝ, 0 < C ∧ 0 < N₀ ∧ ∀ K : StripCompetition, N₀ ≤ K.N → K.I₁ = K.I₂ →
      (∃ a b : ℤ, a ≤ b ∧ K.I₁ = Finset.Icc a b) →
      (∀ k l : ℤ, |(K.G₁ k - b₀ * k) - (K.G₁ l - b₀ * l)| ≤ (K.N : ℝ) ^ (-α) * |((k - l : ℤ) : ℝ)|) →
      (∀ k l : ℤ, |(K.G₂ k - b₀ * k) - (K.G₂ l - b₀ * l)| ≤ (K.N : ℝ) ^ (-α) * |((k - l : ℤ) : ℝ)|) →
      (∀ k l : ℤ, |(K.F k + b₀ * k) - (K.F l + b₀ * l)| ≤ (K.N : ℝ) ^ (-α) * |((k - l : ℤ) : ℝ)|) →
      StrictMono (fun i => K.G₁ i - K.G₂ i) →
      ∀ h : ℝ, 1 ≤ h → K.contactMass P h ≤ ENNReal.ofReal (C * h ^ C) := by
  exact exists_contactMass_le_of_bounds_of_inputs
    exists_lintegral_regular_contacts_le_of_bounds
    F hexp hatom P hP μ hμ t₀ ht₀ d₀ D₀ b₀ δ r hd₀ hD₀ hδ hδ₁ hr hG α hα

/-- The same polynomial bound for the singleton-source case and for ordered intervals. -/
theorem exists_contactMass_le_of_orderedStarts_of_bounds (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) (t₀ : ℝ) (ht₀ : |t₀| ≤ 1)
    (d₀ D₀ b₀ δ r : ℝ) (hd₀ : 0 < d₀) (hD₀ : 0 < D₀) (hδ : 1 / 2 < δ) (hδ₁ : δ ≤ 1) (hr : 0 < r)
    (hG : ∀ v : ℝ, |v| ≤ r →
      d₀ * v ^ 2 ≤ slopeCost μ (t₀ + v) - slopeCost μ t₀ - b₀ * v ∧
        slopeCost μ (t₀ + v) - slopeCost μ t₀ - b₀ * v ≤ D₀ * |v| ^ (1 + δ))
    (α : ℝ) (hα : 0 < α) :
    ∃ C N₀ : ℝ, 0 < C ∧ 2 ≤ N₀ ∧ ∀ (K : StripCompetition) (a b : ℤ),
      N₀ ≤ K.N → ApertureOrderedStarts K a b →
      (∀ k l : ℤ, |(K.G₁ k - b₀ * k) - (K.G₁ l - b₀ * l)| ≤ (K.N : ℝ) ^ (-α) * |((k - l : ℤ) : ℝ)|) →
      (∀ k l : ℤ, |(K.G₂ k - b₀ * k) - (K.G₂ l - b₀ * l)| ≤ (K.N : ℝ) ^ (-α) * |((k - l : ℤ) : ℝ)|) →
      (∀ k l : ℤ, |(K.F k + b₀ * k) - (K.F l + b₀ * l)| ≤ (K.N : ℝ) ^ (-α) * |((k - l : ℤ) : ℝ)|) →
      ∀ h : ℝ, 1 ≤ h → K.contactMass P h ≤ ENNReal.ofReal (C * h ^ C) := by
  exact exists_contactMass_le_of_orderedStarts_of_bounds_of_inputs
    exists_lintegral_regular_contacts_le_of_bounds
    F hexp hatom P hP μ hμ t₀ ht₀ d₀ D₀ b₀ δ r hd₀ hD₀ hδ hδ₁ hr hG α hα

end FPPLattice
