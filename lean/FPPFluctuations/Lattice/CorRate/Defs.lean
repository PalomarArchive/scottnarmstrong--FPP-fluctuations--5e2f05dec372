module

public import FPPFluctuations.Lattice.CorChart.Defs
public import CurvatureVariance.Statements.Lattice.PassageTime
public import Mathlib.Analysis.SpecialFunctions.Log.ENNRealLog

/-! Free lower-deviation rates along lattice rays, in the corridor chart normalization. -/

@[expose] public section

open MeasureTheory Set Filter
open scoped NNReal ENNReal Topology

namespace FPPLattice

open CurvatureVariance

noncomputable def corRateTerm (P : Measure (Config 1)) (μ : PtNorm 1) (k : ℤ)
    (z : {z : Vertex 1 // z ≠ 0}) (a : ℝ) (n : ℕ) : EReal :=
  -ENNReal.log (P {ω | (passageTime ω 0 ((n + 1) • z.1) : ℝ) ≤
    (n + 1 : ℝ) * (μ.1 (point z.1) - a * corRadius k z.1)}) /
    (((n + 1 : ℝ) * corRadius k z.1 : ℝ) : EReal)

noncomputable def corRate (P : Measure (Config 1)) (μ : PtNorm 1) (k : ℤ)
    (z : {z : Vertex 1 // z ≠ 0}) (a : ℝ) : EReal :=
  ⨅ n : ℕ, corRateTerm P μ k z a n

end FPPLattice
