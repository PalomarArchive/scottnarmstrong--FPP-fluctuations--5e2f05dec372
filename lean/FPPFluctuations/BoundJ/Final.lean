module

public import FPPFluctuations.BoundJ.Defs
public import FPPFluctuations.Slab.Defs
import FPPFluctuations.BoundJ.Goodint
import FPPFluctuations.BoundJ.Main
import FPPFluctuations.Usable.Final

/-!
# Proposition `boundJ` (growth.tex l.729–782), unconditional

Assembly of the BOUNDJ-G and BOUNDJ-R twins with Lemma `usable` (and the landed (neg), (growth)).
-/

public section

open IsotropicVariance IsotropicVariance.Paper MeasureTheory Set Metric
open FPPFluctuations.Strip FPPFluctuations.Gate FPPFluctuations.Record FPPFluctuations.Shift FPPFluctuations.Exp FPPFluctuations.Slab
open scoped ENNReal Topology

namespace FPPFluctuations.BoundJ

universe u

attribute [local instance] NoiseModel.measurableSpace NoiseModel.isProbabilityMeasure

/-- The good-interior step (l.739–760), conditional on (neg) and (growth): the BOUNDJ-G glue applied
to Lemma `usable`. -/
theorem goodint_of_neg_of_growth (m M : ℝ) (X : Setting.{u} 1) (hnorm : X.IsNormalized)
    (hm : 0 < m) (hX : ∀ ω x, m ≤ X.ρ ω x ∧ X.ρ ω x ≤ M) (hS : CondS X M)
    (hneg : ∃ c p L₀ : ℝ, 0 < c ∧ 0 < p ∧ ∀ L : ℝ, L₀ ≤ L → IsRecord X L →
      ENNReal.ofReal p ≤ X.P {ω | X.TRV L ω ≤ L - c * envelope X L})
    (hgrowth : ∃ C : ℝ, 0 < C ∧ EnvelopeGrowth X C) :
    ∃ p₁ : ℝ, 0 < p₁ ∧ p₁ ≤ 1 ∧ ∃ ϑ : ℝ, 0 < ϑ ∧ ∃ K P : ℝ, 0 ≤ K ∧ 0 ≤ P ∧
    ∀ c_I : ℝ, 0 < c_I → ∃ c₀ : ℝ, 0 < c₀ ∧ ∃ A₀ : ℝ, ∀ A : ℝ, A₀ ≤ A →
    ∃ h₀ : ℝ, ∀ h : ℝ, h₀ ≤ h →
    ∀ I : Finset ℝ, IsSelected X h I → c_I * Real.log h ≤ I.card →
    ∀ (n a b : ℝ) (hn : 1 ≤ n) (hab : a < b) (p : ℤ × ℤ), IsInterior n h p →
      ∃ 𝒳 : Set X.Ω, MeasurableSet[X.info (closedBall (label p) (h ^ (5000 : ℝ)))] 𝒳 ∧
        X.P 𝒳 ≤ ENNReal.ofReal (Real.exp (-(c₀ * Real.log h ^ 2))) ∧
        ∀ᵐ ω ∂X.P, ω ∉ 𝒳 → ∀ c : ℝ, (frameOf X hm hX n a b hn hab ω).IsContact h c p →
          ∃ s ∈ I, ∃ θσ ∈ gateCands (unitsK A h * s),
            ENNReal.ofReal (p₁ ^ unitsK A h / 2) ≤
              Infra.Resampling.sigmaKernel (X.info (gateRect (label p) θσ.1 θσ.2 K P
                (unitsK A h * s) (unitsK A h * envelope X s))ᶜ) X.P ω
                {ω' | IsEndWindow (frameOf X hm hX n a b hn hab ω')
                  (ϑ * (unitsK A h * envelope X s)) c ((P + 2) * (unitsK A h * s)) p} :=
  goodint_of_neg_of_growth_of_usable_of_neg_of_growth m M X hnorm hm hX hS hneg hgrowth
    (fun hn hg => Usable.usable_of_neg_of_growth m M X hnorm hm hX hS hn hg)

/-- **Proposition `boundJ`** (eq. `Jexp`, l.732–737), with (neg) and (growth) as hypotheses: the
BOUNDJ-R twin (eq. `rec`, the closing lemma and the crude cubic bound) applied to Lemma `usable`. -/
theorem contactMass_le_rpow_of_neg_of_growth (m M : ℝ) (X : Setting.{u} 1)
    (hnorm : X.IsNormalized) (hm : 0 < m) (hX : ∀ ω x, m ≤ X.ρ ω x ∧ X.ρ ω x ≤ M)
    (hS : CondS X M)
    (hneg : ∃ c p L₀ : ℝ, 0 < c ∧ 0 < p ∧ ∀ L : ℝ, L₀ ≤ L → IsRecord X L →
      ENNReal.ofReal p ≤ X.P {ω | X.TRV L ω ≤ L - c * envelope X L})
    (hgrowth : ∃ C : ℝ, 0 < C ∧ EnvelopeGrowth X C) :
    ∃ C h₁ : ℝ, ∀ (n a b : ℝ) (hn : 1 ≤ n) (hab : a < b) (h : ℝ), h₁ ≤ h →
      contactMass X hm hX n a b hn hab h ≤ ENNReal.ofReal (C * h ^ C) :=
  contactMass_le_rpow_of_neg_of_growth_of_usable_of_neg_of_growth Usable.usable_of_neg_of_growth
    m M X hnorm hm hX hS hneg hgrowth

/-- **Proposition `boundJ`** under (S) (SEC4.md §3 shape): (neg) and (growth) are discharged by
Lemma `negative` and Proposition `ratio`. -/
theorem contactMass_le_rpow_of_condS (m M : ℝ) (X : Setting.{u} 1) (hnorm : X.IsNormalized)
    (hm : 0 < m) (hX : ∀ ω x, m ≤ X.ρ ω x ∧ X.ρ ω x ≤ M) (hS : CondS X M) :
    ∃ C h₁ : ℝ, ∀ (n a b : ℝ) (hn : 1 ≤ n) (hab : a < b) (h : ℝ), h₁ ≤ h →
      contactMass X hm hX n a b hn hab h ≤ ENNReal.ofReal (C * h ^ C) :=
  contactMass_le_rpow_of_condS_of_usable_of_neg_of_growth Usable.usable_of_neg_of_growth
    m M X hnorm hm hX hS

end FPPFluctuations.BoundJ
