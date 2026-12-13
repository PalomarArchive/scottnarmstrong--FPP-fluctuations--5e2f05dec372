module

public import FPPFluctuations.Slab.Defs
public import FPPFluctuations.Record.Defs
import FPPFluctuations.Many.Dyadic
import FPPFluctuations.PolyLower.Main
import FPPFluctuations.Ratio.Final

/-!
# Corollary `many`, first assertion (growth.tex l.290–300), unconditional

Assembly of `many_of_growth` with Proposition `ratio` and Proposition `polylower`.
-/

public section

open IsotropicVariance IsotropicVariance.Paper MeasureTheory Filter Set
open FPPFluctuations.Record FPPFluctuations.Slab
open scoped ENNReal Topology

namespace FPPFluctuations.Many

universe u

attribute [local instance] NoiseModel.measurableSpace NoiseModel.isProbabilityMeasure

/-- **Corollary `many`, first assertion** (l.291). -/
theorem many_records_of_condS (m M : ℝ) (X : Setting.{u} 1) (hnorm : X.IsNormalized) (hm : 0 < m)
    (hX : ∀ ω x, m ≤ X.ρ ω x ∧ X.ρ ω x ≤ M) (hS : CondS X M) :
    ∃ c₀ h₀ : ℝ, 0 < c₀ ∧ ∀ h : ℝ, h₀ ≤ h → ∃ S : Finset ℕ, c₀ * Real.log h ≤ S.card ∧
      ∀ j ∈ S, h ^ (100 : ℝ) ≤ 2 ^ j ∧ (2 : ℝ) ^ (j + 1) ≤ h ^ (4000 : ℝ) ∧
        ∃ s : ℝ, 2 ^ j < s ∧ s ≤ 2 ^ (j + 1) ∧ IsRecord X s := by
  obtain ⟨CR, -, hR⟩ := Ratio.envelope_growth m M X hnorm hm hX
  obtain ⟨c, n₀, hc, hlow⟩ := PolyLower.qScale_ge_of_condS m M X hnorm hm hX hS
  exact many_of_growth X (fun ω x => (hX ω x).2) hR hc hlow

end FPPFluctuations.Many
