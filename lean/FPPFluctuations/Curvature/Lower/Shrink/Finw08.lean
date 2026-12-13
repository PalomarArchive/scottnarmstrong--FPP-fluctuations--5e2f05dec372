module

public import FPPFluctuations.Curvature.Found.Useful.Defs
public import FPPFluctuations.Curvature.Lower.Defs.Defs
public import FPPFluctuations.Frozen.Lattice.Defs.IsC1HolderOnCircle
public import FPPFluctuations.Frozen.Lattice.Defs.SecondDiff
public import FPPFluctuations.Lattice.PowTree.Defs
import FPPFluctuations.Curvature.Lower.Shrink.Shrink
import FPPFluctuations.Curvature.Lower.Obst.Finw08
import FPPFluctuations.Curvature.Lower.Width.Useful
import FPPFluctuations.Curvature.Upper.Smooth.Useful

/-! Unconditional exports for CC-SHRINK. -/

public section

namespace FPPCurvature

open MeasureTheory ProbabilityTheory Filter Set CurvatureVariance FPPLattice
open scoped NNReal ENNReal Topology BigOperators

/-- The delayed shrink bound (pl:1695–1748) in both planar movement regimes, given
the published obstruction, width estimates, and smoothness. -/
theorem windowWidth_shrink_of_contactBound
    (F : Measure ℝ≥0) [IsProbabilityMeasure F] (hU : UsefulLaw F)
    (P : Measure (Config 1)) [IsProbabilityMeasure P] (hP : IsIIDWeights P F)
    (μ : PtNorm 1) (hμ : IsTimeConstant P μ) :
    ∃ m₀ : ℕ, 1 ≤ m₀ ∧ ∀ (a : ℝ) (constant : Option ℕ),
      (match constant with | none => 0 < a | some m => a = 200 ∧ m₀ ≤ m) →
      ContactBound P μ a →
      ∃ l₀ ε L₀ : ℝ, 1 ≤ l₀ ∧ 0 < ε ∧ 2 ≤ L₀ ∧
      ∀ᶠ l : ℝ in atTop, ∀ s₀ : ℝ, |s₀| ≤ 1 →
        let q := deriv (slopeCost μ) s₀
        let L := if constant.isNone then 10 * Real.log l else L₀
        let M := if constant.isNone then l / Real.log l ^ 4 else 1
        l₀ ≤ l - L ∧
          windowWidth μ q l ≤ (1 - ε / M) * windowEnvelope μ q l₀ (l - L) := by
  exact @windowWidth_shrink_of_contactBound_of_inputs
    @obstruction_of_contactBound
    @windowWidth_bounds_of_useful
    @secondDiff_le_rpow_and_isC1HolderOnCircle
    F _ hU P _ hP μ hμ

end FPPCurvature
