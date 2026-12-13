module

public import FPPFluctuations.Lattice.ScBalShift.DerivBound

/-! Integrated two-offer derivative comparison from scales.tex, lines 478–516. -/

public section

namespace FPPLattice

open CurvatureVariance MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

theorem sc_exists_two_offer_avgshift_of_atom_lt_half_of_inputs
    (h_corShiftCharge_lintegral_le : ∀
      (F : Measure ℝ≥0) [IsProbabilityMeasure F]
        (_hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
        (_hatom : F {minWeight F} < 1 / 2) (P : Measure (Config 1)) [IsProbabilityMeasure P]
        (_hP : IsIIDWeights P F) (μ : PtNorm 1) (_hμ : IsTimeConstant P μ)
        (κ : ℝ) (_hκ : 0 < κ),
        ∃ C : ℝ, 0 < C ∧ ∀ (k N : ℤ), |k| ≤ 1 → 2 ≤ N →
          ∀ (S T : Finset ℤ) (G H f : ℤ → ℝ),
            corOrderedOffers S T G H (corVertical μ k - κ) →
            (∀ x y : ℤ, |f x - f y| ≤ (corVertical μ k - κ) * |(x : ℝ) - y|) →
            (∫⁻ c : ℝ, ∫⁻ ω, corShiftCharge k N S T G H f c ω ∂P) ≤ ENNReal.ofReal C)
    (h_exists_coupling_corBest_le_add_corShiftCharge : ∀
      (F : Measure ℝ≥0) [IsProbabilityMeasure F]
        (_hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
        (_hatom : F {minWeight F} < 1 / 2) (P : Measure (Config 1)) [IsProbabilityMeasure P]
        (_hP : IsIIDWeights P F) (μ : PtNorm 1) (_hμ : IsTimeConstant P μ)
        (κ : ℝ) (_hκ : 0 < κ) (k N i₀ i₁ σ : ℤ)
        (_hk : |k| ≤ 1) (_hN : 2 ≤ N) (_hI : i₀ ≤ i₁) (_hσ : |σ| = 1)
        (G H f : ℤ → ℝ)
        (_hG : ∀ x y : ℤ, |G x - G y| ≤ (corVertical μ k - κ) * |(x : ℝ) - y|)
        (_hH : ∀ x y : ℤ, |H x - H y| ≤ (corVertical μ k - κ) * |(x : ℝ) - y|)
        (_hf : ∀ x y : ℤ, |f x - f y| ≤ (corVertical μ k - κ) * |(x : ℝ) - y|)
        (_horder : StrictMonoOn (fun x => G x - H x) (Icc i₀ i₁)),
        let S := Finset.Icc i₀ i₁
        ∀ᵐ c ∂(volume : Measure ℝ), ∃ Q : Measure (Config 1 × Config 1),
          Measure.map Prod.fst Q = P ∧ Measure.map Prod.snd Q = P ∧
          ∀ᵐ ω ∂Q, ∀ (a : Bool) (i : S) (j : ℤ)
            (p : (latticeGraph 1).Walk (corVtx k 0 i) (corVtx k N j)),
            p.IsPath → corWalkIn (corStripEdges k 0 N) p →
            (((if a then G i else H i + c) + (walkCost ω.1 p : ℝ) + f j : ℝ) : EReal) =
              corBest k N (↑S) (↑S) G H f c ω.1 →
            corBest k N univ univ G H f c ω.2 ≤
              corBest k N (↑S) (↑S) G H f c ω.1 +
              (corShiftCharge k N S S G H f c ω.1 : EReal) +
              ((if a then G (i + σ) - G i + f (j + σ) - f j else 0 : ℝ) : EReal))
    (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) (ρ : ℝ) (hρ : 0 < ρ)
    (hρ' : ρ < 1 / 2)
    (X₀ : ℝ) (hX₀ : 1 ≤ X₀) (c : ℕ → ScStripFrame) (A x : ℕ → ℝ)
    (ht : ∀ j, |(c j).t| ≤ 2) (hA : ∀ j, 1 ≤ A j) (hx : ∀ j, 1 ≤ x j ∧ x j ≤ X₀)
    (hreg : ∀ j, ScRecordTail P μ ρ (c j).n (A j))
    (hQ : ∀ j, (c j).Q = envelopeB μ ρ (A j * x j) (c j).n (c j).t)
    (hn : Tendsto (fun j => (c j).n) atTop atTop)
    (hw : Tendsto (fun j => (c j).width μ / (c j).n) atTop (𝓝 0))
    (N : ℕ → ℕ) (h : ℝ) (hh : 0 < h)
    (hN : Tendsto (fun j => (N j : ℝ) / (c j).n) atTop (𝓝 h))

    (d : ℝ) (hd : Tendsto (fun j => (c j).Q / (c j).width μ) atTop (𝓝 d))

    (mode : ScPenaltyChoice) (lam : ℝ) (hlam : 0 < lam) (hlam₁ : lam ≤ 1)
    (hmode : match mode with
      | .symm M => 1 ≤ M ∧ d = 0
      | .asymm δ => 0 < δ ∧ 4 * δ < d)

    (ξ : ℕ → ℝ) (hξ : ∀ j, 0 < ξ j) :
    ∃ L C : ℝ, 1 ≤ L ∧ 0 < C ∧ ∀ z : EuclideanSpace ℝ (Fin 2),
      ∃ win : ℕ → Config 1 × ℝ → Bool × ℤ × ℤ,
        (∀ j, Measurable (win j)) ∧ ∀ᶠ j in atTop,
          let b := c j
          let φ := b.penalty μ mode lam
          (∀ᵐ ω ∂P, ∀ r : ℝ,
            let a := win j (ω, r)
            b.twoOffer μ (N j) φ (ξ j) r ω z a.1 a.2.1 a.2.2 =
              b.twoMin μ (N j) φ (ξ j) r ω z) ∧
          |∫ r in (-(L + 1))..(L + 1), ∫ ω,
            let a := win j (ω, r)
            if a.1 then deriv (φ 0) (b.startHeight μ a.2.1 - z 0 + ξ j) +
              deriv (φ 1) (b.endHeight μ (N j) a.2.2 - z 1) else 0 ∂P| ≤
              C * (1 / b.width μ + b.width μ / (ξ j * b.Q ^ 2)) := by
  obtain ⟨L, C, hL, hC, _, hshift⟩ :=
    sc_exists_two_offer_avgshift_derivBound_of_atom_lt_half_of_inputs
      h_corShiftCharge_lintegral_le h_exists_coupling_corBest_le_add_corShiftCharge
      F hexp hatom P hP μ hμ ρ hρ hρ' X₀ hX₀ c A x ht hA hx hreg hQ hn hw N h hh hN
      d hd mode lam hlam hlam₁ hmode ξ hξ
  exact ⟨L, C, hL, hC, hshift⟩

theorem sc_exists_two_offer_avgshift_of_atom_lt_half
    (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) (ρ : ℝ) (hρ : 0 < ρ)
    (hρ' : ρ < 1 / 2)
    (X₀ : ℝ) (hX₀ : 1 ≤ X₀) (c : ℕ → ScStripFrame) (A x : ℕ → ℝ)
    (ht : ∀ j, |(c j).t| ≤ 2) (hA : ∀ j, 1 ≤ A j) (hx : ∀ j, 1 ≤ x j ∧ x j ≤ X₀)
    (hreg : ∀ j, ScRecordTail P μ ρ (c j).n (A j))
    (hQ : ∀ j, (c j).Q = envelopeB μ ρ (A j * x j) (c j).n (c j).t)
    (hn : Tendsto (fun j => (c j).n) atTop atTop)
    (hw : Tendsto (fun j => (c j).width μ / (c j).n) atTop (𝓝 0))
    (N : ℕ → ℕ) (h : ℝ) (hh : 0 < h)
    (hN : Tendsto (fun j => (N j : ℝ) / (c j).n) atTop (𝓝 h))

    (d : ℝ) (hd : Tendsto (fun j => (c j).Q / (c j).width μ) atTop (𝓝 d))

    (mode : ScPenaltyChoice) (lam : ℝ) (hlam : 0 < lam) (hlam₁ : lam ≤ 1)
    (hmode : match mode with
      | .symm M => 1 ≤ M ∧ d = 0
      | .asymm δ => 0 < δ ∧ 4 * δ < d)

    (ξ : ℕ → ℝ) (hξ : ∀ j, 0 < ξ j) :
    ∃ L C : ℝ, 1 ≤ L ∧ 0 < C ∧ ∀ z : EuclideanSpace ℝ (Fin 2),
      ∃ win : ℕ → Config 1 × ℝ → Bool × ℤ × ℤ,
        (∀ j, Measurable (win j)) ∧ ∀ᶠ j in atTop,
          let b := c j
          let φ := b.penalty μ mode lam
          (∀ᵐ ω ∂P, ∀ r : ℝ,
            let a := win j (ω, r)
            b.twoOffer μ (N j) φ (ξ j) r ω z a.1 a.2.1 a.2.2 =
              b.twoMin μ (N j) φ (ξ j) r ω z) ∧
          |∫ r in (-(L + 1))..(L + 1), ∫ ω,
            let a := win j (ω, r)
            if a.1 then deriv (φ 0) (b.startHeight μ a.2.1 - z 0 + ξ j) +
              deriv (φ 1) (b.endHeight μ (N j) a.2.2 - z 1) else 0 ∂P| ≤
              C * (1 / b.width μ + b.width μ / (ξ j * b.Q ^ 2)) := by
  obtain ⟨L, C, hL, hC, _, hshift⟩ :=
    sc_exists_two_offer_avgshift_derivBound_of_atom_lt_half
      F hexp hatom P hP μ hμ ρ hρ hρ' X₀ hX₀ c A x ht hA hx hreg hQ hn hw N h hh hN
      d hd mode lam hlam hlam₁ hmode ξ hξ
  exact ⟨L, C, hL, hC, hshift⟩

end FPPLattice
