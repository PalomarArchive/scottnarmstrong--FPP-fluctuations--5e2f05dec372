module

public import FPPFluctuations.Curvature.Found.Useful.Defs
public import FPPFluctuations.Frozen.Lattice.Defs.SlopeCost
public import FPPFluctuations.Frozen.Lattice.Defs.Vtx
public import FPPFluctuations.Lattice.Strip.Defs
public import CurvatureVariance.Statements.Lattice.PassageTime
public import CurvatureVariance.Statements.TimeConstant.IsTimeConstant
public import CurvatureVariance.Statements.Weights.IsIIDWeights
public import Mathlib.Analysis.Calculus.Deriv.Basic
import FPPFluctuations.Curvature.Lower.Strip.Comparison
import FPPFluctuations.Curvature.Upper.Smooth.Useful

/-! # Strip passage time comparison under a useful law. -/

public section

namespace FPPCurvature

open MeasureTheory ProbabilityTheory Filter Set CurvatureVariance FPPLattice
open scoped NNReal ENNReal Topology
open SimpleGraph

/-- `s:strip` / `s:stripbd` (pl:1315–1324): strip versus free passage time, under a slope bound on
`g'` instead of strict convexity. (The lower half `T ≤ D` is the landed `passageTime_le_stripTime`.) -/
theorem measure_stripTime_gt_passageTime_add_le_of_useful (F : Measure ℝ≥0)
    [IsProbabilityMeasure F] (hU : UsefulLaw F) (P : Measure (Config 1))
    [IsProbabilityMeasure P] (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ)
    (κ : ℝ) (hκ : 0 < κ) :
    ∃ C : ℝ, 0 < C ∧ ∀ q : ℝ, ∃ Cq : ℝ, 0 < Cq ∧ ∀ n : ℕ, 2 ≤ n → ∀ a i z : ℤ,
      |deriv (slopeCost μ) (((z : ℝ) - i) / n)| ≤ μ.1 (pt2 0 1) - κ →
        P {ω | (passageTime ω (vtx a i) (vtx (a + n) z) : ℝ≥0∞) +
              ENNReal.ofReal (C * Real.log n ^ C) <
            stripTime a (a + n) ω (vtx a i) (vtx (a + n) z)} ≤
          ENNReal.ofReal (Cq * (n : ℝ) ^ (-q)) := by
  exact measure_stripTime_gt_passageTime_add_le_of_useful_of_inputs
    secondDiff_le_rpow_and_isC1HolderOnCircle
    F hU P hP μ hμ κ hκ

end FPPCurvature
