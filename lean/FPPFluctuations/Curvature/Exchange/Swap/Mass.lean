module

public import FPPFluctuations.Curvature.Found.Defs.Sample
public import Mathlib.MeasureTheory.Integral.Lebesgue.Basic

/-! The weighted pair measure used in the exchange argument (pl:4928). -/

@[expose] public section

open MeasureTheory
open scoped NNReal ENNReal

namespace FPPCurvature

/-- The pair measure of x:measure (pl:4928): `𝔪(G) = ∑_{o, ō} E[Λ_o Λ̄_ō G(o, ō, samples)]`. -/
noncomputable def pairMass (F : Measure ℝ≥0) [IsProbabilityMeasure F] {κ : Type*}
    (O Ō : Finset κ) (Λ Λ' : κ → RSample → ℝ≥0∞) (G : κ → κ → PairSample → ℝ≥0∞) : ℝ≥0∞ :=
  ∑ o ∈ O, ∑ ō ∈ Ō, ∫⁻ x, Λ o (sampleOf false x) * Λ' ō (sampleOf true x) * G o ō x ∂pairLaw F

end FPPCurvature
