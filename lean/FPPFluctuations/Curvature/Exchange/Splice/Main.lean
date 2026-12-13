module

public import FPPFluctuations.Curvature.Exchange.YDefs.Frame
import FPPFluctuations.Curvature.Exchange.Splice.Localization
import FPPFluctuations.Curvature.Exchange.Splice.FrameArrays
import FPPFluctuations.Curvature.Exchange.Splice.OriginalSlack
import FPPFluctuations.Curvature.Exchange.Splice.InnerRegion
import FPPFluctuations.Curvature.Exchange.Splice.WindowCuts
import FPPFluctuations.Curvature.Exchange.Splice.WindowRates
import FPPFluctuations.Curvature.Exchange.Splice.Windows
import FPPFluctuations.Curvature.Exchange.Splice.Scale
import FPPFluctuations.Curvature.Exchange.Splice.Height
import FPPFluctuations.Curvature.Exchange.Splice.FullWalk
import FPPFluctuations.Curvature.Exchange.Splice.RestorationBounds
import FPPFluctuations.Curvature.Exchange.Splice.FiniteCosts
import FPPFluctuations.Curvature.Exchange.Splice.RadiusTests
import FPPFluctuations.Curvature.Exchange.Upper.Finw10
import FPPFluctuations.Curvature.Exchange.Upper.Dyadic
import FPPFluctuations.Curvature.Exchange.Sep.Estimates
import FPPFluctuations.Curvature.Identity.Compact.Finw08
import FPPFluctuations.Curvature.Identity.Defs.Useful

/-! Localization and exact window identities in the matching frame (pl:4865–4916). -/

public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

namespace FPPCurvature

open CurvatureVariance FPPLattice SimpleGraph

