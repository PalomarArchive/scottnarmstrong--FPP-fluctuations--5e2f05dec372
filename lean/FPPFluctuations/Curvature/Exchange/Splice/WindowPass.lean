module

public import FPPFluctuations.Curvature.Exchange.YDefs.Basic
import FPPFluctuations.Curvature.Exchange.Splice.RadiusTests
import FPPFluctuations.Curvature.Exchange.Splice.Height
import FPPFluctuations.Curvature.Exchange.Sep.Walks

/-! A prescribed-site optimizer as a candidate for the original sample's sharing test. -/

public section

open MeasureTheory ProbabilityTheory Set
open scoped NNReal ENNReal

namespace FPPCurvature

open CurvatureVariance FPPLattice SimpleGraph

/-- A full walk through a central window that costs at most the test allowance is within the
range of the sharing test by the center bound. -/
theorem splice_window_pass_of_competitor
    (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hU : UsefulLaw F) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ)
    (t : ℝ) (ht : |t| ≤ 5 / 4) {L d ρ : ℕ} (hL : 1 ≤ L)
    (pr : LayerProblem) (J : Fin 2) (o : Site) (ω : RSample) {r ξ D₀ D₁ : ℝ}
    (hr : r = (ρ : ℝ) * L) (hr₀ : 0 < r)
    (hW : 0 < scaleW μ r t) (hQ : 0 ≤ scaleR μ r t)
    (hξ : ξ ≤ 1) (hD : D₁ ≤ D₀)
    (hC : CenterBound μ t L d pr o r D₁ ω)
    (hMt : levelMin μ t L pr (problemCls J) (primaryField ω) ≠ ⊤)
    (V : FullWalk L pr.m) {c : ℕ} {y : ℤ} (hc : c ≤ pr.m)
    (hcut : walkCutHeight L c V.walk = y)
    (hUcut : |scaledU (siteVertex L d o) r (cutSite L c y)| ≤ 1 / 16)
    (hYcut : |scaledY μ t (siteVertex L d o) r (cutSite L c y)| ≤ 1)
    (hcost : fullValue μ t L pr (problemCls J) (primaryField ω) V ≤
      levelMin μ t L pr (problemCls J) (primaryField ω) + ((ξ * scaleR μ r t : ℝ) : EReal)) :
    IsPassTestWalk μ t L 0 pr.m (problemInitPrice μ t pr J) (problemFinalPrice μ t pr J)
      ξ D₀ 4 ρ (siteVertex L d o) (primaryField ω) V.walk := by
  have hs := sep_start_mem_of_slack μ t pr (problemCls J) (primaryField ω) V _ hMt hcost
  have hone := hcost.trans (add_le_add_right
    (EReal.coe_le_coe_iff.mpr (mul_le_of_le_one_left hQ hξ)) _)
  subst y
  have hRange := splice_test_range_at_cut μ t r D₀ D₁ hL pr o ω hC hD
    (problemCls J) V hc hone hUcut hYcut
  exact splice_isPassTestWalk_of_slack F hU P hP μ hμ t ht hL pr J ⟨_, hs⟩ (primaryField ω)
    (siteVertex L d o) hr hr₀ hW V hs hcost hRange

end FPPCurvature
