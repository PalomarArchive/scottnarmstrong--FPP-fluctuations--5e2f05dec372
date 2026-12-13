module

public import FPPFluctuations.Lattice.PowWidth.Defs
public import CurvatureVariance.Statements.TimeConstant.IsTimeConstant
public import CurvatureVariance.Statements.Weights.IsIIDWeights
public import FPPFluctuations.Lattice.PowDeduce
import FPPFluctuations.Lattice.PowShrink.Direction
import FPPFluctuations.Lattice.ScRegular.Finishing
import FPPFluctuations.Lattice.PowShrink.Shape

/-! Unconditional exports for POW-SHRINK. -/

public section

namespace FPPLattice

open CurvatureVariance MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal Topology

theorem pow_direction_le_log_of_width
    (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2)
    (P : Measure (Config 1)) [IsProbabilityMeasure P] (hP : IsIIDWeights P F)
    (μ : PtNorm 1) (hμ : IsTimeConstant P μ)
    (hwidth : ∃ C c σ : ℝ, 0 < C ∧ 0 < c ∧ 0 < σ ∧
      ∀ᶠ l : ℝ in atTop, ∀ t : Set.Icc (-1 : ℝ) 1,
        powWidth μ t l ≤ C * Real.exp (-Real.exp (c * (Real.log l) ^ σ))) :
    ∀ γ K : ℝ, 0 < γ → 0 < K →
      ∀ᶠ s : ℝ in atTop, ∀ e e' : Pt 1, ‖e‖ = 1 → ‖e'‖ = 1 →
        μ.1 e - fderiv ℝ (fun z => μ.1 z) e' e ≤ s ^ (-γ) → ‖e - e'‖ ≤ (Real.log s) ^ (-K) := by
  exact pow_direction_le_log_of_width_of_inputs @isC1HolderOnCircle_of_atom_lt_half F hexp hatom P
    hP μ hμ hwidth

theorem pow_shape_of_width
    (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2)
    (P : Measure (Config 1)) [IsProbabilityMeasure P] (hP : IsIIDWeights P F)
    (μ : PtNorm 1) (hμ : IsTimeConstant P μ)
    (hwidth : ∃ C α : ℝ, 0 < C ∧ 0 < α ∧ α ≤ 1 ∧
      ∀ᶠ l : ℝ in atTop, ∀ t : Set.Icc (-1 : ℝ) 1, powWidth μ t l ≤ C * Real.exp (-α * l)) :
    ∃ p c α C : ℝ, 2 ≤ p ∧ 0 < c ∧ 0 < α ∧ α ≤ 1 ∧ 0 < C ∧
      (∀ t : ℝ, |t| ≤ 1 → ∀ u : ℝ, |u| ≤ 1 →
        c * |u| ^ p ≤ slopeCost μ (t + u) - slopeCost μ t - deriv (slopeCost μ) t * u) ∧
      IsC1HolderOnCircle μ α ∧
      (∀ z : Pt 1, z ≠ 0 → DifferentiableAt ℝ (powDualCost μ) z) ∧
      (∀ z z' : Pt 1, ‖z‖ = 1 → ‖z'‖ = 1 →
        ‖fderiv ℝ (powDualCost μ) z - fderiv ℝ (powDualCost μ) z'‖ ≤ C * ‖z - z'‖ ^ α) := by
  exact pow_shape_of_width_of_inputs @isC1HolderOnCircle_of_atom_lt_half F hexp hatom P hP μ hμ
    hwidth

end FPPLattice