/-- Conclusions (i)–(ii) of y:main, conditional on the row-forcing and restoration theorems. -/
theorem matchConclusionAt_of_frame_of_inputs
    (h_row_hit_of_useful : ∀ (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (_hU : UsefulLaw F) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (_hP : IsIIDWeights P F) (μ : PtNorm 1) (_hμ : IsTimeConstant P μ),
    ∀ c₁ uStar : ℝ, 0 < c₁ → 0 < uStar → uStar ≤ 1 / 4 → ∃ ε₀ : ℝ, 0 < ε₀ ∧
    ∀ ε : ℝ, 0 < ε → ε < ε₀ → ∀ Cε : ℝ, 0 < Cε → ∃ lam₀ : ℝ, 0 < lam₀ ∧
    ∀ lam : ℝ, 0 < lam → lam ≤ lam₀ →
    ∀ h₀ : ℝ, 0 < h₀ → h₀ < 1 / 10000 → ∀ Cpl Bpl : ℝ, 0 < Cpl → 0 < Bpl →
    ∀ Z : ℝ, 1 ≤ Z → ∀ D₁ : ℝ, 1 ≤ D₁ →
    ∃ C β C₂ : ℝ, 0 < C ∧ 0 < β ∧ 0 < C₂ ∧ ∃ D₀bar : ℝ, ∀ D₀ : ℝ, D₀bar ≤ D₀ → D₁ ≤ D₀ → ∃ Dbar : ℝ,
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
      let _err := C * (h + εv + ((k ^ 19 : ℕ) : ℝ) / r) ^ β * scaleR μ r t
      let Sstar := ∑ i, S i
      ∀ (J : Cls) (κ : OptionKind), κ.IsAdmissible (siteCell (respShift μ k t) oe.2) →
      ∀ W : OptionWalk (k ^ 19) (respShift μ k t) pe.m oe.1 κ,
        optionValue μ t (k ^ 19) (respShift μ k t) pe J (primaryField ω) (auxField ω) W ≤
          levelMin μ t (k ^ 19) pe J (primaryField (sampleOf e z)) +
            (((-Sstar + 1) * scaleR μ r t : ℝ) : EReal) →
        (∃ (l : Fin 2) (a₀ b₀ a₁ b₁ a₂ b₂ a₃ b₃ : ℕ), IsFrameDecomposition μ t k h₀ pr r o ō πw z S Hs εv box e f (primaryField ω) W l a₀ b₀ a₁ b₁ a₂ b₂ a₃ b₃) ∧
        ∀ (l : Fin 2) (a₀ b₀ a₁ b₁ a₂ b₂ a₃ b₃ : ℕ), IsFrameDecomposition μ t k h₀ pr r o ō πw z S Hs εv box e f (primaryField ω) W l a₀ b₀ a₁ b₁ a₂ b₂ a₃ b₃ →
          (∀ m : ℕ, b₁ ≤ m → m ≤ W.pre.length →
            |scaledY μ t (siteVertex (k ^ 19) (respShift μ k t) oe) r (W.pre.getVert m)| ≤ C₂) ∧
          (∀ v ∈ W.mid.support, |scaledY μ t (siteVertex (k ^ 19) (respShift μ k t) oe) r v| ≤ C₂) ∧
          (∀ m : ℕ, m ≤ a₂ →
            |scaledY μ t (siteVertex (k ^ 19) (respShift μ k t) oe) r (W.post.getVert m)| ≤ C₂))
    (h_restore_key_of_useful : ∀ (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (_hU : UsefulLaw F) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (_hP : IsIIDWeights P F) (μ : PtNorm 1) (_hμ : IsTimeConstant P μ),
    ∀ c₁ uStar : ℝ, 0 < c₁ → 0 < uStar → uStar ≤ 1 / 4 → ∃ ε₀ : ℝ, 0 < ε₀ ∧
    ∀ ε : ℝ, 0 < ε → ε < ε₀ → ∀ Cε : ℝ, 0 < Cε → ∃ lam₀ : ℝ, 0 < lam₀ ∧
    ∀ lam : ℝ, 0 < lam → lam ≤ lam₀ →
    ∀ h₀ : ℝ, 0 < h₀ → h₀ < 1 / 10000 → ∀ Cpl Bpl : ℝ, 0 < Cpl → 0 < Bpl →
    ∀ Z : ℝ, 1 ≤ Z → ∀ D₁ : ℝ, 1 ≤ D₁ → ∀ C₂ : ℝ, 0 < C₂ →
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
      let pf := pairProblem pr (refProblem μ t (h₀ / 100) k) f
      let oe := pairSite o ō e
      let of := pairSite o ō f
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
          (∀ m : ℕ, b₁ ≤ m → m ≤ W.pre.length →
            |scaledY μ t (siteVertex (k ^ 19) (respShift μ k t) oe) r (W.pre.getVert m)| ≤ C₂) ∧
          (∀ v ∈ W.mid.support, |scaledY μ t (siteVertex (k ^ 19) (respShift μ k t) oe) r v| ≤ C₂) ∧
          (∀ m : ℕ, m ≤ a₂ →
            |scaledY μ t (siteVertex (k ^ 19) (respShift μ k t) oe) r (W.post.getVert m)| ≤ C₂) →
        ∃ R : FullWalk (k ^ 19) pf.m,
          (∀ y : Edge 1, InBands (k ^ 19) r oe y →
            (y ∈ walkEdgeSet W.pre ∨ y ∈ walkEdgeSet W.post ↔
              edgeShift (siteShift (k ^ 19) (respShift μ k t) oe of) y ∈ walkEdgeSet R.walk)) ∧
          (∀ v ∈ R.walk.support, |scaledU (siteVertex (k ^ 19) (respShift μ k t) of) r v| ≤ 8 →
            |scaledY μ t (siteVertex (k ^ 19) (respShift μ k t) of) r v| ≤ D₀) ∧
          walkCutHeight (k ^ 19) ((of.1 : ℤ) - ⌊h * r / (k ^ 19 : ℕ)⌋₊) R.walk =
            W.cutHeight (oe.1 - ⌊h * r / (k ^ 19 : ℕ)⌋₊) + (of.2 - oe.2) * respShift μ k t ∧
          (∀ σ : ℤ, (σ = 1 ∨ σ = -1) →
            |scaledY μ t (siteVertex (k ^ 19) (respShift μ k t) of) r
                (cutPoint (k ^ 19) of.1 R.walk) -
              scaledY μ t (siteVertex (k ^ 19) (respShift μ k t) oe) r
                (cutSite (k ^ 19) ((oe.1 : ℤ) + σ * ⌊h * r / (k ^ 19 : ℕ)⌋₊)
                  (W.cutHeight ((oe.1 : ℤ) + σ * ⌊h * r / (k ^ 19 : ℕ)⌋₊).toNat))| ≤
              err / scaleR μ r t) ∧
          fullValue μ t (k ^ 19) pf (clsOf l) (primaryField (sampleOf f z)) R +
              levelMin μ t (k ^ 19) pe J (primaryField (sampleOf e z)) +
              (((if clsOf l = J then 0 else ξ / 2) * scaleR μ r t - err : ℝ) : EReal) ≤
            levelMin μ t (k ^ 19) pf (clsOf l) (primaryField (sampleOf f z)) +
              optionValue μ t (k ^ 19) (respShift μ k t) pe J (primaryField ω) (auxField ω) W +
              ((Sstar * scaleR μ r t : ℝ) : EReal))
    (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hU : UsefulLaw F) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) :
    ∀ c₁ uStar : ℝ, 0 < c₁ → 0 < uStar → uStar ≤ 1 / 4 → ∃ ε₀ : ℝ, 0 < ε₀ ∧
    ∀ ε : ℝ, 0 < ε → ε < ε₀ → ∀ Cε : ℝ, 0 < Cε → ∃ lam₀ : ℝ, 0 < lam₀ ∧
    ∀ lam : ℝ, 0 < lam → lam ≤ lam₀ →
    ∀ h₀ : ℝ, 0 < h₀ → h₀ < 1 / 10000 → ∀ B₀ : ℝ, 0 < B₀ → ∀ Cpl Bpl : ℝ, 0 < Cpl → 0 < Bpl →
    ∀ Z : ℝ, 1 ≤ Z → ∀ D₁ : ℝ, 1 ≤ D₁ →
 ∃ D₀bar : ℝ, ∀ D₀ : ℝ, D₀bar ≤ D₀ → D₁ ≤ D₀ → ∃ Dbar : ℝ,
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
      MatchConclusionAt μ t k h₀ B₀ pr D h b (∑ i, S i) r o ō z
        (completion (scaledBox t r (scaleW μ r t) h D (siteVertex (k ^ 19) (respShift μ k t) o))
          (siteShift (k ^ 19) (respShift μ k t) o ō) z' ζ) e f := by
  intro c₁ uStar hc₁ huStar huStar'
  obtain ⟨εL, hεL, hlocal⟩ := splice_localization_of_inputs upper_competitor_of_useful
    h_row_hit_of_useful h_restore_key_of_useful F hU P hP μ hμ c₁ uStar hc₁ huStar huStar'
  obtain ⟨εC, hεC, hcompact⟩ :=
    compact_and_short_of_shellZ_le F hU P hP μ hμ c₁ uStar hc₁ huStar huStar'
  obtain ⟨εU, hεU, hupper⟩ :=
    upper_competitor_of_useful F hU P hP μ hμ c₁ uStar hc₁ huStar huStar'
  obtain ⟨εH, hεH, hhit⟩ :=
    h_row_hit_of_useful F hU P hP μ hμ c₁ uStar hc₁ huStar huStar'
  obtain ⟨εR, hεR, hrestore⟩ :=
    h_restore_key_of_useful F hU P hP μ hμ c₁ uStar hc₁ huStar huStar'
  refine ⟨min (min εL εC) (min εU (min εH εR)),
    lt_min (lt_min hεL hεC) (lt_min hεU (lt_min hεH hεR)), ?_⟩
  intro ε hε hεbar Cε hCε
  have hεLC := lt_min_iff.mp (lt_min_iff.mp hεbar).1
  have hεUH := lt_min_iff.mp (lt_min_iff.mp hεbar).2
  have hεHR := lt_min_iff.mp hεUH.2
  obtain ⟨lamL, hlamL, hlocal⟩ := hlocal ε hε hεLC.1 Cε hCε
  obtain ⟨lamC, hlamC, hcompact⟩ := hcompact ε hε hεLC.2 Cε hCε
  obtain ⟨lamU, hlamU, hupper⟩ := hupper ε hε hεUH.1 Cε hCε
  obtain ⟨lamH, hlamH, hhit⟩ := hhit ε hε hεHR.1 Cε hCε
  obtain ⟨lamR, hlamR, hrestore⟩ := hrestore ε hε hεHR.2 Cε hCε
  refine ⟨min (min lamL lamC) (min lamU (min lamH lamR)),
    lt_min (lt_min hlamL hlamC) (lt_min hlamU (lt_min hlamH hlamR)), ?_⟩
  intro lam hlam hlam₀ h₀ hh₀ hh₀' B₀ hB₀ Cpl Bpl hCpl hBpl Z hZ D₁ hD₁
  have hlamLC := le_min_iff.mp (le_min_iff.mp hlam₀).1
  have hlamUH := le_min_iff.mp (le_min_iff.mp hlam₀).2
  have hlamHR := le_min_iff.mp hlamUH.2
  let B := max 4 D₁
  have hB : 4 ≤ B := le_max_left ..
  obtain ⟨CB, hCB, kC, hcompact⟩ := hcompact lam hlam hlamLC.2 B (by linarith only [hB])
  let K := CB * (1 + Z) ^ CB
  have hK : 0 < K :=
    mul_pos hCB (Real.rpow_pos_of_pos (by linarith only [hZ]) _)
  obtain ⟨DL, hlocal⟩ := hlocal lam hlam hlamLC.1 h₀ hh₀ hh₀' B₀ hB₀ Cpl Bpl hCpl hBpl Z hZ D₁ hD₁
  obtain ⟨C, β, hC, hβ, DU, hupper⟩ :=
    hupper lam hlam hlamUH.1 h₀ hh₀ hh₀' Cpl Bpl hCpl hBpl Z hZ D₁ hD₁
  obtain ⟨_, _, C₂, _, _, hC₂, DH, hhit⟩ :=
    hhit lam hlam hlamHR.1 h₀ hh₀ hh₀' Cpl Bpl hCpl hBpl Z hZ D₁ hD₁
  obtain ⟨Cr, βr, hCr, hβr, DR, hrestore⟩ :=
    hrestore lam hlam hlamHR.2 h₀ hh₀ hh₀' Cpl Bpl hCpl hBpl Z hZ D₁ hD₁ C₂ hC₂
  refine ⟨max DL (max DU (max DH DR)), ?_⟩
  intro D₀ hD₀ hD₀'
  have hD₀ := max_le_iff.mp hD₀
  have hUH := max_le_iff.mp hD₀.2
  have hHR := max_le_iff.mp hUH.2
  obtain ⟨DL, hlocal⟩ := hlocal D₀ hD₀.1 hD₀'
  obtain ⟨DU, hupper⟩ := hupper D₀ hUH.1 hD₀'
  obtain ⟨DH, hhit⟩ := hhit D₀ hHR.1 hD₀'
  obtain ⟨DR, hrestore⟩ := hrestore D₀ hHR.2 hD₀'
  refine ⟨max (max DL DU) (max (max DH DR) (4 * C₂ + 10)), ?_⟩
  intro D hDbar hD'
  have hLU := max_le_iff.mp (max_le_iff.mp hDbar).1
  have hHC := max_le_iff.mp (max_le_iff.mp hDbar).2
  have hHR := max_le_iff.mp hHC.1
  have hDC₂ : C₂ < D / 2 := by linarith only [hHC.2, hC₂]
  have hD₁D : D₁ ≤ D := by linarith only [hD', hD₀']
  have hD : 0 ≤ D := by linarith only [hD₁, hD₁D]
  obtain ⟨HL, hlocal⟩ := hlocal D hLU.1 hD'
  obtain ⟨HU, hupper⟩ := hupper D hLU.2 hD'
  obtain ⟨HH, hhit⟩ := hhit D hHR.1 hD'
  obtain ⟨HR, hrestore⟩ := hrestore D hHR.2 hD'
  refine ⟨max (max HL HU) (max HH HR), ?_⟩
  intro Hs hHs ξ hξ hξ₁
  have hLU := max_le_iff.mp (max_le_iff.mp hHs).1
  have hHR := max_le_iff.mp (max_le_iff.mp hHs).2
  obtain ⟨bL, hbL, hlocal⟩ := hlocal Hs hLU.1 ξ hξ hξ₁
  obtain ⟨bU, hbU, hupper⟩ := hupper Hs hLU.2 ξ hξ hξ₁
  obtain ⟨bH, hbH, hhit⟩ := hhit Hs hHR.1 ξ hξ hξ₁
  obtain ⟨bR, hbR, hrestore⟩ := hrestore Hs hHR.2 ξ hξ hξ₁
  obtain ⟨bE, hbE, herror⟩ := splice_error_thresholds hC hβ hCr hβr hξ
  obtain ⟨bC, hbC, hrate⟩ := splice_original_window_thresholds hK (by linarith only [hD₁]) hξ
  refine ⟨min (min bL bU) (min (min bH bR) (min bE bC)),
    lt_min (lt_min hbL hbU) (lt_min (lt_min hbH hbR) (lt_min hbE hbC)), ?_⟩
  intro b hb hbbar hb' ξ' hξ' hξ'₁
  have hbLU := le_min_iff.mp (le_min_iff.mp hbbar).1
  have hbHC := le_min_iff.mp (le_min_iff.mp hbbar).2
  have hbHR := le_min_iff.mp hbHC.1
  have hbEC := le_min_iff.mp hbHC.2
  obtain ⟨aL, haL, hlocal⟩ := hlocal b hb hbLU.1 hb' ξ' hξ' hξ'₁
  obtain ⟨aU, haU, hupper⟩ := hupper b hb hbLU.2 hb' ξ' hξ' hξ'₁
  obtain ⟨aH, haH, hhit⟩ := hhit b hb hbHR.1 hb' ξ' hξ' hξ'₁
  obtain ⟨aR, haR, hrestore⟩ := hrestore b hb hbHR.2 hb' ξ' hξ' hξ'₁
  obtain ⟨hbCost, herror⟩ := herror b hb hbEC.1
  obtain ⟨aE, haE, haE', herror⟩ := herror ξ' hξ'
  obtain ⟨u, hu, hu', hrate⟩ := hrate b hb hbEC.2
  let a := min (min aL aU) (min (min aH aR) (min aE u))
  have ha : 0 < a := lt_min (lt_min haL haU) (lt_min (lt_min haH haR) (lt_min haE hu))
  refine ⟨a, ha, ?_⟩
  intro h εv hh hhbar hh' hdyadic hεv hεvbar Smax
  have haLU := le_min_iff.mp (le_min_iff.mp (show a ≤ _ from le_rfl)).1
  have haHC := le_min_iff.mp (le_min_iff.mp (show a ≤ _ from le_rfl)).2
  have haHR := le_min_iff.mp haHC.1
  have haEC := le_min_iff.mp haHC.2
  obtain ⟨j, hj⟩ := hdyadic
  obtain ⟨kD, hkD⟩ := upper_mark_dyadic_offsets h₀ hh₀ hh₀' j
  obtain ⟨kN, hkN⟩ := upper_mark_dyadic_offsets h₀ hh₀ hh₀' 3
  obtain ⟨kL, hlocal⟩ := hlocal h εv hh (hhbar.trans haLU.1) hh' ⟨j, hj⟩ hεv (hεvbar.trans haLU.1) Smax
  obtain ⟨kU, hupper⟩ := hupper h εv hh (hhbar.trans haLU.2) hh' ⟨j, hj⟩ hεv (hεvbar.trans haLU.2) Smax
  obtain ⟨kH, hhit⟩ := hhit h εv hh (hhbar.trans haHR.1) hh' ⟨j, hj⟩ hεv (hεvbar.trans haHR.1) Smax
  obtain ⟨kR, hrestore⟩ := hrestore h εv hh (hhbar.trans haHR.2) hh' ⟨j, hj⟩ hεv (hεvbar.trans haHR.2) Smax
  obtain ⟨kE, hscale⟩ := eventually_atTop.mp
    (splice_mark_bounds F hU P hP μ hμ h₀ B₀ Cpl Bpl a hh₀ hh₀' hCpl ha)
  obtain ⟨kB, hmark⟩ := eventually_atTop.mp
    (sep_mark_window h₀ B a hh₀ hh₀' (by linarith only [hB]) ha)
  refine ⟨max (max (max kL kU) (max kH kR)) (max (max kD kN) (max (max kB kC) kE)), ?_⟩
  intro k hk t ht r hr x hx pr hpr hm hm' hgrp hsize horder hprice hzero o ho ō hō S box πw z z' ζ e f hS hF
  have hkA := max_le_iff.mp hk
  have hkLU := max_le_iff.mp (max_le_iff.mp hkA.1).1
  have hkHR := max_le_iff.mp (max_le_iff.mp hkA.1).2
  have hkDN := max_le_iff.mp (max_le_iff.mp hkA.2).1
  have hkBE := max_le_iff.mp (max_le_iff.mp hkA.2).2
  have hkBC := max_le_iff.mp hkBE.1
  have hloc := hlocal k hkLU.1 t ht r hr x hx pr hpr hm hm' hgrp hsize horder hprice hzero o ho ō hō S box πw z z' ζ e f hS hF
  have hU' := hupper k hkLU.2 t ht r hr x hx pr hpr hm hm' hgrp hsize horder hprice hzero o ho ō hō S box πw z z' ζ e f hS hF
  have hH' := hhit k hkHR.1 t ht r hr x hx pr hpr hm hm' hgrp hsize horder hprice hzero o ho ō hō S box πw z z' ζ e f hS hF
  have hR' := hrestore k hkHR.2 t ht r hr x hx pr hpr hm hm' hgrp hsize horder hprice hzero o ho ō hō S box πw z z' ζ e f hS hF
  refine ⟨hloc.1, hloc.2, ?_⟩
  let L : ℕ := k ^ 19
  let d := respShift μ k t
  let pb := pairProblem pr (refProblem μ t (h₀ / 100) k)
  let os := pairSite o ō
  let Q := scaleR μ r t
  let W := scaleW μ r t
  let A := siteShift L d o ō
  let Cbox := scaledBox t r W 1 D (siteVertex L d o)
  let Hbox := scaledBox t r W h D (siteVertex L d o)
  let ω := assignment Cbox A e f (completion Hbox A z' ζ)
  let τ := sampleOf f z
  let M := fun g J => levelMin μ t L (pb g) J (primaryField (sampleOf g z))
  let gain := (∑ i, S i) * Q
  let errU := C * (h + εv + (L : ℝ) / r) ^ β * Q
  let errR := Cr * (h + εv + (L : ℝ) / r) ^ βr * Q
  let errW := C * b ^ β * Q + errU
  let budgetE := fun J => M e J + ((-gain + errW : ℝ) : EReal)
  let budgetF := fun J => M f J + ((ξ * Q : ℝ) : EReal)
  obtain ⟨hk₂, hsc⟩ := hscale k hkBE.2
  obtain ⟨hQ, hWpos, _, hπslack, hπoffset, hratio, _⟩ := hsc t ht r hr
  obtain ⟨hLr, _, hBr, hsites⟩ := (hmark k hkBC.1).2 r hr
  have hL : 1 ≤ L := Nat.pow_pos (by omega : 0 < k)
  have hLpos : 0 < (L : ℝ) := by exact_mod_cast hL
  have hLr' : (L : ℝ) ≤ r := by simpa only [L, Nat.cast_pow] using hLr
  have hrpos : 0 < (r : ℝ) := hLpos.trans_le hLr'
  have ht' : |t| ≤ 5 / 4 := ht.trans (by norm_num)
  obtain ⟨_, q, _, hq⟩ := hkD k hkDN.1 r hr
  rw [← hj] at hq
  change h * r = (2 : ℝ) ^ q * (L : ℝ) at hq
  obtain ⟨_, m, _, hmN⟩ := hkN k hkDN.2 r hr
  let n : ℕ := 2 ^ m
  have hrs : (r : ℝ) = 8 * n * (L : ℝ) := by
    change (2 : ℝ)⁻¹ ^ 3 * r = (2 : ℝ) ^ m * (L : ℝ) at hmN
    rw [show ((2 : ℝ)⁻¹) ^ 3 = 1 / 8 by norm_num] at hmN
    change (r : ℝ) = 8 * ((2 ^ m : ℕ) : ℝ) * (L : ℝ)
    push_cast
    linarith only [hmN]
  have hrs' : (r : ℝ) = 2 * ((4 * n : ℕ) : ℝ) * (L : ℝ) := by push_cast; rw [hrs]; ring
  let s := ⌊h * r / (L : ℝ)⌋₊
  have hsd : s = 2 ^ q := by
    dsimp only [s]
    rw [hq, mul_div_cancel_right₀ _ hLpos.ne', ← show ((2 : ℕ) : ℝ) = 2 from rfl,
      ← Nat.cast_pow, Nat.floor_natCast]
  have hs₁ : 1 ≤ s := by rw [hsd]; exact Nat.pow_pos (by decide)
  have hsr : h * r = (s : ℝ) * L := by rw [hsd, Nat.cast_pow, Nat.cast_ofNat, hq]
  have hsn : s ≤ 2 * n := by
    have hh₁ : h ≤ 1 / 4 := by linarith only [hh']
    have hv := mul_le_mul_of_nonneg_right hh₁ hrpos.le
    rw [hsr, hrs] at hv
    have hh₂ : (s : ℝ) * L ≤ (2 * n : ℝ) * L := by linarith only [hv]
    exact_mod_cast le_of_mul_le_mul_right hh₂ hLpos
  have hsites' (g : Bool) : 8 * (r : ℝ) ≤ (os g).1 * (L : ℝ) ∧
      (os g).1 * (L : ℝ) + 8 * r ≤ (pb g).m * (L : ℝ) := by
    cases g
    · simpa only [L, Nat.cast_pow, os, pb, pairSite, pairProblem, Bool.false_eq_true, ite_false, ite_true, refProblem] using hsites _ _ o ho
    · simpa only [L, Nat.cast_pow, os, pb, pairSite, pairProblem, Bool.false_eq_true, ite_false, ite_true, refProblem] using hsites _ _ ō hō
  have hwc (g : Bool) := splice_window_cut_bounds (show 0 < L from hL) (os g)
    hLr' hh.le (hh'.le.trans (by norm_num)) hs₁ (hsites' g).1 (hsites' g).2
  have hsite (g : Bool) : (os g).1 < (pb g).m :=
    lt_of_lt_of_le (hwc g).2.2.1 (hwc g).2.2.2
  have hinner : 4 * n ≤ (os e).1 := by
    have hl := (hsites' e).1
    rw [hrs] at hl
    have hh₁ : ((4 * n : ℕ) : ℝ) * L ≤ (os e).1 * (L : ℝ) := by
      push_cast
      nlinarith only [hl, show 0 ≤ (n : ℝ) * L by positivity]
    exact_mod_cast le_of_mul_le_mul_right hh₁ hLpos
  let cut := fun (g right : Bool) => if right then (os g).1 + s else (os g).1 - s
  let win := fun (right : Bool) => windowHeights t L d o r h b W (if right then 1 else -1)
  let lift := fun (g : Bool) (y : ℤ) => y + if g then (ō.2 - o.2) * d else 0
  have hcut (g right : Bool) : 1 ≤ cut g right ∧ cut g right ≤ (pb g).m := by
    have hh := hwc g
    cases right <;> dsimp only [cut] <;> simp only [Bool.false_eq_true, ite_false, ite_true] <;> omega
  have hcutCast (g right : Bool) :
      (cut g right : ℤ) = (os g).1 + (if right then 1 else -1) * (s : ℤ) := by
    cases right
    · simp only [cut, Bool.false_eq_true, ite_false, neg_one_mul, ← sub_eq_add_neg]
      exact Int.ofNat_sub (by have := (hwc g).1; omega)
    · simp only [cut, ite_true, one_mul, Nat.cast_add]
  have hwin (g right : Bool) (y : ℤ) (hy : y ∈ win right) :
      lift g y ∈ windowHeights t L d (os g) r h b W (if right then 1 else -1) :=
    (splice_window_mem_pair t r h b W L d o ō g _ _).mpr ⟨y, hy, rfl⟩
  have hheight (g right : Bool) (y : ℤ) (hy : y ∈ win right) :
      |scaledY μ t (siteVertex L d (os g)) r (cutSite L (cut g right) (lift g y))| ≤ b := by
    rw [hcutCast]
    exact (splice_window_iff_scaledY μ t r h b L d (os g) _ _ hWpos).mp (hwin g right y hy)
  have hcutEq (g right : Bool) :
      (cut g right : ℤ) = (os g).1 - (s : ℤ) ∨ (cut g right : ℤ) = (os g).1 + (s : ℤ) := by
    cases right
    · exact Or.inl (by rw [hcutCast]; simp only [Bool.false_eq_true, ite_false, neg_one_mul, sub_eq_add_neg])
    · exact Or.inr (by rw [hcutCast]; simp only [ite_true, one_mul])
  have hnon (g : Bool) (J : Cls) := (hF.1.1 g).2.1 J
  have hM (g : Bool) (J : Cls) : M g J = ((M g J).toReal : EReal) :=
    (EReal.coe_toReal (hnon g J).2.2 (hnon g J).2.1).symm
  have hcenter := (hF.1.1 f).2.2.2.2.2.1
  obtain ⟨jR, hrR, hshare, _⟩ := (hF.1.1 f).2.2.2.2.2.2.2
  have hrρ : (r : ℝ) = ((2 ^ jR : ℕ) : ℝ) * L := by exact_mod_cast hrR
  have hratio' : (L : ℝ) / r ≤ a := by simpa only [L, Nat.cast_pow] using hratio
  have hratio₀ : 0 ≤ (L : ℝ) / r := div_nonneg hLpos.le hrpos.le
  obtain ⟨hmotion, hcompErr⟩ := hrate h ((L : ℝ) / r) hh.le (hhbar.trans haEC.2)
    hratio₀ (hratio'.trans haEC.2)
  have harg : h + εv + (L : ℝ) / r ≤ 3 * aE := by
    have hh₁ := hhbar.trans haEC.1
    have he₁ := hεvbar.trans haEC.1
    have hr₁ := hratio'.trans haEC.1
    linarith only [hh₁, he₁, hr₁]
  obtain ⟨hE, hR⟩ := herror _ (by positivity) harg
  have hηξ : min (min ξ ξ') (min b 1) / 20 ≤ ξ / 20 :=
    div_le_div_of_nonneg_right ((min_le_left ..).trans (min_le_left ..)) (by norm_num)
  have herrW : errW ≤ (ξ / 10 + ξ / 20) * Q := by
    dsimp only [errW, errU]
    rw [add_mul]
    exact add_le_add (mul_le_mul_of_nonneg_right hbCost hQ.le)
      (mul_le_mul_of_nonneg_right (hE.trans hηξ) hQ.le)
  have herrR : errR ≤ ξ / 20 * Q := mul_le_mul_of_nonneg_right (hR.trans hηξ) hQ.le
  have hbudget (J : Cls) :
      budgetE J ≤ M e J + (((-(∑ i, S i) + 1) * Q : ℝ) : EReal) := by
    apply add_le_add le_rfl (EReal.coe_le_coe_iff.mpr ?_)
    dsimp only [gain]
    have h := mul_le_mul_of_nonneg_right hξ₁ hQ.le
    linarith only [herrW, h, hQ]
  have hshell := sep_shellZ_le (show 0 < L from hL) hrpos μ t _ c₁ uStar ε Cε lam Z
    (os f) τ (hF.1.1 f).1
  have hcompact' := (hcompact k hkBC.2 t ht' r hLr hBr (os f).1 ((os f).2 * d)
    (primaryField τ) Z (by linarith only [hZ]) (by exact_mod_cast hshell)).1
  have hcompE (J : Cls) (right : Bool) (y : ℤ) (hy : y ∈ win right) :
      ∃ V : FullWalk L (pb e).m, walkCutHeight L (cut e right) V.walk = lift e y ∧
        fullValue μ t L (pb e) J (primaryField ω) V ≤ budgetE J := by
    have hσ : (if right then (1 : ℤ) else -1) = 1 ∨ (if right then (1 : ℤ) else -1) = -1 := by
      cases right
      · exact Or.inr rfl
      · exact Or.inl rfl
    obtain ⟨V, hV, hcost⟩ := (hU' J).2 _ hσ _ (hwin e right y hy)
    refine ⟨V, ?_, ?_⟩
    · rwa [hcutCast]
    · exact hcost.trans_eq (by dsimp only [budgetE, errW, errU, gain, M, ω]; congr 2; ring)
  have hcompF (J : Cls) (right : Bool) (y : ℤ) (hy : y ∈ win right) :
      ∃ V : FullWalk L (pb f).m, walkCutHeight L (cut f right) V.walk = lift f y ∧
        fullValue μ t L (pb f) J (primaryField τ) V ≤ budgetF J := by
    have hπ := (hF.2.1 f).1 J
    have hπcost : fullValue μ t L (pb f) J (primaryField τ) (πw f J) ≤
        M f J + ((u * Q : ℝ) : EReal) :=
      hπ.1.trans (add_le_add le_rfl (EReal.coe_le_coe_iff.mpr
        (hπslack.trans (mul_le_mul_of_nonneg_right haEC.2 hQ.le))))
    have hπY : |witY μ t L d (pb f) (os f) r (πw f) J (os f).1| ≤ u := by
      rw [witY, scaledY, abs_div, abs_of_pos hWpos, div_le_iff₀ hWpos]
      exact hπ.2.trans (hπoffset.trans (mul_le_mul_of_nonneg_right haEC.2 hWpos.le))
    exact splice_original_prescribed_slack μ t r D₁ B K b h ξ hL hrpos hQ hrs' hsr
      (pb f) (os f) (hsite f).le (hsites' f).1 (hsites' f).2 τ (πw f) J hcenter
      (kernelPrice_eq_tangentLine F hU P hP μ hμ t ht') (hnon f J).2.2 hu
      (hu'.trans (by norm_num)) hπcost hπY hmotion hcompErr hB (le_max_right ..)
      hb'.le (hh'.le.trans (by norm_num)) (hcutEq f right) _ (hheight f right y hy)
      (by simpa only [L, d, Nat.cast_pow, K, siteVertex, Int.cast_mul, Int.cast_natCast, Int.cast_sub] using hcompact')
  refine splice_arrays_of_tested_competitors μ t r h b D D₁ ξ D₀ hL hrpos hrρ hrs hWpos
    hD hD₁D o ō e f z z' ζ box hF.2.2.1 (pb e) (pb f) budgetE budgetF
    hsr hsn (by change s ≤ (os e).1; have := (hwc e).1; omega)
    (by change s ≤ (os f).1; have := (hwc f).1; omega)
    (hcut e) (hcut f) (fun i y hy => (hF.2.2.2.2.2.2.1 i y hy).1)
    hF.2.2.2.2.2.2.2 (hF.2.2.2.2.1 e f).2.2 (hF.1.2.2 f) hshare hcompE hcompF ?_ ?_
  · intro J V hcost
    let Jc := problemCls J
    obtain ⟨U, hUcost, _, _, hUd⟩ :=
      splice_exists_ordinary_option_with_darts (d := d) hL μ t (pb e) Jc
        (primaryField ω) (auxField ω) (hsite e) V
    have hEU : optionValue μ t L d (pb e) Jc (primaryField ω) (auxField ω) U ≤ budgetE Jc :=
      hUcost.le.trans hcost
    obtain ⟨v, hV, hv⟩ := splice_optionValue_coe_of_le μ t (pb e) Jc
      (primaryField ω) (auxField ω) U (hEU.trans_eq (by rw [show budgetE Jc =
        M e Jc + ((-gain + errW : ℝ) : EReal) from rfl, hM e Jc, ← EReal.coe_add]))
    have hexcess : v - ((M e Jc).toReal - gain) ≤ errW := by linarith only [hv]
    have hbound := hEU.trans (hbudget Jc)
    have hadm : OptionKind.IsAdmissible (siteCell d (os e).2) ⟨none, false, false⟩ := Or.inl ⟨rfl, rfl⟩
    obtain ⟨⟨l, a₀, b₀, a₁, b₁, a₂, b₂, a₃, b₃, hdec⟩, hbounds⟩ := hH' Jc _ hadm U hbound
    have hbounds := hbounds l a₀ b₀ a₁ b₁ a₂ b₂ a₃ b₃ hdec
    obtain ⟨R, hband, hRrange, _, _, hkey⟩ :=
      hR' Jc _ hadm U hbound l a₀ b₀ a₁ b₁ a₂ b₂ a₃ b₃ hdec hbounds
    change fullValue μ t L (pb f) (clsOf l) (primaryField τ) R + M e Jc +
      (((if clsOf l = Jc then 0 else ξ / 2) * Q - errR : ℝ) : EReal) ≤
      M f (clsOf l) + optionValue μ t L d (pb e) Jc (primaryField ω) (auxField ω) U + (gain : EReal) at hkey
    rw [hM e Jc] at hkey
    have hξQ := mul_pos hξ hQ
    have hsmall : v - ((M e Jc).toReal - gain) + errR < ξ / 2 * Q := by
      linarith only [hexcess, herrW, herrR, hξQ]
    obtain ⟨hl, hRcost⟩ := (splice_restore_class_slack hL μ t (pb f) Jc (clsOf l)
      (primaryField τ) R hQ.le hξ.le hV (hM f (clsOf l)) hkey).2 hsmall
    rw [hl] at hRcost
    have hRcost' : fullValue μ t L (pb f) Jc (primaryField τ) R ≤ budgetF Jc := by
      refine hRcost.trans (add_le_add le_rfl (EReal.coe_le_coe_iff.mpr ?_))
      linarith only [hexcess, herrW, herrR, hξQ]
    have hRstart := sep_start_mem_of_slack μ t (pb f) Jc (primaryField τ) R _ (hnon f Jc).2.2 hRcost'
    refine ⟨U, R, hUd, hband, splice_isPassTestWalk_of_slack F hU P hP μ hμ t ht' hL (pb f) J
      ⟨_, hRstart⟩ (primaryField τ) (siteVertex L d (os f)) hrρ hrpos hWpos R hRstart hRcost' hRrange, ?_⟩
    have hdec₁ := hdec.2.2.2.1
    have hdec₂ := hdec.2.2.2.2.1
    intro edge hedge hlo hhi
    exact splice_assignment_inner_height μ t r C₂ D hL hrs' hWpos hDC₂ (os e) hinner V U hUd
      hdec₁.1 hdec₁.2.1 hdec₂.1 hdec₂.2.1 hdec₁.2.2.1 hdec₂.2.2.1
      hbounds.1 hbounds.2.1 hbounds.2.2 hedge hlo hhi
  · intro J right y hy V hV hcost
    have hY := hheight f right y hy
    have hUg := (splice_comparison_cuts hLpos hrpos hrs' hsr
      (hh'.le.trans (by norm_num)) (os f) (hsites' f).1 (hsites' f).2 (hcutEq f right)).2.2.2.2.2.1
    have hU₀ : |scaledU (siteVertex L d (os f)) r (cutSite L (cut f right) (lift f y))| ≤ 1 / 16 := by
      rw [sep_scaledU_cutSite]
      exact hUg.trans hh'.le
    have hY₀ : |scaledY μ t (siteVertex L d (os f)) r (cutSite L (cut f right) (lift f y))| ≤ 1 :=
      hY.trans (hb'.le.trans (by norm_num))
    have hV₁ := hcost.trans (add_le_add le_rfl
      (EReal.coe_le_coe_iff.mpr (mul_le_of_le_one_left hQ.le hξ₁)))
    have hrange := splice_test_range_at_cut μ t r D₁ D₁ hL (pb f) (os f) τ hcenter le_rfl
      (problemCls J) V (hcut f right).2 hV₁ (hV.symm ▸ hU₀) (hV.symm ▸ hY₀)
    have hstart := sep_start_mem_of_slack μ t (pb f) (problemCls J) (primaryField τ) V _
      (hnon f _).2.2 hcost
    exact ⟨splice_isPassTestWalk_of_slack F hU P hP μ hμ t ht' hL (pb f) J ⟨_, hstart⟩
      (primaryField τ) (siteVertex L d (os f)) hrρ hrpos hWpos V hstart hcost
      (fun v hv hu => (hrange v hv hu).trans hD₀'), hrange⟩

end FPPCurvature
