module

public import FPPFluctuations.Curvature.Exchange.XDefs.Basic
public import FPPFluctuations.Curvature.Exchange.Invol.FirstSuccess
public import FPPFluctuations.Curvature.Found.Useful.Defs
public import CurvatureVariance.Statements.TimeConstant.IsTimeConstant
public import CurvatureVariance.Statements.Weights.IsIIDWeights
import FPPFluctuations.Curvature.Exchange.Cancel.Identity
import FPPFluctuations.Curvature.Natural.Swap.Finw08
import FPPFluctuations.Curvature.Identity.Tel.Measurable
import FPPFluctuations.Curvature.Identity.Attain.SiteMeasurable
import FPPFluctuations.Curvature.Marks.Mass.Finw11
import FPPFluctuations.Curvature.Exchange.None.Finw11
import FPPFluctuations.Curvature.Exchange.Vector.Decision
import FPPFluctuations.Curvature.Exchange.YMain.Finw12

/-! Unconditional exchange identity of useful. -/

public section

namespace FPPCurvature

open MeasureTheory ProbabilityTheory Filter Set CurvatureVariance FPPLattice
open scoped NNReal ENNReal Topology BigOperators

/-- **Contract for G2a/G2b: i:exchange (pl:3533–3537).** Producer G2b (CX-CANCEL); proved VERBATIM. Its body is the
hypothesis `hexch` of `response_formula_of_inputs` (CG-GOAL). -/
theorem exchange_identity_of_useful (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hU : UsefulLaw F) (P : Measure (Config 1)) [IsProbabilityMeasure P] (hP : IsIIDWeights P F)
    (μ : PtNorm 1) (hμ : IsTimeConstant P μ) :
    ∃ h₁ : ℝ, 0 < h₁ ∧ ∀ h₀ : ℝ, 0 < h₀ → h₀ < h₁ → ∃ B₁ : ℝ, ∀ B₀ : ℝ, B₁ ≤ B₀ →
      ∃ c₂ C : ℝ, 0 < c₂ ∧ 0 < C ∧ ∃ k₀ : ℕ, ∀ k : ℕ, k₀ ≤ k → ∀ t : ℝ, |t| ≤ 1 → ∀ x : ℝ, |x| ≤ 1 → ∀ pr : LayerProblem,
      pr.q = respTilt μ k t x →
      respLayers (h₀ / 100) k ≤ pr.m → pr.m < 2 * respLayers (h₀ / 100) k →
      (∀ J, (pr.grp J).Nonempty) →
      (∀ J, ∀ y ∈ pr.grp J, |(y : ℝ)| ≤ ((k : ℝ) ^ 20) ^ (h₀ / 20000) * scaleW μ ((k : ℝ) ^ 20) t) →
      (∀ y ∈ pr.grp .A, ∀ y' ∈ pr.grp .B,
        ((k : ℝ) ^ 20) ^ (-(h₀ / 20000)) * scaleW μ ((k : ℝ) ^ 20) t ≤ (y' : ℝ) - y) →
      (∀ J, ∀ y ∈ pr.grp J, 0 ≤ pr.price J y) → (∀ J, ∃ y ∈ pr.grp J, pr.price J y = 0) →
      ∀ φ : ℝ → ℝ, (∀ c, |φ c| ≤ 1) → LipschitzWith 1 φ →
      |∑ o ∈ siteSet h₀ (k ^ 20) (k ^ 19) (respShift μ k t) pr.m, ∑ o' ∈ siteSet h₀ (k ^ 20) (k ^ 19) (respShift μ k t) (respLayers (h₀ / 100) k),
        ∫ x, φ (levelGap μ t (k ^ 19) pr (primaryField (sampleOf false x)) / scaleR μ ((k : ℝ) ^ 20) t) *
          (siteX μ t (k ^ 19) (respShift μ k t) (k ^ 20) pr (lagWindow μ t B₀ (k ^ 20) (k ^ 19)) (sampleOf false x) o *
              siteY μ t (k ^ 19) (respShift μ k t) (refProblem μ t (h₀ / 100) k) (sampleOf true x) o' -
            siteY μ t (k ^ 19) (respShift μ k t) pr (sampleOf false x) o *
              siteX μ t (k ^ 19) (respShift μ k t) (k ^ 20) (refProblem μ t (h₀ / 100) k) (lagWindow μ t B₀ (k ^ 20) (k ^ 19)) (sampleOf true x) o') ∂pairLaw F| ≤
        C * ((k : ℝ) ^ 20) ^ (-c₂) := by
  exact exchange_identity_of_useful_of_inputs
    scaleR_growth measurable_siteX measurable_siteY
    mass_bound_of_useful exists_list_none_of_useful
    exchangeDecision_swap_of_useful matchChange_exists_of_useful
    F hU P hP μ hμ

end FPPCurvature
