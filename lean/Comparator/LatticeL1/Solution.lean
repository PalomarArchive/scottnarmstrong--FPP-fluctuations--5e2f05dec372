module

public import Comparator.LatticeL1.SolutionBasic
import FPPFluctuations.Frozen.Lattice.EvariancePassageTimeRpowBoundsOfAtomLtHalf

/-!
# Solution for A-L1D

The Challenge's vocabulary agrees by unfolding with the seal's.
The proof applies `FPPLattice.evariance_passageTime_rpow_bounds_of_atom_lt_half`.
-/

public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

namespace FPPFluctuationsChallenge

/-- **A-L1D** — A-L1 with (U) and (S) replaced by an exponential moment and
`ν({τ_*}) < 1/2` (regularity.tex l.105; ABG Theorem D, FPP-Geodesics
`AhlbergHoffman.Strict.strictConvex_shapeNorm`). -/
theorem evariance_passageTime_rpow_bounds_of_atom_lt_half (F : Measure ℝ≥0)
    [IsProbabilityMeasure F] (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) :
    ∃ ε : ℝ, 0 < ε ∧ ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ z : Vertex 1, z ≠ 0 →
      ENNReal.ofReal ((c * ‖point z‖ ^ ((1 : ℝ) / 4 + ε)) ^ 2) ≤
          evariance (fun ω => (passageTime ω 0 z : ℝ)) P ∧
        evariance (fun ω => (passageTime ω 0 z : ℝ)) P ≤
          ENNReal.ofReal ((C * ‖point z‖ ^ ((1 : ℝ) / 2 - ε)) ^ 2) := by
  exact @FPPLattice.evariance_passageTime_rpow_bounds_of_atom_lt_half F ‹IsProbabilityMeasure F›
    hexp hatom P ‹IsProbabilityMeasure P› hP μ hμ

end FPPFluctuationsChallenge
