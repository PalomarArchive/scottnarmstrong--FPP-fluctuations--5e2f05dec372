module

public import FPPFluctuations.Curvature.Exchange.YDefs.Frame
public import FPPFluctuations.Curvature.Found.Useful.Defs
import FPPFluctuations.Curvature.Exchange.Restore.Budget
import FPPFluctuations.Curvature.Exchange.Restore.FrameCosts
import FPPFluctuations.Curvature.Exchange.Restore.Pasted
import FPPFluctuations.Curvature.Exchange.Outside.Comparison
import FPPFluctuations.Curvature.Exchange.Sep.Walks
import FPPFluctuations.Curvature.Exchange.Restore.Cuts
import FPPFluctuations.Curvature.Exchange.Sep.Finw09
import FPPFluctuations.Curvature.Exchange.Sep.Estimates
import FPPFluctuations.Curvature.Exchange.Sep.Scale
import FPPFluctuations.Curvature.Identity.Compact.Finw08
import FPPFluctuations.Curvature.Natural.Swap.Finw08
import FPPFluctuations.Curvature.Identity.Defs.Useful
import Mathlib.Tactic.Linarith

/-! Uniform budgets for the unpriced option core of a competitive frame. -/

public section

namespace FPPCurvature

open MeasureTheory ProbabilityTheory Filter Set CurvatureVariance FPPLattice
open scoped NNReal ENNReal Topology

