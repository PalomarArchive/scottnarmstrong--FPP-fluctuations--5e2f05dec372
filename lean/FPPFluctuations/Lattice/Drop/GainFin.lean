module

public import FPPFluctuations.Lattice.Drop.Lower
public import FPPFluctuations.Lattice.Drop.Tube
public import FPPFluctuations.Lattice.LocTest.Defs
public import CurvatureVariance.Statements.Weights.IsIIDWeights
public import CurvatureVariance.Statements.TimeConstant.IsTimeConstant
import FPPFluctuations.Lattice.Drop.Gain
import FPPFluctuations.Lattice.Dirs.Direction
import FPPFluctuations.Lattice.Dirs.Estimates
public import CurvatureVariance.Statements.Percolation.BondCriticalProb

/-! A successful aperture drop using the direction and regularity estimates. -/

public section

namespace FPPLattice

open CurvatureVariance MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal

/-- A successful drop at a regular contact with sufficient remaining strip width. -/
theorem exists_apertureDrop_gain_of_bounds (F : Measure ℝ≥0) [IsProbabilityMeasure F]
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
    ∃ B η L A N₀ h₀ : ℝ, 0 < η ∧ η < 1 / 10 ∧ 10 / η < B ∧ 1 ≤ L ∧ 1 ≤ A ∧
      2 ≤ N₀ ∧ 1 ≤ h₀ ∧
      ∀ (K : StripCompetition), N₀ ≤ K.N → K.I₁.Nonempty → K.I₂.Nonempty →
      (∀ i j : ℤ, |(K.F i + b₀ * i) - (K.F j + b₀ * j)| ≤ (K.N : ℝ) ^ (-α) * |(i : ℝ) - j|) →
      ∀ (h c : ℝ) (p : Vertex 1), h₀ ≤ h → let l := h ^ B
      4 * l ≤ ((K.N - p.1 : ℤ) : ℝ) →
      let S := apertureDropTube K.N p t₀ η L l
      let ε := h ^ 2 / l
      ∀ᵐ ω ∂P, K.IsContact ω c h p → RegAbove μ v θ aS C c₁ Cs K.N p l ω →
        S.Nonempty ∧
        (∀ typ q, let ω' := K.dropConfig S ε ω c typ q
          K.D ω' c p = K.D ω c p ∧ K.HasStrictWitnesses ω' c h p ∧
          K.U ω' c ≤ K.U ω c ∧ K.U ω c ≤ K.U ω' c + ((A * l : ℝ) : EReal) ∧
          (∀ x y : Vertex 1, InStrip 0 K.N x → InStrip 0 K.N y →
            stripTime 0 K.N ω x y ≤ stripTime 0 K.N ω' x y + ENNReal.ofReal (A * l))) ∧
        ∃ typ : Bool, 1 / 2 ≤ apertureDropLaw F S {q |
          let ω' := K.dropConfig S ε ω c typ q
          K.D ω' c p + K.V ω' p ≤ K.U ω c - ((20 * h : ℝ) : EReal)} := by
  exact exists_apertureDrop_gain_of_bounds_of_inputs
    exists_angle_le_of_regAbove_of_bounds exists_regAbove_estimates
    F hexp hzero P hP μ hμ t₀ ht₀ d₀ D₀ b₀ δ r hd₀ hD₀ hδ hδ₁ hr hG
    α hα v hv θ aS C c₁ Cs hθ haS haS₁ haSδ hC hc₁ hCs

end FPPLattice
