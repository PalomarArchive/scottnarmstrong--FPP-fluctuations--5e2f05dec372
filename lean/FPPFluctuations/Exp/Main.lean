module

public import FPPFluctuations.Exp.Defs
public import FPPFluctuations.Record.Defs
import FPPFluctuations.Exp.Tail
import FPPFluctuations.Ratio.Final

/-!
# Lemma `exp`, (tail) (growth.tex l.166–169), unconditional

Assembly of `measure_abs_TRV_gt_of_growth` with Proposition `ratio` (`envelope_growth`).
-/

public section

open IsotropicVariance IsotropicVariance.Paper MeasureTheory Filter Set
open FPPFluctuations.Record
open scoped ENNReal Topology

namespace FPPFluctuations.Exp

universe u

attribute [local instance] NoiseModel.measurableSpace NoiseModel.isProbabilityMeasure

/-- **Lemma `exp`, (tail)** (l.166–169). -/
theorem measure_abs_TRV_gt (m M : ℝ) (X : Setting.{u} 1) (hnorm : X.IsNormalized) (hm : 0 < m)
    (hX : ∀ ω x, m ≤ X.ρ ω x ∧ X.ρ ω x ≤ M) : ∀ B ν : ℝ, 0 < B → 0 < ν →
    ∃ C c L₀ : ℝ, 0 < c ∧ ∀ k : ℕ, 1 ≤ k → ∀ l : ℝ, L₀ ≤ l / k →
      ∀ d₀ : ℝ, 0 ≤ d₀ → d₀ ≤ B * l → ∀ u : ℝ, ν ≤ u →
        X.P {ω | u * k * envelope X (l / k) < |X.TRV d₀ ω - d₀|} ≤
          ENNReal.ofReal (C * Real.exp (-(c * u * k))) := by
  intro B ν hB hν
  obtain ⟨CR, -, hR⟩ := Ratio.envelope_growth m M X hnorm hm hX
  obtain ⟨C, c, hc, h⟩ := measure_abs_TRV_gt_of_growth m M CR B ν hB hν
  obtain ⟨L₀, hL⟩ := h X hnorm hm hX hR
  exact ⟨C, c, L₀, hc, hL⟩

end FPPFluctuations.Exp
