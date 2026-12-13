module

public import Comparator.LatticeL3.SolutionBasic
import FPPFluctuations.Frozen.Lattice.PassageTimeScaleRBoundsOfAtomLtHalf

/-!
# Solution for A-L3D

The Challenge's vocabulary agrees by unfolding with the seal's.
The proof applies `FPPLattice.passageTime_scaleR_bounds_of_atom_lt_half`.
-/

public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

namespace FPPFluctuationsChallenge

/-- **A-L3D** — A-L3 with (U) and (S) replaced by an exponential moment and
`ν({τ_*}) < 1/2` (intrinsic.tex l.99; through ABG Theorem D). -/
theorem passageTime_scaleR_bounds_of_atom_lt_half (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∃ n₀ : ℕ, ∀ t : ℝ, |t| ≤ 1 → ∀ n : ℕ, n₀ ≤ n →
      AEMeasurable (fun ω => (passageTime ω 0 (vtx n (round ((n : ℝ) * t))) : ℝ)) P ∧
      ENNReal.ofReal ((c * scaleR μ n t) ^ 2) ≤
          evariance (fun ω => (passageTime ω 0 (vtx n (round ((n : ℝ) * t))) : ℝ)) P ∧
      evariance (fun ω => (passageTime ω 0 (vtx n (round ((n : ℝ) * t))) : ℝ)) P ≤
          ENNReal.ofReal ((C * scaleR μ n t) ^ 2) ∧
      (∀ x : ℝ, 1 ≤ x →
        P {ω | C * x ^ 2 * scaleR μ n t <
            |(passageTime ω 0 (vtx n (round ((n : ℝ) * t))) : ℝ) - n * slopeCost μ t|} ≤
          ENNReal.ofReal (Real.exp (-x))) ∧
      ENNReal.ofReal c ≤
        P {ω | (passageTime ω 0 (vtx n (round ((n : ℝ) * t))) : ℝ) <
            n * slopeCost μ t - c * scaleR μ n t} := by
  exact @FPPLattice.passageTime_scaleR_bounds_of_atom_lt_half F ‹IsProbabilityMeasure F› hexp hatom
    P ‹IsProbabilityMeasure P› hP μ hμ

end FPPFluctuationsChallenge
