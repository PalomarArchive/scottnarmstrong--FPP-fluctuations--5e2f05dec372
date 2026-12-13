module

public import Comparator.WhiteNoiseVariance.SolutionBasic
import FPPFluctuations.Frozen.VariancePassageTimeLeRpowOfIsWhiteNoise

/-!
# Theorem A variance bound for Gaussian white noise

The equivalence of rectifiable curves preserves parametrizations and costs, so the passage times
agree. The local density hypothesis transfers field by field. These identifications allow the
sealed variance bound to give the challenge theorem.

The challenge's measurable-space instance for white-noise configurations is definitionally equal
to the library's. The statement is elaborated with the challenge's instance.
-/

attribute [-instance] IsotropicVariance.WhiteNoiseConfig.instMeasurableSpace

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

public section

/-- **Theorem A, variance bound** (`paper/growth.tex`, Theorem `main`, line 70, "In particular `Var
T_s ≤ C′ s^{2/3}`"), for Gaussian white noise. Let `W` be white noise on the plane `Pt 1 = ℝ²`,
defined on a standard Borel probability space, and let the density `ρ` satisfy Assumption A of
Armstrong–Bou-Rabee (`IsLocalDensity`: jointly measurable, bounded between two positive constants,
determined at each point by the noise in the closed unit ball about it, and equivariant under
translations and rotations). Write `T(0, x)` for the passage time `passageTime`, the infimum over
rectifiable curves from `0` to `x` of the integral of `ρ` along the curve. Then there is `C` such
that, for every `s ≥ 1`, `T(0, s e₁)` is a random variable with variance at most `C s^{2/3}`. -/
theorem variance_passageTime_le_rpow_of_isWhiteNoise {Ω : Type*}
    [MeasurableSpace Ω] [StandardBorelSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {W : Ω → WhiteNoiseConfig (Pt 1)} (hW : IsWhiteNoise W P)
    {ρ : WhiteNoiseConfig (Pt 1) → Pt 1 → ℝ}
    (hρ : IsLocalDensity WhiteNoiseConfig.AgreeOn WhiteNoiseConfig.IsMovedBy ρ) :
    ∃ C : ℝ, ∀ s : ℝ, 1 ≤ s →
      AEMeasurable (fun ω => passageTime (ρ (W ω)) 0 (s • e₁)) P ∧
        evariance (fun ω => passageTime (ρ (W ω)) 0 (s • e₁)) P ≤
          ENNReal.ofReal (C * s ^ ((2 : ℝ) / 3)) := by
  simp only [passageTime_eq_lib]
  exact FPPFluctuations.variance_passageTime_le_rpow_of_isWhiteNoise hW hρ.toLib

end

end FPPFluctuationsChallenge
