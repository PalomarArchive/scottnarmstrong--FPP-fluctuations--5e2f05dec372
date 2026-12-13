module

public import FPPFluctuations.Record.Defs
public import FPPFluctuations.Slab.Defs
import FPPFluctuations.Many.Lower
import FPPFluctuations.PolyLower.Main

/-!
# Corollary `many`, second assertion (growth.tex l.291), unconditional

Assembly of `le_envelope_of_condS_of_polylower` with Proposition `polylower` (`qScale_ge_of_condS`).
-/

public section

open IsotropicVariance IsotropicVariance.Paper
open FPPFluctuations.Record FPPFluctuations.Slab

namespace FPPFluctuations.Many

universe u

/-- **Corollary `many`, second assertion** (l.291): `R(s)/h → ∞` uniformly over `s ≥ h^{100}`. -/
theorem le_envelope_of_condS (m M : ℝ) (X : Setting.{u} 1) (hnorm : X.IsNormalized) (hm : 0 < m)
    (hX : ∀ ω x, m ≤ X.ρ ω x ∧ X.ρ ω x ≤ M) (hS : CondS X M) :
    ∀ K : ℝ, ∃ h₀ : ℝ, ∀ h : ℝ, h₀ ≤ h → ∀ s : ℝ, h ^ (100 : ℝ) ≤ s → K * h ≤ envelope X s :=
  le_envelope_of_condS_of_polylower X (PolyLower.qScale_ge_of_condS m M X hnorm hm hX hS)

end FPPFluctuations.Many
