module

public import FPPFluctuations.Curvature.Approach.Defs.Encounter
import FPPFluctuations.Curvature.Found.Layers.Walks
import FPPFluctuations.Lattice.Strip.PassageTime

/-! An empty starting group can invalidate the value identity on an arbitrary field. -/

public section

open scoped NNReal ENNReal

namespace FPPCurvature

open CurvatureVariance FPPLattice

private theorem sep_zero_time (y w : ℤ) :
    layeredTime 2 0 (0 + 1) (fun _ => 0) y w = 0 := by
  have hfinite : layeredTime 2 0 (0 + 1) (fun _ => 0) y w < ⊤ := by
    rw [layeredTime_succ (by norm_num)]
    exact stripTime_lt_top (by norm_num) _ (by norm_num [InStrip, cutSite, vtx])
      (by norm_num [InStrip, cutSite, vtx])
  apply le_antisymm _ bot_le
  by_contra! h
  have h' : (⊤ : ℝ≥0∞) ≤ layeredTime 2 0 (0 + 1) (fun _ => 0) y w := by
    refine le_iInf₂ fun p hp => ?_
    have hc : walkCost (fun _ => 0) p = 0 := by
      simp [walkCost]
    exact (h.not_ge ((layeredTime_le_walkCost (fun _ => 0) hp).trans (by rw [hc]; simp))).elim
  exact hfinite.not_ge h'

theorem sep_empty_group_value_counterexample (μ : PtNorm 1) (t : ℝ) :
    let pr : LayerProblem := ⟨1, 1, fun _ => ∅, fun _ _ => 0⟩
    layeredValue μ t 2 0 pr.m (problemInitPrice μ t pr 0) (problemFinalPrice μ t pr 0)
      (fun _ => 0) ≠ levelMin μ t 2 pr (problemCls 0) (fun _ => 0) := by
  intro pr
  have hleft : layeredValue μ t 2 0 pr.m (problemInitPrice μ t pr 0)
      (problemFinalPrice μ t pr 0) (fun _ => 0) = ⊤ := by
    simp [layeredValue, pricedCost, problemInitPrice, problemFinalPrice, pr, -EReal.coe_neg]
  have hcont : contFromEnd μ t 2 pr (fun _ => 0) 1 0 = ⊥ := by
    let a : ℝ := -2 * dualSlopeCost μ (deriv (slopeCost μ) t)
    have hterm (w : ℤ) :
        layerKernel μ t 2 0 (fun _ => 0) 0 w + contFromEnd μ t 2 pr (fun _ => 0) 0 w =
          ((a - (w : ℝ) : ℝ) : EReal) := by
      simp only [layerKernel, sep_zero_time, EReal.coe_ennreal_zero, zero_sub, ← EReal.coe_neg,
        contFromEnd, ← EReal.coe_add, EReal.coe_eq_coe_iff, kernelPrice, vtx, sub_zero, pr]
      norm_num
      dsimp [a]
      ring
    change (⨅ w : ℤ, layerKernel μ t 2 (1 - (0 + 1)) (fun _ => 0) 0 w +
      contFromEnd μ t 2 pr (fun _ => 0) 0 w) = ⊥
    norm_num
    simp_rw [hterm]
    apply le_antisymm _ bot_le
    by_contra! h
    obtain ⟨x, hx⟩ := EReal.lt_iff_exists_real_btwn.mp h
    obtain ⟨w, hw⟩ := exists_int_gt (a - x)
    exact (not_lt_of_ge ((EReal.coe_le_coe_iff.mp
      (hx.2.le.trans (iInf_le (fun w : ℤ => ((a - (w : ℝ) : ℝ) : EReal)) w))))) (by linarith)
  have hright : levelMin μ t 2 pr (problemCls 0) (fun _ => 0) = ⊥ := by
    apply le_antisymm _ bot_le
    refine (iInf_le _ 0).trans ?_
    change arrival μ t 2 pr (problemCls 0) (fun _ => 0) 0 0 +
      contFromEnd μ t 2 pr (fun _ => 0) 1 0 ≤ ⊥
    rw [hcont, EReal.add_bot]
  rw [hleft, hright]
  exact top_ne_bot


end FPPCurvature
