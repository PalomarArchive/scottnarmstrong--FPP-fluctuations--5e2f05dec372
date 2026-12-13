module

public import FPPFluctuations.Curvature.Identity.Defs.Tests
import FPPFluctuations.Curvature.Identity.Compact.ShellAbsolute
import FPPFluctuations.Curvature.Identity.Compact.Coefficients
import FPPFluctuations.Curvature.Identity.Compact.Linear
import FPPFluctuations.Curvature.Identity.Compact.Errors
import FPPFluctuations.Curvature.Identity.Compact.EndpointAtRadius
import FPPFluctuations.Curvature.Identity.Compact.Speed
import FPPFluctuations.Curvature.Identity.Compact.SizeCases
import FPPFluctuations.Curvature.Identity.Compact.WalkBounds
import FPPFluctuations.Curvature.Profile.Scale.Ratio
import FPPFluctuations.Lattice.Convex.Strict
import FPPFluctuations.Curvature.Identity.Compact.Scales
import FPPFluctuations.Curvature.Identity.Compact.WalkEstimates
import FPPFluctuations.Curvature.Identity.Compact.Window
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Uniform endpoint continuity from the shell, shape and displacement tests. -/

public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

namespace FPPCurvature

open CurvatureVariance FPPLattice

/-- Endpoint continuity of the cut minimum under the published input theorems. -/
theorem compact_cut_continuity_of_shellZ_le_of_inputs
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
    (h_scaleR_growth : ∀ (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (_hF : UsefulLaw F) (P : Measure (Config 1)) [IsProbabilityMeasure P] (_hP : IsIIDWeights P F)
    (μ : PtNorm 1) (_hμ : IsTimeConstant P μ) (K : ℝ) (_hK : 1 ≤ K),
    ∃ c : ℝ, 0 < c ∧ ∀ t : ℝ, |t| ≤ K → ∀ r s : ℝ, 1 ≤ r → r ≤ s →
      c * (s / r) ^ (1 / 10 : ℝ) * scaleR μ r t ≤ scaleR μ s t ∧
      scaleR μ s t ≤ Real.sqrt (s / r) * scaleR μ r t ∧
      c * s ^ (1 / 4 : ℝ) ≤ scaleR μ s t)
    (h_profile : ∀ (F : Measure ℝ≥0) [IsProbabilityMeasure F] (_hU : UsefulLaw F)
    (P : Measure (Config 1)) [IsProbabilityMeasure P] (_hP : IsIIDWeights P F)
    (μ : PtNorm 1) (_hμ : IsTimeConstant P μ),
    ∃ p₀ p₁ c C u₀ : ℝ, 1 < p₀ ∧ p₀ ≤ p₁ ∧ 0 < c ∧ 0 < C ∧ 0 < u₀ ∧
      ∀ t : ℝ, |t| ≤ 5 / 4 → ∀ s : ℝ, 1 ≤ s →
        (∀ B : ℝ, 1 ≤ B → B * scaleU μ s t ≤ u₀ →
          c * B ^ p₀ * scaleR μ s t ≤ profileE μ t s B ∧
          profileE μ t s B ≤ C * B ^ p₁ * scaleR μ s t) ∧
        (∀ y : ℝ, 0 ≤ profileK μ t s y ∧
          profileK μ t s y ≤ C * (1 + |y| / scaleW μ s t) ^ p₁ * scaleR μ s t))
    (h_strict : ∀ (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (_hU : UsefulLaw F) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (_hP : IsIIDWeights P F) (μ : PtNorm 1) (_hμ : IsTimeConstant P μ),
    StrictConvex ℝ {x : Pt 1 | μ.1 x ≤ 1})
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
    (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hU : UsefulLaw F) (P : Measure (Config 1)) [IsProbabilityMeasure P] (hP : IsIIDWeights P F)
    (μ : PtNorm 1) (hμ : IsTimeConstant P μ) :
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
      ∀ i j y w : ℤ, InSq (cutSite ((k ^ 19)) i y) → InSq (cutSite ((k ^ 19)) j w) →
        1 / B ≤ ((j - i) * (k ^ 19) : ℝ) / r →
        ∀ y' w' : ℤ, InSq (cutSite ((k ^ 19)) i y') → InSq (cutSite ((k ^ 19)) j w') →
          ∀ v : ℝ, v ≤ 1 →
            |scaledY μ t o r (cutSite ((k ^ 19)) i y') - scaledY μ t o r (cutSite ((k ^ 19)) i y)| ≤ v →
            |scaledY μ t o r (cutSite ((k ^ 19)) j w') - scaledY μ t o r (cutSite ((k ^ 19)) j w)| ≤ v →
            ∀ S S' : ℝ, cutReduced μ t ((k ^ 19)) ω i j y w = (S : EReal) →
              cutReduced μ t ((k ^ 19)) ω i j y' w' = (S' : EReal) →
              |S' - S| ≤ Cst * (v + (k ^ 19) / r) ^ (1 / 20 : ℝ) * scaleR μ r t := by
  intro c₁ uStar hc₁ huStar huStar'
  obtain ⟨p₀, p, cP, CP, up, hp₀, hp, hcP, hCP, hup, hprofile⟩ := h_profile F hU P hP μ hμ
  have hp₁ : 1 ≤ p := by linarith
  have hp' : 0 < p := by linarith
  obtain ⟨ρ₁, hρ₁, hρ₁', hiter⟩ := h_displacement_iterate F hU P hP μ hμ
  let ρ := (ρ₁ + 1) / 2
  have hρ : 0 ≤ ρ := by dsimp [ρ]; linarith
  have hρ' : ρ < 1 := by dsimp [ρ]; linarith
  obtain ⟨uI, εI, huI, hεI, hiter⟩ := hiter ρ (by dsimp [ρ]; linarith) hρ'
  let ε' := min (εI / 2) (1 / 20)
  have he' : 0 < ε' := lt_min (by positivity) (by norm_num)
  have heI : ε' < εI := (min_le_left ..).trans_lt (by linarith)
  have he'₁ : ε' < 1 / 10 := (min_le_right ..).trans_lt (by norm_num)
  obtain ⟨CI, lI, hCI, hlI, hiter⟩ := hiter ε' he' heI
  let γ := min (1 / 100) (1 / (20 * p))
  have hγ : 0 < γ := lt_min (by norm_num) (by positivity)
  have hγ₁ : γ < 1 / 40 := (min_le_left ..).trans_lt (by norm_num)
  have hγ₂ : γ ≤ 1 / 20 := (min_le_left ..).trans (by norm_num)
  have hγp : γ * p ≤ 1 / 20 := by
    have hh := (le_div_iff₀ (show 0 < 20 * p by positivity)).mp (min_le_right (1 / 100) (1 / (20 * p)))
    change γ * (20 * p) ≤ 1 at hh
    linarith only [hh]
  let u₀ := min uI (uStar / 4)
  have hu₀ : 0 < u₀ := lt_min huI (by positivity)
  have hu₀' : u₀ ≤ 1 := (min_le_right ..).trans (by linarith)
  have hU₀ : u₀ ≤ uStar / 2 := (min_le_right ..).trans (by linarith)
  have hstrict := h_strict F hU P hP μ hμ
  obtain ⟨gap, hgap, hAngular⟩ := compact_profileK_angular_gap μ hstrict
    (fun t ht v => ((hprofile t ht 1 le_rfl).2 v).1) hu₀ hu₀'
  let U₀ := min 1 (uStar / 4)
  have hUpos : 0 < U₀ := lt_min zero_lt_one (by positivity)
  obtain ⟨gapU, hgapU, hminU⟩ :=
    exists_le_secondDiff_of_strictConvex μ hstrict (5 / 4) U₀ hUpos
  obtain ⟨rU, hrU, hcutU⟩ := profileScale_exists_scaleU_le μ hUpos hgapU hminU
  obtain ⟨kU, hkU⟩ := exists_nat_ge (max rU lI)
  obtain ⟨εJ, hεJ, hJ⟩ :=
    h_joinedTests_of_shellZ_le F hU P hP μ hμ c₁ uStar hc₁ huStar huStar' γ ε' hγ hγ₁ he' he'₁
  obtain ⟨εA, hεA, hAbs⟩ :=
    compact_cut_absolute_of_shellZ_le_of_inputs h_joinedTests_of_shellZ_le h_scaleR_growth
      h_profile h_strict F hU P hP μ hμ c₁ uStar hc₁ huStar huStar'
  refine ⟨min εA εJ, lt_min hεA hεJ, ?_⟩
  intro ε hε hε' Cε hCε
  obtain ⟨lamJ, hlamJ, hJ⟩ := hJ ε hε (hε'.trans_le (min_le_right ..)) Cε hCε
  obtain ⟨lamA, hlamA, hAbs⟩ := hAbs ε hε (hε'.trans_le (min_le_left ..)) Cε hCε
  refine ⟨min lamA lamJ, lt_min hlamA hlamJ, ?_⟩
  intro lam hlam hlam' B hB
  obtain ⟨a, Cj, ha, hCj, kJ, hJ⟩ := hJ lam hlam (hlam'.trans (min_le_right ..))
  obtain ⟨BA, hBA, kA, hAbs⟩ := hAbs lam hlam (hlam'.trans (min_le_left ..)) B hB
  obtain ⟨c, hc, hg⟩ := h_scaleR_growth F hU P hP μ hμ (5 / 4) (by norm_num)
  let D := B + 2
  let H := 2 * D
  have hD : 1 ≤ D := by dsimp [D]; linarith
  have hH : 1 ≤ H := by dsimp [H]; linarith
  have hHp : 0 < H := zero_lt_one.trans_le hH
  obtain ⟨K, hK, hscale⟩ := compact_scaleR_upper (D := H) hc
  let H₀ := 2 + 2 / c ^ 2
  have hH₀ : 1 ≤ H₀ := by dsimp [H₀]; linarith only [show 0 ≤ 2 / c ^ 2 by positivity]
  obtain ⟨E₀, hE₀, hErr⟩ := compact_joined_error hCj hD hγ hγ₂ hK hH₀
  obtain ⟨CL, hCL, hlog⟩ := compact_log_error_bound hCj hH₀
  let B₀ := B + BA + 1
  have hB₀ : 0 < B₀ := by dsimp [B₀]; linarith
  obtain ⟨J, hJP, hJM⟩ := compact_walk_coefficients hHp ha hK hB₀.le
  let Jc := max (2 * B) (1 / c ^ 2)
  have hJc : 0 < Jc := (show 0 < 2 * B by linarith).trans_le (le_max_left ..)
  let Kglob := Real.sqrt (1 + J) * H ^ (1 / 20 : ℝ)
  let Krel := Cj * CL * Real.sqrt (1 + J) * D ^ (2 * γ)
  let Kspd := 2 * J * Jc + CI * (2 + 4 * Krel) / (1 - ρ)
  have hGlob : 0 ≤ Kglob := by dsimp [Kglob]; positivity
  have hRel : 0 ≤ Krel := by dsimp [Krel]; positivity
  have hSpd : 0 ≤ Kspd := by
    have h := sub_pos.mpr hρ'
    dsimp [Kspd]
    positivity
  let Jloss := (((1 + ε') * CP * (2 + Kspd) ^ p + 2 * Krel) * K * (2 : ℝ) ^ (γ * p))
  let Ctot := max (2 * Jloss) (max (2 * BA * (4 : ℝ) ^ (1 / 20 : ℝ))
    (2 * BA * B ^ (1 / 20 : ℝ)))
  let Cpow := max BA Cj
  let CB := max (Ctot * (2 + E₀) ^ (2 * p)) (2 * p * Cpow)
  have hCB : 0 < CB := (mul_pos (by positivity : 0 < 2 * p)
    (hBA.trans_le (le_max_left ..))).trans_le (le_max_right ..)
  let G := (1 - ε') * gap
  have hG : 0 < G := mul_pos (sub_pos.mpr (he'₁.trans (by norm_num))) hgap
  obtain ⟨kG, hkG⟩ := exists_nat_ge (4 * (B₀ + 3 * Kglob) / G)
  refine ⟨CB, hCB, max 2 (max kA (max kJ (max kU kG))), ?_⟩
  intro k hk t ht r hrL hrN i₀ y₀ ω Z hZ hshell
  dsimp only
  let L : ℕ := k ^ 19
  let o := cutSite L i₀ y₀
  let N := 4 * ((k : ℝ) ^ 20) ^ (101 / 100 : ℝ)
  let s := D * r
  let i : ℤ := i₀ - ⌊s / (L : ℝ)⌋₊
  let j : ℤ := i₀ + ⌊s / (L : ℝ)⌋₊
  let h := (y₀ : ℝ) - t * ((i₀ : ℝ) * L)
  let E := fun l x y => Cj * (Z + Real.log (profileH μ t h s x y)) ^ Cj *
    chiRatio s r ^ γ * (1 + s / l) ^ γ * scaleR μ l t
  let Q := scaleR μ r t
  let Y := scaledY μ t o r
  have hkA : kA ≤ k := (le_max_left ..).trans ((le_max_right ..).trans hk)
  have hkJ : kJ ≤ k := (le_max_left ..).trans ((le_max_right ..).trans ((le_max_right ..).trans hk))
  have hkU' : kU ≤ k := (le_max_left ..).trans
    ((le_max_right ..).trans ((le_max_right ..).trans ((le_max_right ..).trans hk)))
  have hkG' : kG ≤ k := (le_max_right ..).trans
    ((le_max_right ..).trans ((le_max_right ..).trans ((le_max_right ..).trans hk)))
  have hk2 : 2 ≤ k := (le_max_left ..).trans hk
  have hL₂ : 2 ≤ L := hk2.trans (Nat.le_self_pow (by decide : 19 ≠ 0) k)
  have hL : 1 ≤ L := by omega
  have hL₁ : (1 : ℝ) ≤ L := by exact_mod_cast hL
  have hLr : (L : ℝ) ≤ r := by simpa only [L, Nat.cast_pow] using hrL
  have hr₁ := hL₁.trans hLr
  have hrpos := zero_lt_one.trans_le hr₁
  have hrN' : r ≤ N / (2 * B) := hrN
  have hsN : s ≤ N := by
    have hh := (le_div_iff₀ (show 0 < 2 * B by linarith)).mp hrN'
    dsimp [s, D]
    nlinarith only [hh, mul_nonneg (show 0 ≤ B - 2 by linarith) hrpos.le]
  have hrs : r ≤ s := le_mul_of_one_le_left hrpos.le hD
  have htest : TestsWithError μ t L i j (H * r) a (uStar / 2) ε' E ω := by
    dsimp [H]
    rw [mul_assoc]
    simpa only [L, Nat.cast_pow, i, j, s, E, h] using hJ k hkJ t ht i₀ y₀ ω r Z
      hrL (hrs.trans hsN) hZ hshell s (hrL.trans hrs) hsN
  have hqpos (l : ℝ) (hl : 1 ≤ l) : 0 < scaleR μ l t :=
    (mul_pos hc (by positivity : 0 < l ^ (1 / 4 : ℝ))).trans_le ((hg t ht l l hl le_rfl).2.2)
  have hQ : 0 < Q := hqpos r hr₁
  have hgrowth : ∀ l s : ℝ, 1 ≤ l → l ≤ s →
      c * (s / l) ^ (1 / 10 : ℝ) * scaleR μ l t ≤ scaleR μ s t ∧
        scaleR μ s t ≤ Real.sqrt (s / l) * scaleR μ l t :=
    fun l s hl hls => ⟨(hg t ht l s hl hls).1, (hg t ht l s hl hls).2.1⟩
  have hqup := hscale (fun l => scaleR μ l t) r hr₁ hQ hgrowth
  have hcQ : c * Q ≤ scaleR μ s t := by
    have hh := hgrowth r s hr₁ hrs
    exact (show c * Q ≤ c * (s / r) ^ (1 / 10 : ℝ) * Q by
      have hp := Real.one_le_rpow ((one_le_div hrpos).mpr hrs) (by norm_num : 0 ≤ (1 / 10 : ℝ))
      nlinarith only [mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hp hc.le) hQ.le]).trans hh.1
  have hBpos : 0 < B := by linarith
  have hZ₁ : 1 ≤ 1 + Z := by linarith
  have hCpow : 0 ≤ Cpow := hBA.le.trans (le_max_left ..)
  let T := 1 + (1 + E₀) * (1 + Z) ^ Cpow
  have hT : 1 ≤ T := le_add_of_nonneg_right (by positivity)
  have hTp : 0 < T := zero_lt_one.trans_le hT
  have hTZ : (1 + Z) ^ Cpow ≤ T := by
    dsimp [T]
    nlinarith only [mul_nonneg hE₀.le (show 0 ≤ (1 + Z) ^ Cpow by positivity)]
  have hTZj : (1 + Z) ^ Cj ≤ T :=
    (Real.rpow_le_rpow_of_exponent_le hZ₁ (le_max_right ..)).trans hTZ
  have hTZA : (1 + Z) ^ BA ≤ T :=
    (Real.rpow_le_rpow_of_exponent_le hZ₁ (le_max_left ..)).trans hTZ
  have hTup : T ≤ (2 + E₀) * (1 + Z) ^ Cpow := by
    dsimp [T]
    linarith only [Real.one_le_rpow hZ₁ hCpow]
  have hTrough : E₀ * (1 + Z) ^ Cj ≤ T := by
    dsimp [T]
    nlinarith only [mul_le_mul_of_nonneg_left
      (Real.rpow_le_rpow_of_exponent_le hZ₁ (show Cj ≤ Cpow from le_max_right ..)) hE₀.le,
      show 0 ≤ (1 + Z) ^ Cpow by positivity]
  have hProfileH (M : ℝ) (hM : 0 ≤ M) (x y : Vertex 1) (hx : |Y x| ≤ M) (hy : |Y y| ≤ M) :
      profileH μ t h s x y ≤ H₀ * (1 + M) :=
    compact_profileH_bound μ t r s L i₀ y₀ hc hQ hcQ hM hx hy
  have hE (M l : ℝ) (hM : 0 ≤ M) (hl : (L : ℝ) ≤ l) (hl' : l ≤ H * r)
      (x y : Vertex 1) (hx : |Y x| ≤ M) (hy : |Y y| ≤ M) :
      E l x y ≤ T * (1 + M) ^ (1 / 2 : ℝ) * (l / r) ^ (1 / 20 : ℝ) * Q := by
    refine (hErr μ t h Z r o hrpos hZ hQ hqup hProfileH M l hM (hL₁.trans hl) hl' x y hx hy).trans ?_
    have hlpos : 0 < l := zero_lt_one.trans_le (hL₁.trans hl)
    gcongr
  obtain ⟨hspan, hwin⟩ := compact_square_window hL hLr hB i₀ y₀
  change ((j : ℝ) - i) * L ≤ 2 * s at hspan
  have hspan' : ((j : ℝ) - i) * L ≤ H * r := by simpa only [s, H, mul_assoc] using hspan
  obtain ⟨hwalk, _⟩ := compact_walk_bounds_of_tests
    (o := o) hL hrpos hLr hH ha (zero_le_one.trans hT) hK
    (mul_nonneg hB₀.le hTp.le) hspan' htest hqpos hqup hE
  obtain ⟨hMbound, _, _, _, _⟩ := hJM T hT
  let M := J * T ^ 2
  have hM : 0 ≤ M := by dsimp [M]; positivity
  have hBcap : B ≤ B₀ * T := (by dsimp [B₀]; linarith : B ≤ B₀).trans (le_mul_of_one_le_right hB₀.le hT)
  have hMB : B ≤ M := by
    have hcap : B₀ * T ≤ 1 + 2 * (B₀ * T + B₀ * T / (a / (K * H ^ (1 / 10 : ℝ)))) +
        (2 * (T * H ^ (1 / 20 : ℝ)) / (a / (K * H ^ (1 / 10 : ℝ)))) ^ 2 := by
      have hh : 0 ≤ B₀ * T / (a / (K * H ^ (1 / 10 : ℝ))) := by positivity
      linarith only [hh, sq_nonneg (2 * (T * H ^ (1 / 20 : ℝ)) / (a / (K * H ^ (1 / 10 : ℝ)))),
        mul_nonneg hB₀.le hTp.le]
    exact hBcap.trans (hcap.trans hMbound)
  have hroot : (1 + M) ^ (1 / 2 : ℝ) ≤ Real.sqrt (1 + J) * T := by
    rw [← Real.sqrt_eq_rpow, ← Real.sqrt_sq hTp.le, ← Real.sqrt_mul (by positivity : 0 ≤ 1 + J)]
    apply Real.sqrt_le_sqrt
    dsimp [M]
    linarith only [pow_le_pow_left₀ zero_le_one hT 2]
  have hErrGlobal (l : ℝ) (hl : (L : ℝ) ≤ l) (hl' : l ≤ H * r) (x y : Vertex 1)
      (hx : |Y x| ≤ M) (hy : |Y y| ≤ M) :
      E l x y ≤ (Kglob * T ^ 2) * Q := by
    have hlpos : 0 < l := zero_lt_one.trans_le (hL₁.trans hl)
    calc
      _ ≤ T * (1 + M) ^ (1 / 2 : ℝ) * (l / r) ^ (1 / 20 : ℝ) * Q := hE M l hM hl hl' x y hx hy
      _ ≤ T * (Real.sqrt (1 + J) * T) * H ^ (1 / 20 : ℝ) * Q := by
        gcongr
        exact (div_le_iff₀ hrpos).mpr hl'
      _ = _ := by dsimp [Kglob]; ring
  have hChi : chiRatio s r = D := by
    dsimp [s, chiRatio]
    rw [mul_div_cancel_right₀ _ hrpos.ne', show r / (D * r) = 1 / D by field_simp]
    exact max_eq_left ((one_div_le_one_div_of_le zero_lt_one hD).trans (by simpa using hD))
  have hErrRel (l : ℝ) (hl : (L : ℝ) ≤ l) (x y : Vertex 1) (hx : |Y x| ≤ M) (hy : |Y y| ≤ M) :
      E l x y ≤ (Krel * T ^ 2) * (1 + r / l) ^ γ * scaleR μ l t := by
    have hlpos := zero_lt_one.trans_le (hL₁.trans hl)
    have hls : 1 ≤ profileH μ t h s x y := by
      unfold profileH scaleW
      linarith only [show 0 ≤ (|lineOffset t h x| + |lineOffset t h y|) / scaleR μ s t ^ 2 by positivity]
    have hlog' := hlog Z M _ hZ hM hls (hProfileH M hM x y hx hy)
    have hsdiv : 1 + s / l ≤ D * (1 + r / l) := by
      dsimp [s]
      rw [mul_add, mul_one, mul_div_assoc]
      exact add_le_add hD le_rfl
    have hpow : (1 + s / l) ^ γ ≤ D ^ γ * (1 + r / l) ^ γ :=
      (Real.rpow_le_rpow (by positivity : 0 ≤ 1 + s / l) hsdiv hγ.le).trans_eq
        (Real.mul_rpow (by positivity) (by positivity))
    change Cj * (Z + Real.log (profileH μ t h s x y)) ^ Cj *
      chiRatio s r ^ γ * (1 + s / l) ^ γ * scaleR μ l t ≤ _
    rw [hChi]
    have hql := (hqpos l (hL₁.trans hl)).le
    calc
      _ ≤ Cj * (CL * T * (Real.sqrt (1 + J) * T)) * D ^ γ *
        (D ^ γ * (1 + r / l) ^ γ) * scaleR μ l t := by
          apply mul_le_mul_of_nonneg_right _ hql
          apply mul_le_mul _ hpow (by positivity) (by positivity)
          apply mul_le_mul_of_nonneg_right _ (by positivity)
          apply mul_le_mul_of_nonneg_left _ hCj.le
          exact hlog'.trans (mul_le_mul (mul_le_mul_of_nonneg_left hTZj hCL.le) hroot
            (by positivity) (by positivity))
      _ = _ := by
        dsimp [Krel]
        rw [show 2 * γ = γ + γ by ring, Real.rpow_add (zero_lt_one.trans_le hD)]
        ring
  have hLower {x y : Vertex 1} (π : (latticeGraph 1).Walk x y) (hπ : IsLayeredWalk L i j π)
      (hx : |Y x| ≤ M) (hy : |Y y| ≤ M) :
      -(Kglob * T ^ 2 * Q) ≤ reducedCost μ t (deriv (slopeCost μ) t) ω π := by
    by_cases hn : π.Nil
    · cases hn
      simp only [reducedCost, walkCost, SimpleGraph.Walk.darts_nil, List.map_nil, List.sum_nil,
        NNReal.coe_zero, sub_self, tangentLine, Prod.fst_zero, Prod.snd_zero, Pi.zero_apply,
        Int.cast_zero, mul_zero, add_zero, neg_nonpos]
      positivity
    obtain ⟨l, hl, hl', _, hlin⟩ := compact_linear_short hL hspan' htest π hπ hn
    have hE := hErrGlobal l hl (hl'.trans hspan') x y hx hy
    have hlin' : 0 ≤ a * |lineOffset t 0 (y - x)| / scaleR μ l t :=
      div_nonneg (mul_nonneg ha.le (abs_nonneg _)) (hqpos l (hL₁.trans hl)).le
    linarith only [hE, hlin, hlin']
  have hscaleU (l : ℝ) (hl : (L : ℝ) ≤ l) : scaleU μ l t ≤ U₀ := by
    have hh : (k : ℝ) ≤ L := by exact_mod_cast (Nat.le_self_pow (by decide : 19 ≠ 0) k)
    have hk : (kU : ℝ) ≤ k := by exact_mod_cast hkU'
    exact hcutU t ht l ((le_max_left ..).trans (hkU.trans (hk.trans (hh.trans hl))))
  have hQsq : Q ^ 2 ≤ r := by
    have hh := hscaleU r hLr
    change scaleW μ r t / r ≤ U₀ at hh
    exact (div_le_one hrpos).mp (hh.trans (min_le_left ..))
  have hSize : r ≤ 4 * (k : ℝ) ^ (21 : ℕ) :=
    compact_radius_le_pow (by exact_mod_cast (show 1 ≤ k by omega)) (hrs.trans hsN)
  have hWcomp (l : ℝ) (hl : (L : ℝ) ≤ l) (hll : r / (2 * B) ≤ l) :
      scaleW μ r t ≤ Jc * scaleW μ l t := by
    change Q ^ 2 ≤ Jc * scaleR μ l t ^ 2
    have hql := hqpos l (hL₁.trans hl)
    have hlpos : 0 < l := zero_lt_one.trans_le (hL₁.trans hl)
    rcases le_total l r with hh | hh
    · have hratio : r / l ≤ 2 * B := by
        apply (div_le_iff₀ hlpos).mpr
        simpa only [mul_comm (2 * B)] using (div_le_iff₀ (by positivity : 0 < 2 * B)).mp hll
      have hsqrt : Q ≤ Real.sqrt (2 * B) * scaleR μ l t :=
        (hgrowth l r (hL₁.trans hl) hh).2.trans
          (mul_le_mul_of_nonneg_right (Real.sqrt_le_sqrt hratio) hql.le)
      calc
        _ ≤ (Real.sqrt (2 * B) * scaleR μ l t) ^ 2 := pow_le_pow_left₀ hQ.le hsqrt 2
        _ = (2 * B) * scaleR μ l t ^ 2 := by rw [mul_pow, Real.sq_sqrt (by positivity)]
        _ ≤ _ := mul_le_mul_of_nonneg_right (le_max_left ..) (sq_nonneg _)
    · have hp := Real.one_le_rpow ((one_le_div hrpos).mpr hh) (by norm_num : 0 ≤ (1 / 10 : ℝ))
      have hcQ' : c * Q ≤ scaleR μ l t :=
        (mul_le_mul_of_nonneg_right (le_mul_of_one_le_right hc.le hp) hQ.le).trans
          (hgrowth r l hr₁ hh).1
      have hh' := pow_le_pow_left₀ (mul_nonneg hc.le hQ.le) hcQ' 2
      rw [mul_pow] at hh'
      calc
        _ ≤ scaleR μ l t ^ 2 / c ^ 2 := (le_div_iff₀ (sq_pos_of_pos hc)).mpr (by rwa [mul_comm])
        _ = (1 / c ^ 2) * scaleR μ l t ^ 2 := by ring
        _ ≤ _ := mul_le_mul_of_nonneg_right (le_max_right ..) (sq_nonneg _)
  have hCoeff : Ctot * T ^ (2 * p) ≤ CB * (1 + Z) ^ CB := by
    have hCtot : 0 ≤ Ctot := (by positivity : 0 ≤ 2 * BA * (4 : ℝ) ^ (1 / 20 : ℝ)).trans
      ((le_max_left ..).trans (le_max_right ..))
    calc
      _ ≤ Ctot * ((2 + E₀) * (1 + Z) ^ Cpow) ^ (2 * p) := by
        exact mul_le_mul_of_nonneg_left (Real.rpow_le_rpow hTp.le hTup (by positivity)) hCtot
      _ = (Ctot * (2 + E₀) ^ (2 * p)) * (1 + Z) ^ (2 * p * Cpow) := by
        rw [Real.mul_rpow (by positivity : 0 ≤ 2 + E₀) (by positivity : 0 ≤ (1 + Z) ^ Cpow),
          ← Real.rpow_mul (by positivity : 0 ≤ 1 + Z), mul_comm Cpow, mul_assoc]
        ring
      _ ≤ _ := mul_le_mul (le_max_left ..)
        (Real.rpow_le_rpow_of_exponent_le hZ₁ (le_max_right ..)) (by positivity) hCB.le
  have hIter (l : ℝ) (hl : (L : ℝ) ≤ l) (w₁ w₂ A₁ A₂ e₁ e₂ e₃ η : ℝ)
      (hη : 0 ≤ η) (he₁ : 0 ≤ e₁) (he₂ : 0 ≤ e₂) (he₃ : 0 ≤ e₃)
      (hw₁ : |w₁| ≤ u₀ * l) (hw₂ : |w₂| ≤ u₀ * l) :
      (1 - ε') * profileK μ t l w₁ - e₁ ≤ A₁ →
      (1 - ε') * profileK μ t l w₂ - e₂ ≤ A₂ →
      A₁ + A₂ ≤ (1 + ε') * profileK μ t (2 * l) (w₁ + w₂) + e₃ + η →
      |w₁| / scaleW μ l t ≤ ρ * (|w₁ + w₂| / scaleW μ (2 * l) t) +
        CI * (1 + (η + e₁ + e₂ + e₃) / scaleR μ l t) := by
    have hLI : lI ≤ l := (le_max_right ..).trans (hkU.trans
      ((by exact_mod_cast hkU' : (kU : ℝ) ≤ k).trans
        ((by exact_mod_cast (Nat.le_self_pow (by decide : 19 ≠ 0) k) : (k : ℝ) ≤ L).trans hl)))
    have hl' : 0 ≤ l := zero_le_one.trans (hL₁.trans hl)
    exact hiter t ht l hLI w₁ w₂ A₁ A₂ e₁ e₂ e₃ η he₁ he₂ he₃ hη
      (hw₁.trans (mul_le_mul_of_nonneg_right (min_le_left ..) hl'))
      (hw₂.trans (mul_le_mul_of_nonneg_right (min_le_left ..) hl'))
  intro i' j' y w hy hw hgap' y' w' hy' hw' v _ hv₁ hv₂ S S' hS hS'
  have habs (y w : ℤ)
      (hx : |scaledU o r (cutSite L i' y)| ≤ B ∧ |Y (cutSite L i' y)| ≤ B)
      (hy : |scaledU o r (cutSite L j' w)| ≤ B ∧ |Y (cutSite L j' w)| ≤ B) :
      ∃ V : ℝ, cutReduced μ t L ω i' j' y w = (V : EReal) ∧ |V| ≤ BA * T * Q := by
    obtain ⟨V, hV, hh⟩ := hAbs k hkA t ht r hrL hrN i₀ y₀ ω Z hZ hshell i' j' y w hx hy hgap'
    exact ⟨V, hV, hh.trans (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hTZA hBA.le) hQ.le)⟩
  have hh := compact_endpoint_continuity_at_radius hL₂ (Nat.cast_pow _ _) (by exact_mod_cast (show 1 ≤ k by omega))
    hrpos hQ hQsq hSize hT hBpos hB hBA hK hCP hp₁ hγ hγp hJP.le hRel hGlob hJc hCI hρ hρ'
    he' (he'₁.le.trans (by norm_num)) hU₀ hgap hG hM hMB hB₀ (by dsimp [B₀]; linarith) rfl
    (hkG.trans (by exact_mod_cast hkG')) hspan' htest
    (fun l hl v => (hprofile t ht l (hL₁.trans hl)).2 v) (hAngular t ht) hwin
    hErrGlobal hErrRel hLower hWcomp hqpos hqup hgrowth hc
    (fun l hl => (hscaleU l hl).trans (min_le_right ..)) (min_le_right ..) hIter
    (fun π hπ hx hy hcost => fun z hz => ((hwalk π hπ (hx.trans hBcap) (hy.trans hBcap) hcost).1 z hz).trans hMbound)
    hCoeff i' j' (by simpa only [L, Nat.cast_pow] using hgap') habs y w hy hw y' w' hy' hw' v hv₁ hv₂ S S' hS hS'
  simpa only [L, Nat.cast_pow] using hh

end FPPCurvature
