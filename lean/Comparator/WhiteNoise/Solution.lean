module

public import Comparator.WhiteNoise.SolutionBasic
public import FPPFluctuations.Frozen.LintegralExpRpowPassageTimeLeOfIsWhiteNoise

/-!
# Theorem A of `growth.tex`, for white noise: the solution

This module proves the theorem of `Comparator.WhiteNoise.Challenge` from the project's sealed theorem
`FPPFluctuations.lintegral_exp_rpow_passageTime_le_of_isWhiteNoise` (frozen anchor, `FPPFluctuations.Frozen.LintegralExpRpowPassageTimeLeOfIsWhiteNoise`). The
challenge's definitions come from `Comparator.WhiteNoise.SolutionBasic`.

Every definition of the challenge is the `IsotropicVariance` library's, in another namespace, so it
agrees with the library's by unfolding, with two exceptions, the structures:
* `RectifiableCurve`: the bridge is the equivalence `RectifiableCurve.equivLib` with the library's
  curves, which keeps the parametrization and hence the cost (`RectifiableCurve.cost_toLib`). So the
  passage times agree (`passageTime_eq_lib`).
* `IsLocalDensity`: its four fields are the library's (`IsLocalDensity.toLib`).

The library's σ-algebra on white-noise configurations is removed from the instances here, so that the
statement elaborates with the challenge's, which is the same σ-algebra.
-/

attribute [-instance] IsotropicVariance.WhiteNoiseConfig.instMeasurableSpace

public section

open MeasureTheory ProbabilityTheory Set TopologicalSpace
open scoped NNReal ENNReal Distributions

namespace FPPFluctuationsChallenge

namespace RectifiableCurve

variable {E : Type*} [PseudoMetricSpace E]

/-- The library's curve with the same parametrization. -/
def toLib (γ : RectifiableCurve E) : IsotropicVariance.RectifiableCurve E :=
  ⟨γ.toFun, γ.continuousOn, γ.boundedVariationOn⟩

/-- The rectifiable curves are the library's. -/
def equivLib : RectifiableCurve E ≃ IsotropicVariance.RectifiableCurve E where
  toFun := toLib
  invFun γ := ⟨γ.toFun, γ.continuousOn, γ.boundedVariationOn⟩
  left_inv _ := rfl
  right_inv _ := rfl

/-- A curve costs what the library's curve with the same parametrization costs. -/
theorem cost_toLib (ρ : E → ℝ≥0∞) (γ : RectifiableCurve E) : γ.toLib.cost ρ = γ.cost ρ := by
  unfold cost IsotropicVariance.RectifiableCurve.cost arcLengthMeasure
    IsotropicVariance.RectifiableCurve.arcLengthMeasure
  rfl

end RectifiableCurve

/-- The passage time is the library's. -/
theorem passageTime_eq_lib {m : ℕ} (σ : Pt m → ℝ) (u v : Pt m) :
    passageTime σ u v = IsotropicVariance.passageTime σ u v :=
  congrArg ENNReal.toReal (RectifiableCurve.equivLib.iInf_congr fun γ => by
    rw [← RectifiableCurve.cost_toLib]; rfl)

/-- Assumption A is the library's. -/
theorem IsLocalDensity.toLib {m : ℕ} {N : Type*} [MeasurableSpace N]
    {agree : Set (Pt m) → N → N → Prop} {moved : (Pt m ≃ᵃⁱ[ℝ] Pt m) → N → N → Prop}
    {ρ : N → Pt m → ℝ} (h : IsLocalDensity agree moved ρ) :
    IsotropicVariance.IsLocalDensity agree moved ρ :=
  ⟨h.measurable, h.determined, h.bounds, h.covariant⟩

open Filter Topology

theorem lintegral_exp_rpow_passageTime_le_of_isWhiteNoise {Ω : Type*}
    [MeasurableSpace Ω] [StandardBorelSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {W : Ω → WhiteNoiseConfig (Pt 1)} (hW : IsWhiteNoise W P)
    {ρ : WhiteNoiseConfig (Pt 1) → Pt 1 → ℝ}
    (hρ : IsLocalDensity WhiteNoiseConfig.AgreeOn WhiteNoiseConfig.IsMovedBy ρ) :
    ∃ μ : ℝ, Tendsto (fun s : ℝ => s⁻¹ * ∫ ω, passageTime (ρ (W ω)) 0 (s • e₁) ∂P) atTop
        (𝓝 μ) ∧
      ∃ C : ℝ, 0 < C ∧ ∀ s : ℝ, 1 ≤ s →
        AEMeasurable (fun ω => passageTime (ρ (W ω)) 0 (s • e₁)) P ∧
          ∫⁻ ω, ENNReal.ofReal (Real.exp
              ((|passageTime (ρ (W ω)) 0 (s • e₁) - μ * s| / (C * s ^ ((1 : ℝ) / 3))) ^
                ((3 : ℝ) / 2))) ∂P ≤ 2 := by
  simp only [passageTime_eq_lib]
  exact FPPFluctuations.lintegral_exp_rpow_passageTime_le_of_isWhiteNoise hW hρ.toLib

end FPPFluctuationsChallenge
