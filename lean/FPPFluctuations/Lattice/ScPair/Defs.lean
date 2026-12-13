module

public import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# Weights in the pair estimate

The longitudinal factor and the pair weight are from equation `pair` of `scales.tex`.
-/

@[expose] public section

namespace FPPLattice

noncomputable def scTimeFactor (ρ r : ℝ) : ℝ := if r ≤ 1 then r ^ ρ else r ^ (1 - ρ / 2)

noncomputable def scPairWeight (ρ r y : ℝ) : ℝ :=
  scTimeFactor ρ r + max 1 (r ^ ((1 - ρ) / 4)) * Real.sqrt |y|

end FPPLattice
