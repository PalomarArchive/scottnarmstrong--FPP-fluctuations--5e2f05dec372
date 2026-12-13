module

public import Comparator.LatticeL2.SolutionBasic
import FPPFluctuations.Frozen.Lattice.IsC1HolderOnCircleTimeConstantOfAtomLtHalf

/-!
# Solution for A-L2D

The Challenge's vocabulary agrees by unfolding with the seal's.
The proof applies `FPPLattice.isC1HolderOnCircle_timeConstant_of_atom_lt_half`.
-/

public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

namespace FPPFluctuationsChallenge

/-- **A-L2D** — A-L2 with (U) and (S) replaced by an exponential moment and
`ν({τ_*}) < 1/2` (through ABG Theorem D). -/
theorem isC1HolderOnCircle_timeConstant_of_atom_lt_half (F : Measure ℝ≥0)
    [IsProbabilityMeasure F] (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) :
    ∃ ε : ℝ, 0 < ε ∧ IsC1HolderOnCircle μ (1 / 2 + ε) := by
  exact @FPPLattice.isC1HolderOnCircle_timeConstant_of_atom_lt_half F ‹IsProbabilityMeasure F› hexp
    hatom P ‹IsProbabilityMeasure P› hP μ hμ

end FPPFluctuationsChallenge
