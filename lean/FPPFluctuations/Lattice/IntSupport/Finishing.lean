module

public import FPPFluctuations.Lattice.IntLaws
public import FPPFluctuations.Lattice.ScScale.Defs
public import CurvatureVariance.Statements.TimeConstant.IsTimeConstant
public import CurvatureVariance.Statements.Weights.IsIIDWeights
public import Mathlib.Algebra.Order.Round
public import Mathlib.MeasureTheory.Measure.Support
import FPPFluctuations.Lattice.IntSupport
import FPPFluctuations.Lattice.IntSupportJoin.Finishing
import FPPFluctuations.Lattice.IntLimitPoint.Finishing
import FPPFluctuations.Lattice.IntPair.Finishing

/-! Unconditional exports for INT-SUPPORT. -/

public section

namespace FPPLattice

open CurvatureVariance MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

theorem int_limit_supporting_slope
    (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2)
    (P : Measure (Config 1)) [IsProbabilityMeasure P] (hP : IsIIDWeights P F)
    (μ : PtNorm 1) (hμ : IsTimeConstant P μ) (K : ℝ) (hK : 1 ≤ K)
    (n : ℕ → ℕ) (t : ℕ → ℝ) (hn : Tendsto n atTop atTop) (ht : ∀ j, |t j| ≤ 1)
    (hq : ∀ j, 0 < scaleR μ (n j) (t j))
    (hcmp : ∀ᶠ j in atTop,
      envelopeB μ (1 / 10) 1 (n j) (t j) ≤ K * scaleR μ (n j) (t j))
    (hneg : intNoNegative P μ n t)
    (L : {h : ℚ // 0 < h} → ProbabilityMeasure intEpiSpace)
    (Ldisc : ℕ → {h : ℚ // 0 < h} → ProbabilityMeasure intEpiSpace)
    (hmap : ∀ j h, (Ldisc j h : Measure intEpiSpace) =
      P.map (intNaturalEpi μ (n j) (t j) (hq j) (intDuration h.1 (n j))))
    (hlim : ∀ h, Tendsto (fun j => Ldisc j h) atTop (𝓝 (L h))) :
    ∃ γ : ℝ, |γ| ≤ 1 ∧ ∀ h, ∀ᵐ E ∂(L h : Measure intEpiSpace),
      ∀ x y z : ℝ, intEpiReach E x y z → γ * (y - x) ≤ z := by
  exact int_limit_supporting_slope_of_inputs (Adm := fun F _ => F {minWeight F} < 1 / 2)
    @int_support_point_connection
    @int_limit_point_upper_tail @int_pair_tail F hexp hatom P hP μ hμ K hK n t hn ht hq hcmp hneg L
    Ldisc hmap hlim

end FPPLattice
