module

public import FPPFluctuations.Lattice.Drop.Density
import FPPFluctuations.Lattice.Drop.GainFin
public import CurvatureVariance.Statements.Percolation.BondCriticalProb

/-! The integrated regular-contact density estimate using the aperture drop gain. -/

public section

namespace FPPLattice

open CurvatureVariance MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal BigOperators

/-- Uniform regular-contact estimate, including the terminal and starting-end polynomial expenses
and the exceptional likelihood term. No uniform assertion is made for irregular centers here. -/
theorem exists_lintegral_regular_contacts_le_of_bounds
    (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hzero : F {0} < ENNReal.ofReal (bondCriticalProb 1)) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) (t₀ : ℝ) (ht₀ : |t₀| ≤ 1)
    (d₀ D₀ b₀ δ r : ℝ) (hd₀ : 0 < d₀) (hD₀ : 0 < D₀) (hδ : 1 / 2 < δ) (hδ₁ : δ ≤ 1) (hr : 0 < r)
    (hG : ∀ v : ℝ, |v| ≤ r →
      d₀ * v ^ 2 ≤ slopeCost μ (t₀ + v) - slopeCost μ t₀ - b₀ * v ∧
        slopeCost μ (t₀ + v) - slopeCost μ t₀ - b₀ * v ≤ D₀ * |v| ^ (1 + δ))
    (α : ℝ) (hα : 0 < α) (v : ℝ≥0) (hv : minWeight F < v) (θ aS C c₁ Cs : ℝ)
    (hθ : 0 < θ) (haS : 1 / 2 < aS) (haS₁ : aS < 0.6) (haSδ : aS < δ)
    (hC : 0 < C) (hc₁ : 0 < c₁) (hCs : 0 < Cs) :
    ∃ B A c ξ N₀ h₀ : ℝ, 1 < B ∧ 1 ≤ A ∧ 0 < c ∧ 0 < ξ ∧ 2 ≤ N₀ ∧ 1 ≤ h₀ ∧
      ∀ (K : StripCompetition) (a b : ℤ), N₀ ≤ K.N → ApertureOrderedStarts K a b →
      (∀ i j : ℤ, |(K.G₁ i - b₀ * i) - (K.G₁ j - b₀ * j)| ≤ (K.N : ℝ) ^ (-α) * |(i : ℝ) - j|) →
      (∀ i j : ℤ, |(K.G₂ i - b₀ * i) - (K.G₂ j - b₀ * j)| ≤ (K.N : ℝ) ^ (-α) * |(i : ℝ) - j|) →
      (∀ i j : ℤ, |(K.F i + b₀ * i) - (K.F j + b₀ * j)| ≤ (K.N : ℝ) ^ (-α) * |(i : ℝ) - j|) →
      ∀ h : ℝ, h₀ ≤ h → let l := h ^ B
        (∫⁻ lag : ℝ, ∑' p : Vertex 1, P {ω | K.IsContact ω lag h p ∧
            RegAbove μ v θ aS C c₁ Cs K.N p l ω}) ≤
          ENNReal.ofReal (A * l ^ 4) + ENNReal.ofReal (A * Real.exp (-(c * h ^ ξ))) *
            (ENNReal.ofReal (l ^ 3) + K.contactMass P (A * l)) := by
  exact exists_lintegral_regular_contacts_le_of_bounds_of_inputs
    exists_apertureDrop_gain_of_bounds
    F hexp hzero P hP μ hμ t₀ ht₀ d₀ D₀ b₀ δ r hd₀ hD₀ hδ hδ₁ hr hG
    α hα v hv θ aS C c₁ Cs hθ haS haS₁ haSδ hC hc₁ hCs

end FPPLattice
