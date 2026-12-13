module

public import Comparator.LatticeL4b.SolutionBasic
import FPPFluctuations.Frozen.Lattice.SecondDiffGeOfEvarianceLeOfAtomLtHalf

/-!
# Solution for A-L4bD

The Challenge's vocabulary agrees by unfolding with the seal's.
The proof applies `FPPLattice.secondDiff_ge_of_evariance_le_of_atom_lt_half`.
-/

public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

namespace FPPFluctuationsChallenge

/-- **A-L4bD** — A-L4b with (U) and (S) replaced by an exponential moment and
`ν({τ_*}) < 1/2`. -/
theorem secondDiff_ge_of_evariance_le_of_atom_lt_half (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) (C : ℝ) (n₀ : ℕ) :
    ∃ c u₀ : ℝ, 0 < c ∧ 0 < u₀ ∧ ∀ t : ℝ, |t| ≤ 1 →
      (∀ n : ℕ, n₀ ≤ n →
        evariance (fun ω => (passageTime ω 0 (vtx n (round ((n : ℝ) * t))) : ℝ)) P ≤
          ENNReal.ofReal ((C * (n : ℝ) ^ ((1 : ℝ) / 3)) ^ 2)) →
      ∀ u : ℝ, 0 < u → u ≤ u₀ → c * u ^ 2 ≤ secondDiff μ t u := by
  exact @FPPLattice.secondDiff_ge_of_evariance_le_of_atom_lt_half F ‹IsProbabilityMeasure F› hexp
    hatom P ‹IsProbabilityMeasure P› hP μ hμ C n₀

end FPPFluctuationsChallenge
