module

public import FPPFluctuations.Curvature.Exchange.YDefs.Frame
import FPPFluctuations.Curvature.Exchange.Sep.Estimates
import FPPFluctuations.Curvature.Exchange.Sep.Scale
import FPPFluctuations.Curvature.Identity.Defs.Useful
import FPPFluctuations.Curvature.Identity.Compact.Scales
import FPPFluctuations.Curvature.Exchange.Upper.Refilled
import FPPFluctuations.Curvature.Exchange.Upper.CutControl
import FPPFluctuations.Curvature.Exchange.Upper.AnalyticSides
import FPPFluctuations.Curvature.Approach.Defs.API
import FPPFluctuations.Curvature.Exchange.Upper.Error
import FPPFluctuations.Curvature.Exchange.Upper.Annulus
import FPPFluctuations.Curvature.Exchange.Upper.Windows
import FPPFluctuations.Curvature.Exchange.Upper.Exterior
import FPPFluctuations.Curvature.Exchange.Upper.FrameAssembly
import FPPFluctuations.Curvature.Exchange.Upper.Assembly
import FPPFluctuations.Curvature.Exchange.Upper.Anchors
import FPPFluctuations.Curvature.Exchange.Upper.Dyadic
import FPPFluctuations.Curvature.Exchange.Upper.HoleTests
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Tactic.Linarith

/-! Scheduling the analytic inputs for the exchange upper competitor. -/

public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

namespace FPPCurvature

open CurvatureVariance FPPLattice

