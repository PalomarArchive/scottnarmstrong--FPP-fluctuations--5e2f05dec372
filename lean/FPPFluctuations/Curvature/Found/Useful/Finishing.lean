module

public import FPPFluctuations.Curvature.Found.Useful.Defs
import FPPFluctuations.Curvature.Found.Useful.Basic
import FPPFluctuations.Curvature.Useful.Oriented.Basic.Threshold

/-! A sufficient atom bound for the useful-law hypothesis in planar FPP. -/

public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

namespace FPPCurvature

open CurvatureVariance FPPLattice

theorem UsefulLaw.of_atom_lt_half {F : Measure ℝ≥0} [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2) : UsefulLaw F :=
  UsefulLaw.of_atom_lt_half_of_inputs half_le_orientedCriticalProb hexp hatom

end FPPCurvature
