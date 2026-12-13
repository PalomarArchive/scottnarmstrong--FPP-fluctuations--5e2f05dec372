module

public import FPPFluctuations.Curvature.Identity.Defs.Sites
public import FPPFluctuations.Curvature.Identity.Defs.Tests
public import CurvatureVariance.Statements.Weights.IsIIDWeights
public import CurvatureVariance.Statements.TimeConstant.IsTimeConstant
public import FPPFluctuations.Lattice.ScScale.Defs
import FPPFluctuations.Curvature.Identity.Center.Bootstrap
import FPPFluctuations.Curvature.Identity.Center.Offsets
import FPPFluctuations.Curvature.Identity.Center.Portion
import FPPFluctuations.Curvature.Identity.Center.StepBudget
import FPPFluctuations.Curvature.Identity.Center.Dyadic
import FPPFluctuations.Curvature.Identity.Center.Enclosing
import FPPFluctuations.Curvature.Identity.Center.Halves
import FPPFluctuations.Curvature.Identity.Center.LocalTests
import FPPFluctuations.Curvature.Identity.Center.Radii
import FPPFluctuations.Curvature.Identity.Center.Regime
import FPPFluctuations.Curvature.Identity.Center.SideGeometry
import FPPFluctuations.Curvature.Identity.Center.TestErrors
import FPPFluctuations.Curvature.Identity.Center.WholeVisits
import FPPFluctuations.Curvature.Identity.Compact.WalkGeometry
import FPPFluctuations.Curvature.Identity.Compact.WalkEstimates
import FPPFluctuations.Curvature.Profile.Defs.BasicAPI
import FPPFluctuations.Lattice.Scale

/-! The deterministic center and motion estimates (pl:3776–3803). -/

public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

namespace FPPCurvature

open CurvatureVariance FPPLattice

