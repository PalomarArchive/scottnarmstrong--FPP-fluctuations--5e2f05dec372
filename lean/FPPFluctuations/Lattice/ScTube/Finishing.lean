module

public import FPPFluctuations.Lattice.ScTail.Defs
public import FPPFluctuations.Lattice.ScWidth.Defs
public import CurvatureVariance.Statements.Lattice.PassageTime
public import CurvatureVariance.Statements.TimeConstant.IsTimeConstant
public import CurvatureVariance.Statements.Weights.IsIIDWeights
public import Mathlib.Algebra.Order.Round
import FPPFluctuations.Lattice.ScTube
import FPPFluctuations.Lattice.ScCore.Finishing

/-! Unconditional exports for SC-TUBE. -/

public section

namespace FPPLattice

open CurvatureVariance MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal

theorem sc_tube_of_atom_lt_half (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) (ρ : ℝ) (hρ : 0 < ρ)
    (hρ' : ρ < 1 / 2) :
    ∃ C₀ : ℝ, 0 < C₀ ∧ ∃ n₀ : ℕ, ∀ n : ℕ, n₀ ≤ n → ∀ t : ℝ, |t| ≤ 2 →
      ENNReal.ofReal (3 / 4) ≤ P {ω | ∀ γ : (latticeGraph 1).Walk 0 (vtx n (round ((n : ℝ) * t))),
        walkCost ω γ = passageTime ω 0 (vtx n (round ((n : ℝ) * t))) →
        ∀ q ∈ γ.support, 0 ≤ q.1 → q.1 ≤ n →
          |(q.2 0 : ℝ) - t * q.1| ≤ C₀ * scWidth μ n t (envelopeB μ ρ 1 n t)} := by
  exact sc_tube_of_atom_lt_half_of_inputs @sc_core_of_atom_lt_half F hexp hatom P hP μ hμ ρ hρ hρ'

end FPPLattice
