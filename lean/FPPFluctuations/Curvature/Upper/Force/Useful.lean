module

public import FPPFluctuations.Curvature.Found.Useful.Defs
public import FPPFluctuations.Lattice.ScScale.Defs
public import CurvatureVariance.Statements.TimeConstant.IsTimeConstant
public import CurvatureVariance.Statements.Weights.IsIIDWeights
import FPPFluctuations.Curvature.Upper.Force.Estimate
import FPPFluctuations.Curvature.Upper.Tube.Useful
import FPPFluctuations.Curvature.Upper.Theorem.Useful
import FPPFluctuations.Curvature.Useful.Pattern.Strict.Useful

/-! # The envelope and curvature scale inequality under a useful law. -/

public section

namespace FPPCurvature

open MeasureTheory ProbabilityTheory Filter Set CurvatureVariance FPPLattice
open scoped NNReal ENNReal Topology

/-- (u:forces) (pl:1219–1221). -/
theorem le_mul_scaleR_mul_envelopeB_pow_three (F : Measure ℝ≥0)
    [IsProbabilityMeasure F] (hF : UsefulLaw F) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) (ρ : ℝ) (hρ : 0 < ρ)
    (hρ' : ρ < 1 / 3) :
    ∃ C : ℝ, 0 < C ∧ ∀ n : ℕ, 1 ≤ n → ∀ t : ℝ, |t| ≤ 1 →
      (n : ℝ) ≤ C * scaleR μ n t * envelopeB μ ρ 1 n t ^ 3 := by
  exact le_mul_scaleR_mul_envelopeB_pow_three_of_inputs upper_tube passageTime_moments_le_envelopeB
    exists_strictComparison_of_useful
    F hF P hP μ hμ ρ hρ hρ'

end FPPCurvature
