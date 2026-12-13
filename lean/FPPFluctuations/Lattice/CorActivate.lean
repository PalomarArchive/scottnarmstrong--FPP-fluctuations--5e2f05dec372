module

public import FPPFluctuations.Lattice.CorActivate.SharedWitness
public import CurvatureVariance.Statements.Percolation.BondCriticalProb

/-! Activation of a regular old contact by one refill (corridors.tex,
lines 405–457), with prescribed short secants as in power.tex, lines 728–736. -/

public section

open MeasureTheory Set Filter
open scoped NNReal ENNReal Topology

namespace FPPLattice

open CurvatureVariance

theorem ae_cor_exists_activation_of_rate_witness
    (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hzero : F {0} < ENNReal.ofReal (bondCriticalProb 1))
    (hgap : ∃ c : ℝ, 0 < c ∧ ∀ (P : Measure (Config 1)) [IsProbabilityMeasure P], IsIIDWeights P F →
      ∀ μ : PtNorm 1, IsTimeConstant P μ → ∀ a b : ℝ,
        ((minWeight F : ℝ) + c) * (|a| + |b|) ≤ μ.1 (pt2 a b)) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ)
    (κ : ℝ) (hκ : 0 < κ) :
    ∃ ε₀ : ℝ, 0 < ε₀ ∧ ∀ (ε C₀ : ℝ), 0 < ε → ε ≤ ε₀ → 0 < C₀ →
    ∀ K₀ : ℕ, 2 ≤ K₀ →
    ∃ (K K' : ℕ) (U aMax C D M : ℝ),
      10 ≤ K ∧ K < K' ∧ 0 < U ∧ 0 < aMax ∧ 2 ≤ C ∧ 1 ≤ D ∧ 1 ≤ M ∧
      ∀ (k N : ℤ), |k| ≤ 1 → 2 ≤ N →
      ∀ (S T : Finset ℤ) (G H f : ℤ → ℝ),
        corOrderedOffers S T G H (corVertical μ k - κ) →
        (∀ x y : ℤ, |f x - f y| ≤ (corVertical μ k - κ) * |(x : ℝ) - y|) →
        ∀ (b L h : ℝ) (R : ℕ), 0 < b → b ≤ 1 → 2 ≤ L → C * (L / b) ^ D ≤ h →
          let ℓ := ⌈L * h⌉₊
          C * ℓ ≤ (R : ℝ) →
          (∀ z : {z : Vertex 1 // z ≠ 0}, corRadius k z.1 = ℓ →
            ∃ a ∈ Ioo 0 aMax,
              corRate P μ k z a = ((b * h / ℓ : ℝ) : EReal) ∧
              ∀ s t : ℝ, 0 ≤ s → s ≤ t → t ≤ a →
                corRate P μ k z t ≤ corRate P μ k z s +
                  ((b / (100 * M) * (t - s) : ℝ) : EReal)) →
          ∀ᵐ ω ∂P, ∀ (c : ℝ) (p : Vertex 1),
            corContact k N S T G H f h c ω p →
            corRegularAbove μ k N ε C₀ K₀ ω p R →
            4 * (R : ℤ) ≤ N - corColumn k p →
            ¬corBadChain P μ k N p R (K * ℓ) (K' * ℓ) h (U * h) ω →
            ∃ x ∈ corBox k p (2 * R), ∃ saving : ℝ, 0 < saving ∧
              ENNReal.ofReal (Real.exp (-((6 / 5 : ℝ) * b * h))) ≤
                P {ξ | corActivated k N S T G H f h c saving (C * ℓ) (C * h) (C * R) p ω
                  (corRefill (corFillEdges k N x (K * ℓ)) ω ξ)} := by
  obtain ⟨ε₀, hε₀, hshared⟩ :=
    ae_cor_exists_activation_with_badChain_tail F hexp hzero hgap P hP μ hμ κ hκ
  refine ⟨ε₀, hε₀, ?_⟩
  intro ε C₀ hε hεm hC₀ K₀ hK₀
  obtain ⟨K, K', U, aMax, C, D, M, _, _, _, hK, hKK', hU, haMax, hC, hD, hM, _, _, _,
    hActivation, _⟩ := hshared ε C₀ hε hεm hC₀ K₀ hK₀
  exact ⟨K, K', U, aMax, C, D, M, hK, hKK', hU, haMax, hC, hD, hM, hActivation⟩

end FPPLattice
