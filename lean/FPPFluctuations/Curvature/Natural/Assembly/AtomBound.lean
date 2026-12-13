module

public import CurvatureVariance.Statements.TimeConstant.IsTimeConstant
public import CurvatureVariance.Statements.Weights.IsIIDWeights
public import FPPFluctuations.Lattice.IntCoordinates
import FPPFluctuations.Lattice.IntCompareFin
import FPPFluctuations.Lattice.IntNegative.Finishing

/-! Finite cheap durations for the lattice atom bound (pl:2220–2221). -/

public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology BigOperators

namespace FPPCurvature

open CurvatureVariance FPPLattice

/-- Finite cheap durations under the lattice atom bound with the envelope comparison discharged. -/
theorem exists_finite_cheap_durations_of_atom_lt_half (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2)
    (P : Measure (Config 1)) [IsProbabilityMeasure P] (hP : IsIIDWeights P F)
    (μ : PtNorm 1) (hμ : IsTimeConstant P μ) :
    ∃ H : Finset ℚ, H.Nonempty ∧ (∀ h ∈ H, 0 < h) ∧
      ∃ η : ℝ, 0 < η ∧ ∃ n₀ : ℕ, 1 ≤ n₀ ∧
        ∀ t : ℝ, |t| ≤ 1 → ∀ n : ℕ, n₀ ≤ n →
          ∃ h ∈ H, ENNReal.ofReal η ≤ P (intCheapEvent μ n t h η) := by
  exact int_exists_finite_cheap_durations F hexp hatom P hP μ hμ
    (int_envelope_le_scaleR F hexp hatom P hP μ hμ)

end FPPCurvature
