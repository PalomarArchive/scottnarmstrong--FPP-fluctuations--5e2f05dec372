module

public import CurvatureVariance.Statements.TimeConstant.IsTimeConstant
public import CurvatureVariance.Statements.Weights.IsIIDWeights
public import FPPFluctuations.Lattice.IntPinLogic
import FPPFluctuations.Lattice.IntPin
import FPPFluctuations.Lattice.IntPinGain.Finishing
import FPPFluctuations.Lattice.ScRegular.Finishing
import FPPFluctuations.Lattice.ThmD

/-! Unconditional exports for INT-PIN. -/

public section

namespace FPPLattice

open CurvatureVariance Filter MeasureTheory ProbabilityTheory Set
open scoped NNReal ENNReal Topology BigOperators

theorem int_pin_of_atom_lt_half
    (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2)
    (P : Measure (Config 1)) [IsProbabilityMeasure P] (hP : IsIIDWeights P F)
    (μ : PtNorm 1) (hμ : IsTimeConstant P μ) :
    ∃ lam c : ℝ, 0 < lam ∧ 0 < c ∧
    ∀ (n : ℕ → ℕ) (t : ℕ → ℝ), Tendsto n atTop atTop → (∀ j, |t j| ≤ 1) →
    (∀ j, 0 < scaleR μ (n j) (t j)) →
    ∀ h : ℚ, 1 ≤ h → h ≤ 2 → ∀ γ : ℝ, |γ| ≤ 1 →
    ∀ r v₀ : ℝ, 0 < r → r < 1 →
    ∀ (H : ℕ → ℝ), Tendsto H atTop atTop →
    Tendsto (fun j => H j / scaleR μ (n j) (t j) ^ 2) atTop (𝓝 0) →
    (∀ᶠ j in atTop,
      let N := intDuration h (n j)
      let q := scaleR μ (n j) (t j)
      let p := symmSecant μ (t j) (q ^ 2 / n j) + γ / q
      let Fpin := fun i a ω => powPinCost μ N (t j) p lam i a ω
      ∀ i a : ℤ, (i, a) ∈ intPinBox (n j) N μ (t j) r v₀ →
        ENNReal.ofReal (0.95 : ℝ) ≤
          P {ω | Fpin i a ω ∈ Icc ((-(H j) / 4 : ℝ) : EReal) ((H j / 4 : ℝ) : EReal)}) →
    ∀ᶠ j in atTop, c * r * scaleR μ (n j) (t j) ^ 2 ≤ H j ^ 2 := by
  exact int_pin_of_atom_lt_half_of_inputs (Adm := fun F _ => F {minWeight F} < 1 / 2)
    @strictConvex_timeConstant_of_atom_lt_half @assumptionW_of_atom_lt_half
    @int_pin_clipped_gain @secondDiff_le_rpow_of_atom_lt_half F hexp hatom P hP μ hμ

end FPPLattice
