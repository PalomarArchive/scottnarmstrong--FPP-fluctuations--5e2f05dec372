module
-- FROZEN_ANCHOR_PREFIX_BEGIN

import FPPFluctuations.Provider.VariancePassageTimeLeRpowOfIsWhiteNoise
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.InnerProductSpace.ProdL2
public import Mathlib.Analysis.Normed.Affine.Isometry
public import Mathlib.Analysis.Distribution.Distribution
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.Topology.EMetricSpace.VariationOnFromTo
public import Mathlib.Topology.Order.ProjIcc
public import Mathlib.MeasureTheory.Measure.Stieltjes
public import Mathlib.MeasureTheory.Measure.GiryMonad
public import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
public import Mathlib.MeasureTheory.Integral.Lebesgue.Basic
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import Mathlib.Probability.HasLaw
public import Mathlib.Probability.Independence.Basic
public import Mathlib.Probability.Distributions.Gaussian.Real
public import Mathlib.Probability.Distributions.Poisson.Basic
public import Mathlib.Probability.Moments.Variance
public import Mathlib.MeasureTheory.Constructions.Pi
public import Mathlib.Probability.ProductMeasure
public import Mathlib.MeasureTheory.Function.LpSeminorm.Basic
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import IsotropicVariance.Statements.Assumption.IsLocalDensity
public import IsotropicVariance.Statements.Configurations.WhiteNoiseConfig
public import IsotropicVariance.Statements.Configurations.WhiteNoiseConfigAgreeOn
public import IsotropicVariance.Statements.Configurations.WhiteNoiseConfigInstMeasurableSpace
public import IsotropicVariance.Statements.Configurations.WhiteNoiseConfigIsMovedBy
public import IsotropicVariance.Statements.Curves.PassageTime
public import IsotropicVariance.Statements.Noise.IsWhiteNoise
public import IsotropicVariance.Statements.Space.EOne
public import IsotropicVariance.Statements.Space.Pt


/-!
# `FPPFluctuations.variance_passageTime_le_rpow_of_isWhiteNoise`

Frozen anchor A3 of the FPP-fluctuations formalization: one author-approved declaration,
stated in the vocabulary of the `IsotropicVariance` library (Armstrong–Bou-Rabee).
Source: `paper/growth.tex`, Theorem `main`.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

namespace FPPFluctuations

open IsotropicVariance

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
          ENNReal.ofReal (C * s ^ ((2 : ℝ) / 3)) :=
-- FROZEN_ANCHOR_PROOF_BEGIN
  by exact FPPFluctuations.Provider.variance_passageTime_le_rpow_of_isWhiteNoise hW hρ
-- FROZEN_ANCHOR_PROOF_END
-- FROZEN_ANCHOR_SUFFIX_BEGIN

end FPPFluctuations
-- FROZEN_ANCHOR_SUFFIX_END
