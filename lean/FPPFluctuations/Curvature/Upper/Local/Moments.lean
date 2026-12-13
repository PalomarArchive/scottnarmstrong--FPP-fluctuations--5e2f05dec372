module

public import FPPFluctuations.Curvature.Upper.Local.Defs
public import FPPFluctuations.Curvature.Found.Useful.Defs
public import FPPFluctuations.Curvature.Upper.Record.Defs
public import FPPFluctuations.Lattice.CorChart.Defs
public import FPPFluctuations.Lattice.ScCell.Defs
public import FPPFluctuations.Lattice.ScPair.Defs
public import CurvatureVariance.Statements.TimeConstant.IsTimeConstant
public import CurvatureVariance.Statements.Weights.IsIIDWeights
public import Mathlib.MeasureTheory.Integral.Lebesgue.Basic
import FPPFluctuations.Curvature.Upper.Local.ShortfallMoments

/-! Uniform moments of the global shortfall in tilted coordinates (pl:1010–1050). -/

public section

namespace FPPCurvature

open MeasureTheory ProbabilityTheory Filter Set CurvatureVariance FPPLattice
open scoped NNReal ENNReal Topology

/-- Lemma u:local (pl:1010–1014), conditional on the published CB-CELL extension estimate. -/
theorem upper_local_moments_of_inputs
    (h_measure_exists_upperExtend_lt_le : ∀ (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (_hF : UsefulLaw F) (P : Measure (Config 1)) [IsProbabilityMeasure P] (_hP : IsIIDWeights P F)
    (μ : PtNorm 1) (_hμ : IsTimeConstant P μ) (ρ : ℝ) (_hρ : 0 < ρ) (_hρ' : ρ < 1 / 2)
    (D Cw a₁ K c₁ : ℝ) (_hD : 0 < D) (_hCw : 0 < Cw) (_ha₁ : 1 ≤ a₁) (_hc₁ : 0 < c₁),
    ∃ C θ₀ : ℝ, 0 < C ∧ 0 < θ₀ ∧ ∀ θ a₀ : ℝ, 0 < θ → θ ≤ θ₀ → 0 < a₀ → a₀ ≤ a₁ →
      ∃ n₁ : ℕ, 1 ≤ n₁ ∧ ∀ (n : ℕ) (Z x t a : ℝ), n₁ ≤ n → a₀ ≤ a → a ≤ a₁ → 1 ≤ Z → 1 ≤ x →
        |t| ≤ 1 →
        UpperTailProfile P μ ρ D x (fun s => Z * max 1 (((s : ℝ) / n) ^ ((1 - ρ) / 4))) →
        Z ^ 2 * scWidth μ n t (envelopeB μ ρ Z n t) ≤ envelopeB μ ρ Z n t ^ 2 →
        scWidth μ n t (envelopeB μ ρ Z n t) ≤ Cw * n →
        ∀ (o : Vertex 1) (r₁ y₁ r₂ y₂ : ℝ), c₁ * a ≤ r₂ - r₁ + 2 * a →
          |t + scWidth μ n t (envelopeB μ ρ Z n t) / n * ((y₂ - y₁) / (r₂ - r₁ + 2 * a))| ≤ K →
          ∀ v : ℝ, 1 ≤ v →
          P {ω | ∃ q₁ q₂ : Vertex 1,
              |scCoordR n (q₁ - o) - r₁| ≤ θ * a ∧
              |scCoordY t (scWidth μ n t (envelopeB μ ρ Z n t)) (q₁ - o) - y₁| ≤ θ * a ∧
              |scCoordR n (q₂ - o) - r₂| ≤ θ * a ∧
              |scCoordY t (scWidth μ n t (envelopeB μ ρ Z n t)) (q₂ - o) - y₂| ≤ θ * a ∧
              ((passageTime ω q₁ q₂ : ℝ) - scLinear μ t
                  (symmSecant μ t (scWidth μ n t (envelopeB μ ρ Z n t) / n)) (q₂ - q₁)) /
                  envelopeB μ ρ Z n t <
                (r₂ - r₁ + 2 * a) * reducedSlopeCost μ t
                    (scWidth μ n t (envelopeB μ ρ Z n t) / n)
                    ((y₂ - y₁) / (r₂ - r₁ + 2 * a)) - C * θ * a -
                  C * max (v / x) ((v / x) ^ 2) *
                    (a ^ ρ + scPairWeight ρ (r₂ - r₁ + 2 * a) (y₂ - y₁)) -
                  C / envelopeB μ ρ Z n t} ≤
            ENNReal.ofReal (C * Real.exp (-v)))
    (F : Measure ℝ≥0) [IsProbabilityMeasure F] (hF : UsefulLaw F)
    (P : Measure (Config 1)) [IsProbabilityMeasure P] (hP : IsIIDWeights P F) (μ : PtNorm 1)
    (hμ : IsTimeConstant P μ) (ρ : ℝ) (hρ : 0 < ρ) (hρ' : ρ < 1 / 2)
    (D X₀ Cw cq κ₀ : ℝ) (hD : 0 < D) (_hX₀ : 1 ≤ X₀) (hCw : 0 < Cw) (hcq : 0 < cq) (hκ₀ : 0 < κ₀)
    (H ε : ℝ) (hH : 0 < H) (hε : 0 < ε) :
    ∃ c : ℝ, 0 < c ∧ ∀ k : ℕ, ∃ (C : ℝ) (n₁ : ℕ), ∀ (n : ℕ) (Z x t : ℝ) (σ : ℤ), n₁ ≤ n →
      1 ≤ Z → 1 ≤ x → x ≤ X₀ → |t| ≤ 1 → (σ = 0 ∨ σ = 1 ∨ σ = -1) → 0 ≤ σ * t →
      UpperTailProfile P μ ρ D x (fun s => Z * max 1 (((s : ℝ) / n) ^ ((1 - ρ) / 4))) →
      Z ^ 2 * upperWidth μ ρ Z n t ≤ envelopeB μ ρ Z n t ^ 2 →
      cq * envelopeB μ ρ Z n t ≤ upperWidth μ ρ Z n t →
      upperWidth μ ρ Z n t ≤ Cw * n →
      |upperForm μ t (upperSecant μ ρ Z n t) (point (corVtx σ 0 1))| ≤ corVertical μ σ - κ₀ →
      ∀ o : Vertex 1,
        ∫⁻ ω, upperLocalShortfall μ σ n t (envelopeB μ ρ Z n t) (upperWidth μ ρ Z n t)
            (upperSecant μ ρ Z n t) c ε H o ω ^ k ∂P ≤ ENNReal.ofReal C :=
  (upper_local_moments_uniform_of_inputs h_measure_exists_upperExtend_lt_le F hF P hP μ hμ ρ hρ hρ'
    D X₀ Cw cq κ₀ hD _hX₀ hCw hcq hκ₀).imp fun _ h => ⟨h.1, h.2 H ε hH hε⟩

end FPPCurvature
