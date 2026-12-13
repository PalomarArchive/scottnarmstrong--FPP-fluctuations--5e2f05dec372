module

public import CurvatureVariance.Statements.Lattice.PassageTime
public import CurvatureVariance.Statements.TimeConstant.IsTimeConstant
public import CurvatureVariance.Statements.Weights.IsIIDWeights
public import FPPFluctuations.Lattice.IntChain.Event
public import FPPFluctuations.Lattice.IntEpiProps
public import FPPFluctuations.Lattice.IntLaws
public import FPPFluctuations.Lattice.IntPinLogic
public import FPPFluctuations.Lattice.ScScale.Defs
public import Mathlib.MeasureTheory.Constructions.Pi
import FPPFluctuations.Lattice.IntChain.Finishing
import FPPFluctuations.Lattice.IntFixedZero
import FPPFluctuations.Lattice.IntLimitGeom
import FPPFluctuations.Lattice.IntLimitPoint.Finishing
import FPPFluctuations.Lattice.IntPin.Finishing
import FPPFluctuations.Lattice.IntReturn
import FPPFluctuations.Lattice.IntReturnPin.Finishing
import FPPFluctuations.Lattice.IntSupport.Finishing
import FPPFluctuations.Lattice.IntZeroInd.Finishing

/-! Unconditional exports for INT-RETURN. -/

public section

namespace FPPLattice

open CurvatureVariance Filter MeasureTheory ProbabilityTheory Set

open scoped NNReal ENNReal Topology BigOperators

theorem int_cheap_subseq_of_envelope_le
    (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2)
    (P : Measure (Config 1)) [IsProbabilityMeasure P] (hP : IsIIDWeights P F)
    (μ : PtNorm 1) (hμ : IsTimeConstant P μ) (K : ℝ) (hK : 1 ≤ K)
    (n : ℕ → ℕ) (t : ℕ → ℝ) (hn : Tendsto n atTop atTop) (ht : ∀ j, |t j| ≤ 1)
    (hcmp : ∀ᶠ j in atTop,
      envelopeB μ (1 / 10) 1 (n j) (t j) ≤ K * scaleR μ (n j) (t j)) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∃ h : ℚ, 0 < h ∧ ∃ η : ℝ, 0 < η ∧
      ∀ᶠ j in atTop, ENNReal.ofReal η ≤ P (intCheapEvent μ (n (φ j)) (t (φ j)) h η) := by
  exact int_cheap_subseq_of_envelope_le_of_inputs (Adm := fun F _ => F {minWeight F} < 1 / 2)
    @int_limit_supporting_slope @int_limit_epi_symmetries @int_zero_hits_indep
    @int_limit_low_cost_chains @int_fixed_zero_of_chains @int_limit_point_integrable
    @int_pin_of_atom_lt_half @int_return_pin_profile F hexp hatom P hP μ hμ K hK n t hn ht hcmp

end FPPLattice
