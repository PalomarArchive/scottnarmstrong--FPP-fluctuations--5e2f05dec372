module

public import FPPFluctuations.Lattice.CorCharge
import FPPFluctuations.Lattice.CorMain.Uniform
import FPPFluctuations.Lattice.CorErase

/-! The uniform bound on the weighted contact charge (corridors.tex, lines 524–528). -/

public section

open MeasureTheory Set Filter
open scoped NNReal ENNReal Topology

namespace FPPLattice

open CurvatureVariance

theorem corShiftCharge_lintegral_le (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ)
    (κ : ℝ) (hκ : 0 < κ) :
    ∃ C : ℝ, 0 < C ∧ ∀ (k N : ℤ), |k| ≤ 1 → 2 ≤ N →
      ∀ (S T : Finset ℤ) (G H f : ℤ → ℝ),
        corOrderedOffers S T G H (corVertical μ k - κ) →
        (∀ x y : ℤ, |f x - f y| ≤ (corVertical μ k - κ) * |(x : ℝ) - y|) →
        (∫⁻ c : ℝ, ∫⁻ ω, corShiftCharge k N S T G H f c ω ∂P) ≤ ENNReal.ofReal C :=
  corShiftCharge_lintegral_le_of_inputs corContactMass_le_exp cor_lintegral_erase_le
    F hexp hatom P hP μ hμ κ hκ

end FPPLattice