/-- **y:upper** (pl:4786–4805), conditional on the compactness, joined tests, and scale inputs.
The four prescribed crossings are joined across the completed hole, optionally through a given
site of either window. -/
theorem upper_competitor_of_useful_of_inputs
    (h_compact_and_short_of_shellZ_le : ∀ (F : Measure ℝ≥0) [IsProbabilityMeasure F]
        (_hU : UsefulLaw F) (P : Measure (Config 1)) [IsProbabilityMeasure P] (_hP : IsIIDWeights P F)
        (μ : PtNorm 1) (_hμ : IsTimeConstant P μ),
        ∀ c₁ uStar : ℝ, 0 < c₁ → 0 < uStar → uStar ≤ 1 / 4 → ∃ ε₀ : ℝ, 0 < ε₀ ∧
        ∀ ε : ℝ, 0 < ε → ε < ε₀ → ∀ Cε : ℝ, 0 < Cε → ∃ lam₀ : ℝ, 0 < lam₀ ∧
        ∀ lam : ℝ, 0 < lam → lam ≤ lam₀ → ∀ B : ℝ, 2 ≤ B → ∃ CB : ℝ, 0 < CB ∧ ∃ k₀ : ℕ,
        ∀ k : ℕ, k₀ ≤ k → ∀ t : ℝ, |t| ≤ 5 / 4 → ∀ r : ℝ, ((k : ℝ) ^ 19) ≤ r →
          r ≤ (4 * ((k : ℝ) ^ 20) ^ (101 / 100 : ℝ)) / (2 * B) → ∀ (i₀ y₀ : ℤ) (ω : Config 1) (Z : ℝ), 0 ≤ Z →
          shellZ μ t (y₀ - t * (i₀ * (k ^ 19))) ((k ^ 19)) ((4 * ((k : ℝ) ^ 20) ^ (101 / 100 : ℝ))) c₁ uStar ε Cε lam i₀ r ω ≤
            ENNReal.ofReal Z →
          let o := cutSite ((k ^ 19)) i₀ y₀
          let Cst := CB * (1 + Z) ^ CB
          let InSq := fun x : Vertex 1 => |scaledU o r x| ≤ B ∧ |scaledY μ t o r x| ≤ B
          -- (1) minimum costs between cuts, and their continuity in the transverse endpoints
          (∀ i j y w : ℤ, InSq (cutSite ((k ^ 19)) i y) → InSq (cutSite ((k ^ 19)) j w) →
            1 / B ≤ ((j - i) * (k ^ 19) : ℝ) / r →
              (∃ S : ℝ, cutReduced μ t ((k ^ 19)) ω i j y w = (S : EReal) ∧
                |S| ≤ Cst * scaleR μ r t) ∧
              (∀ y' w' : ℤ, InSq (cutSite ((k ^ 19)) i y') → InSq (cutSite ((k ^ 19)) j w') →
                ∀ v : ℝ, v ≤ 1 →
                  |scaledY μ t o r (cutSite ((k ^ 19)) i y') - scaledY μ t o r (cutSite ((k ^ 19)) i y)| ≤ v →
                  |scaledY μ t o r (cutSite ((k ^ 19)) j w') - scaledY μ t o r (cutSite ((k ^ 19)) j w)| ≤ v →
                  ∀ S S' : ℝ, cutReduced μ t ((k ^ 19)) ω i j y w = (S : EReal) →
                    cutReduced μ t ((k ^ 19)) ω i j y' w' = (S' : EReal) →
                    |S' - S| ≤ Cst * (v + (k ^ 19) / r) ^ (1 / 20 : ℝ) * scaleR μ r t)) ∧
          -- (2) walks of scaled cost at most `B`: heights, subwalk costs, motion
          (∀ (a b : ℤ) (x y : Vertex 1) (π : (latticeGraph 1).Walk x y), IsLayeredWalk ((k ^ 19)) a b π →
            InSq x → InSq y → reducedCost μ t (deriv (slopeCost μ) t) ω π ≤ B * scaleR μ r t →
              (∀ v ∈ π.support, |scaledY μ t o r v| ≤ Cst) ∧
              (∀ i j : ℕ, i ≤ j → j ≤ π.length →
                |segmentReduced μ t ω π i j| ≤ Cst * scaleR μ r t) ∧
              (∀ i j : ℕ, i ≤ π.length → j ≤ π.length → ∀ v : ℝ, v ≤ 1 →
                |scaledU o r (π.getVert j) - scaledU o r (π.getVert i)| ≤ v →
                  |scaledY μ t o r (π.getVert j) - scaledY μ t o r (π.getVert i)| ≤
                    Cst * (v + (k ^ 19) / r) ^ (1 / 20 : ℝ))) ∧
          -- (l:short) lower bounds on walks between sites of the square
          (∀ (a b : ℤ) (x y : Vertex 1) (π : (latticeGraph 1).Walk x y), IsLayeredWalk ((k ^ 19)) a b π →
            InSq x → InSq y →
              -(Cst * scaleR μ r t) ≤ reducedCost μ t (deriv (slopeCost μ) t) ω π ∧
              ∀ v : ℝ, v ≤ 1 → |scaledU o r y - scaledU o r x| ≤ v →
                -(Cst * (v + (k ^ 19) / r) ^ (1 / 20 : ℝ) * scaleR μ r t) ≤
                  reducedCost μ t (deriv (slopeCost μ) t) ω π))
    (h_joinedTests_of_shellZ_le : ∀ (F : Measure ℝ≥0) [IsProbabilityMeasure F]
        (_hU : UsefulLaw F) (P : Measure (Config 1)) [IsProbabilityMeasure P] (_hP : IsIIDWeights P F)
        (μ : PtNorm 1) (_hμ : IsTimeConstant P μ),
        ∀ c₁ uStar : ℝ, 0 < c₁ → 0 < uStar → uStar ≤ 1 / 4 →
        ∀ γ ε' : ℝ, 0 < γ → γ < 1 / 40 → 0 < ε' → ε' < 1 / 10 → ∃ ε₁ : ℝ, 0 < ε₁ ∧
        ∀ ε : ℝ, 0 < ε → ε < ε₁ → ∀ Cε : ℝ, 0 < Cε → ∃ lam₀ : ℝ, 0 < lam₀ ∧
        ∀ lam : ℝ, 0 < lam → lam ≤ lam₀ → ∃ c₂ C : ℝ, 0 < c₂ ∧ 0 < C ∧ ∃ k₀ : ℕ,
        ∀ k : ℕ, k₀ ≤ k → ∀ t : ℝ, |t| ≤ 5 / 4 → ∀ (i₀ y₀ : ℤ) (ω : Config 1) (r Z : ℝ),
          ((k : ℝ) ^ 19) ≤ r → r ≤ (4 * ((k : ℝ) ^ 20) ^ (101 / 100 : ℝ)) → 0 ≤ Z →
          shellZ μ t (y₀ - t * (i₀ * (k ^ 19))) ((k ^ 19)) ((4 * ((k : ℝ) ^ 20) ^ (101 / 100 : ℝ))) c₁ uStar ε Cε lam i₀ r ω ≤
            ENNReal.ofReal Z →
          ∀ s : ℝ, ((k : ℝ) ^ 19) ≤ s → s ≤ (4 * ((k : ℝ) ^ 20) ^ (101 / 100 : ℝ)) →
            TestsWithError μ t ((k ^ 19)) (i₀ - ⌊s / (k ^ 19)⌋₊) (i₀ + ⌊s / (k ^ 19)⌋₊) (2 * s) c₂
              (uStar / 2) ε'
              (fun l x y => C * (Z + Real.log (profileH μ t (y₀ - t * (i₀ * (k ^ 19))) s x y)) ^ C *
                chiRatio s r ^ γ * (1 + s / l) ^ γ * scaleR μ l t) ω)
    (h_profileE_profileK_bounds_of_useful : ∀ (F : Measure ℝ≥0) [IsProbabilityMeasure F] (_hU : UsefulLaw F)
        (P : Measure (Config 1)) [IsProbabilityMeasure P] (_hP : IsIIDWeights P F)
        (μ : PtNorm 1) (_hμ : IsTimeConstant P μ),
        ∃ p₀ p₁ c C u₀ : ℝ, 1 < p₀ ∧ p₀ ≤ p₁ ∧ 0 < c ∧ 0 < C ∧ 0 < u₀ ∧
          ∀ t : ℝ, |t| ≤ 5 / 4 → ∀ s : ℝ, 1 ≤ s →
            (∀ B : ℝ, 1 ≤ B → B * scaleU μ s t ≤ u₀ →
              c * B ^ p₀ * scaleR μ s t ≤ profileE μ t s B ∧
              profileE μ t s B ≤ C * B ^ p₁ * scaleR μ s t) ∧
            (∀ y : ℝ, 0 ≤ profileK μ t s y ∧
              profileK μ t s y ≤ C * (1 + |y| / scaleW μ s t) ^ p₁ * scaleR μ s t))
    (h_scaleR_growth : ∀ (F : Measure ℝ≥0) [IsProbabilityMeasure F]
        (_hF : UsefulLaw F) (P : Measure (Config 1)) [IsProbabilityMeasure P] (_hP : IsIIDWeights P F)
        (μ : PtNorm 1) (_hμ : IsTimeConstant P μ) (K : ℝ) (_hK : 1 ≤ K),
        ∃ c : ℝ, 0 < c ∧ ∀ t : ℝ, |t| ≤ K → ∀ r s : ℝ, 1 ≤ r → r ≤ s →
          c * (s / r) ^ (1 / 10 : ℝ) * scaleR μ r t ≤ scaleR μ s t ∧
          scaleR μ s t ≤ Real.sqrt (s / r) * scaleR μ r t ∧
          c * s ^ (1 / 4 : ℝ) ≤ scaleR μ s t)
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
      let _pf := pairProblem pr (refProblem μ t (h₀ / 100) k) f
      let oe := pairSite o ō e
      let _of := pairSite o ō f
      let ω := assignment (scaledBox t r (scaleW μ r t) 1 D (siteVertex (k ^ 19) (respShift μ k t) o))
        (siteShift (k ^ 19) (respShift μ k t) o ō) e f
        (completion (scaledBox t r (scaleW μ r t) h D (siteVertex (k ^ 19) (respShift μ k t) o))
          (siteShift (k ^ 19) (respShift μ k t) o ō) z' ζ)
      let err := C * (h + εv + ((k ^ 19 : ℕ) : ℝ) / r) ^ β * scaleR μ r t
      let Sstar := ∑ i, S i
      ∀ J : Cls,
        (∃ W : FullWalk (k ^ 19) pe.m, fullValue μ t (k ^ 19) pe J (primaryField ω) W ≤
          levelMin μ t (k ^ 19) pe J (primaryField (sampleOf e z)) +
            ((-(Sstar * scaleR μ r t) + err : ℝ) : EReal)) ∧
        ∀ σ : ℤ, (σ = 1 ∨ σ = -1) →
          ∀ w ∈ windowHeights t (k ^ 19) (respShift μ k t) oe r h b (scaleW μ r t) σ,
          ∃ W : FullWalk (k ^ 19) pe.m,
            walkCutHeight (k ^ 19) ((oe.1 : ℤ) + σ * ⌊h * r / (k ^ 19 : ℕ)⌋₊) W.walk = w ∧
            fullValue μ t (k ^ 19) pe J (primaryField ω) W ≤
              levelMin μ t (k ^ 19) pe J (primaryField (sampleOf e z)) +
                ((-(Sstar * scaleR μ r t) + C * b ^ β * scaleR μ r t + err : ℝ) : EReal) := by
  intro c₁ uStar hc₁ huStar huStar'
  let γ : ℝ := 1 / 100
  let ε' : ℝ := 1 / 20
  obtain ⟨εC, hεC, hc⟩ :=
    h_compact_and_short_of_shellZ_le F hU P hP μ hμ c₁ uStar hc₁ huStar huStar'
  obtain ⟨εJ, hεJ, hj⟩ :=
    h_joinedTests_of_shellZ_le F hU P hP μ hμ c₁ uStar hc₁ huStar huStar'
      γ ε' (by norm_num [γ]) (by norm_num [γ]) (by norm_num [ε']) (by norm_num [ε'])
  obtain ⟨cQ, hcQ, hg⟩ := h_scaleR_growth F hU P hP μ hμ (5 / 4) (by norm_num)
  obtain ⟨p₀, p₁, cK, CK, u₀, hp₀, hp₁, _, hCK, _, hprofile⟩ :=
    h_profileE_profileK_bounds_of_useful F hU P hP μ hμ
  obtain ⟨K, hK, hscale⟩ := compact_scaleR_upper (D := 2) hcQ
  refine ⟨min εC εJ, lt_min hεC hεJ, ?_⟩
  intro ε hε hε₀ Cε hCε
  obtain ⟨lamC, hlamC, hc⟩ := hc ε hε (hε₀.trans_le (min_le_left ..)) Cε hCε
  obtain ⟨lamJ, hlamJ, hj⟩ := hj ε hε (hε₀.trans_le (min_le_right ..)) Cε hCε
  refine ⟨min lamC lamJ, lt_min hlamC hlamJ, ?_⟩
  intro lam hlam hlam₀
  obtain ⟨c₂, CJ, _, hCJ, kJ, hj⟩ := hj lam hlam (hlam₀.trans (min_le_right ..))
  let p : ℝ := 1 / 20
  let β : ℝ := 1 / 400
  intro h₀ hh₀ hh₀' Cpl Bpl hCpl _ Z hZ D₁ hD₁
  let B₀ := D₁ + 8
  have hB₀ : 2 ≤ B₀ := by dsimp [B₀]; linarith
  obtain ⟨CB₀, hCB₀, kC₀, hc₀⟩ := hc lam hlam (hlam₀.trans (min_le_left ..)) B₀ hB₀
  let T₀ := CB₀ * (1 + Z) ^ CB₀
  have hT₀ : 0 < T₀ := by dsimp [T₀]; positivity
  let B₁ := B₀ + T₀ + 2
  have hB₁ : 2 ≤ B₁ := by dsimp [B₁]; linarith
  obtain ⟨CB₁, hCB₁, kC₁, hc₁⟩ := hc lam hlam (hlam₀.trans (min_le_left ..)) B₁ hB₁
  let T₁ := CB₁ * (1 + Z) ^ CB₁
  have hT₁ : 0 < T₁ := by dsimp [T₁]; positivity
  obtain ⟨Bshort, hBshort, hshortUp⟩ :=
    upper_refilled_connector_of_joined Z CJ γ K CK p₁ (by linarith) hCJ
      (by norm_num [γ]) (by norm_num [γ]) hK hCK (by linarith)
  let C := 20 + 4 * T₀ + 4 * Bshort + 10 * T₀ * (2 : ℝ) ^ p * (D₁ + 4) ^ p
  have hC : 0 < C := by dsimp [C]; positivity
  refine ⟨C, β, hC, by norm_num [β], D₁, ?_⟩
  intro D₀ _ _
  refine ⟨T₁ + 2, ?_⟩
  intro D hD _ 
  refine ⟨1, ?_⟩
  intro Hs _ ξ _ _
  refine ⟨1 / 8, by norm_num, ?_⟩
  intro b hb hb' _ ξ' _ _
  obtain ⟨η, hη, hη', hηPow⟩ :=
    sep_small_power (C := D₁ + 4) (e := 1 / 8) (by positivity) (by norm_num)
  refine ⟨η, hη, ?_⟩
  intro h εv hh hhη hh' ⟨j, hjh⟩ hεv hεvη Smax
  obtain ⟨kD, hkD⟩ := upper_mark_dyadic_offsets h₀ hh₀ hh₀' j
  have hwin := sep_mark_window h₀ B₁ η hh₀ hh₀' (by positivity) hη
  have hpoly := sep_mark_polylog μ h₀ Cpl Bpl h cQ hh₀ hh₀' hCpl hh hcQ
    (fun t ht l s hl hls => ⟨(hg t (ht.trans (by norm_num)) l s hl hls).1,
      (hg t (ht.trans (by norm_num)) l s hl hls).2.2⟩)
  obtain ⟨k₀, hk₀⟩ := eventually_atTop.mp (hwin.and hpoly)
  have hpWide : ∀ᶠ k : ℕ in atTop, max 1 h⁻¹ / cQ ≤ (k : ℝ) ^ (1 / 4 : ℝ) :=
    ((tendsto_rpow_atTop (by norm_num : (0 : ℝ) < 1 / 4)).comp
      tendsto_natCast_atTop_atTop).eventually_ge_atTop _
  have hsWide : ∀ᶠ k : ℕ in atTop, 2 / uStar ≤ (k : ℝ) :=
    tendsto_natCast_atTop_atTop.eventually_ge_atTop _
  obtain ⟨kW, hkW⟩ := eventually_atTop.mp (hpWide.and hsWide)
  refine ⟨max (max k₀ (max kD (max kJ (max kC₀ kC₁)))) kW, ?_⟩
  intro k hk' t ht r hr x hx pr hpr hm hm' hgrp hsize horder hprice hzero o ho ō hō S box πw z z' ζ e f hS hF
  have hk := (le_max_left ..).trans hk'
  obtain ⟨hkWp, hkWs⟩ := hkW k ((le_max_right ..).trans hk')
  let L : ℕ := k ^ 19
  let d := respShift μ k t
  let N := 4 * ((k : ℝ) ^ 20) ^ (101 / 100 : ℝ)
  let pb := pairProblem pr (refProblem μ t (h₀ / 100) k)
  let os := pairSite o ō
  let original := fun g => primaryField (sampleOf g z)
  let Q := scaleR μ r t
  let W := scaleW μ r t
  let loc := fun g => siteVertex L d (os g)
  let A := siteShift L d o ō
  let region := scaledBox t r W 1 D (loc false)
  let hole := scaledBox t r W h D (loc false)
  let completed := assignment region A e f (completion hole A z' ζ)
  let Pn := Cpl * Real.log ((k : ℝ) ^ 20) ^ Bpl
  let ρ := Pn * scaleR μ L t
  let ρW := Pn * scaleW μ L t
  let cut := fun g u => scaledCut L r (os g) u
  let Y := fun g J c => witY μ t L d (pb g) (os g) r (πw g) J c
  let X := fun g J c => witX μ t L (pb g) (os g) (sampleOf g z) (πw g) J c
  let Zs := fun g J c => witZ μ t L (pb g) (os g) (sampleOf g z) (πw g) J c
  have ht' : |t| ≤ 5 / 4 := ht.trans (by norm_num)
  have hk₀' : k₀ ≤ k := (le_max_left ..).trans hk
  have hkD' : kD ≤ k := (le_max_left ..).trans ((le_max_right ..).trans hk)
  have hkJ : kJ ≤ k := (le_max_left ..).trans
    ((le_max_right ..).trans ((le_max_right ..).trans hk))
  have hkC₀ : kC₀ ≤ k := (le_max_left ..).trans
    ((le_max_right ..).trans ((le_max_right ..).trans ((le_max_right ..).trans hk)))
  have hkC₁ : kC₁ ≤ k := (le_max_right ..).trans
    ((le_max_right ..).trans ((le_max_right ..).trans ((le_max_right ..).trans hk)))
  obtain ⟨⟨hk₂, hmark⟩, hpolyAt⟩ := hk₀ k hk₀'
  obtain ⟨hLr, hratio, hrN, hsite⟩ := hmark r hr
  obtain ⟨hQ, hW, hρ, hρW⟩ := hpolyAt t ht r hr
  have hL₂ : 2 ≤ L := hk₂.trans (Nat.le_self_pow (by decide) k)
  have hL : 1 ≤ L := by omega
  have hLR : (0 : ℝ) < L := by exact_mod_cast (show 0 < L by omega)
  have hLr' : (L : ℝ) ≤ r := by simpa only [L, Nat.cast_pow] using hLr
  have hr' : (0 : ℝ) < r := hLR.trans_le hLr'
  have hkL : (k : ℝ) ≤ L := by exact_mod_cast (Nat.le_self_pow (by decide : 19 ≠ 0) k)
  have hWL (l : ℝ) (hl : (L : ℝ) ≤ l) : max 1 h⁻¹ ≤ scaleW μ l t := by
    have hl₁ : 1 ≤ l := (by exact_mod_cast hL : (1 : ℝ) ≤ L).trans hl
    have hg₁ := (hg t ht' l l hl₁ le_rfl).2.2
    have hpow := hkWp.trans (Real.rpow_le_rpow (Nat.cast_nonneg k) (hkL.trans hl) (by norm_num))
    have hlow : max 1 h⁻¹ ≤ scaleR μ l t :=
      ((div_le_iff₀ hcQ).mp hpow).trans (by simpa only [mul_comm] using hg₁)
    exact hlow.trans (by
      change scaleR μ l t ≤ scaleR μ l t ^ 2
      have h := (le_max_left (1 : ℝ) h⁻¹).trans hlow
      nlinarith only [mul_le_mul_of_nonneg_right h (show 0 ≤ scaleR μ l t by linarith)])
  have hRound : 1 / W ≤ h := by
    have hl := (le_max_right (1 : ℝ) h⁻¹).trans (hWL r hLr')
    have hm : 1 ≤ W * h := by
      rw [inv_eq_one_div, div_le_iff₀ hh] at hl
      exact hl
    exact (div_le_iff₀ hW).mpr (by simpa only [mul_comm] using hm)
  have hUwidth (l : ℝ) (hl : (L : ℝ) ≤ l) : 1 ≤ uStar / 2 * l := by
    have h := (div_le_iff₀ huStar).mp (hkWs.trans (hkL.trans hl))
    linarith only [h]
  have hrat₀ : 0 ≤ (L : ℝ) / r := div_nonneg hLR.le hr'.le
  have hratη : (L : ℝ) / r ≤ η := by simpa only [L, Nat.cast_pow] using hratio
  obtain ⟨s, q, hrs, hq⟩ := hkD k hkD' r hr
  change (r : ℝ) = 2 * s * L at hrs
  have hqr : h * r = (2 : ℝ) ^ q * L := hjh ▸ hq
  have ho' (g : Bool) : os g ∈ siteSet h₀ (k ^ 20) L d (pb g).m := by
    cases g
    · exact ho
    · exact hō
  have htangent : ∀ v, kernelPrice μ t v = tangentLine μ t (deriv (slopeCost μ) t) v :=
    kernelPrice_eq_tangentLine F hU P hP μ hμ t ht'
  have hcutRange (g : Bool) (u : ℝ) (hu : |u| ≤ 2) :
      0 ≤ cut g u ∧ cut g u ≤ (pb g).m := by
    obtain ⟨hlo, hhi⟩ := hsite (pb g).m d (os g) (ho' g)
    have hΔ := sep_scaledCut_bounds (by omega : 0 < L) (os g) hr' u
    apply sep_cut_in_problem (by omega : 0 < L) (os g) hr'
      (by simpa only [L, Nat.cast_pow] using hlo)
      (by simpa only [L, Nat.cast_pow] using hhi)
    rw [abs_le]
    obtain ⟨hu₁, hu₂⟩ := abs_le.mp hu
    exact ⟨by linarith only [hΔ.1, hratη, hη', hu₁], by linarith only [hΔ.2, hu₂]⟩
  have hmono (g : Bool) : Monotone (cut g) := by
    intro u v huv
    exact add_le_add_right (Int.floor_mono
      (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right huv hr'.le) hLR.le)) _
  have hcut0 (g : Bool) : cut g 0 = (os g).1 := by simp [cut, scaledCut]
  have htimeEq (g : Bool) {u : ℝ} {a : ℤ} (ha : u * r = (a : ℝ) * L) :
      (((cut g u - (os g).1 : ℤ) : ℝ) * L) / r = u := by
    rw [show cut g u = (os g).1 + a from upper_scaledCut_eq L (os g) u a hLR.ne' ha,
      add_sub_cancel_left, ← ha, mul_div_cancel_right₀ _ hr'.ne']
  have hcNeg : (-1 / 2 : ℝ) * r = ((-(s : ℤ)) : ℝ) * L := by rw [hrs]; push_cast; ring
  have hcPos : (1 / 2 : ℝ) * r = (s : ℝ) * L := by rw [hrs]; ring
  have hhNeg : -h * r = ((-((2 : ℤ)^q)) : ℝ) * L := by
    push_cast
    linarith only [hqr]
  have hhPos : h * r = (((2 : ℤ)^q) : ℝ) * L := by exact_mod_cast hqr
  have hSamp (g : Bool) : SampleInput μ t k (pb g) c₁ uStar ε Cε lam Z Cpl Bpl D₁ D₀ ξ ξ' b
      r (os g) (sampleOf g z) := hF.1.1 g
  have hWit (g : Bool) : IsApproachWitness μ t L d (pb g) (os g) ρ ρW (sampleOf g z) (πw g) :=
    hF.2.1 g
  have hfinite (g : Bool) (J : Cls) := (hSamp g).2.1 J
  have hstart (g : Bool) (J : Cls) :=
    sep_start_mem_of_slack μ t (pb g) J (original g) (πw g J) ρ
      (hfinite g J).2.2 ((hWit g).1 J).1
  have hslack (g : Bool) (J : Cls) :
      fullValue μ t L (pb g) J (original g) (πw g J) ≤
        levelMin μ t L (pb g) J (original g) + (Q : EReal) := by
    exact ((hWit g).1 J).1.trans (add_le_add_right
      (EReal.coe_le_coe_iff.mpr (hρ.trans (mul_le_of_le_one_left hQ.le (hh'.le.trans (by norm_num))))) _)
  have hcent (g : Bool) (J : Cls) : |Y g J (os g).1| ≤ h :=
    sep_center_height μ t (os g) hW (le_trans ((hWit g).1 J).2 hρW)
  have hCS (g : Bool) (J : Cls) :=
    upper_center_witness_cuts μ t r D₁ L d hL (pb g) (os g)
      (by exact_mod_cast ((hcut0 g).symm.trans_le (hcutRange g 0 (by norm_num)).2))
      (sampleOf g z) (πw g) J (hSamp g).2.2.2.2.2.1 (hslack g J)
      ((hcent g J).trans (hh'.le.trans (by norm_num)))
  have hShellF := sep_shellZ_le (L := L) (d := d) (by omega) hr' μ t N c₁ uStar ε Cε lam Z
    (os f) (sampleOf f z) (hSamp f).1
  have hN₀ : (r : ℝ) ≤ N / (2 * B₀) := hrN.trans (by
    apply div_le_div_of_nonneg_left (by positivity) (by positivity)
    dsimp [B₁]
    linarith only [hT₀])
  have hN : (r : ℝ) ≤ N := hrN.trans (div_le_self (by positivity) (by linarith))
  have hNonnegZ : 0 ≤ Z := zero_le_one.trans hZ
  let yF := (os f).2 * (d : ℤ)
  obtain ⟨hAbs, _, hShort⟩ := hc₀ k hkC₀ t ht' r hLr hN₀
    (os f).1 yF (original f) Z hNonnegZ (by
      simpa only [L, N, original, yF, Int.cast_natCast, Nat.cast_pow] using hShellF)
  have hWalk₁ := (hc₁ k hkC₁ t ht' r hLr hrN (os f).1 yF (original f) Z hNonnegZ (by
      simpa only [L, N, original, yF, Int.cast_natCast, Nat.cast_pow] using hShellF)).2.1
  dsimp only at hAbs hShort hWalk₁
  let rCut := cut f (1 / 2)
  let lCut := cut f (-1 / 2)
  let nCut := cut f (-h)
  let pCut := cut f h
  let zeroCut : ℤ := (os f).1
  have hL0 : 0 ≤ lCut := (hcutRange f _ (by norm_num)).1
  have hRend : rCut ≤ (pb f).m := (hcutRange f _ (by norm_num)).2
  have hLn : lCut ≤ nCut := hmono f (by linarith only [hh'])
  have hN0 : nCut ≤ zeroCut := (hmono f (by linarith only [hh])).trans_eq (hcut0 f)
  have h0P : zeroCut ≤ pCut := (hcut0 f).symm.trans_le (hmono f hh.le)
  have hPR : pCut ≤ rCut := hmono f (by linarith only [hh'])
  have hOld (J : Cls) {i : ℤ} (hi : 0 ≤ i) (hi' : i ≤ (pb f).m) :
      scaledY μ t (loc f) r (cutSite L i (walkCutHeight L i (πw f J).walk)) = Y f J i :=
    congrArg (scaledY μ t (loc f) r) (sep_cutPoint_eq hL (πw f J) hi hi').symm
  have hMb (J : Cls) {i : ℤ} (hi : lCut ≤ i) (hi' : i ≤ rCut)
      (hs : |(((i - (os f).1 : ℤ) : ℝ) * L) / r| ≤ 8) :
      |Y f J i| ≤ D₁ :=
    (hCS f J i (hL0.trans hi) (hi'.trans hRend) hs).1
  have hMb' (J : Cls) {i : ℤ} (hi : lCut ≤ i) (hi' : i ≤ rCut)
      (hs : |(((i - (os f).1 : ℤ) : ℝ) * L) / r| ≤ h) :
      |Y f J i - Y f J zeroCut| ≤ D₁ * (h + (L : ℝ) / r) ^ p :=
    (hCS f J i (hL0.trans hi) (hi'.trans hRend) (hs.trans (by linarith only [hh']))).2
      h hs (by linarith only [hh'])
  let uF := fun i : ℤ => (((i - (os f).1 : ℤ) : ℝ) * L) / r
  have hUL : uF lCut = -1 / 2 := htimeEq f (a := -(s : ℤ)) (by push_cast; exact hcNeg)
  have hUR : uF rCut = 1 / 2 := htimeEq f (a := (s : ℤ)) hcPos
  have hUN : uF nCut = -h := htimeEq f (a := -((2 : ℤ)^q)) (by push_cast; exact hhNeg)
  have hUP : uF pCut = h := htimeEq f (a := ((2 : ℤ)^q)) (by push_cast; exact hhPos)
  have hU0 : uF zeroCut = 0 := by simp [uF, zeroCut]
  have hGap (i j : ℤ) : ((j - i : ℤ) : ℝ) * L / r = uF j - uF i := by
    simp only [uF, Int.cast_sub]
    ring
  have hdistHalf : 1 / B₀ ≤ (1 / 2 : ℝ) - h := by
    have hhB : (4 : ℝ) ≤ B₀ := by dsimp [B₀]; linarith
    have h := one_div_le_one_div_of_le (by norm_num : (0 : ℝ) < 4) hhB
    linarith only [h, hh']
  have hdistL : 1 / B₀ ≤ ((nCut - lCut : ℤ) : ℝ) * L / r := by
    rw [hGap, hUN, hUL]
    linarith only [hdistHalf]
  have hdistR : 1 / B₀ ≤ ((rCut - pCut : ℤ) : ℝ) * L / r := by
    rw [hGap, hUR, hUP]
    exact hdistHalf
  have hdist0 : 1 / B₀ ≤ ((rCut - zeroCut : ℤ) : ℝ) * L / r := by
    rw [hGap, hUR, hU0]
    linarith only [hdistHalf, hh]
  let SqF := fun (x : Vertex 1) => |scaledU (loc f) r x| ≤ B₀ ∧ |scaledY μ t (loc f) r x| ≤ B₀
  let oldHeight := fun J i => walkCutHeight L i (πw f J).walk
  have hSqOld (J : Cls) {i : ℤ} (hi : lCut ≤ i) (hi' : i ≤ rCut)
      (hs : |uF i| ≤ 1) : SqF (cutSite L i (oldHeight J i)) := by
    refine ⟨?_, ?_⟩
    · rw [sep_scaledU_cutSite]
      exact hs.trans (by linarith only [hB₀])
    · rw [hOld J (hL0.trans hi) (hi'.trans hRend)]
      exact (hMb J hi hi' (hs.trans (by norm_num))).trans (by dsimp [B₀]; linarith)
  have hSqL (J : Cls) : SqF (cutSite L lCut (oldHeight J lCut)) :=
    hSqOld J le_rfl (hLn.trans (hN0.trans (h0P.trans hPR))) (by rw [hUL]; norm_num)
  have hSqR (J : Cls) : SqF (cutSite L rCut (oldHeight J rCut)) :=
    hSqOld J (hLn.trans (hN0.trans (h0P.trans hPR))) le_rfl (by rw [hUR]; norm_num)
  have hSqN (J : Cls) : SqF (cutSite L nCut (oldHeight J nCut)) :=
    hSqOld J hLn (hN0.trans (h0P.trans hPR)) (by rw [hUN, abs_neg, abs_of_pos hh]; linarith only [hh'])
  have hSqP (J : Cls) : SqF (cutSite L pCut (oldHeight J pCut)) :=
    hSqOld J (hLn.trans (hN0.trans h0P)) hPR (by rw [hUP, abs_of_pos hh]; linarith only [hh'])
  have hSq0 (J : Cls) : SqF (cutSite L zeroCut (oldHeight J zeroCut)) :=
    hSqOld J (hLn.trans hN0) (h0P.trans hPR) (by rw [hU0]; norm_num)
  have hB0B1 : B₀ ≤ B₁ := by dsimp [B₁]; linarith only [hT₀]
  let u := (L : ℝ) / r
  let m := h + εv + u
  have huv : 0 ≤ u := hrat₀
  have hmpos : 0 < m := by dsimp [m]; linarith only [hh, hεv, huv]
  have hmle : m ≤ 1 := by dsimp [m, u]; linarith only [hhη, hεvη, hratη, hη']
  have hhup : h ≤ 1 := by linarith only [hh']
  have hSmall (s : ℝ) (hs : 0 ≤ s) (hsm : s ≤ m) :
      s ^ p ≤ m ^ β :=
    (Real.rpow_le_rpow hs hsm (by norm_num [p])).trans
      (Real.rpow_le_rpow_of_exponent_ge hmpos hmle (by norm_num [p, β]))
  have hPow (s : ℝ) (hs : 0 ≤ s) (hsm : s ≤ m) : s ≤ m ^ β := by
    refine hsm.trans ?_
    conv_lhs => rw [← Real.rpow_one m]
    exact Real.rpow_le_rpow_of_exponent_ge hmpos hmle (by norm_num [β])
  have hmh : h ≤ m := by dsimp [m]; linarith only [hεv, huv]
  have hmε : εv ≤ m := by dsimp [m]; linarith only [hh, huv]
  have htimeZ (i : ℤ) (y : ℤ) : scaledU (loc f) r (cutSite L i y) = uF i :=
    sep_scaledU_cutSite (os f) r i y
  have hCore := upper_analytic_core μ t r h εv η D₁ B₀ B₁ T₀ T₁ ρ L d hL
    (pb f) (os f) (sampleOf f z) (πw f) lCut nCut pCut rCut
    hL0 hLn hN0 h0P hPR hRend hh hh' hhη hη hη' hεv hD₁ hB₀ hT₀ hB0B1
    (by dsimp [B₁]; linarith only [hB₀]) hQ hW hRound huv hratη hmle hηPow hρ htangent
    (hstart f) (fun J => (hfinite f J).2.1) (fun J => (hfinite f J).2.2) (fun J => ((hWit f).1 J).1)
    hUN hUP hdistL hdistR hdist0 hSqL hSqR hSqN hSqP hSq0 (hcent f)
    (fun J => hMb' J hLn (hN0.trans (h0P.trans hPR))
      (show |uF nCut| ≤ h by rw [hUN, abs_neg, abs_of_pos hh]))
    (fun J => hMb' J (hLn.trans (hN0.trans h0P)) hPR
      (show |uF pCut| ≤ h by rw [hUP, abs_of_pos hh]))
    (by simpa only [loc, siteVertex, yF, L, Nat.cast_pow, T₀, Q, Int.cast_sub] using hAbs)
    (fun a b x y p hp hx hy hc => (hWalk₁ a b x y p hp hx hy hc).1)
    (fun a b x y p hp hx hy v hv hgap => by
      simpa only [T₀, Q, L, Nat.cast_pow] using (hShort a b x y p hp hx hy).2 v hv hgap)
  obtain ⟨hInp, _, _, hMono, hAd, hRows, hSup, hConf⟩ := hF
  let kShift : ℤ := (os e).1 - (os f).1
  let yShift : ℤ := ((os e).2 - (os f).2) * d
  have hcutShift (v : ℝ) : cut f v + kShift = cut e v :=
    upper_scaledCut_translate L r (os f) (os e) v
  have hheightShift (i : ℤ) (y : ℝ) :
      upperAnchorHeight μ t r L d (os f) i y + yShift =
        upperAnchorHeight μ t r L d (os e) (i + kShift) y :=
    (upper_anchor_translate μ t r L d (os f) (os e) i y).symm
  have hAnnMove := @upper_annulus_piece μ t r h D T₁ L d s hL hr' hrs
    (by linarith only [hD]) o ō e f z z' ζ box htangent
    (fun i x hx => (hSup i x hx).1) hConf
  let dn := cut e (-h)
  let dp := cut e h
  let sHole : ℤ := 2 ^ q
  have hdn : dn = (os e).1 - sHole := by
    have hh := upper_scaledCut_eq L (os e) (-h) (-sHole) hLR.ne' (by dsimp [sHole]; push_cast; exact hhNeg)
    exact hh.trans (by omega)
  have hdp : dp = (os e).1 + sHole := upper_scaledCut_eq L (os e) h sHole hLR.ne' (by dsimp [sHole]; push_cast; exact hhPos)
  have hhFloor : ⌊h * r / L⌋₊ = 2 ^ q := by
    rw [hqr, mul_div_cancel_right₀ _ hLR.ne', ← Nat.cast_ofNat (R := ℝ) (n := 2),
      ← Nat.cast_pow, Nat.floor_natCast]
  have hHolePos : (0 : ℤ) < sHole := by dsimp [sHole]; positivity
  have hHoleLt : dn < dp := by rw [hdn, hdp]; omega
  let testField : Config 1 := fun x => if (os e).1 - sHole ≤ layerOf L x ∧ layerOf L x < (os e).1 + sHole
    then primaryField completed x else primaryField (assignment region A e f z) x
  have hShellE := upper_shellZ_hole_paste μ t L d N c₁ uStar ε Cε lam Z r h (os e) q
    (assignment region A e f z) completed hLR hr' hqr (hInp.2.1 e f) (hAd e f).1
  let yE := (os e).2 * (d : ℤ)
  have hTest := hj k hkJ t ht' (os e).1 yE testField r Z hLr hN hNonnegZ (by
    simpa only [L, N, yE, Int.cast_natCast, Nat.cast_pow] using hShellE) r hLr hN
  have hHole (zHeight : ℝ) (hzHeight : |zHeight| ≤ 1 / 8) :
      let yN := upperAnchorHeight μ t r L d (os e) dn zHeight
      let yP := upperAnchorHeight μ t r L d (os e) dp zHeight
      ∃ w : (latticeGraph 1).Walk (cutSite L dn yN) (cutSite L dp yP),
        IsLayeredWalk L dn dp w ∧
        reducedCost μ t (deriv (slopeCost μ) t) (primaryField completed) w ≤ 2 * Bshort * m ^ β * Q := by
    dsimp only
    have hr₁ : (1 : ℝ) ≤ r := (by exact_mod_cast hL : (1 : ℝ) ≤ L).trans hLr'
    have hUpper := hshortUp μ t L d hL₂ r h hr' hh (by linarith only [hh']) hQ
      (hscale (fun l => scaleR μ l t) r hr₁ hQ
        (fun l s hl hls => ⟨(hg t ht' l s hl hls).1, (hg t ht' l s hl hls).2.1⟩))
      (fun l hl v => ((hprofile t ht' l hl).2 v).2)
      (fun l hl => (le_max_left (1 : ℝ) h⁻¹).trans (hWL l hl))
      c₂ (uStar / 2) ε' hUwidth (by norm_num [ε']) (by norm_num [ε']) hLr'
      (os e) q hqr (assignment region A e f z) completed htangent
      (by simpa only [testField, sHole, yE, L, Int.cast_natCast, Nat.cast_pow] using hTest)
      zHeight hzHeight
    change ∃ w : (latticeGraph 1).Walk
        (cutSite L ((os e).1 - sHole) (upperAnchorHeight μ t r L d (os e) ((os e).1 - sHole) zHeight))
        (cutSite L ((os e).1 + sHole) (upperAnchorHeight μ t r L d (os e) ((os e).1 + sHole) zHeight)),
      IsLayeredWalk L ((os e).1 - sHole) ((os e).1 + sHole) w ∧
        reducedCost μ t (deriv (slopeCost μ) t) (primaryField completed) w ≤ Bshort * h ^ p * Q at hUpper
    rw [← hdn, ← hdp] at hUpper
    obtain ⟨w, hw, hcost⟩ := hUpper
    refine ⟨w, hw, hcost.trans ?_⟩
    exact mul_le_mul_of_nonneg_right
      (mul_le_mul (by linarith only [hBshort]) (hSmall h hh.le hmh) (Real.rpow_nonneg hh.le _)
        (by positivity)) hQ.le
  let inE := cut e (-1 / 2)
  let outE := cut e (1 / 2)
  let Cside := 5 + 2 * T₀ + 3 * T₀ * (2 : ℝ)^p * (D₁ + 4)^p
  let Cheight := 2 * T₀ * (2 : ℝ)^p
  have hCside : 4 + Cside + 2 * Bshort ≤ C := by
    dsimp [Cside, C]
    linarith only [hT₀, hBshort, show 0 ≤ T₀ * (2 : ℝ)^p * (D₁ + 4)^p by positivity]
  have hCheight : Cheight ≤ C := by
    dsimp [Cheight, C]
    have h := le_mul_of_one_le_right (show 0 ≤ T₀ * (2 : ℝ)^p by positivity)
      (Real.one_le_rpow (by linarith only [hD₁] : (1 : ℝ) ≤ D₁ + 4) (by norm_num [p] : 0 ≤ p))
    linarith only [h, hT₀, hBshort, show 0 ≤ T₀ * (2 : ℝ)^p by positivity]
  have hmake (J : Cls) (zHeight : ℝ) (hzHeight : |zHeight| ≤ 1 / 8) (σ : ℤ)
      (hσ : σ = 1 ∨ σ = -1) :
      let c := if σ = 1 then dp else dn
      ∃ V : FullWalk L (pb e).m,
        walkCutHeight L c V.walk = upperAnchorHeight μ t r L d (os e) c zHeight ∧
        fullValue μ t L (pb e) J (primaryField completed) V ≤ levelMin μ t L (pb e) J (original e) +
          ((-((∑ i, S i) * Q) + C * |zHeight|^β * Q + C * m^β * Q : ℝ) : EReal) := by
    dsimp only
    let yi := upperAnchorHeight μ t r L d (os e) inE (Y f J lCut)
    let yo := upperAnchorHeight μ t r L d (os e) outE (Y f .A rCut)
    let yN := upperAnchorHeight μ t r L d (os e) dn zHeight
    let yP := upperAnchorHeight μ t r L d (os e) dp zHeight
    let costErr := (Cside * m^β + Cheight * |zHeight|^β) * Q + 2 * Bshort * m^β * Q
    have hI : oldHeight J lCut + yShift = yi := by
      rw [show yi = upperAnchorHeight μ t r L d (os e) (lCut + kShift) (Y f J lCut) by
        dsimp only [yi, lCut, inE]; rw [hcutShift], ← hheightShift]
      rw [← hOld J hL0 ((hLn.trans (hN0.trans (h0P.trans hPR))).trans hRend)]
      rw [upper_anchorHeight_scaledY _ _ _ _ _ _ _ _ hW.ne']
    have hO : oldHeight .A rCut + yShift = yo := by
      rw [show yo = upperAnchorHeight μ t r L d (os e) (rCut + kShift) (Y f .A rCut) by
        dsimp only [yo, rCut, outE]; rw [hcutShift], ← hheightShift]
      rw [← hOld .A (hL0.trans (hLn.trans (hN0.trans (h0P.trans hPR)))) hRend]
      rw [upper_anchorHeight_scaledY _ _ _ _ _ _ _ _ hW.ne']
    have hN : upperAnchorHeight μ t r L d (os f) nCut zHeight + yShift = yN := by
      rw [hheightShift]
      change _ = upperAnchorHeight μ t r L d (os e) (cut e (-h)) zHeight
      rw [hcutShift]
    have hP : upperAnchorHeight μ t r L d (os f) pCut zHeight + yShift = yP := by
      rw [hheightShift]
      change _ = upperAnchorHeight μ t r L d (os e) (cut e h) zHeight
      rw [hcutShift]
    obtain ⟨l, w, hl, hw, hLHeight, hWHeight, hLRCost⟩ := hCore J zHeight hzHeight
    have hlMove := hAnnMove l hl le_rfl (hN0.trans (h0P.trans hPR))
      (show -1 ≤ uF lCut by rw [hUL]; norm_num) (show uF nCut ≤ 1 by rw [hUN]; linarith only [hh])
      (Or.inl hUN.le) hLHeight
    have hwMove := hAnnMove w hw (hLn.trans (hN0.trans h0P)) le_rfl
      (show -1 ≤ uF pCut by rw [hUP]; linarith only [hh]) (show uF rCut ≤ 1 by rw [hUR]; norm_num)
      (Or.inr hUP.ge) hWHeight
    change ∃ l' : (latticeGraph 1).Walk (cutSite L (cut f (-1 / 2) + kShift) (oldHeight J lCut + yShift))
        (cutSite L (cut f (-h) + kShift) (upperAnchorHeight μ t r L d (os f) nCut zHeight + yShift)),
      IsLayeredWalk L (cut f (-1 / 2) + kShift) (cut f (-h) + kShift) l' ∧ _ at hlMove
    change ∃ w' : (latticeGraph 1).Walk (cutSite L (cut f h + kShift) (upperAnchorHeight μ t r L d (os f) pCut zHeight + yShift))
        (cutSite L (cut f (1 / 2) + kShift) (oldHeight .A rCut + yShift)),
      IsLayeredWalk L (cut f h + kShift) (cut f (1 / 2) + kShift) w' ∧ _ at hwMove
    rw [hcutShift, hcutShift, hI, hN] at hlMove
    rw [hcutShift, hcutShift, hO, hP] at hwMove
    obtain ⟨l', hl', hlCost⟩ := hlMove
    obtain ⟨w', hw', hwCost⟩ := hwMove
    obtain ⟨middle, hmid, hmidCost⟩ := hHole zHeight hzHeight
    have hExt := upper_exterior_witness_costs μ t r W h D L d hL hr' hLr' hhup o ō z z' ζ e f
      hMono (pb e) (πw e) J (hcutRange e _ (by norm_num)).1 (hcutRange e _ (by norm_num)).2
      (hmono e (by norm_num))
    have hSum :
        reducedCost μ t (deriv (slopeCost μ) t) (primaryField completed) l' +
          reducedCost μ t (deriv (slopeCost μ) t) (primaryField completed) middle +
          reducedCost μ t (deriv (slopeCost μ) t) (primaryField completed) w' ≤
          -X f J lCut - Zs f .A rCut + costErr := by
      dsimp only [costErr, Cheight, Cside]
      linarith only [hLRCost, hmidCost, hlCost, hwCost]
    have hBound : (4 * εv) * Q + costErr ≤ C * |zHeight|^β * Q + C * m^β * Q := by
      have hε := mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_left (hPow εv hεv.le hmε) (by norm_num : (0 : ℝ) ≤ 4)) hQ.le
      have hA := mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_right hCside (Real.rpow_nonneg hmpos.le β)) hQ.le
      have hB := mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_right hCheight (Real.rpow_nonneg (abs_nonneg zHeight) β)) hQ.le
      dsimp only [costErr]
      linarith only [hε, hA, hB]
    have hJoin (c y : ℤ) (hc₁ : inE ≤ c) (hc₂ : c ≤ outE)
        (l : (latticeGraph 1).Walk (cutSite L inE yi) (cutSite L c y))
        (w : (latticeGraph 1).Walk (cutSite L c y) (cutSite L outE yo))
        (hl : IsLayeredWalk L inE c l) (hw : IsLayeredWalk L c outE w)
        (hcost : reducedCost μ t (deriv (slopeCost μ) t) (primaryField completed) l +
          reducedCost μ t (deriv (slopeCost μ) t) (primaryField completed) w ≤
            -X f J lCut - Zs f .A rCut + costErr) :
        ∃ V : FullWalk L (pb e).m, walkCutHeight L c V.walk = y ∧
          fullValue μ t L (pb e) J (primaryField completed) V ≤ levelMin μ t L (pb e) J (original e) +
            ((-((∑ i, S i) * Q) + C * |zHeight|^β * Q + C * m^β * Q : ℝ) : EReal) := by
      obtain ⟨V, hV, hcostV⟩ := upper_price_of_core_walks μ t r L d s (os e) (pb e) (πw e)
        (sampleOf e z) (primaryField completed) S Hs εv box
        (fun J => Y f J lCut) (fun J => X f J lCut) (Y f .A rCut) (Zs f .A rCut) hL hrs hQ hW.ne'
        htangent hRows J c y (hstart e J) (hfinite e J).2.1 (hfinite e J).2.2
        (hcutRange e _ (by norm_num)).1 (hmono e (by norm_num)) hc₁ hc₂
        (hmono e (by norm_num)) (hcutRange e _ (by norm_num)).2 hExt.1 hExt.2 l w hl hw costErr hcost
      refine ⟨V, hV, hcostV.trans (add_le_add_right (EReal.coe_le_coe_iff.mpr ?_) _)⟩
      linarith only [hBound]
    have hEn : inE ≤ dn := hmono e (by linarith only [hh'])
    have hEp : dp ≤ outE := hmono e (by linarith only [hh'])
    rcases hσ with rfl | rfl
    · simp only [ite_true]
      refine hJoin dp yP (hEn.trans hHoleLt.le) hEp (l'.append middle) w'
        (upper_layered_append hEn hHoleLt.le hl' hmid) hw' ?_
      rw [reducedCost_append]
      exact hSum
    · simp only [show (-1 : ℤ) ≠ 1 by decide, ite_false]
      refine hJoin dn yN hEn (hHoleLt.le.trans hEp) l' (middle.append w')
        hl' (upper_layered_append hHoleLt.le hEp hmid hw') ?_
      rw [reducedCost_append, ← add_assoc]
      exact hSum
  dsimp only
  intro J
  constructor
  · obtain ⟨V, _, hV⟩ := hmake J 0 (by norm_num) 1 (Or.inl rfl)
    refine ⟨V, ?_⟩
    change fullValue μ t L (pb e) J (primaryField completed) V ≤ levelMin μ t L (pb e) J (original e) +
      ((-((∑ i, S i) * Q) + C * m ^ β * Q : ℝ) : EReal)
    simpa only [abs_zero, Real.zero_rpow (show β ≠ 0 by norm_num [β]), mul_zero, zero_mul, add_zero] using hV
  · intro σ hσ w hw
    let c : ℤ := (os e).1 + σ * ⌊h * r / L⌋₊
    let zHeight := scaledY μ t (loc e) r (cutSite L c w)
    have hc : (if σ = 1 then dp else dn) = c := by
      rcases hσ with rfl | rfl
      · simp only [ite_true, c, hdp, hhFloor, one_mul, sHole, Nat.cast_pow, Nat.cast_ofNat]
      · simp only [show (-1 : ℤ) ≠ 1 by decide, ite_false, c, hdn, hhFloor, neg_one_mul, sHole,
          Nat.cast_pow, Nat.cast_ofNat, sub_eq_add_neg]
    have ⟨hy, hyExact⟩ := upper_window_anchor_exact μ t r h b L d (os e) σ w hw hW
    obtain ⟨V, hV, hValue⟩ := hmake J zHeight (hy.trans hb') σ hσ
    rw [hc, hyExact] at hV
    refine ⟨V, hV, hValue.trans (add_le_add_right (EReal.coe_le_coe_iff.mpr ?_) _)⟩
    have hp : |zHeight|^β ≤ b^β := Real.rpow_le_rpow (abs_nonneg zHeight) hy (by norm_num [β])
    have hQ' : C * |zHeight|^β * Q ≤ C * b^β * Q :=
      mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hp hC.le) hQ.le
    change -((∑ i, S i) * Q) + C * |zHeight|^β * Q + C * m^β * Q ≤
      -((∑ i, S i) * Q) + C * b^β * Q + C * m^β * Q
    linarith only [hQ']

end FPPCurvature
