module

public import FPPFluctuations.Curvature.Exchange.YDefs.Basic
import FPPFluctuations.Curvature.Exchange.Attain.Finw09
import FPPFluctuations.Curvature.Exchange.YDefs.Transport
import FPPFluctuations.Curvature.Identity.Attain.Finw08
import Mathlib.Tactic.Positivity

/-! Joint almost-sure and shell-conditional validity of the refills in y:main. -/

public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

namespace FPPCurvature

open CurvatureVariance FPPLattice

/-- Under a finite-density change, almost every completion satisfies the attainment clauses in
every assignment. Thus almost every completion passing the shell tests is admissible (pl:4673–4675). -/
theorem yMain_refill_of_useful (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hU : UsefulLaw F) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) :
    ∃ k₀ : ℕ, ∀ k ≥ k₀, ∀ (t x h₀ : ℝ), |t| ≤ 1 → |x| ≤ 1 → ∀ pr : LayerProblem,
      pr.q = respTilt μ k t x → 1 ≤ pr.m → (∀ J, (pr.grp J).Nonempty) →
    ∀ (c₁ uStar ε Cε lam Z D h : ℝ) (r : ℕ) (o ō : Site)
      {Sc : Set (Bool × RCoord)} {C : ℝ≥0∞}, C ≠ ⊤ →
    ∀ T : LocalChange (fun c : Bool × RCoord => coordLaw F c.2.1) Sc C,
    ∀ᵐ q ∂(pairLaw F).prod freshLaw, ∀ᵐ ζ ∂pairLaw F,
      (∀ e f : Bool, ShellTestOn μ t (k ^ 19) (respShift μ k t) (4 * ((k : ℝ) ^ 20) ^ (101 / 100 : ℝ))
        c₁ uStar ε Cε lam Z r (InHole (k ^ 19) h r) (pairSite o ō e)
        (assignment (scaledBox t r (scaleW μ r t) 1 D (siteVertex (k ^ 19) (respShift μ k t) o))
          (siteShift (k ^ 19) (respShift μ k t) o ō) e f
          (completion (scaledBox t r (scaleW μ r t) h D (siteVertex (k ^ 19) (respShift μ k t) o))
            (siteShift (k ^ 19) (respShift μ k t) o ō) (T.toFun q) ζ))) →
      AdmissibleCompletion μ t k h₀ pr c₁ uStar ε Cε lam Z D h r o ō
        (completion (scaledBox t r (scaleW μ r t) h D (siteVertex (k ^ 19) (respShift μ k t) o))
          (siteShift (k ^ 19) (respShift μ k t) o ō) (T.toFun q) ζ) := by
  obtain ⟨kLex, hLex⟩ := ae_existsUnique_isLexOptimal F hU P hP μ hμ
  obtain ⟨kArr, hArr⟩ := ae_arraysAttained F hU P hP μ hμ
  refine ⟨max 1 (max kLex kArr), ?_⟩
  intro k hk t x h₀ ht hx pr hq hm hgrp c₁ uStar ε Cε lam Z D h r o ō Sc C hC T
  have hkLex : kLex ≤ k := le_trans (le_max_left _ _) ((le_max_right 1 _).trans hk)
  have hkArr : kArr ≤ k := le_trans (le_max_right _ _) ((le_max_right 1 _).trans hk)
  let ref := refProblem μ t (h₀ / 100) k
  have hrq : ref.q = respTilt μ k t 0 := by simp [ref, refProblem, respTilt]
  have hrm : 1 ≤ ref.m := by
    have hk' : (0 : ℝ) < k := by exact_mod_cast (show 0 < k from (le_max_left 1 _).trans hk)
    change 0 < respLayers (h₀ / 100) k
    unfold respLayers
    exact Nat.ceil_pos.mpr (div_pos (Real.rpow_pos_of_pos (pow_pos hk' _) _) (pow_pos hk' _))
  have hrg (J : Cls) : (ref.grp J).Nonempty := by
    cases J <;> simp [ref, refProblem]
  have hx0 : |(0 : ℝ)| ≤ 1 := by simp
  apply ae_ae_admissibleCompletion_of_shellTest F μ t k h₀ pr c₁ uStar ε Cε lam Z D h r o ō ?_ hC T
  intro e
  cases e
  · exact (hLex k hkLex t ht x hx pr hq hm hgrp).and (hArr k hkArr t ht x hx pr hq hm hgrp)
  · exact (hLex k hkLex t ht 0 hx0 ref hrq hrm hrg).and
      (hArr k hkArr t ht 0 hx0 ref hrq hrm hrg)

end FPPCurvature