/-- Lemma l:center, conditional on the published inputs from CG-JOINED, CG-CONTRACT,
CG-COMPACT, CC-FINAL, CD-SWAP, and CE-SCALE. -/
theorem center_of_shellZ_le_of_inputs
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
    (h_displacement_iterate : ∀ (F : Measure ℝ≥0) [IsProbabilityMeasure F] (_hU : UsefulLaw F)
    (P : Measure (Config 1)) [IsProbabilityMeasure P] (_hP : IsIIDWeights P F)
    (μ : PtNorm 1) (_hμ : IsTimeConstant P μ),
    ∃ ρ₁ : ℝ, 0 < ρ₁ ∧ ρ₁ < 1 ∧ ∀ ρ₂ : ℝ, ρ₁ < ρ₂ → ρ₂ < 1 → ∃ u₀ ε₂ : ℝ, 0 < u₀ ∧ 0 < ε₂ ∧
      ∀ ε : ℝ, 0 < ε → ε < ε₂ → ∃ C l₀ : ℝ, 0 < C ∧ 0 < l₀ ∧
      ∀ t : ℝ, |t| ≤ 5 / 4 → ∀ l : ℝ, l₀ ≤ l → ∀ w₁ w₂ A₁ A₂ E₁ E₂ E₃ b : ℝ,
        0 ≤ E₁ → 0 ≤ E₂ → 0 ≤ E₃ → 0 ≤ b → |w₁| ≤ u₀ * l → |w₂| ≤ u₀ * l →
        (1 - ε) * profileK μ t l w₁ - E₁ ≤ A₁ → (1 - ε) * profileK μ t l w₂ - E₂ ≤ A₂ →
        A₁ + A₂ ≤ (1 + ε) * profileK μ t (2 * l) (w₁ + w₂) + E₃ + b →
          |w₁| / scaleW μ l t ≤ ρ₂ * (|w₁ + w₂| / scaleW μ (2 * l) t) +
            C * (1 + (b + E₁ + E₂ + E₃) / scaleR μ l t))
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
    (h_scaleR_envelopeB_rough_of_useful : ∀ (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (_hU : UsefulLaw F) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (_hP : IsIIDWeights P F) (μ : PtNorm 1) (_hμ : IsTimeConstant P μ) (T : ℝ) (_hT : 1 ≤ T),
    ∃ ξ c C : ℝ, 0 < ξ ∧ ξ < 1 / 2 ∧ 0 < c ∧ 0 < C ∧ ∀ s : ℝ, 1 ≤ s → ∀ t : ℝ, |t| ≤ T →
      c * s ^ ((1 : ℝ) / 6) ≤ scaleR μ s t ∧
      scaleR μ s t ≤ envelopeB μ (1 / 10) 1 s t ∧
      envelopeB μ (1 / 10) 1 s t ≤ C * s ^ ((1 : ℝ) / 2 - ξ))
    (h_scaleR_growth : ∀ (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (_hF : UsefulLaw F) (P : Measure (Config 1)) [IsProbabilityMeasure P] (_hP : IsIIDWeights P F)
    (μ : PtNorm 1) (_hμ : IsTimeConstant P μ) (K : ℝ) (_hK : 1 ≤ K),
    ∃ c : ℝ, 0 < c ∧ ∀ t : ℝ, |t| ≤ K → ∀ r s : ℝ, 1 ≤ r → r ≤ s →
      c * (s / r) ^ (1 / 10 : ℝ) * scaleR μ r t ≤ scaleR μ s t ∧
      scaleR μ s t ≤ Real.sqrt (s / r) * scaleR μ r t ∧
      c * s ^ (1 / 4 : ℝ) ≤ scaleR μ s t)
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
    (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hU : UsefulLaw F) (P : Measure (Config 1)) [IsProbabilityMeasure P] (hP : IsIIDWeights P F)
    (μ : PtNorm 1) (hμ : IsTimeConstant P μ) :
    ∀ c₁ uStar : ℝ, 0 < c₁ → 0 < uStar → uStar ≤ 1 / 4 → ∃ ε₀ : ℝ, 0 < ε₀ ∧
    ∀ ε : ℝ, 0 < ε → ε < ε₀ → ∀ Cε : ℝ, 0 < Cε → ∃ lam₀ : ℝ, 0 < lam₀ ∧
    ∀ lam : ℝ, 0 < lam → lam ≤ lam₀ →
    ∀ lam₁ lam₂ υ : ℝ, 0 < lam₁ → lam₁ < lam₂ → lam₂ < 1 / 20 → 0 < υ → υ < lam₁ / 2 →
    ∀ B Z R A₀ : ℝ, 2 ≤ B → 0 ≤ Z → 0 < R → 0 < A₀ → ∃ C : ℝ, 0 < C ∧ ∃ k₀ : ℕ,
    ∀ k : ℕ, k₀ ≤ k → ∀ t : ℝ, |t| ≤ 5 / 4 → ∀ j ∈ radiiExps (k ^ 20) ((k ^ 19)) lam₁ lam₂,
    ∀ (i₀ y₀ : ℤ) (ω : Config 1),
      shellZ μ t (y₀ - t * (i₀ * (k ^ 19))) ((k ^ 19)) ((4 * ((k : ℝ) ^ 20) ^ (101 / 100 : ℝ))) c₁ uStar ε Cε lam i₀
          ((2 : ℝ) ^ j * (k ^ 19)) ω ≤ ENNReal.ofReal Z →
      ∀ (a b : ℤ) (y w : ℤ) (π : (latticeGraph 1).Walk (cutSite ((k ^ 19)) a y)
          (cutSite ((k ^ 19)) b w)), IsLayeredWalk ((k ^ 19)) a b π →
      reducedCost μ t (deriv (slopeCost μ) t) ω π ≤
        cutReduced μ t ((k ^ 19)) ω a b y w + ((B * scaleR μ ((2 : ℝ) ^ j * (k ^ 19)) t : ℝ) : EReal) →
      ∀ (m₀ : ℕ) (i' : ℤ), m₀ ≤ π.length → (π.getVert m₀).1 = i' * (k ^ 19) →
      let r : ℝ := (2 : ℝ) ^ j * (k ^ 19)
      let o := cutSite ((k ^ 19)) i₀ y₀
      let sStar : ℝ := r * ((k : ℝ) ^ 20) ^ υ
      |scaledU o r (π.getVert m₀)| ≤ 1 → |scaledY μ t o r (π.getVert m₀)| ≤ R →
      ∀ σ : ℤ, (σ = 1 ∨ σ = -1) →
        2 * sStar ≤ (σ * ((if σ = 1 then b else a) - i') * (k ^ 19) : ℝ) →
        (∀ c : ℤ, sStar ≤ (σ * (c - i') * (k ^ 19) : ℝ) → (σ * (c - i') * (k ^ 19) : ℝ) ≤ 2 * sStar →
          |lineOffset t 0 (cutSite ((k ^ 19)) c (walkCutHeight ((k ^ 19)) c π) - π.getVert m₀)| ≤
            Real.log ((k : ℝ) ^ 20) ^ A₀ * scaleW μ (σ * (c - i') * (k ^ 19) : ℝ) t) →
        let OnSide := fun m : ℕ => m ≤ π.length ∧ 0 ≤ σ * ((m : ℤ) - m₀) ∧
          (σ * ((π.getVert m).1 - (π.getVert m₀).1) : ℝ) ≤ B * r
        (∀ m, OnSide m → |scaledY μ t o r (π.getVert m)| ≤ C) ∧
        (∀ m m', OnSide m → OnSide m' → m ≤ m' →
          |segmentReduced μ t ω π m m'| ≤ C * scaleR μ r t) ∧
        (∀ m m', OnSide m → OnSide m' → ∀ v : ℝ, v ≤ 1 →
          |scaledU o r (π.getVert m') - scaledU o r (π.getVert m)| ≤ v →
            |scaledY μ t o r (π.getVert m') - scaledY μ t o r (π.getVert m)| ≤
              C * (v + (k ^ 19) / r) ^ (1 / 20 : ℝ)) := by
  obtain ⟨ρ₁, hρ₁, hρ₁', hContract⟩ := h_displacement_iterate F hU P hP μ hμ
  let ρ₂ := (ρ₁ + 1) / 2
  let ρ₃ := (ρ₂ + 1) / 2
  have hρ₁₂ : ρ₁ < ρ₂ := by dsimp [ρ₂]; linarith
  have hρ₂₁ : ρ₂ < 1 := by dsimp [ρ₂]; linarith
  have hρ₂₃ : ρ₂ < ρ₃ := by dsimp [ρ₃]; linarith
  have hρ₃₁ : ρ₃ < 1 := by dsimp [ρ₃]; linarith
  have hρ₂ : 0 < ρ₂ := hρ₁.trans hρ₁₂
  have hρ₃ : 0 < ρ₃ := hρ₂.trans hρ₂₃
  obtain ⟨u₀, ε₂, hu₀, hε₂, hContract⟩ := hContract ρ₂ hρ₁₂ hρ₂₁
  obtain ⟨p₀, p, _, K, _, hp₀, hp, _, hK, _, hProfile⟩ :=
    h_profileE_profileK_bounds_of_useful F hU P hP μ hμ
  have hp₁ : 1 ≤ p := hp₀.le.trans hp
  obtain ⟨ξ, _, G, hξ, _, _, hG, hRough⟩ :=
    h_scaleR_envelopeB_rough_of_useful F hU P hP μ hμ (5 / 4) (by norm_num)
  obtain ⟨c, hc, hGrowth⟩ := h_scaleR_growth F hU P hP μ hμ (5 / 4) (by norm_num)
  obtain ⟨γ, hγ, hγ', hGeo, hγξ⟩ :=
    center_choose_gamma hρ₃ hρ₃₁ hξ (zero_lt_one.trans_le hp₁)
  let bγ := (2 : ℝ) ^ γ
  have hbγ : 1 ≤ bγ := Real.one_le_rpow (by norm_num) hγ.le
  let e := min (ε₂ / 4) (1 / 20)
  have he : 0 < e := lt_min (by positivity) (by norm_num)
  have he' : e < 1 / 10 := (min_le_right ..).trans_lt (by norm_num)
  have he3 : 3 * e < ε₂ := by
    have hh := min_le_left (ε₂ / 4) (1 / 20 : ℝ)
    linarith only [hh, hε₂]
  obtain ⟨Ci, l₀, hCi, hl₀, hContract⟩ := hContract (3 * e) (by positivity) he3
  intro c₁ uStar hc₁ huStar huStar'
  let u := uStar / 2
  let us := min u₀ (u / 2)
  have hu : 0 < u := by dsimp [u]; positivity
  have hus : 0 < us := lt_min hu₀ (by positivity)
  obtain ⟨εj, hεj, hJoin⟩ := h_joinedTests_of_shellZ_le F hU P hP μ hμ
    c₁ uStar hc₁ huStar huStar' γ e hγ hγ' he he'
  obtain ⟨εc, hεc, hCompact⟩ := h_compact_and_short_of_shellZ_le F hU P hP μ hμ
    c₁ uStar hc₁ huStar huStar'
  refine ⟨min εj εc, lt_min hεj hεc, ?_⟩
  intro ε hε hε' Cε hCε
  obtain ⟨lamj, hlamj, hJoin⟩ := hJoin ε hε (hε'.trans_le (min_le_left ..)) Cε hCε
  obtain ⟨lamc, hlamc, hCompact⟩ := hCompact ε hε (hε'.trans_le (min_le_right ..)) Cε hCε
  refine ⟨min lamj lamc, lt_min hlamj hlamc, ?_⟩
  intro lam hlam hlam' lam₁ lam₂ υ hlam₁ hlam₁₂ hlam₂ hυ hυ' B Z R A₀ hB hZ hR hA₀
  have hυlam : υ < lam₁ := by linarith only [hυ', hlam₁]
  have hυ₁ : υ ≤ 1 := by linarith only [hυ', hlam₁₂, hlam₂]
  obtain ⟨c₂, q, hc₂, hq, kJoin, hJoin⟩ := hJoin lam hlam (hlam'.trans (min_le_left ..))
  specialize hCompact lam hlam (hlam'.trans (min_le_right ..))
  let H₀ := 2 + 2 * (R + 3)
  have hH₀ : 1 ≤ H₀ := by dsimp [H₀]; linarith only [hR]
  obtain ⟨E, hE, hErrors⟩ := center_joined_error_at_step hγ (hγ'.le.trans (by norm_num)) hq hc hH₀ hZ
  obtain ⟨D, H, hD, hH, hStep⟩ := center_displacement_step_budget (u := us) (ρ := ρ₂)
    (q := q) μ (show 0 < c₂ / 2 by positivity) hE (show 0 ≤ B by linarith only [hB])
    hK hp₁ hq.le he.le (he'.le.trans (by norm_num)) hCi
  obtain ⟨J, hJ, hDyadic⟩ :=
    center_iterate_controlled H q ρ₂ ρ₃ bγ hH.le hq.le hρ₂.le hρ₂₃ hbγ hGeo
  let D' := max D 1
  have hD' : 0 < D' := hD.trans_le (le_max_left ..)
  have hD'₁ : 1 ≤ D' := le_max_right .. 
  obtain ⟨jBase, hjBase⟩ := pow_unbounded_of_one_lt B (by norm_num : (1 : ℝ) < 2)
  let bs := (2 : ℝ) ^ jBase
  have hbs : 1 ≤ bs := one_le_pow₀ (by norm_num)
  let aa := bs ^ γ
  have haa : 1 ≤ aa := Real.one_le_rpow hbs hγ.le
  let V := 1 + J * aa ^ 2
  have hV : 0 < V := by dsimp [V]; positivity
  let Box := max (1 + bs) (R + bs * V)
  have hBox : 2 ≤ Box := (show 2 ≤ 1 + bs by dsimp [bs]; linarith only [hjBase, hB]).trans (le_max_left ..)
  obtain ⟨Cbox, hCbox, kBox, hBoxTest⟩ := hCompact Box hBox
  let Box' := max Box (Cbox * (1 + Z) ^ Cbox + B)
  have hBox' : 2 ≤ Box' := hBox.trans (le_max_left ..)
  obtain ⟨Cfinal, hCfinal, kFinal, hFinal⟩ := hCompact Box' hBox'
  obtain ⟨kLayer, hLayer⟩ := center_eventually_layer hc hu l₀
  let big := max 6 (2 * Box')
  have hbig : 0 ≤ big := (by norm_num : (0 : ℝ) ≤ 6).trans (le_max_left ..)
  obtain ⟨kRadius, hRadius⟩ := center_eventually_radius hυ hυlam big bs 1 hbig
  have hnTop : Tendsto (fun k : ℕ => (k : ℝ) ^ 20) atTop atTop := by
    simpa only [Real.rpow_natCast, Function.comp_def] using
      (tendsto_rpow_atTop (show (0 : ℝ) < ((20 : ℕ) : ℝ) by norm_num)).comp
        (tendsto_natCast_atTop_atTop (R := ℝ))
  obtain ⟨kTerminal, hTerminal⟩ := eventually_atTop.mp (hnTop.eventually
    (center_dyadic_terminal_decay hρ₃ hρ₃₁ hυ (zero_lt_one.trans_le hbs) A₀))
  have hγυ : 2 * υ * γ * p < ξ := by
    have hh := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hυ₁ (by norm_num : 0 ≤ (2 : ℝ)))
      (mul_nonneg hγ.le (zero_le_one.trans hp₁))
    linarith only [hh, hγξ]
  obtain ⟨kSmall, hSmall⟩ := eventually_atTop.mp (hnTop.eventually
    (center_bootstrap_small_slope hp₁ hJ hD' (show 0 < G ^ 2 / us by positivity) hγ hυ hγυ A₀))
  let k₀ := max kJoin (max kBox (max kFinal (max kLayer (max kRadius (max kTerminal kSmall)))))
  refine ⟨Cfinal * (1 + Z) ^ Cfinal, by positivity, k₀, ?_⟩
  intro k hk t ht j hj i₀ y₀ ω hshell a b y w π hπ hslack m₀ i' hm₀ hcol₀
  dsimp only
  intro hTime hHeight σ hσ hReach hOffset
  let L : ℕ := k ^ 19
  let n := (k : ℝ) ^ 20
  let r := (2 : ℝ) ^ j * (L : ℝ)
  let sStar := r * n ^ υ
  let N := 4 * n ^ (101 / 100 : ℝ)
  let o := cutSite L i₀ y₀
  let h := (y₀ : ℝ) - t * ((i₀ : ℝ) * L)
  let hgt := fun z : Vertex 1 => lineOffset t h z
  let Q := fun l => scaleR μ l t
  let W := fun l => scaleW μ l t
  have hKbounds : kJoin ≤ k ∧ kBox ≤ k ∧ kFinal ≤ k ∧ kLayer ≤ k ∧ kRadius ≤ k ∧
      kTerminal ≤ k ∧ kSmall ≤ k := by dsimp only [k₀] at hk; simpa only [max_le_iff] using hk
  obtain ⟨hk₂, hl₀L, hQL₁, hRound⟩ := hLayer k hKbounds.2.2.2.1
  obtain ⟨_, hn, hbsn, hlogn, hrCap, _⟩ := hRadius k hKbounds.2.2.2.2.1
  obtain ⟨hL₁, hLr, _, hrn⟩ := center_radii_bounds (show 1 ≤ k by omega) hj
  have hL : 1 ≤ L := by
    exact_mod_cast (show (1 : ℝ) ≤ (L : ℝ) by simpa only [L, Nat.cast_pow] using hL₁)
  have hLpos : (0 : ℝ) < L := by exact_mod_cast (show 0 < L by omega)
  have hLr' : (L : ℝ) ≤ r := by simpa only [r, L, Nat.cast_pow] using hLr
  have hr₁ : 1 ≤ r := (by exact_mod_cast hL : (1 : ℝ) ≤ L).trans hLr'
  have hr := zero_lt_one.trans_le hr₁
  have hns : 1 ≤ n ^ υ := hbs.trans hbsn
  have hrs : r ≤ sStar := le_mul_of_one_le_right hr.le hns
  have hspos := hr.trans_le hrs
  have hnN : n ≤ N := by
    have hpN := Real.rpow_le_rpow_of_exponent_le hn (by norm_num : (1 : ℝ) ≤ 101 / 100)
    rw [Real.rpow_one] at hpN
    exact hpN.trans (le_mul_of_one_le_left (by positivity) (by norm_num))
  have hCap : big * sStar ≤ n := hrCap r hr.le (by simpa only [r, L, Nat.cast_pow] using hrn)
  have hBoxRadius : r ≤ N / (2 * Box) := by
    apply (le_div_iff₀ (by positivity : 0 < 2 * Box)).mpr
    calc
      _ = 2 * Box * r := by ring
      _ ≤ big * sStar := mul_le_mul
        ((mul_le_mul_of_nonneg_left (le_max_left Box _) (by norm_num)).trans (le_max_right 6 _))
        hrs hr.le hbig
      _ ≤ _ := hCap.trans hnN
  have hFinalRadius : r ≤ N / (2 * Box') := by
    apply (le_div_iff₀ (by positivity : 0 < 2 * Box')).mpr
    calc
      _ = 2 * Box' * r := by ring
      _ ≤ big * sStar := mul_le_mul (le_max_right 6 _) hrs hr.le hbig
      _ ≤ _ := hCap.trans hnN
  have h6s : 6 * sStar ≤ N := (mul_le_mul_of_nonneg_right (le_max_left 6 _) hspos.le).trans (hCap.trans hnN)
  have hrN : r ≤ N := by linarith only [hrs, h6s, hspos]
  have hGrowth' (d l : ℝ) (hd : 1 ≤ d) (hdl : d ≤ l) :
      c * (l / d) ^ (1 / 10 : ℝ) * Q d ≤ Q l ∧ Q l ≤ Real.sqrt (l / d) * Q d :=
    ⟨(hGrowth t ht d l hd hdl).1, (hGrowth t ht d l hd hdl).2.1⟩
  have hQpos (l : ℝ) (hl : 1 ≤ l) : 0 < Q l := (Provider.scaleR_spec μ (zero_lt_one.trans_le hl) t).1
  have hQL : 1 ≤ Q L := by
    exact hQL₁.trans (by simpa only [L, Nat.cast_pow] using
      (hGrowth t ht ((k : ℝ) ^ 19) ((k : ℝ) ^ 19) hL₁ le_rfl).2.2)
  have hQl (l : ℝ) (hl : (L : ℝ) ≤ l) : 1 ≤ Q l := hQL.trans (scaleR_mono μ hLpos hl t)
  have hWl (l : ℝ) (hl : (L : ℝ) ≤ l) : 1 ≤ W l := one_le_pow₀ (hQl l hl)
  have hSlopeRough (l : ℝ) (hl : (L : ℝ) ≤ l) : scaleU μ l t ≤ G ^ 2 * n ^ (-ξ) :=
    center_rough_slope μ t hξ (show 1 ≤ k by omega) (by simpa only [L, Nat.cast_pow] using hl)
      ((hRough l ((by exact_mod_cast hL : (1 : ℝ) ≤ L).trans hl) t ht).2.1.trans
        (hRough l ((by exact_mod_cast hL : (1 : ℝ) ≤ L).trans hl) t ht).2.2)
  have hshell' : shellZ μ t (y₀ - t * (i₀ * (k ^ 19))) (k ^ 19)
      (4 * ((k : ℝ) ^ 20) ^ (101 / 100 : ℝ)) c₁ uStar ε Cε lam i₀ r ω ≤ ENNReal.ofReal Z := by
    simpa only [r, L, Nat.cast_pow] using hshell
  have hTests (s : ℝ) (hs : (L : ℝ) ≤ s) (hs' : s ≤ N) :
      TestsWithError μ t L (i₀ - ⌊s / (L : ℝ)⌋₊) (i₀ + ⌊s / (L : ℝ)⌋₊) (2 * s) c₂ u e
        (fun l x y => q * (Z + Real.log (profileH μ t h s x y)) ^ q *
          chiRatio s r ^ γ * (1 + s / l) ^ γ * Q l) ω := by
    simpa only [L, r, N, n, h, Q, u, Nat.cast_pow] using hJoin k hKbounds.1 t ht i₀ y₀ ω r Z
      (by simpa only [L, Nat.cast_pow] using hLr') hrN hZ hshell' s
      (by simpa only [L, Nat.cast_pow] using hs) hs'
  have hTime' : |scaledU o r (π.getVert m₀)| ≤ 1 := by
    simpa only [r, o, L, Nat.cast_pow] using hTime
  have hHeight' : |scaledY μ t o r (π.getVert m₀)| ≤ R := by
    simpa only [r, o, L, Nat.cast_pow] using hHeight
  have hVisitHeight : |hgt (π.getVert m₀)| ≤ R * W r := by
    rw [center_offset_eq_scaled μ t L i₀ y₀ hr]
    exact mul_le_mul_of_nonneg_right hHeight' (scaleW_pos μ hr t).le
  have hcol : (π.getVert m₀).1 = i' * (L : ℤ) := by simpa only [L, Nat.cast_pow] using hcol₀
  have hv₀ : π.getVert m₀ = cutSite L i' ((π.getVert m₀).2 0) := by
    exact Prod.ext hcol (funext fun q => by rw [Subsingleton.elim q 0]; rfl)
  obtain ⟨ha', hb'⟩ := center_visit_cut_bounds hL π hπ hcol
  let reverse := decide (σ = -1)
  have hsign : σ = if reverse then (-1 : ℤ) else 1 := by rcases hσ with rfl | rfl <;> decide
  let d := fun v : ℕ => (2 : ℕ) ^ (j + jBase + v)
  let l := fun v : ℕ => (d v : ℝ) * L
  have hdpos (v : ℕ) : 0 < d v := by dsimp [d]; positivity
  have hdNext (v : ℕ) : d (v + 1) = 2 * d v := by dsimp [d]; rw [← Nat.add_assoc, pow_succ, mul_comm]
  have hlEq (v : ℕ) : l v = (bs * r) * (2 : ℝ) ^ v := by
    dsimp [l, d, bs, r]
    rw [Nat.cast_pow, Nat.cast_ofNat, pow_add, pow_add]
    ring
  have hlNext (v : ℕ) : l (v + 1) = 2 * l v := by simp only [l, hdNext, Nat.cast_mul, Nat.cast_ofNat, mul_assoc]
  have hlr (v : ℕ) : r ≤ l v := by
    rw [hlEq]
    exact (le_mul_of_one_le_left hr.le hbs).trans
      (le_mul_of_one_le_right (by positivity) (one_le_pow₀ (by norm_num)))
  have hlmon : Monotone l := by
    intro x y hxy
    rw [hlEq, hlEq]
    exact mul_le_mul_of_nonneg_left (pow_le_pow_right₀ (by norm_num) hxy) (by positivity)
  have hfac (v : ℕ) : (l v / r) ^ γ = aa * bγ ^ v := by
    rw [hlEq, show bs * r * (2 : ℝ) ^ v / r = bs * (2 : ℝ) ^ v by field_simp,
      Real.mul_rpow (by positivity) (by positivity)]
    change aa * ((2 : ℝ) ^ v) ^ γ = aa * ((2 : ℝ) ^ γ) ^ v
    rw [← Real.rpow_natCast_mul (by norm_num : (0 : ℝ) ≤ 2),
      ← Real.rpow_mul_natCast (by norm_num : (0 : ℝ) ≤ 2), mul_comm γ]
  obtain ⟨M, hTermLo, hTermHi⟩ := center_exists_dyadic_terminal (show 0 < bs * r by positivity)
    (mul_le_mul_of_nonneg_right hbsn hr.le |>.trans_eq (mul_comm ..))
  rw [← hlEq] at hTermLo hTermHi
  let cut := fun v : ℕ => i' + σ * (d v : ℤ)
  let site := fun v : ℕ => cutSite L (cut v) (walkCutHeight L (cut v) π)
  let X := fun v : ℕ => |lineOffset t 0 (site v - π.getVert m₀)| / W (l v)
  have hLag (v : ℕ) : (σ * ((cut v : ℝ) - i') * (L : ℝ) : ℝ) = l v := by
    rcases hσ with rfl | rfl <;> simp only [cut, l, Int.cast_add, Int.cast_mul,
      Int.cast_natCast, Int.cast_one, Int.cast_neg] <;> ring
  have hX (v : ℕ) (_hv : v ≤ M) : 0 ≤ X v :=
    div_nonneg (abs_nonneg _) (scaleW_pos μ (hr.trans_le (hlr v)) t).le
  have hXM : X M ≤ Real.log n ^ A₀ := by
    have hLag' : (σ * ((cut M : ℝ) - i') * (k : ℝ) ^ 19 : ℝ) = l M := by
      simpa only [L, Nat.cast_pow] using hLag M
    have hh := hOffset (cut M) (by rw [hLag']; simpa only [r, L, Nat.cast_pow] using hTermLo)
      (by rw [hLag']; simpa only [r, L, Nat.cast_pow] using hTermHi)
    rw [hLag'] at hh
    exact (div_le_iff₀ (scaleW_pos μ (hr.trans_le (hlr M)) t)).mpr hh
  have hCuts (v : ℕ) (hv : v ≤ M) : a ≤ cut v ∧ cut v ≤ b := by
    have hlv := (hlmon hv).trans hTermHi
    have hLz : (0 : ℤ) ≤ L := by positivity
    rcases hσ with rfl | rfl
    · constructor
      · change a ≤ i' + 1 * (d v : ℤ)
        omega
      · have hbR : 2 * sStar ≤ ((b : ℝ) - i') * L := by
          norm_num [sStar, r, n, L, Nat.cast_pow] at hReach ⊢
          exact hReach
        have hh := (le_of_mul_le_mul_right (hlv.trans hbR) hLpos)
        have hcast : ((d v : ℤ) : ℝ) ≤ (b : ℝ) - i' := by exact hh
        have hI : (d v : ℤ) ≤ b - i' := by exact_mod_cast hcast
        change i' + 1 * (d v : ℤ) ≤ b
        omega
    · constructor
      · have haR : 2 * sStar ≤ ((i' : ℝ) - a) * L := by
          norm_num [sStar, r, n, L, Nat.cast_pow, neg_sub] at hReach ⊢
          exact hReach
        have hh := (le_of_mul_le_mul_right (hlv.trans haR) hLpos)
        have hcast : ((d v : ℤ) : ℝ) ≤ (i' : ℝ) - a := by exact hh
        have hI : (d v : ℤ) ≤ i' - a := by exact_mod_cast hcast
        change a ≤ i' + -1 * (d v : ℤ)
        omega
      · change i' + -1 * (d v : ℤ) ≤ b
        omega
  have hex (v : ℕ) (hv : v ≤ M) :=
    center_walkCutHeight_spec_closed (by omega : 0 < L) π hπ (hCuts v hv).1 (hCuts v hv).2
  choose ix hIxLen hIxSite hIxBefore hIxAfter using hex
  have hSlack' : (reducedCost μ t (deriv (slopeCost μ) t) ω π : EReal) ≤
      cutReduced μ t L ω a b y w + ((B * Q r : ℝ) : EReal) := by
    simpa only [Q, r, L, Nat.cast_pow] using hslack
  have hθ (v : ℕ) : 1 ≤ l v / r := (one_le_div hr).mpr (hlr v)
  have hθM : l M / r ≤ 2 * n ^ υ := by
    apply (div_le_iff₀ hr).mpr
    linarith only [hTermHi]
  have hTerminal' : ρ₃ ^ M * Real.log n ^ A₀ ≤ 1 := hTerminal k hKbounds.2.2.2.2.2.1 M
    (by
      have hh := hTermLo
      rw [hlEq] at hh
      exact le_of_mul_le_mul_left (show r * n ^ υ ≤ r * (bs * 2 ^ M) by linarith only [hh]) hr)
  have hSmallStep (v : ℕ) (hv : v < M)
      (hParent : X (v + 1) ≤ Real.log n ^ A₀ + J * (aa * bγ ^ M) ^ 2) :
      D' * ((1 + X (v + 1)) ^ p + ((l v / r) ^ γ) ^ 2) * scaleU μ (l v) t ≤ us := by
    have hh := hSmall k hKbounds.2.2.2.2.2.2 (l M / r) (hθ M) hθM
    rw [← hfac M] at hParent
    have hQsmall := hSlopeRough (l v) (hLr'.trans (hlr v))
    have hxn := hX (v + 1) hv
    have hlog : 0 ≤ Real.log n := Real.log_nonneg hn
    have hExp : 0 ≤ p := zero_le_one.trans hp₁
    have hRel : (l v / r) ^ γ ≤ (l M / r) ^ γ :=
      Real.rpow_le_rpow (by positivity) (div_le_div_of_nonneg_right (hlmon hv.le) hr.le) hγ.le
    have hRel0 : 0 ≤ (l v / r) ^ γ := by positivity
    have hBound :
        D' * ((1 + X (v + 1)) ^ p + ((l v / r) ^ γ) ^ 2) * scaleU μ (l v) t ≤
          D' * ((1 + Real.log n ^ A₀ + J * ((l M / r) ^ γ) ^ 2) ^ p + ((l M / r) ^ γ) ^ 2) *
            (G ^ 2 * n ^ (-ξ)) := by
      have hnon := (scaleU_pos μ (hr.trans_le (hlr v)) t).le
      have hYle : 1 + X (v + 1) ≤ 1 + Real.log n ^ A₀ + J * ((l M / r) ^ γ) ^ 2 := by
        linarith only [hParent]
      have hYpow := Real.rpow_le_rpow (by positivity : 0 ≤ 1 + X (v + 1)) hYle hExp
      have hSq := pow_le_pow_left₀ hRel0 hRel 2
      have hFac := mul_le_mul_of_nonneg_left (add_le_add hYpow hSq) hD'.le
      exact mul_le_mul hFac hQsmall hnon (by positivity)
    apply hBound.trans
    have hhs := mul_le_mul_of_nonneg_right hh hus.le
    rw [one_mul] at hhs
    change D' * ((1 + Real.log n ^ A₀ + J * ((l M / r) ^ γ) ^ 2) ^ p + ((l M / r) ^ γ) ^ 2) *
      (G ^ 2 / us) * n ^ (-ξ) * us ≤ us at hhs
    convert hhs using 1
    field_simp
  have hTotalSlope (v : ℕ) (hv : v < M) (hSmall :
      D' * ((1 + X (v + 1)) ^ p + ((l v / r) ^ γ) ^ 2) * scaleU μ (l v) t ≤ us) :
      X (v + 1) * W (l (v + 1)) ≤ u * (2 * l v) := by
    have hl := hr.trans_le (hlr v)
    have hY := hX (v + 1) hv
    have hYpow : X (v + 1) ≤ (1 + X (v + 1)) ^ p := by
      have hh := Real.rpow_le_rpow_of_exponent_le (show 1 ≤ 1 + X (v + 1) by linarith only [hY]) hp₁
      rw [Real.rpow_one] at hh
      linarith only [hh]
    have hYfac : X (v + 1) ≤ D' * ((1 + X (v + 1)) ^ p + ((l v / r) ^ γ) ^ 2) :=
      hYpow.trans ((le_add_of_nonneg_right (sq_nonneg _)).trans (le_mul_of_one_le_left (by positivity) hD'₁))
    have hYsmall := (mul_le_mul_of_nonneg_right hYfac (scaleU_pos μ hl t).le).trans hSmall
    change X (v + 1) * (W (l v) / l v) ≤ us at hYsmall
    rw [← mul_div_assoc, div_le_iff₀ hl] at hYsmall
    have hWcomp := (center_scaleW_compare μ t hl (hlmon (show v ≤ v + 1 by omega))).2
    rw [hlNext, mul_div_cancel_right₀ _ hl.ne'] at hWcomp
    rw [hlNext]
    calc
      _ ≤ X (v + 1) * (2 * W (l v)) := mul_le_mul_of_nonneg_left hWcomp hY
      _ = 2 * (X (v + 1) * W (l v)) := by ring
      _ ≤ 2 * (us * l v) := by gcongr
      _ ≤ u * (2 * l v) := by
        have h : us ≤ u := (min_le_right u₀ (u / 2)).trans (by linarith only [hu])
        calc
          _ ≤ 2 * (u * l v) := by gcongr
          _ = _ := by ring
  have hRec (v : ℕ) (hv : v < M)
      (hParent : X (v + 1) ≤ Real.log n ^ A₀ + J * (aa * bγ ^ M) ^ 2) :
      X v ≤ ρ₂ * X (v + 1) + H * (aa * bγ ^ v) *
        (1 + Real.log (2 + X v + X (v + 1))) ^ q := by
    let l' := l v
    let s := 3 * l'
    let A := i₀ - (⌊s / (L : ℝ)⌋₊ : ℤ)
    let B' := i₀ + (⌊s / (L : ℝ)⌋₊ : ℤ)
    let i := if reverse then cut (v + 1) else i'
    let m := cut v
    let j' := if reverse then i' else cut (v + 1)
    let z := if reverse then walkCutHeight L (cut (v + 1)) π else (π.getVert m₀).2 0
    let z' := if reverse then (π.getVert m₀).2 0 else walkCutHeight L (cut (v + 1)) π
    let x₀ := cutSite L i z
    let x₁ := site v
    let x₂ := cutSite L j' z'
    have hl' : 0 < l' := hr.trans_le (hlr v)
    have hL' : (L : ℝ) ≤ l' := hLr'.trans (hlr v)
    have hsf : (L : ℝ) ≤ s := hL'.trans (by dsimp [s]; linarith only [hl'])
    have hsN : s ≤ N := by
      have hh := (hlmon hv.le).trans hTermHi
      dsimp [s, l']
      linarith only [hh, h6s]
    have hnear := center_visit_cut_near (by omega : 0 < L) hr (hlr v) hcol hTime'
    have hWin := center_dyadic_window (by omega : 0 < L) (hdpos v) hnear reverse
    have hicut : i = if reverse then i' - 2 * (d v : ℤ) else i' := by
      rcases hσ with rfl | rfl <;> simp [i, reverse, cut, hdNext, sub_eq_add_neg]
    have hmcut : m = if reverse then i' - (d v : ℤ) else i' + d v := by
      rcases hσ with rfl | rfl <;> simp [m, reverse, cut, sub_eq_add_neg]
    have hjcut : j' = if reverse then i' else i' + 2 * (d v : ℤ) := by
      rcases hσ with rfl | rfl <;> simp [j', reverse, cut, hdNext]
    have hWin' : (A ≤ if reverse then i else i - 1) ∧ (if reverse then j' + 1 else j') ≤ B' ∧
        i < m ∧ m < j' ∧ ((m : ℝ) - i) * L = l' ∧ ((j' : ℝ) - m) * L = l' := by
      rw [hicut, hmcut, hjcut]
      exact hWin
    obtain ⟨hwi, hwj, him, hmj, hLag₁, hLag₂⟩ := hWin'
    have hia : a ≤ i := by
      have hh := (hCuts (v + 1) hv).1
      change a ≤ (if reverse then cut (v + 1) else i')
      split <;> assumption
    have hjb : j' ≤ b := by
      have hh := (hCuts (v + 1) hv).2
      change (if reverse then i' else cut (v + 1)) ≤ b
      split <;> assumption
    obtain ⟨p₁, p₂, hp₁, hp₂, hCosts⟩ := center_dyadic_halves hL μ t ω π hπ
      hm₀ (hIxLen v hv.le) (hIxLen (v + 1) hv) hv₀ (hIxSite v hv.le) (hIxSite (v + 1) hv)
      (hIxBefore v hv.le) (hIxAfter v hv.le) (hIxBefore (v + 1) hv) (hIxAfter (v + 1) hv)
      (B * Q r) hSlack' reverse hia him hmj hjb
    let wL := lineOffset t 0 (x₁ - x₀)
    let wR := lineOffset t 0 (x₂ - x₁)
    let w₁ := if reverse then wR else wL
    let w₂ := if reverse then wL else wR
    let AL := reducedCost μ t (deriv (slopeCost μ) t) ω p₁
    let AR := reducedCost μ t (deriv (slopeCost μ) t) ω p₂
    let A₁ := if reverse then AR else AL
    let A₂ := if reverse then AL else AR
    have hSignOffset (z x : Vertex 1) : |lineOffset t 0 (z - x)| = |lineOffset t 0 (x - z)| := by
      rw [← lineOffset_sub t 0 x z, ← lineOffset_sub t 0 z x, abs_sub_comm]
    have hxEq : |w₁| / W l' = X v := by
      by_cases hrev : reverse = true
      · have hh : w₁ = lineOffset t 0 (cutSite L i' ((π.getVert m₀).2 0) - site v) := by
          simp [w₁, wR, x₂, x₁, j', z', hrev]
        rw [hh, ← hv₀, hSignOffset]
      · have hh : w₁ = lineOffset t 0 (site v - cutSite L i' ((π.getVert m₀).2 0)) := by
          simp [w₁, wL, x₀, x₁, i, z, hrev]
        rw [hh, ← hv₀]
    have hwSum : w₁ + w₂ = lineOffset t 0 (x₂ - x₀) := by
      have hh : wL + wR = lineOffset t 0 (x₂ - x₀) := by
        dsimp only [wL, wR]
        rw [← lineOffset_sub t 0 x₀ x₁, ← lineOffset_sub t 0 x₁ x₂, ← lineOffset_sub t 0 x₀ x₂]
        ring
      by_cases hrev : reverse = true
      · simpa only [w₁, w₂, hrev, ite_true, add_comm wR wL] using hh
      · simpa [w₁, w₂, hrev] using hh
    have hyEq : |w₁ + w₂| / W (2 * l') = X (v + 1) := by
      rw [hwSum]
      change _ = _ / W (l (v + 1))
      rw [hlNext]
      by_cases hrev : reverse = true
      · have hx₀ : x₀ = site (v + 1) := by simp [x₀, i, z, site, hrev]
        have hx₂ : x₂ = cutSite L i' ((π.getVert m₀).2 0) := by simp [x₂, j', z', hrev]
        rw [hx₀, hx₂, ← hv₀, hSignOffset]
      · have hx₂ : x₂ = site (v + 1) := by simp [x₂, j', z', site, hrev]
        have hx₀ : x₀ = cutSite L i' ((π.getVert m₀).2 0) := by simp [x₀, i, z, hrev]
        rw [hx₀, hx₂, ← hv₀]
    have hsmall' := hSmallStep v hv hParent
    have hUSlope : D * ((1 + |w₁ + w₂| / W (2 * l')) ^ p + ((l' / r) ^ γ) ^ 2) *
        scaleU μ l' t ≤ us := by
      rw [hyEq]
      exact (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right (le_max_left D 1)
        (add_nonneg (Real.rpow_nonneg (by linarith only [hX (v + 1) hv]) _) (sq_nonneg _)))
        (scaleU_pos μ hl' t).le).trans hsmall' 
    have hTot : |w₁ + w₂| ≤ u * (2 * l') := by
      have hh := hTotalSlope v hv hsmall'
      rw [← hyEq, hlNext, div_mul_cancel₀ _ (scaleW_pos μ (by positivity : 0 < 2 * l') t).ne'] at hh
      exact hh
    have hoHeight : |lineOffset t h (if reverse then x₂ else x₀)| ≤ R * W r := by
      have hh : (if reverse then x₂ else x₀) = cutSite L i' ((π.getVert m₀).2 0) := by
        by_cases hrev : reverse = true <;> simp [x₀, x₂, i, j', z, z', hrev]
      rw [hh, ← hv₀]
      exact hVisitHeight
    let Err := E * ((l' / r) ^ γ * (1 + Real.log (2 + X v + X (v + 1))) ^ q) * Q l'
    have hEtest (d' : ℝ) (hd₁ : (L : ℝ) ≤ d') (hd₂ : d' ≤ 2 * l')
        (x y : Vertex 1)
        (hx : |lineOffset t h x| ≤ ((R + 3) * (2 + X v + X (v + 1))) * W l')
        (hy : |lineOffset t h y| ≤ ((R + 3) * (2 + X v + X (v + 1))) * W l') :
        q * (Z + Real.log (profileH μ t h s x y)) ^ q * chiRatio s r ^ γ * (1 + s / d') ^ γ * Q d' ≤ Err := by
      obtain ⟨hLo, hHi⟩ := center_step_profileH μ t h hl' (by
        have hxv := hX v hv.le
        have hyv := hX (v + 1) hv
        positivity) hx hy
      have hHi' := hHi.trans (show
        2 + 2 * ((R + 3) * (2 + X v + X (v + 1))) ≤ H₀ * (2 + X v + X (v + 1)) by
          dsimp [H₀]
          linarith only [hX v hv.le, hX (v + 1) hv])
      have hh := hErrors Q hQpos hGrowth' r l' d' (X v) (X (v + 1)) (profileH μ t h s x y)
        hr₁ (hlr v) ((by exact_mod_cast hL : (1 : ℝ) ≤ L).trans hd₁) hd₂
        (hX v hv.le) (hX (v + 1) hv) hLo hHi'
      exact hh.trans_eq (by dsimp [Err]; ring)
    have hK_lag := hProfile t ht l' (hr₁.trans (hlr v))
    have hK_2lag := (hProfile t ht (2 * l') (by linarith only [hr₁.trans (hlr v), hl'])).2 (w₁ + w₂)
    have htest := center_local_joined_tests hL (hTests s hsf hsN) reverse hwi hwj him hmj hR.le hc₂.le
      he.le (he'.le.trans (by norm_num)) (show 0 ≤ B by linarith only [hB])
      hr (hlr v) hL' (by dsimp [s]; linarith only [hl']) hLag₁ hLag₂ (hWl _ hL')
      (by simpa only [u, L, Nat.cast_pow] using hRound) p₁ p₂ hp₁ hp₂
      (fun d => ((hK_lag.2 d).1)) hCosts hoHeight hTot Err
      (by
        intro d hd hd' x y hx hy
        apply hEtest d hd hd' x y
        · change |lineOffset t h x| ≤ (R + 3) * (2 + |w₁| / W l' + |w₁ + w₂| / W (2 * l')) * W l' at hx
          rwa [hxEq, hyEq] at hx
        · change |lineOffset t h y| ≤ (R + 3) * (2 + |w₁| / W l' + |w₁ + w₂| / W (2 * l')) * W l' at hy
          rwa [hxEq, hyEq] at hy)
    obtain ⟨hlin₁, hlin₂, hupp, hShape⟩ := htest
    have hstep := hStep t l' ((l' / r) ^ γ) w₁ w₂ A₁ A₂ hl' (hQl _ hL')
      (Real.one_le_rpow (hθ v) hγ.le)
    dsimp only at hstep
    have hrec := hstep (by simpa only [Err, ← hxEq, ← hyEq] using hlin₁)
      (by simpa only [Err, ← hxEq, ← hyEq] using hlin₂) hK_2lag.1 hK_2lag.2
      (by simpa only [Err, ← hxEq, ← hyEq] using hupp) hUSlope
      (fun h₁ h₂ => by
        have hUle := min_le_right u₀ (u / 2)
        simpa only [Err, ← hxEq, ← hyEq] using hShape
          (h₁.trans (mul_le_mul_of_nonneg_right hUle hl'.le))
          (h₂.trans (mul_le_mul_of_nonneg_right hUle hl'.le)))
      (fun E₁ E₂ E₃ slack hE₁ hE₂ hE₃ hSlack h₁ h₂ =>
        hContract t ht l' ((by simpa only [L, Nat.cast_pow] using hl₀L : l₀ ≤ (L : ℝ)).trans hL')
          w₁ w₂ A₁ A₂ E₁ E₂ E₃ slack hE₁ hE₂ hE₃ hSlack
          (h₁.trans (mul_le_mul_of_nonneg_right (min_le_left u₀ (u / 2)) hl'.le))
          (h₂.trans (mul_le_mul_of_nonneg_right (min_le_left u₀ (u / 2)) hl'.le)))
    change |w₁| / W l' ≤ ρ₂ * (|w₁ + w₂| / W (2 * l')) +
      H * ((l v / r) ^ γ * (1 + Real.log (2 + |w₁| / W l' + |w₁ + w₂| / W (2 * l'))) ^ q) at hrec
    simpa only [hxEq, hyEq, hfac, mul_assoc] using hrec
  have hDX := hDyadic X M aa (Real.log n ^ A₀) haa
    (Real.rpow_nonneg (Real.log_nonneg hn) _) hX hXM hRec 0 (Nat.zero_le _)
  have hX0 : X 0 ≤ V := by
    rw [Nat.sub_zero, pow_zero, mul_one] at hDX
    have hh := (mul_le_mul_of_nonneg_left hXM (pow_nonneg hρ₃.le M)).trans hTerminal'
    dsimp [V]
    linarith only [hDX, hh]
  have hlBase : l 0 = bs * r := by rw [hlEq, pow_zero, mul_one]
  let m₁ := ix 0 (Nat.zero_le M)
  have hm₁ : m₁ ≤ π.length := hIxLen 0 (Nat.zero_le M)
  have hv₁ : π.getVert m₁ = site 0 := hIxSite 0 (Nat.zero_le M)
  have hSideCut : ((site 0).1 : ℝ) - (π.getVert m₀).1 = (σ : ℝ) * (l 0) := by
    change (((cut 0 * (L : ℤ) : ℤ) : ℝ) - ((π.getVert m₀).1 : ℝ)) = _
    rw [hcol]
    simp only [cut, l, Int.cast_mul, Int.cast_add, Int.cast_natCast]
    ring
  have hOut : |scaledU o r (site 0) - scaledU o r (π.getVert m₀)| = bs := by
    rw [compact_scaledU_sub, hSideCut, hlBase, abs_div, abs_of_pos hr, abs_mul,
      abs_of_nonneg (by positivity : 0 ≤ bs * r)]
    rcases hσ with rfl | rfl <;> norm_num <;> rw [mul_div_cancel_right₀ _ hr.ne']
  have hU₀ : |scaledU o r (π.getVert m₀)| ≤ Box := hTime'.trans (by linarith only [hBox])
  have hU₁ : |scaledU o r (site 0)| ≤ Box := by
    have hh := abs_add_le (scaledU o r (site 0) - scaledU o r (π.getVert m₀))
      (scaledU o r (π.getVert m₀))
    rw [sub_add_cancel, hOut] at hh
    exact (hh.trans (by linarith only [hTime'] : _ ≤ 1 + bs)).trans (le_max_left ..)
  have hY₀ : |scaledY μ t o r (π.getVert m₀)| ≤ Box :=
    hHeight'.trans ((le_add_of_nonneg_right (by positivity : 0 ≤ bs * V)).trans (le_max_right ..))
  have hYDiff : |scaledY μ t o r (site 0) - scaledY μ t o r (π.getVert m₀)| ≤ bs * V := by
    rw [compact_scaledY_sub, abs_div, abs_of_pos (scaleW_pos μ hr t)]
    apply (div_le_iff₀ (scaleW_pos μ hr t)).mpr
    have hXscaled := (div_le_iff₀ (scaleW_pos μ (hr.trans_le (hlr 0)) t)).mp hX0
    have hWcomp := (center_scaleW_compare μ t hr (hlr 0)).2
    rw [hlBase, mul_div_cancel_right₀ _ hr.ne'] at hWcomp
    rw [hlBase] at hXscaled
    exact hXscaled.trans ((mul_le_mul_of_nonneg_left hWcomp hV.le).trans_eq (by ring))
  have hY₁ : |scaledY μ t o r (site 0)| ≤ Box := by
    have hh := abs_add_le (scaledY μ t o r (site 0) - scaledY μ t o r (π.getVert m₀))
      (scaledY μ t o r (π.getVert m₀))
    rw [sub_add_cancel] at hh
    exact (hh.trans (by linarith only [hYDiff, hHeight'] : _ ≤ R + bs * V)).trans (le_max_right ..)
  let i := if reverse then cut 0 else i'
  let j' := if reverse then i' else cut 0
  let z := if reverse then walkCutHeight L (cut 0) π else (π.getVert m₀).2 0
  let z' := if reverse then (π.getVert m₀).2 0 else walkCutHeight L (cut 0) π
  let im := if reverse then m₁ else m₀
  let jm := if reverse then m₀ else m₁
  have hiV : π.getVert im = cutSite L i z := by
    by_cases hrev : reverse = true
    · simpa [im, i, z, hrev, site] using hv₁
    · simpa [im, i, z, hrev] using hv₀
  have hjV : π.getVert jm = cutSite L j' z' := by
    by_cases hrev : reverse = true
    · simpa [jm, j', z', hrev] using hv₀
    · simpa [jm, j', z', hrev, site] using hv₁
  have hiA : a ≤ i := by
    have hh := (hCuts 0 (Nat.zero_le M)).1
    change a ≤ (if reverse then cut 0 else i')
    split <;> assumption
  have hjB : j' ≤ b := by
    have hh := (hCuts 0 (Nat.zero_le M)).2
    change (if reverse then i' else cut 0) ≤ b
    split <;> assumption
  have hij : i < j' := by
    have hd := hdpos 0
    rcases hσ with rfl | rfl <;> simp [i, j', reverse, cut] <;> omega
  have hSep : ((j' : ℝ) - i) * L / r = bs := by
    have hh : ((j' : ℝ) - i) * L = l 0 := by
      rcases hσ with rfl | rfl <;> simp [j', i, reverse, cut, l]
    rw [hh, hlBase, mul_div_cancel_right₀ _ hr.ne']
  have hSep' : (1 / Box : ℝ) ≤ ((j' : ℝ) - i) * L / r := by
    rw [hSep]
    exact ((div_le_one (by positivity)).mpr (by linarith only [hBox])).trans hbs
  have hSqI : |scaledU o r (cutSite L i z)| ≤ Box ∧ |scaledY μ t o r (cutSite L i z)| ≤ Box := by
    by_cases hrev : reverse = true
    · simpa [i, z, hrev, site] using And.intro hU₁ hY₁
    · simpa [i, z, hrev, ← hv₀] using And.intro hU₀ hY₀
  have hSqJ : |scaledU o r (cutSite L j' z')| ≤ Box ∧ |scaledY μ t o r (cutSite L j' z')| ≤ Box := by
    by_cases hrev : reverse = true
    · simpa [j', z', hrev, ← hv₀] using And.intro hU₀ hY₀
    · simpa [j', z', hrev, site] using And.intro hU₁ hY₁
  have hBoxT := hBoxTest k hKbounds.2.1 t ht r
    (by simpa only [L, Nat.cast_pow] using hLr') hBoxRadius i₀ y₀ ω Z hZ hshell'
  obtain ⟨S, hSCut, hS⟩ := (hBoxT.1 i j' z z' hSqI hSqJ
    (by simpa only [L, Nat.cast_pow] using hSep')).1
  have himj : im ≤ jm := by
    rcases hσ with rfl | rfl
    · change m₀ ≤ m₁
      by_contra! h
      have hh := hIxAfter 0 (Nat.zero_le M) m₀ h.le hm₀
      have hh' : ((site 0).1 : ℝ) ≤ (π.getVert m₀).1 := by exact_mod_cast hh
      norm_num at hSideCut
      linarith only [hh', hSideCut, hr.trans_le (hlr 0)]
    · change m₁ ≤ m₀
      by_contra! h
      have hh := hIxBefore 0 (Nat.zero_le M) m₀ h
      have hh' : ((π.getVert m₀).1 : ℝ) ≤ (site 0).1 := by exact_mod_cast hh
      norm_num at hSideCut
      linarith only [hh', hSideCut, hr.trans_le (hlr 0)]
  have hjm : jm ≤ π.length := by
    change (if reverse then m₀ else m₁) ≤ π.length
    split <;> assumption
  have hpCost := center_indexed_portion_slack hL hiA hij hjB μ t ω π hπ himj hiV hjV
    (B * Q r) hSlack'
  rw [hSCut, ← EReal.coe_add, EReal.coe_le_coe_iff] at hpCost
  have hBcost : segmentReduced μ t ω π im jm ≤ Box' * Q r := by
    apply hpCost.trans
    have hh := (le_abs_self S).trans hS
    have hb' : Cbox * (1 + Z) ^ Cbox + B ≤ Box' := le_max_right .. 
    have hbQ := mul_le_mul_of_nonneg_right hb' (hQpos r hr₁).le
    linarith only [hh, hbQ]
  let pClip := (π.drop im).take (jm - im)
  have heClip : (π.drop im).getVert (jm - im) = π.getVert jm := by
    rw [SimpleGraph.Walk.drop_getVert, Nat.add_sub_of_le himj]
  have hpClip : IsLayeredWalk L a b pClip := compact_layered_take_drop π hπ im (jm - im)
  have hFinalT := hFinal k hKbounds.2.2.1 t ht r
    (by simpa only [L, Nat.cast_pow] using hLr') hFinalRadius i₀ y₀ ω Z hZ hshell'
  have hCompactP := hFinalT.2.1 a b (π.getVert im) ((π.drop im).getVert (jm - im)) pClip hpClip
    (by
      rw [hiV]
      exact ⟨hSqI.1.trans (le_max_left ..), hSqI.2.trans (le_max_left ..)⟩)
    (by
      rw [heClip, hjV]
      exact ⟨hSqJ.1.trans (le_max_left ..), hSqJ.2.trans (le_max_left ..)⟩)
    (by
      rw [← compact_segmentReduced_eq μ t ω π himj]
      exact hBcost)
  let OnSide := fun m : ℕ => m ≤ π.length ∧ 0 ≤ σ * ((m : ℤ) - m₀) ∧
    (σ * ((π.getVert m).1 - (π.getVert m₀).1) : ℝ) ≤ B * r
  have hinside (m : ℕ) (hm : OnSide m) : im ≤ m ∧ m ≤ jm := by
    have hgap : B * r < l 0 := by
      rw [hlBase]
      exact mul_lt_mul_of_pos_right hjBase hr
    rcases hm with ⟨hmLen, hmSide, hmColumn⟩
    rcases hσ with rfl | rfl
    · change m₀ ≤ m ∧ m ≤ m₁
      norm_num at hmSide hmColumn hSideCut
      refine ⟨by omega, ?_⟩
      by_contra! hm
      have hh := hIxAfter 0 (Nat.zero_le M) m hm.le hmLen
      have hh' : ((site 0).1 : ℝ) ≤ (π.getVert m).1 := by exact_mod_cast hh
      linarith only [hh', hmColumn, hSideCut, hgap]
    · change m₁ ≤ m ∧ m ≤ m₀
      norm_num at hmSide hmColumn hSideCut
      refine ⟨?_, by omega⟩
      by_contra! hm
      have hh := hIxBefore 0 (Nat.zero_le M) m hm
      have hh' : ((π.getVert m).1 : ℝ) ≤ (site 0).1 := by exact_mod_cast hh
      linarith only [hh', hmColumn, hSideCut, hgap]
  simpa only [OnSide, o, r, L, Nat.cast_pow] using
    center_transfer_compact μ t ω π im jm hjm r L (Cfinal * (1 + Z) ^ Cfinal) OnSide hinside (by simpa only [L, Nat.cast_pow, o] using hCompactP)

end FPPCurvature
