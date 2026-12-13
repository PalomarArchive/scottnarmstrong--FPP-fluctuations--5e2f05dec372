module

public import FPPFluctuations.Curvature.Exchange.YDefs.Basic
public import FPPFluctuations.Curvature.Found.Layers.Walks
import FPPFluctuations.Curvature.Exchange.Splice.WindowMinimum
import FPPFluctuations.Curvature.Identity.Equal.LexSplit
import FPPFluctuations.Curvature.Approach.Defs.Cut

/-! Lexicographic prefix and suffix choices through a prescribed site (pl:4872–4879). -/

public section

namespace FPPCurvature

open CurvatureVariance FPPLattice SimpleGraph

/-- Concatenating the separately attained pieces gives the least primary cost of
a full walk through the prescribed window, with both pieces attaining their secondary arrays. -/
theorem splice_attained_competitor {L : ℕ} (hL : 1 ≤ L) (μ : PtNorm 1) (t : ℝ)
    (pr : LayerProblem) (J : Cls) (ω : RSample) (hA : ArraysAttained μ t L pr ω)
    {c : ℕ} (hc₁ : 1 ≤ c) (hc₂ : c ≤ pr.m) (y : ℤ)
    (W : FullWalk L pr.m) (hy : walkCutHeight L c W.walk = y) :
    ∃ (a b : ℝ) (y₀ y₁ : ℤ)
      (p : (latticeGraph 1).Walk (cutSite L 0 y₀) (cutSite L c y))
      (q : (latticeGraph 1).Walk (cutSite L c y) (cutSite L pr.m y₁))
      (hp : IsLayeredWalk L 0 c p) (hq : IsLayeredWalk L c pr.m q),
      arrival μ t L pr J (primaryField ω) c y = (a : EReal) ∧
      continuation μ t L pr (primaryField ω) c y = (b : EReal) ∧
      arrival μ t L pr J (primaryField ω) 0 y₀ +
        (kernelCost μ t (primaryField ω) p : EReal) = (a : EReal) ∧
      (kernelCost μ t (primaryField ω) q : EReal) +
        ((-((pr.q - deriv (slopeCost μ) t) * y₁) : ℝ) : EReal) = (b : EReal) ∧
      secArrival μ t L pr J ω c y = ((walkCost (secondaryField ω) p : ℝ) : EReal) ∧
      secContinuation μ t L pr ω c y = ((walkCost (secondaryField ω) q : ℝ) : EReal) ∧
      let V : FullWalk L pr.m := ⟨y₀, y₁, p.append q, hp.append (Int.natCast_nonneg c) (by omega) hq⟩
      fullValue μ t L pr J (primaryField ω) V = ((a + b : ℝ) : EReal) ∧
      fullValue μ t L pr J (primaryField ω) V ≤ fullValue μ t L pr J (primaryField ω) W ∧
      walkCutHeight L c V.walk = y := by
  obtain ⟨a, y₀, p, ha, hp, hap, hsp⟩ := hA.1 J c hc₁ hc₂ y
  obtain ⟨b, y₁, q, hb, hq, hbq, hsq⟩ := hA.2 c hc₂ y
  refine ⟨a, b, y₀, y₁, p, q, hp, hq, ha, hb, hap, hbq, hsp, hsq, ?_, ?_, ?_⟩
  · rw [equal_fullValue_append μ t L pr J _ hc₂ p q hp hq, hap, hbq, EReal.coe_add]
  · rw [equal_fullValue_append μ t L pr J _ hc₂ p q hp hq, hap, hbq, ← ha, ← hb]
    exact splice_price_at_cut_le hL μ t pr J _ W hc₂ y hy
  · exact walkCutHeight_eq_of_append hL _ _ hp hq

end FPPCurvature
