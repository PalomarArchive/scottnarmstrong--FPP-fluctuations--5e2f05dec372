module

public import FPPFluctuations.Curvature.Found.Defs.Cond
public import FPPFluctuations.Lattice.Erase.Defs
public import CurvatureVariance.Statements.Weights.IsIIDWeights
import CurvatureVariance.Infra.FPP.Model

/-! The exterior-conditioning API agrees with lattice aperture resampling on iid weights. -/

public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

namespace FPPCurvature

open CurvatureVariance FPPLattice CurvatureVariance.Infra.FPP

theorem refill_eq_apertureRefill (S : Set (Edge 1)) (ω ξ : Config 1) :
    refill S ω ξ = FPPLattice.apertureRefill S ω ξ := by
  rfl

theorem condOutside_eq_measure_apertureRefill (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    {P : Measure (Config 1)} [IsProbabilityMeasure P] (hP : IsIIDWeights P F)
    (S : Set (Edge 1)) (A : Set (Config 1)) (ω : Config 1) :
    condOutside (fun _ : Edge 1 => F) S A ω = P {ξ | FPPLattice.apertureRefill S ω ξ ∈ A} := by
  simp only [condOutside, refill_eq_apertureRefill, IsIIDWeights.eq_infinitePi hP]

end FPPCurvature
