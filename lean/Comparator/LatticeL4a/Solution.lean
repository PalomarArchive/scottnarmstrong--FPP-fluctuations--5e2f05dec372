module

public import Comparator.LatticeL4a.SolutionBasic
import FPPFluctuations.Frozen.Lattice.EvariancePassageTimeAsympOfSecondDiffOfAtomLtHalf

/-!
# Solution for A-L4aD

The Challenge's vocabulary agrees by unfolding with the seal's.
The proof applies `FPPLattice.evariance_passageTime_asymp_of_secondDiff_of_atom_lt_half`.
-/

public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

namespace FPPFluctuationsChallenge

/-- **A-L4aD** — A-L4a with (U) and (S) replaced by an exponential moment and
`ν({τ_*}) < 1/2`. -/
theorem evariance_passageTime_asymp_of_secondDiff_of_atom_lt_half (F : Measure ℝ≥0)
    [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) (p a b u₀ : ℝ)
    (hp : 1 < p) (ha : 0 < a) (hb : 0 < b) (hu₀ : 0 < u₀) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∃ n₀ : ℕ, ∀ t : ℝ, |t| ≤ 1 →
      (∀ u : ℝ, 0 < u → u ≤ u₀ → a * u ^ p ≤ secondDiff μ t u ∧ secondDiff μ t u ≤ b * u ^ p) →
      ∀ n : ℕ, n₀ ≤ n →
        ENNReal.ofReal ((c * (n : ℝ) ^ ((p - 1) / (2 * p - 1))) ^ 2) ≤
            evariance (fun ω => (passageTime ω 0 (vtx n (round ((n : ℝ) * t))) : ℝ)) P ∧
          evariance (fun ω => (passageTime ω 0 (vtx n (round ((n : ℝ) * t))) : ℝ)) P ≤
            ENNReal.ofReal ((C * (n : ℝ) ^ ((p - 1) / (2 * p - 1))) ^ 2) := by
  exact @FPPLattice.evariance_passageTime_asymp_of_secondDiff_of_atom_lt_half F
    ‹IsProbabilityMeasure F› hexp hatom P ‹IsProbabilityMeasure P› hP μ hμ p a b u₀ hp ha hb hu₀

end FPPFluctuationsChallenge