/-- The exterior and row bounds for a competitive option give a uniform upper bound for
the unpriced core, in physical cost units. The exterior bound is the published conditional input. -/
theorem restore_option_core_budget_of_inputs
    (h_outside_bounds_of_useful : ∀ (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (_hU : UsefulLaw F) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (_hP : IsIIDWeights P F) (μ : PtNorm 1) (_hμ : IsTimeConstant P μ),
    ∀ c₁ uStar : ℝ, 0 < c₁ → 0 < uStar → uStar ≤ 1 / 4 → ∃ ε₀ : ℝ, 0 < ε₀ ∧
    ∀ ε : ℝ, 0 < ε → ε < ε₀ → ∀ Cε : ℝ, 0 < Cε → ∃ lam₀ : ℝ, 0 < lam₀ ∧
    ∀ lam : ℝ, 0 < lam → lam ≤ lam₀ →
    ∀ h₀ : ℝ, 0 < h₀ → h₀ < 1 / 10000 → ∀ Cpl Bpl : ℝ, 0 < Cpl → 0 < Bpl →
    ∀ Z : ℝ, 1 ≤ Z → ∀ D₁ : ℝ, 1 ≤ D₁ →
    ∃ C β : ℝ, 0 < C ∧ 0 < β ∧ ∃ D₀bar : ℝ, ∀ D₀ : ℝ, D₀bar ≤ D₀ → D₁ ≤ D₀ → ∃ Dbar : ℝ,
    ∀ D : ℝ, Dbar ≤ D → D₀ + 2 ≤ D → ∃ Hbar : ℝ, ∀ Hs : ℝ, Hbar ≤ Hs →
    ∀ ξ : ℝ, 0 < ξ → ξ ≤ 1 → ∃ bbar : ℝ, 0 < bbar ∧ ∀ b : ℝ, 0 < b → b ≤ bbar → b < 1 / 4 →
    ∀ ξ' : ℝ, 0 < ξ' → ξ' ≤ 1 → ∃ hbar : ℝ, 0 < hbar ∧ ∀ h εv : ℝ, 0 < h → h ≤ hbar →
    h < 1 / 16 → (∃ j : ℕ, h = (2 : ℝ)⁻¹ ^ j) → 0 < εv → εv ≤ hbar → ∀ Smax : ℝ, ∃ k₀ : ℕ, ∀ k : ℕ, k₀ ≤ k →
    ∀ t : ℝ, |t| ≤ 1 → ∀ r ∈ markRadii h₀ k, ∀ x : ℝ, |x| ≤ 1 → ∀ pr : LayerProblem,
      pr.q = respTilt μ k t x →
      respLayers (h₀ / 100) k ≤ pr.m → pr.m < 2 * respLayers (h₀ / 100) k →
      (∀ J, (pr.grp J).Nonempty) →
      (∀ J, ∀ y ∈ pr.grp J, |(y : ℝ)| ≤ ((k : ℝ) ^ 20) ^ (h₀ / 20000) * scaleW μ ((k : ℝ) ^ 20) t) →
      (∀ y ∈ pr.grp .A, ∀ y' ∈ pr.grp .B,
        ((k : ℝ) ^ 20) ^ (-(h₀ / 20000)) * scaleW μ ((k : ℝ) ^ 20) t ≤ (y' : ℝ) - y) →
      (∀ J, ∀ y ∈ pr.grp J, 0 ≤ pr.price J y) → (∀ J, ∃ y ∈ pr.grp J, pr.price J y = 0) →
    ∀ o ∈ siteSet h₀ (k ^ 20) (k ^ 19) (respShift μ k t) pr.m,
    ∀ ō ∈ siteSet h₀ (k ^ 20) (k ^ 19) (respShift μ k t) (respLayers (h₀ / 100) k),
    ∀ (S : Fin 4 → ℝ) (box : Fin 4 → Set (Vertex 1))
      (πw : (g : Bool) → Cls → FullWalk (k ^ 19) (pairProblem pr (refProblem μ t (h₀ / 100) k) g).m)
      (z z' ζ : PairSample) (e f : Bool),
      (∀ i, 10 * Hs ≤ S i ∧ S i ≤ Smax) →
      MatchFrame μ t k h₀ pr c₁ uStar ε Cε lam Z Cpl Bpl D₁ D₀ D ξ ξ' b h S Hs εv box r o ō πw z z' ζ
        e f →
      let pe := pairProblem pr (refProblem μ t (h₀ / 100) k) e
      let _pf := pairProblem pr (refProblem μ t (h₀ / 100) k) f
      let oe := pairSite o ō e
      let _of := pairSite o ō f
      let ω := assignment (scaledBox t r (scaleW μ r t) 1 D (siteVertex (k ^ 19) (respShift μ k t) o))
        (siteShift (k ^ 19) (respShift μ k t) o ō) e f
        (completion (scaledBox t r (scaleW μ r t) h D (siteVertex (k ^ 19) (respShift μ k t) o))
          (siteShift (k ^ 19) (respShift μ k t) o ō) z' ζ)
      let err := C * (h + εv + ((k ^ 19 : ℕ) : ℝ) / r) ^ β * scaleR μ r t
      let Sstar := ∑ i, S i
      ∀ (J : Cls) (κ : OptionKind), κ.IsAdmissible (siteCell (respShift μ k t) oe.2) →
      ∀ W : OptionWalk (k ^ 19) (respShift μ k t) pe.m oe.1 κ,
        optionValue μ t (k ^ 19) (respShift μ k t) pe J (primaryField ω) (auxField ω) W ≤
          levelMin μ t (k ^ 19) pe J (primaryField (sampleOf e z)) +
            (((-Sstar + 1) * scaleR μ r t : ℝ) : EReal) →
        ∀ (l : Fin 2) (a₀ b₀ a₁ b₁ a₂ b₂ a₃ b₃ : ℕ), IsFrameDecomposition μ t k h₀ pr r o ō πw z S Hs εv box e f (primaryField ω) W l a₀ b₀ a₁ b₁ a₂ b₂ a₃ b₃ →
          witX μ t (k ^ 19) pe oe (sampleOf e z) (πw e) (clsOf l)
              (scaledCut (k ^ 19) r oe (-2)) +
              (if clsOf l = J then 0 else ξ / 2) * scaleR μ r t - err ≤
            optPrefix μ t (k ^ 19) (respShift μ k t) pe J (primaryField ω) W a₀ -
              ((levelMin μ t (k ^ 19) pe J (primaryField (sampleOf e z))).toReal -
                witC0 μ t (k ^ 19) pe oe (sampleOf e z) (πw e)) ∧
          witZ μ t (k ^ 19) pe oe (sampleOf e z) (πw e) .A (scaledCut (k ^ 19) r oe 2) - err ≤
            optSuffix μ t (k ^ 19) (respShift μ k t) pe (primaryField ω) W b₃ -
              witC0 μ t (k ^ 19) pe oe (sampleOf e z) (πw e))
    (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hU : UsefulLaw F) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) :
    ∀ c₁ uStar : ℝ, 0 < c₁ → 0 < uStar → uStar ≤ 1 / 4 → ∃ ε₀ : ℝ, 0 < ε₀ ∧
    ∀ ε : ℝ, 0 < ε → ε < ε₀ → ∀ Cε : ℝ, 0 < Cε → ∃ lam₀ : ℝ, 0 < lam₀ ∧
    ∀ lam : ℝ, 0 < lam → lam ≤ lam₀ →
    ∀ h₀ : ℝ, 0 < h₀ → h₀ < 1 / 10000 → ∀ Cpl Bpl : ℝ, 0 < Cpl → 0 < Bpl →
    ∀ Z : ℝ, 1 ≤ Z → ∀ D₁ : ℝ, 1 ≤ D₁ →
    ∃ C β : ℝ, 0 < C ∧ 0 < β ∧ ∃ D₀bar : ℝ, ∀ D₀ : ℝ, D₀bar ≤ D₀ → D₁ ≤ D₀ → ∃ Dbar : ℝ,
    ∀ D : ℝ, Dbar ≤ D → D₀ + 2 ≤ D → ∃ Hbar : ℝ, ∀ Hs : ℝ, Hbar ≤ Hs →
    ∀ ξ : ℝ, 0 < ξ → ξ ≤ 1 → ∃ bbar : ℝ, 0 < bbar ∧ ∀ b : ℝ, 0 < b → b ≤ bbar → b < 1 / 4 →
    ∀ ξ' : ℝ, 0 < ξ' → ξ' ≤ 1 → ∃ hbar : ℝ, 0 < hbar ∧ ∀ h εv : ℝ, 0 < h → h ≤ hbar →
    h < 1 / 16 → (∃ j : ℕ, h = (2 : ℝ)⁻¹ ^ j) → 0 < εv → εv ≤ hbar → ∀ Smax : ℝ, ∃ k₀ : ℕ, ∀ k : ℕ, k₀ ≤ k →
    ∀ t : ℝ, |t| ≤ 1 → ∀ r ∈ markRadii h₀ k, ∀ x : ℝ, |x| ≤ 1 → ∀ pr : LayerProblem,
      pr.q = respTilt μ k t x →
      respLayers (h₀ / 100) k ≤ pr.m → pr.m < 2 * respLayers (h₀ / 100) k →
      (∀ J, (pr.grp J).Nonempty) →
      (∀ J, ∀ y ∈ pr.grp J, |(y : ℝ)| ≤ ((k : ℝ) ^ 20) ^ (h₀ / 20000) * scaleW μ ((k : ℝ) ^ 20) t) →
      (∀ y ∈ pr.grp .A, ∀ y' ∈ pr.grp .B,
        ((k : ℝ) ^ 20) ^ (-(h₀ / 20000)) * scaleW μ ((k : ℝ) ^ 20) t ≤ (y' : ℝ) - y) →
      (∀ J, ∀ y ∈ pr.grp J, 0 ≤ pr.price J y) → (∀ J, ∃ y ∈ pr.grp J, pr.price J y = 0) →
    ∀ o ∈ siteSet h₀ (k ^ 20) (k ^ 19) (respShift μ k t) pr.m,
    ∀ ō ∈ siteSet h₀ (k ^ 20) (k ^ 19) (respShift μ k t) (respLayers (h₀ / 100) k),
    ∀ (S : Fin 4 → ℝ) (box : Fin 4 → Set (Vertex 1))
      (πw : (g : Bool) → Cls → FullWalk (k ^ 19) (pairProblem pr (refProblem μ t (h₀ / 100) k) g).m)
      (z z' ζ : PairSample) (e f : Bool),
      (∀ i, 10 * Hs ≤ S i ∧ S i ≤ Smax) →
      MatchFrame μ t k h₀ pr c₁ uStar ε Cε lam Z Cpl Bpl D₁ D₀ D ξ ξ' b h S Hs εv box r o ō πw z z' ζ
        e f →
      let pe := pairProblem pr (refProblem μ t (h₀ / 100) k) e
      let oe := pairSite o ō e
      let ω := assignment (scaledBox t r (scaleW μ r t) 1 D (siteVertex (k ^ 19) (respShift μ k t) o))
        (siteShift (k ^ 19) (respShift μ k t) o ō) e f
        (completion (scaledBox t r (scaleW μ r t) h D (siteVertex (k ^ 19) (respShift μ k t) o))
          (siteShift (k ^ 19) (respShift μ k t) o ō) z' ζ)
      let Sstar := ∑ i, S i
      ∀ (J : Cls) (κ : OptionKind), κ.IsAdmissible (siteCell (respShift μ k t) oe.2) →
      ∀ W : OptionWalk (k ^ 19) (respShift μ k t) pe.m oe.1 κ,
        optionValue μ t (k ^ 19) (respShift μ k t) pe J (primaryField ω) (auxField ω) W ≤
          levelMin μ t (k ^ 19) pe J (primaryField (sampleOf e z)) +
            (((-Sstar + 1) * scaleR μ r t : ℝ) : EReal) →
        ∀ (l : Fin 2) (a₀ b₀ a₁ b₁ a₂ b₂ a₃ b₃ : ℕ), IsFrameDecomposition μ t k h₀ pr r o ō πw z S Hs εv box e f (primaryField ω) W l a₀ b₀ a₁ b₁ a₂ b₂ a₃ b₃ →
        kernelCost μ t (primaryField ω) (W.pre.drop b₁) +
          kernelCost μ t (κ.field (k ^ 19) t (respShift μ k t) oe.1 (primaryField ω) (auxField ω)) W.mid +
          kernelCost μ t (primaryField ω) (W.post.take a₂) ≤ C * scaleR μ r t := by
  intro c₁ uStar hc₁ huStar hu
  obtain ⟨εo, hεo, hout⟩ := h_outside_bounds_of_useful F hU P hP μ hμ c₁ uStar hc₁ huStar hu
  obtain ⟨εc, hεc, hcpt⟩ := compact_and_short_of_shellZ_le F hU P hP μ hμ c₁ uStar hc₁ huStar hu
  obtain ⟨εw, hεw, hwit⟩ := witness_bounds_of_useful F hU P hP μ hμ c₁ uStar hc₁ huStar hu
  refine ⟨min (min εo εc) εw, lt_min (lt_min hεo hεc) hεw, ?_⟩
  intro ε hε hε' Cε hCε
  obtain ⟨ho, hc⟩ := lt_min_iff.mp (lt_min_iff.mp hε').1
  have hw := (lt_min_iff.mp hε').2
  obtain ⟨lo, hlo, hout⟩ := hout ε hε ho Cε hCε
  obtain ⟨lc, hlc, hcpt⟩ := hcpt ε hε hc Cε hCε
  obtain ⟨lw, hlw, hwit⟩ := hwit ε hε hw Cε hCε
  refine ⟨min (min lo lc) lw, lt_min (lt_min hlo hlc) hlw, ?_⟩
  intro lam hlam hlam' h₀ hh₀ hh₀' Cpl Bpl hCpl hBpl Z hZ D₁ hD₁
  obtain ⟨hlo', hlc'⟩ := le_min_iff.mp (le_min_iff.mp hlam').1
  have hlw' := (le_min_iff.mp hlam').2
  obtain ⟨Co, βo, hCo, hβo, Do, hout⟩ :=
    hout lam hlam hlo' h₀ hh₀ hh₀' Cpl Bpl hCpl hBpl Z hZ D₁ hD₁
  obtain ⟨K₀, hK₀, hwit⟩ := hwit lam hlam hlw' h₀ hh₀ hh₀' Z hZ D₁ hD₁
  obtain ⟨kw, hwit⟩ := hwit Cpl Bpl hCpl hBpl
  let K := max 1 K₀
  let B := max 20 (K + 2)
  have hK : 1 ≤ K := le_max_left ..
  have hB : 2 ≤ B := (by norm_num : (2 : ℝ) ≤ 20).trans (le_max_left ..)
  obtain ⟨Cb, hCb, kc, hcpt₀⟩ := hcpt lam hlam hlc' B hB
  let Cst := Cb * (1 + Z) ^ Cb
  have hCst : 0 < Cst := by dsimp [Cst]; positivity
  let M := 100 * (1 + K + Cst)
  let C := 6 + 2 * K
  have hM : 0 < M := by dsimp [M]; positivity
  have hC : 0 < C := by dsimp [C]; positivity
  refine ⟨C, βo, hC, hβo, Do, ?_⟩
  intro D₀ hD₀ hD₁₀
  obtain ⟨Do', hout⟩ := hout D₀ hD₀ hD₁₀
  refine ⟨Do', ?_⟩
  intro D hD hD'
  obtain ⟨Hbar, hout⟩ := hout D hD hD'
  refine ⟨Hbar, ?_⟩
  intro Hs hHs ξ hξ hξ'
  obtain ⟨bbar, hbbar, hout⟩ := hout Hs hHs ξ hξ hξ'
  refine ⟨bbar, hbbar, ?_⟩
  intro b hb hb' hbq ξ' hξ'₀ hξ'₁
  obtain ⟨hbar, hhbar, hout⟩ := hout b hb hb' hbq ξ' hξ'₀ hξ'₁
  obtain ⟨η, hη, hη', hηpow⟩ := sep_small_power (C := M) hM (by norm_num : (0 : ℝ) < 1 / 2)
  let ηo := (1 / Co) ^ (1 / βo) / 3
  have hηo : 0 < ηo := by dsimp [ηo]; positivity
  refine ⟨min hbar (min η ηo), lt_min hhbar (lt_min hη hηo), ?_⟩
  intro h εv hh hh' hh16 hdyad hεv hεv' Smax
  have hho := hh'.trans (min_le_left ..)
  have heo := hεv'.trans (min_le_left ..)
  have hhη := hh'.trans ((min_le_right ..).trans (min_le_left ..))
  have heη := hεv'.trans ((min_le_right ..).trans (min_le_left ..))
  obtain ⟨ko, hout⟩ := hout h εv hh hho hh16 hdyad hεv heo Smax
  obtain ⟨j, hj⟩ := hdyad
  obtain ⟨kd, hd⟩ := restore_mark_dyadic_offsets h₀ hh₀ hh₀' j
  obtain ⟨kwin, hwin⟩ := eventually_atTop.1
    (sep_mark_window h₀ B (min h (min η ηo)) hh₀ hh₀'
      (zero_lt_two.trans_le hB) (lt_min hh (lt_min hη hηo)))
  obtain ⟨cg, hcg, hg⟩ := scaleR_growth F hU P hP μ hμ 1 le_rfl
  have hg' (t : ℝ) (ht : |t| ≤ 1) (l s : ℝ) (hl : 1 ≤ l) (hls : l ≤ s) :
      cg * (s / l) ^ (1 / 10 : ℝ) * scaleR μ l t ≤ scaleR μ s t ∧
        cg * s ^ (1 / 4 : ℝ) ≤ scaleR μ s t :=
    ⟨(hg t ht l s hl hls).1, (hg t ht l s hl hls).2.2⟩
  obtain ⟨kp, hp⟩ := eventually_atTop.1
    (sep_mark_polylog μ h₀ Cpl Bpl h cg hh₀ hh₀' hCpl hh hcg hg')
  refine ⟨max (max kw kc) (max ko (max kd (max kwin kp))), ?_⟩
  intro k hk t ht r hr x hx pr hq hm₁ hm₂ hgroups hheight hspacing hprices hzeros
    o ho ō hō S box πw z z' ζ e f hS hF
  dsimp only
  intro J κ hκ W hcomp l a₀ b₀ a₁ b₁ a₂ b₂ a₃ b₃ hdecomp
  have hout' := hout k (by omega) t ht r hr x hx pr hq hm₁ hm₂ hgroups hheight hspacing hprices hzeros
    o ho ō hō S box πw z z' ζ e f hS hF J κ hκ W hcomp l a₀ b₀ a₁ b₁ a₂ b₂ a₃ b₃ hdecomp
  have ⟨hk₂, hwin'⟩ := hwin k (by omega)
  obtain ⟨hLr, hratio, hrN, hsites⟩ := hwin' r hr
  have ⟨hQ, hW, hslack, hoffset⟩ := hp k (by omega) t ht r hr
  obtain ⟨s, q, hrs, rhs⟩ := hd k (by omega) r hr
  have hdyadic : h * r = (2 : ℝ) ^ q * (k ^ 19 : ℕ) := by simpa only [hj] using rhs
  have ht' : |t| ≤ 5 / 4 := ht.trans (by norm_num)
  have htangent := kernelPrice_eq_tangentLine F hU P hP μ hμ t ht'
  let L : ℕ := k ^ 19
  let d := respShift μ k t
  let SiteOf := pairSite o ō
  let ProblemOf := pairProblem pr (refProblem μ t (h₀ / 100) k)
  let oe := SiteOf e
  let of := SiteOf f
  let pe := ProblemOf e
  let pf := ProblemOf f
  let Q := scaleR μ r t
  let N := 4 * ((k : ℝ) ^ 20) ^ (101 / 100 : ℝ)
  let Cbox := scaledBox t r (scaleW μ r t) 1 D (siteVertex L d o)
  let Hbox := scaledBox t r (scaleW μ r t) h D (siteVertex L d o)
  let aShift := siteShift L d o ō
  let Znew := completion Hbox aShift z' ζ
  let changed := assignment Cbox aShift e f Znew
  let old := assignment Cbox aShift e f z
  let mod := κ.field L t d oe.1 (primaryField changed) (auxField changed)
  let σ : ℤ := 2 ^ q
  let field : Config 1 := fun v => if layerOf L v = oe.1 then mod v
    else if (oe.1 : ℤ) - σ ≤ layerOf L v ∧ layerOf L v < oe.1 + σ
      then primaryField changed v else primaryField old v
  let U := scaledU (siteVertex L d oe) r
  let Y := scaledY μ t (siteVertex L d oe) r
  let δ := h + εv + (L : ℝ) / r
  let Eo := Co * δ ^ βo * Q
  let E := Cst * (2 * εv + (L : ℝ) / r) ^ (1 / 20 : ℝ) * Q
  let Pn := (if clsOf l = J then 0 else ξ / 2) * Q
  have hL : 1 ≤ L := by dsimp [L]; exact Nat.one_le_pow _ _ (by omega)
  have hL₀ : (0 : ℝ) < L := by exact_mod_cast hL
  have hrL : (L : ℝ) ≤ r := by simpa only [L, Nat.cast_pow] using hLr
  have hr₀ : (0 : ℝ) < r := hL₀.trans_le hrL
  have hs₀ : 0 < s := by
    by_contra! h
    have hz : s = 0 := by omega
    rw [hz, Nat.cast_zero, mul_zero, zero_mul] at hrs
    exact hr₀.ne' hrs
  have hdyadic' : h * r = (σ : ℝ) * (k ^ 19 : ℕ) := by
    simpa only [σ, Int.cast_pow, Int.cast_ofNat] using hdyadic
  have hfield : shellZ μ t (((oe.2 * d : ℤ) : ℝ) - t * ((oe.1 : ℝ) * L))
      L N c₁ uStar ε Cε lam oe.1 r field ≤ ENNReal.ofReal Z :=
    restore_option_shellZ_le μ t L d N c₁ uStar ε Cε lam Z r h oe q old changed hL₀ hr₀ hdyadic
      (hF.1.2.1 e f) (hF.2.2.2.2.1 e f).1 κ hκ
  have hfield' : shellZ μ t (((oe.2 * d : ℤ) : ℝ) - t * ((oe.1 : ℤ) * (k ^ 19)))
      L N c₁ uStar ε Cε lam oe.1 r field ≤ ENNReal.ofReal Z := by
    simpa only [Int.cast_natCast, L, Nat.cast_pow] using hfield
  obtain ⟨_, _, hshort⟩ := hcpt₀ k (by omega) t ht' r hLr hrN oe.1 (oe.2 * d) field Z
    (zero_le_one.trans hZ) hfield'
  have hsite (g : Bool) : SiteOf g ∈ siteSet h₀ (k ^ 20) L d (ProblemOf g).m := by
    cases g
    · exact ho
    · exact hō
  have hsize (g : Bool) : respLayers (h₀ / 100) k ≤ (ProblemOf g).m ∧
      (ProblemOf g).m < 2 * respLayers (h₀ / 100) k := by
    cases g
    · exact ⟨hm₁, hm₂⟩
    · have hpos : 0 < respLayers (h₀ / 100) k := by
        have hmem := (Finset.mem_filter.mp hō).2.2.1
        omega
      exact ⟨le_rfl, by change respLayers (h₀ / 100) k < _; omega⟩
  have hratio' : (L : ℝ) / r ≤ min h (min η ηo) := by
    simpa only [L, Nat.cast_pow] using hratio
  have hsmall : (L : ℝ) / r ≤ η := (le_min_iff.mp (le_min_iff.mp hratio').2).1
  have htCut (g : Bool) (u : ℝ) (hu : |u| ≤ 2) :
      |(((scaledCut L r (SiteOf g) u - (SiteOf g).1 : ℤ) : ℝ) * L)| ≤ 3 * r := by
    have hcut := sep_scaledCut_bounds hL (SiteOf g) hr₀ u
    have hh : |(((scaledCut L r (SiteOf g) u - (SiteOf g).1 : ℤ) : ℝ) * L) / r| ≤ 3 :=
      abs_le.mpr ⟨by linarith only [hcut.1, (abs_le.mp hu).1, hsmall, hη'],
        by linarith only [hcut.2, (abs_le.mp hu).2]⟩
    rwa [abs_div, abs_of_pos hr₀, div_le_iff₀ hr₀] at hh
  have hw (g : Bool) (J : Cls) (u : ℝ) (hu : |u| ≤ 2) :=
    hwit k (by omega) t ht r hr (ProblemOf g) (hsize g).1 (hsize g).2
      (SiteOf g) (hsite g) D₀ ξ ξ' b (sampleOf g z) (πw g) (hF.1.1 g) (hF.2.1 g)
      J (scaledCut L r (SiteOf g) u) (htCut g u hu)
  have hy (g : Bool) (J : Cls) (u : ℝ) (hu : |u| ≤ 2) :
      |witY μ t L d (ProblemOf g) (SiteOf g) r (πw g) J (scaledCut L r (SiteOf g) u)| ≤ K := by
    have hX := div_nonneg
      (abs_nonneg (witX μ t L (ProblemOf g) (SiteOf g) (sampleOf g z) (πw g) J
        (scaledCut L r (SiteOf g) u))) hQ.le
    have hZ := div_nonneg
      (abs_nonneg (witZ μ t L (ProblemOf g) (SiteOf g) (sampleOf g z) (πw g) J
        (scaledCut L r (SiteOf g) u))) hQ.le
    exact (by linarith only [hw g J u hu, hX, hZ] : _ ≤ K₀).trans (le_max_right ..)
  have heε : 2 * εv ≤ 1 := by linarith only [heη, hη']
  have heK : εv + 2 * K * (2 * εv) ≤ 1 := by
    have hp := Real.rpow_le_rpow hεv.le (show εv ≤ 3 * η by linarith only [heη, hη])
      (by norm_num : (0 : ℝ) ≤ 1 / 20)
    have hle : εv ≤ εv ^ (1 / 20 : ℝ) := by
      conv_lhs => rw [← Real.rpow_one εv]
      exact Real.rpow_le_rpow_of_exponent_ge' hεv.le (by linarith only [heε]) (by norm_num) (by norm_num)
    have hM' : 1 + 4 * K ≤ M := by dsimp [M]; linarith only [hK, hCst]
    have hprod := mul_le_mul hM' (hle.trans hp) hεv.le hM.le
    linarith only [hprod, hηpow]
  have hB_K : K + 1 ≤ B := (by linarith : K + 1 ≤ K + 2).trans
    (le_max_right ..)
  obtain ⟨hjoin, hcostPre, hcostMid, hcostPost⟩ :=
    restore_frame_pasted_costs hF hL (by linarith) hdyadic' s hs₀ hrs κ W l a₀ b₀ a₁ b₁ a₂ b₂ a₃ b₃
      htangent K B Cst hK hB_K hB hεv.le heε heK hdecomp
      (hy e (clsOf l) (-2) (by norm_num)) (hy f (clsOf l) (-1 / 2) (by norm_num))
      (hy f .A (1 / 2) (by norm_num)) (hy e .A 2 (by norm_num))
      (fun a b x y p hp hx hy hU => by
        simpa only [Nat.cast_pow] using (hshort a b x y p hp hx hy).2 (2 * εv) heε hU)
  have hXe := hw f (clsOf l) (-1 / 2) (by norm_num)
  have hZe := hw f .A (1 / 2) (by norm_num)
  have hXlb : -(K * Q) ≤ witX μ t L pf of (sampleOf f z) (πw f) (clsOf l)
      (scaledCut L r of (-1 / 2)) := by
    have hh : |witX μ t L pf of (sampleOf f z) (πw f) (clsOf l)
        (scaledCut L r of (-1 / 2))| / Q ≤ K := by
      have hz := div_nonneg
        (abs_nonneg (witZ μ t L pf of (sampleOf f z) (πw f) (clsOf l)
          (scaledCut L r of (-1 / 2)))) hQ.le
      exact (by linarith only [hXe, hz, abs_nonneg (witY μ t L d pf of r (πw f) (clsOf l)
        (scaledCut L r of (-1 / 2)))] : _ ≤ K₀).trans (le_max_right ..)
    exact (abs_le.mp ((div_le_iff₀ hQ).mp hh)).1
  have hZlb : -(K * Q) ≤ witZ μ t L pf of (sampleOf f z) (πw f) .A
      (scaledCut L r of (1 / 2)) := by
    have hh : |witZ μ t L pf of (sampleOf f z) (πw f) .A
        (scaledCut L r of (1 / 2))| / Q ≤ K := by
      have hx := div_nonneg
        (abs_nonneg (witX μ t L pf of (sampleOf f z) (πw f) .A
          (scaledCut L r of (1 / 2)))) hQ.le
      exact (by linarith only [hZe, hx, abs_nonneg (witY μ t L d pf of r (πw f) .A
        (scaledCut L r of (1 / 2)))] : _ ≤ K₀).trans (le_max_right ..)
    exact (abs_le.mp ((div_le_iff₀ hQ).mp hh)).1
  have hMe₀ := ((hF.1.1 e).2.1 J).2.1
  have hMe₁ := ((hF.1.1 e).2.1 J).2.2
  have hWstart : W.y₀ ∈ pe.grp J :=
    outside_option_start_mem μ t pe J (primaryField changed) (auxField changed) W
      (EReal.add_lt_top hMe₁ (EReal.coe_ne_top _)).ne hcomp
  have hδ₀ : 0 ≤ δ := by dsimp [δ]; positivity
  have hδo : δ ≤ 3 * ηo := by
    have h₁ := hh'.trans ((min_le_right ..).trans (min_le_right ..))
    have h₂ := hεv'.trans ((min_le_right ..).trans (min_le_right ..))
    have h₃ := hratio'.trans ((min_le_right ..).trans (min_le_right ..))
    dsimp [δ]
    linarith only [h₁, h₂, h₃]
  have hEo : Eo ≤ Q := by
    have hp := Real.rpow_le_rpow hδ₀ hδo hβo.le
    have hηo' : Co * (3 * ηo) ^ βo = 1 := by
      rw [show 3 * ηo = (1 / Co) ^ (1 / βo) by dsimp [ηo]; ring]
      rw [← Real.rpow_mul (by positivity : 0 ≤ 1 / Co),
        one_div_mul_cancel hβo.ne', Real.rpow_one, mul_one_div_cancel hCo.ne']
    exact mul_le_of_le_one_left hQ.le
      ((mul_le_mul_of_nonneg_left hp hCo.le).trans_eq hηo')
  have hE : E ≤ (1 / 2) * Q := by
    have hp := Real.rpow_le_rpow (by positivity : 0 ≤ 2 * εv + (L : ℝ) / r)
      (show 2 * εv + (L : ℝ) / r ≤ 3 * η by linarith only [heη, hsmall])
      (by norm_num : (0 : ℝ) ≤ 1 / 20)
    have hCstM : Cst ≤ M := by dsimp [M]; linarith only [hK, hCst]
    exact mul_le_mul_of_nonneg_right
      ((mul_le_mul hCstM hp (by positivity) hM.le).trans hηpow) hQ.le
  have hcore := restore_frame_core_budget (primaryField changed) (auxField changed) J W hdecomp
    htangent hQ Pn Eo (2 * E) (K * Q) hWstart hMe₀ hMe₁ hcomp hout'.1 hout'.2 hjoin hXlb hZlb
  have hP₀ : 0 ≤ Pn := by dsimp [Pn]; split <;> positivity
  have hcost0 : kernelCost μ t field (W.pre.drop b₁) + kernelCost μ t field W.mid +
      kernelCost μ t field (W.post.take a₂) ≤ (6 + 2 * K) * Q := by
    rw [hcostPre, hcostMid, hcostPost] at hcore
    have hεQ := mul_le_mul_of_nonneg_right (show 4 * εv ≤ 2 by linarith only [heε]) hQ.le
    linarith only [hcore, hP₀, hEo, hE, hεQ]
  change kernelCost μ t (primaryField changed) (W.pre.drop b₁) + kernelCost μ t mod W.mid +
    kernelCost μ t (primaryField changed) (W.post.take a₂) ≤ C * Q
  rw [hcostPre, hcostMid, hcostPost]
  exact hcost0

end FPPCurvature
