module

public import FPPFluctuations.Lattice.Defs
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# Lattice fluctuation scales with an amplitude parameter

The rescaled solution and its supremum over shorter lengths are the scales in
`scales.tex`, equation `qA` (lines 135–139).
-/

@[expose] public section

open Set

namespace FPPLattice

open CurvatureVariance

noncomputable def scaleRA (μ : PtNorm 1) (A s t : ℝ) : ℝ := A ^ 2 * scaleR μ (s / A ^ 2) t

noncomputable def envelopeB (μ : PtNorm 1) (ρ A s t : ℝ) : ℝ :=
  sSup ((fun m : ℝ => (s / m) ^ ρ * scaleRA μ A m t) '' Icc 1 s)

end FPPLattice

end
