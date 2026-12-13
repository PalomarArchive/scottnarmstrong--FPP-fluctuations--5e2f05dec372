module

public import FPPFluctuations.Lattice.ScScale.Defs

/-!
# Tail parameters and records for the lattice fluctuation scale

These definitions encode the trial bound and the regularity of records in
`scales.tex`, lines 197–212.
-/

@[expose] public section

namespace FPPLattice

open CurvatureVariance MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

def ScTailAt (P : Measure (Config 1)) (μ : PtNorm 1) (ρ : ℝ) (s : ℕ) (a : ℝ) : Prop :=
  ∀ y : ℤ, |(y : ℝ)| ≤ 2 * s → ∀ x : ℝ, 1 ≤ x →
    P {ω | envelopeB μ ρ (a * x) s ((y : ℝ) / s) <
        |(passageTime ω 0 (vtx s y) : ℝ) - s * slopeCost μ ((y : ℝ) / s)|} ≤
      ENNReal.ofReal (Real.exp (-x))

def ScRecordTail (P : Measure (Config 1)) (μ : PtNorm 1) (ρ : ℝ) (n : ℕ) (A : ℝ) : Prop :=
  ∀ s : ℕ, 1 ≤ s → ScTailAt P μ ρ s (A * max 1 (((s : ℝ) / n) ^ ((1 - ρ) / 4)))

noncomputable def scTailParam (P : Measure (Config 1)) (μ : PtNorm 1) (ρ : ℝ) (s : ℕ) : ℝ :=
  sInf {a : ℝ | 1 ≤ a ∧ ScTailAt P μ ρ s a}

end FPPLattice

end
