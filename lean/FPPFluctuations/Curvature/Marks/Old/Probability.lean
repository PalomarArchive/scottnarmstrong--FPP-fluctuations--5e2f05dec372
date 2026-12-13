module

public import FPPFluctuations.Curvature.Marks.Defs.Boxes
public import FPPFluctuations.Curvature.Identity.Defs.Tests
public import FPPFluctuations.Curvature.Found.Defs.Predicates
public import FPPFluctuations.Curvature.Found.Useful.Defs
public import CurvatureVariance.Statements.TimeConstant.IsTimeConstant
public import CurvatureVariance.Statements.Weights.IsIIDWeights
import FPPFluctuations.Curvature.Marks.Old.Translate
import FPPFluctuations.Curvature.Marks.Old.Cells
import FPPFluctuations.Curvature.Marks.Old.Channel
import FPPFluctuations.Curvature.Marks.Old.Budget
import FPPFluctuations.Curvature.Marks.Old.Scales
import FPPFluctuations.Curvature.Marks.Old.Threshold
import FPPFluctuations.Curvature.Marks.Ends.Wop
import FPPFluctuations.Curvature.Profile.Defs.BasicAPI
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import FPPFluctuations.Curvature.Marks.Defs.ApiMeasure
import FPPFluctuations.Curvature.Profile.Scale.Bounds
import FPPFluctuations.Curvature.Profile.Scale.Ratio
import FPPFluctuations.Curvature.Profile.Double.Finw08
import FPPFluctuations.Curvature.Profile.Cost.Radius
import FPPFluctuations.Curvature.Profile.PosLem.StripWindow
import CurvatureVariance.Infra.FPP.Model

/-! The original-weight tests pass with high probability (pl:4469–4480). -/

public section

namespace FPPCurvature

open CurvatureVariance FPPLattice SimpleGraph MeasureTheory Filter
open scoped NNReal ENNReal Topology

private theorem old_reindex_connection {μ : PtNorm 1} {t R : ℝ} {ω : Config 1}
    {L : ℕ} {a b : ℤ} {x y x' y' : Vertex 1} (hx : x = x') (hy : y = y')
    (p : (latticeGraph 1).Walk x y) (hp : IsLayeredWalk L a b p)
    (hc : reducedCost μ t (deriv (slopeCost μ) t) ω p ≤ R) :
    ∃ p' : (latticeGraph 1).Walk x' y',
      IsLayeredWalk L a b p' ∧ reducedCost μ t (deriv (slopeCost μ) t) ω p' ≤ R := by
  subst x' y'
  exact ⟨p, hp, hc⟩

/-- The probability of failure of the original-weight tests, conditional on the published
scale growth, all-walk, interval and layer-end results (pl:4469–4480). -/
theorem channelOldTests_fail_le_of_inputs
    (h_scaleR_growth : ∀ (F : Measure ℝ≥0) [IsProbabilityMeasure F]
        (_hF : UsefulLaw F) (P : Measure (Config 1)) [IsProbabilityMeasure P] (_hP : IsIIDWeights P F)
        (μ : PtNorm 1) (_hμ : IsTimeConstant P μ) (K : ℝ) (_hK : 1 ≤ K),
        ∃ c : ℝ, 0 < c ∧ ∀ t : ℝ, |t| ≤ K → ∀ r s : ℝ, 1 ≤ r → r ≤ s →
          c * (s / r) ^ (1 / 10 : ℝ) * scaleR μ r t ≤ scaleR μ s t ∧
          scaleR μ s t ≤ Real.sqrt (s / r) * scaleR μ r t ∧
          c * s ^ (1 / 4 : ℝ) ≤ scaleR μ s t)
    (h_allwalk_reducedCost_lower_of_useful : ∀ (F : Measure ℝ≥0) [IsProbabilityMeasure F] (_hU : UsefulLaw F)
        (P : Measure (Config 1)) [IsProbabilityMeasure P] (_hP : IsIIDWeights P F)
        (μ : PtNorm 1) (_hμ : IsTimeConstant P μ),
        ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ t : ℝ, |t| ≤ 5 / 4 → ∀ m : ℝ, 1 ≤ m → ∀ a b : ℝ,
          ∀ v : ℝ, 1 ≤ v →
          P {ω | ∃ (x y : Vertex 1) (π : (latticeGraph 1).Walk x y),
              a ≤ x.1 ∧ (x.1 : ℝ) ≤ a + m ∧ b ≤ lineOffset t 0 x ∧ lineOffset t 0 x ≤ b + scaleW μ m t ∧
              reducedCost μ t (deriv (slopeCost μ) t) ω π <
                c * |lineOffset t 0 (y - x)| / scaleR μ m t +
                c * (max (-((y - x).1 : ℝ)) 0 / m) * scaleR μ m t -
                C * (v + max ((y - x).1 : ℝ) 0 / m) * scaleR μ m t} ≤
            ENNReal.ofReal (C * Real.exp (-(c * v))) ∧
          P {ω | ∃ (x y : Vertex 1) (π : (latticeGraph 1).Walk x y),
              a ≤ y.1 ∧ (y.1 : ℝ) ≤ a + m ∧ b ≤ lineOffset t 0 y ∧ lineOffset t 0 y ≤ b + scaleW μ m t ∧
              reducedCost μ t (deriv (slopeCost μ) t) ω π <
                c * |lineOffset t 0 (y - x)| / scaleR μ m t +
                c * (max (-((y - x).1 : ℝ)) 0 / m) * scaleR μ m t -
                C * (v + max ((y - x).1 : ℝ) 0 / m) * scaleR μ m t} ≤
            ENNReal.ofReal (C * Real.exp (-(c * v))))
    (h_intervalZ_tail_and_freq : ∀ (F : Measure ℝ≥0) [IsProbabilityMeasure F] (_hU : UsefulLaw F)
        (P : Measure (Config 1)) [IsProbabilityMeasure P] (_hP : IsIIDWeights P F)
        (μ : PtNorm 1) (_hμ : IsTimeConstant P μ),
        ∃ c₁ uStar : ℝ, 0 < c₁ ∧ 0 < uStar ∧ uStar ≤ 1 / 4 ∧
        ∀ ε : ℝ, 0 < ε → ε < 1 → ∃ Cε₀ : ℝ, 0 < Cε₀ ∧ ∀ Cε : ℝ, Cε₀ ≤ Cε →
          (∃ C c κ : ℝ, 0 < C ∧ 0 < c ∧ 0 < κ ∧ ∃ k₀ : ℕ, ∀ k : ℕ, k₀ ≤ k → ∀ t : ℝ, |t| ≤ 5 / 4 →
            ∀ a b : ℤ, a < b → ((b - a) * (k ^ 19) : ℝ) ≤ 2 * (4 * ((k : ℝ) ^ 20) ^ (101 / 100 : ℝ)) → ∀ h : ℝ,
              Measurable (intervalZ μ t h ((k ^ 19)) a b c₁ uStar ε Cε) ∧
              (∀ ω ω' : Config 1, (∀ e : Edge 1, (∃ i : ℤ, a ≤ i ∧ i < b ∧ InLayer ((k ^ 19)) i e) →
                  ω e = ω' e) →
                intervalZ μ t h ((k ^ 19)) a b c₁ uStar ε Cε ω =
                  intervalZ μ t h ((k ^ 19)) a b c₁ uStar ε Cε ω') ∧
              ∀ s : ℝ, 0 ≤ s → P {ω | ENNReal.ofReal s < intervalZ μ t h ((k ^ 19)) a b c₁ uStar ε Cε ω} ≤
                ENNReal.ofReal (C * Real.exp (-c * s ^ κ))) ∧
          ∀ lam : ℝ, 0 < lam → ∀ lam₁ lam₂ : ℝ, 0 < lam₁ → lam₁ < lam₂ → lam₂ < 1 / 20 →
            ∀ δ₀ D : ℝ, 0 < δ₀ → 0 < D → ∃ Z C : ℝ, 1 ≤ Z ∧ 0 < C ∧ ∃ k₀ : ℕ,
              ∀ k : ℕ, k₀ ≤ k → ∀ t : ℝ, |t| ≤ 5 / 4 →
                P {ω | ∃ i₀ y₀ : ℤ, |i₀ * ((k : ℤ) ^ 19)| ≤ (k ^ 20 : ℤ) ^ 3 ∧ |y₀| ≤ (k ^ 20 : ℤ) ^ 3 ∧
                  δ₀ * (radiiExps (k ^ 20) ((k ^ 19)) lam₁ lam₂).card <
                    (((radiiExps (k ^ 20) ((k ^ 19)) lam₁ lam₂).filter fun j =>
                      ENNReal.ofReal Z < shellZ μ t (y₀ - t * (i₀ * (k ^ 19))) ((k ^ 19)) ((4 * ((k : ℝ) ^ 20) ^ (101 / 100 : ℝ)))
                        c₁ uStar ε Cε lam i₀ ((2 : ℝ) ^ j * (k ^ 19)) ω).card : ℝ)} ≤
                  ENNReal.ofReal (C * ((k : ℝ) ^ 20) ^ (-D)))
    (h_layerEnds_holdsWOP : ∀ (F : Measure ℝ≥0) [IsProbabilityMeasure F] (_hU : UsefulLaw F)
        (P : Measure (Config 1)) [IsProbabilityMeasure P] (_hP : IsIIDWeights P F)
        (μ : PtNorm 1) (_hμ : IsTimeConstant P μ),
        ∃ Cp Bp : ℝ, 0 < Cp ∧ 0 < Bp ∧
          HoldsWOP P (fun q : {q : ℕ × ℝ // 2 ≤ q.1 ∧ |q.2| ≤ 5 / 4} => q.1.1 ^ 20) fun q =>
            {ω | ∀ (i : ℤ) (v : Vertex 1), |(v.1 : ℝ)| ≤ ((q.1.1 : ℝ) ^ 20) ^ 4 →
              |(v.2 0 : ℝ)| ≤ ((q.1.1 : ℝ) ^ 20) ^ 4 →
              i * ((q.1.1 : ℤ) ^ 19) ≤ v.1 → v.1 ≤ (i + 1) * ((q.1.1 : ℤ) ^ 19) →
              (∃ π : (latticeGraph 1).Walk
                  (cutSite ((q.1.1 ^ 19)) i (round ((v.2 0 : ℝ) - q.1.2 * (v.1 - i * (q.1.1 ^ 19))))) v,
                IsLayeredWalk ((q.1.1 ^ 19)) i (i + 1) π ∧
                reducedCost μ q.1.2 (deriv (slopeCost μ) q.1.2) ω π ≤
                  Cp * Real.log ((q.1.1 : ℝ) ^ 20) ^ Bp * scaleR μ ((q.1.1 ^ 19)) q.1.2 ∧
                ∀ x ∈ π.support, |lineOffset q.1.2 ((v.2 0 : ℝ) - q.1.2 * v.1) x| ≤
                  Cp * Real.log ((q.1.1 : ℝ) ^ 20) ^ Bp * scaleW μ ((q.1.1 ^ 19)) q.1.2) ∧
              (∃ π : (latticeGraph 1).Walk v
                  (cutSite ((q.1.1 ^ 19)) (i + 1)
                    (round ((v.2 0 : ℝ) + q.1.2 * ((i + 1) * (q.1.1 ^ 19) - v.1)))),
                IsLayeredWalk ((q.1.1 ^ 19)) i (i + 1) π ∧
                reducedCost μ q.1.2 (deriv (slopeCost μ) q.1.2) ω π ≤
                  Cp * Real.log ((q.1.1 : ℝ) ^ 20) ^ Bp * scaleR μ ((q.1.1 ^ 19)) q.1.2 ∧
                ∀ x ∈ π.support, |lineOffset q.1.2 ((v.2 0 : ℝ) - q.1.2 * v.1) x| ≤
                  Cp * Real.log ((q.1.1 : ℝ) ^ 20) ^ Bp * scaleW μ ((q.1.1 ^ 19)) q.1.2)})
    (F : Measure ℝ≥0) [IsProbabilityMeasure F] (hU : UsefulLaw F)
    (P : Measure (Config 1)) [IsProbabilityMeasure P] (hP : IsIIDWeights P F)
    (μ : PtNorm 1) (hμ : IsTimeConstant P μ) (h₀ : ℝ) (hh₀ : 0 < h₀) (hh₀' : h₀ < 1 / 10000) :
    ∃ c₁ A : ℝ, 0 < c₁ ∧ 1 ≤ A ∧ ∀ D D₁ η : ℝ, 2 ≤ D → 1 ≤ D₁ → 0 < η →
      ∃ K₀ : ℕ, ∀ K : ℕ, K₀ ≤ K → ∃ k₀ : ℕ, ∀ k : ℕ, k₀ ≤ k → ∀ t : ℝ, |t| ≤ 1 →
      ∀ r ∈ markRadii h₀ k, ∀ α : ℝ, (α = 1 ∨ α = 1 / 2) →
      ∀ (i₀ : ℤ) (ℓ : ℕ), ((ℓ : ℝ) * (k ^ 19 : ℕ) = α * r) → K ∣ ℓ → ∀ y₀ : ℤ,
        P {ω | ¬ ChannelOldTests μ t (k ^ 19) i₀ ℓ y₀ K D c₁ (Real.log K ^ A)
          (scaleW μ (shortLen (k ^ 19) ℓ K) t) (D₁ * scaleW μ (shortLen (k ^ 19) ℓ K) t)
          (scaleR μ (shortLen (k ^ 19) ℓ K) t)
          (fun m => scaleR μ (m * shortLen (k ^ 19) ℓ K) t) (scaleW μ r t) ω} ≤
          ENNReal.ofReal η := by
  obtain ⟨g, hg, hgrowth⟩ := h_scaleR_growth F hU P hP μ hμ (5 / 4) (by norm_num)
  obtain ⟨c, Ca, hc, hCa, hamp⟩ := h_allwalk_reducedCost_lower_of_useful F hU P hP μ hμ
  obtain ⟨ci, u, _, hu, _, htail⟩ := h_intervalZ_tail_and_freq F hU P hP μ hμ
  obtain ⟨C, hC, htail⟩ := htail (1 / 2) (by norm_num) (by norm_num)
  obtain ⟨⟨Ct, ct, κ, _, hct, hκ, ki, htail⟩, _⟩ := htail C le_rfl
  obtain ⟨Ce, Be, hCe, _, hEnds⟩ := h_layerEnds_holdsWOP F hU P hP μ hμ
  obtain ⟨Cw, hCw, hEnds⟩ := hEnds 1 one_pos
  obtain ⟨ke, hEndCost⟩ := old_eventually_layer_prefactor (Bp := Be) hg hCe
  obtain ⟨_, p, _, Cp, _, hp, hp', _, hCp, _, hprofile⟩ :=
    profileE_profileK_bounds_of_useful_of_inputs @slopeCost_deriv_adjacent_doubling_of_useful F hU P hP μ hμ
  obtain ⟨_, _, _, β, _, Cβ, _, _, _, _, _, hβ, _, hCβ, _, hβrat⟩ :=
    tangent_secondDiff_scaleR_powers_of_useful_of_inputs
      @slopeCost_deriv_adjacent_doubling_of_useful @h_scaleR_growth F hU P hP μ hμ
  obtain ⟨Dq, hDq, hwidth⟩ := posLem_scaleW_le_linear μ
  let A := max C 2 + 1
  refine ⟨c, A, hc, by dsimp [A]; linarith [le_max_right C (2 : ℝ)], ?_⟩
  intro D D₁ η hD hD₁ hη
  let B := max (2 * D + 3) D₁
  let Hc := 2 * (D + 1) + (B + 1)
  let C₁ := (3 / 2 : ℝ) * Cp * (1 + 4 * (2 * B + 1)) ^ p
  let C₂ := C * (3 + Real.log 6 + Real.log (2 + 8 * (Hc + 1))) ^ C
  let M := g⁻¹
  let V := 2 * Hc / g ^ 2 + 2
  have hB : 0 ≤ B := zero_le_one.trans (hD₁.trans (le_max_right ..))
  have hHc : 0 < Hc := by dsimp [Hc]; linarith only [hB, hD]
  have hV : 0 < V := by dsimp [V]; positivity
  have hη₃ : 0 < η / 3 := by positivity
  have hC₂ : 0 ≤ C₂ := mul_nonneg hC.le (Real.rpow_nonneg
    (by have h := Real.log_nonneg (show (1 : ℝ) ≤ 2 + 8 * (Hc + 1) by linarith only [hHc])
        have h' := Real.log_nonneg (show (1 : ℝ) ≤ 6 by norm_num)
        linarith only [h, h']) _)
  have hKlarge := old_eventually_channel_budgets
    (by dsimp [A]; linarith : max C 2 < A) hB hc
    (show 0 ≤ C₁ by dsimp [C₁]; positivity) hC₂ hCa.le
    (show 0 ≤ M by dsimp [M]; positivity)
  have hKcells := old_eventually_cell_tail hCa hc hV hη₃
  have hKint := old_eventually_interval_tail (C := Ct) hct hκ hη₃
  obtain ⟨K₀, hK₀⟩ := ends_eventually_pow_nat (p := 1) (by decide)
    (hKlarge.and (hKcells.and hKint))
  refine ⟨K₀, ?_⟩
  intro K hK
  have hlarge := hK₀ K hK
  simp only [pow_one] at hlarge
  obtain ⟨⟨hK₁, hz, hPK, hrange⟩, hcTail, hiTail⟩ := hlarge
  have hKnat : 1 ≤ K := by exact_mod_cast hK₁
  let U := (C₁ + C₂ * Real.log (K : ℝ) ^ C) * M + 2
  let v := Real.log (K : ℝ) ^ (2 : ℝ)
  let E := Ca * (v + 1)
  have hU : 0 ≤ U := by
    have hC₁ : 0 ≤ C₁ := by dsimp [C₁]; positivity
    dsimp only [U]
    positivity
  have hE : 0 ≤ E := by dsimp [E, v]; positivity
  obtain ⟨ks, hks, hsizes⟩ := old_shortLen_scale_bounds hh₀ hh₀' hKnat
  obtain ⟨T, hT, hsmall⟩ := profileCost_scaleU_le_eventually μ hCβ hβ
    (fun t ht s hs => by
      simpa only [div_one] using (hβrat t ht).2.2 1 s le_rfl hs |>.2)
    (d := u / (4 * (2 * B + 1))) (by positivity)
  obtain ⟨kg, hkg⟩ := ends_eventually_pow_nat (p := 1) (by decide)
    ((tendsto_rpow_atTop (show (0 : ℝ) < 1 / 4 by norm_num)).eventually_ge_atTop (max 16 g⁻¹))
  obtain ⟨kb, hkb⟩ := exists_nat_ge (max (4 * T) (max (1 + Hc * Dq) (Cw / (η / 3))))
  refine ⟨max ks (max ki (max ke (max kg kb))), ?_⟩
  intro k hk t ht r hr α hα i₀ ℓ hℓ hd y₀
  have hkS : ks ≤ k := (le_max_left ..).trans hk
  have hkI : ki ≤ k := (le_max_left ..).trans ((le_max_right ..).trans hk)
  have hkE : ke ≤ k := by omega
  have hkG : kg ≤ k := by omega
  have hkB : kb ≤ k := by omega
  have hkB' := hkb.trans (show (kb : ℝ) ≤ k by exact_mod_cast hkB)
  have hk₂ : 2 ≤ k := hks.trans hkS
  have hk₁ : 1 ≤ (k : ℝ) := by exact_mod_cast (show 1 ≤ k by omega)
  have ht' : |t| ≤ (5 / 4 : ℝ) := ht.trans (by norm_num)
  let L : ℕ := k ^ 19
  let n : ℝ := (k : ℝ) ^ (20 : ℕ)
  let s := shortLen L ℓ K
  let W := scaleW μ r t
  let w := scaleW μ s t
  let Q := scaleR μ s t
  let Qm := fun m : ℕ => scaleR μ (m * (s : ℝ)) t
  let H := (D + 1) * W + (B + 1) * w
  let N := ⌈2 * Hc / g ^ 2 * (K : ℝ)⌉₊ + 1
  let PK := Real.log (K : ℝ) ^ A
  obtain ⟨hsK, hsg, hsr, hrs, hrn⟩ := hsizes k hkS r hr α hα ℓ hℓ hd
  have hL₂ : 2 ≤ L := hk₂.trans (Nat.le_self_pow (by decide) k)
  have hkL : (k : ℝ) ≤ L := by exact_mod_cast (Nat.le_self_pow (n := 19) (by decide) k)
  have hL₁ : (1 : ℝ) ≤ L := hk₁.trans hkL
  have hgn : max 16 g⁻¹ ≤ (k : ℝ) ^ (1 / 4 : ℝ) := by simpa only [pow_one] using hkg k hkG
  have hs₁₆ : 16 * L ≤ s := by
    exact_mod_cast (mul_le_mul_of_nonneg_right ((le_max_left _ _).trans hgn) (Nat.cast_nonneg L) |>.trans hsg)
  have hsL : (L : ℝ) ≤ s := by exact_mod_cast (show L ≤ s by omega)
  have hs₁ := hL₁.trans hsL
  have hsk := hkL.trans hsL
  have hs₀ := zero_lt_one.trans_le hs₁
  have hr₁ := hs₁.trans hsr
  have hn₁ : 1 ≤ n := one_le_pow₀ hk₁
  have hkn : (k : ℝ) ≤ n := by dsimp [n]; exact_mod_cast (Nat.le_self_pow (n := 20) (by decide) k)
  have hQq := (hgrowth t ht' s s hs₁ le_rfl).2.2
  have hQ : 0 < Q := (mul_pos hg (Real.rpow_pos_of_pos hs₀ _)).trans_le hQq
  have hw : 1 ≤ w := by
    have hgk := (inv_le_iff_one_le_mul₀ hg).mp ((le_max_right _ _).trans hgn)
    have hpow := Real.rpow_le_rpow (zero_le_one.trans hk₁) hsk (by norm_num : (0 : ℝ) ≤ 1 / 4)
    have hgk' : 1 ≤ g * (k : ℝ) ^ (1 / 4 : ℝ) := by simpa only [mul_comm] using hgk
    have hq₁ : 1 ≤ Q := (hgk'.trans (mul_le_mul_of_nonneg_left hpow hg.le)).trans hQq
    exact one_le_pow₀ hq₁
  have hW : 0 < W := scaleW_pos μ (zero_lt_one.trans_le hr₁) t
  have hWw : W ≤ 2 * K * w := by
    have hh := (hgrowth t ht' s r hs₁ hsr).2.1
    have hsq := pow_le_pow_left₀ (show 0 ≤ scaleR μ r t from
      Real.sSup_nonneg fun _ hn => hn.1.le) hh 2
    rw [mul_pow, Real.sq_sqrt (by positivity)] at hsq
    exact hsq.trans (mul_le_mul_of_nonneg_right ((div_le_iff₀ hs₀).mpr hrs) (zero_le_one.trans hw))
  have hHH : H ≤ Hc * K * w := by
    have h₁ := mul_le_mul_of_nonneg_left hWw (show 0 ≤ D + 1 by linarith only [hD])
    have h₂ := mul_le_mul_of_nonneg_right (le_mul_of_one_le_right
      (show 0 ≤ B + 1 by positivity) hK₁) (zero_le_one.trans hw)
    dsimp only [H, Hc]
    linarith only [h₁, h₂]
  have hHn : H ≤ Hc * Dq * n := by
    have h₁ := hwidth t ht' r hr₁
    have h₂ := hwidth t ht' s hs₁
    have h₃ := mul_le_mul_of_nonneg_left (h₁.trans (mul_le_mul_of_nonneg_left hrn hDq.le))
      (show 0 ≤ D + 1 by linarith only [hD])
    have h₄ := mul_le_mul_of_nonneg_left (h₂.trans (mul_le_mul_of_nonneg_left (hsr.trans hrn) hDq.le))
      (show 0 ≤ B + 1 by positivity)
    dsimp only [H, Hc]
    nlinarith only [h₃, h₄, mul_nonneg (show 0 ≤ D + 1 by linarith only [hD]) (mul_nonneg hDq.le (show 0 ≤ n by positivity))]
  have hIs : (ℓ : ℝ) * L = K * s := by
    simpa only [mul_comm (K : ℝ)] using hℓ.trans hsK.symm
  have hIn : (ℓ : ℝ) * L ≤ n := by
    rw [hℓ]
    have hα₁ : α ≤ 1 := by rcases hα with rfl | rfl <;> norm_num
    exact (mul_le_of_le_one_left (Nat.cast_nonneg _) hα₁).trans hrn
  have hℓ₀ : (0 : ℤ) < ℓ := by
    have h : (0 : ℝ) < (ℓ : ℝ) * L := hIs ▸ mul_pos (zero_lt_one.trans_le hK₁) hs₀
    exact_mod_cast (pos_of_mul_pos_left h (Nat.cast_nonneg L))
  have hIntLen : ((ℓ : ℝ) - 0) * (k : ℝ) ^ (19 : ℕ) ≤ 2 * (4 * n ^ (101 / 100 : ℝ)) := by
    rw [sub_zero, ← Nat.cast_pow]
    refine hIn.trans ?_
    have h := Real.rpow_le_rpow_of_exponent_le hn₁ (show (1 : ℝ) ≤ 101 / 100 by norm_num)
    rw [Real.rpow_one] at h
    linarith only [h, hn₁]
  let q : {q : ℕ × ℝ // 2 ≤ q.1 ∧ |q.2| ≤ 5 / 4} := ⟨(k, t), hk₂, ht'⟩
  let BadEnd : Set (Config 1) := (fun {S : Set (Config 1)} {a : ℝ≥0∞} (_ : P S ≤ a) => S) (hEnds q)
  let BadInt : Set (Config 1) := {ω | ENNReal.ofReal (Real.log K) < intervalZ μ t 0 L 0 ℓ ci u (1 / 2) C ω}
  let BadCell := oldCellBadUnion μ t s H v c Ca K N
  have hpEnd : P BadEnd ≤ ENNReal.ofReal (η / 3) := by
    refine (hEnds q).trans (ENNReal.ofReal_le_ofReal ?_)
    change Cw * ((k ^ 20 : ℕ) : ℝ) ^ (-1 : ℝ) ≤ _
    rw [Nat.cast_pow, Real.rpow_neg_one, ← div_eq_mul_inv]
    exact (div_le_iff₀ (zero_lt_one.trans_le hn₁)).mpr (by
      rw [mul_comm]
      exact (div_le_iff₀ hη₃).mp ((le_max_right _ _).trans ((le_max_right _ _).trans (hkB'.trans hkn))))
  have hpInt : P BadInt ≤ ENNReal.ofReal (η / 3) := by
    apply le_trans _ (ENNReal.ofReal_le_ofReal hiTail)
    exact (htail k hkI t ht' 0 ℓ hℓ₀ (by simpa only [Int.cast_natCast, Int.cast_zero] using hIntLen) 0).2.2
      _ (Real.log_nonneg hK₁)
  have hNv : (N : ℝ) ≤ V * K := by
    have hce := Nat.ceil_lt_add_one (show 0 ≤ 2 * Hc / g ^ 2 * (K : ℝ) by positivity)
    dsimp only [N, V]
    rw [Nat.cast_add, Nat.cast_one]
    linarith only [hce, hK₁]
  have hpCell : P BadCell ≤ ENNReal.ofReal (η / 3) := by
    have hv : 1 ≤ v := Real.one_le_rpow hz (by norm_num)
    have hp := oldCellBadUnion_measure_le P μ t s H v c Ca K N (ENNReal.ofReal (Ca * Real.exp (-(c * v))))
      (fun l a b hl final => by
        cases final
        · simpa only [oldCellBad, Bool.false_eq_true, ite_false] using (hamp t ht' l hl a b v hv).1
        · simpa only [oldCellBad, ite_true] using (hamp t ht' l hl a b v hv).2) hs₁
    refine hp.trans ?_
    have hnorm : (K : ℝ≥0∞) * (K + 1) * N * 2 * ENNReal.ofReal (Ca * Real.exp (-(c * v))) =
        ENNReal.ofReal ((K : ℝ) * (K + 1) * N * 2 * (Ca * Real.exp (-(c * v)))) := by
      conv_rhs =>
        rw [ENNReal.ofReal_mul (by positivity), ENNReal.ofReal_mul (by positivity),
          ENNReal.ofReal_mul (by positivity), ENNReal.ofReal_mul (by positivity),
          ENNReal.ofReal_add (by positivity) (by norm_num)]
      norm_num
    rw [hnorm]
    apply ENNReal.ofReal_le_ofReal
    refine le_trans (mul_le_mul_of_nonneg_right ?_ (by positivity)) hcTail
    calc
      _ ≤ (K : ℝ) * (2 * K) * (V * K) * 2 := by gcongr; linarith only [hK₁]
      _ = _ := by ring
  have hPass (ω : Config 1) (hcω : ω ∉ BadCell) (hiω : ω ∉ BadInt) (heω : ω ∉ BadEnd) :
      ChannelOldTests μ t L 0 ℓ 0 K D c PK w (D₁ * w) Q Qm W ω := by
    have hQm (m : ℕ) (hm : 1 ≤ m) : 0 < Qm m := by
      have hm' : (1 : ℝ) ≤ m := by exact_mod_cast hm
      have h := (hgrowth t ht' s ((m : ℝ) * s) hs₁ (le_mul_of_one_le_left hs₀.le hm')).2.2
      exact (mul_pos hg (Real.rpow_pos_of_pos (by positivity) _)).trans_le h
    refine old_channel_tests_at_origin μ t L ℓ K (H := H) hL₂ hd hc hU hE hPK hrange ω hs₁₆ hw hQm
      le_rfl ?_ ?_ ?_ ?_ ?_
    · have h₁ := mul_le_mul_of_nonneg_right (show D + 1 / 2 ≤ D + 1 by norm_num) hW.le
      have h₂ := mul_le_mul_of_nonneg_right (show B ≤ B + 1 by simp) (zero_le_one.trans hw)
      exact add_le_add h₁ h₂
    · exact le_add_of_nonneg_right (by positivity)
    · have htest := intervalTests_of_intervalZ_le μ t 0 L (by omega) 0 ℓ hℓ₀ ci u (1 / 2) C hC.le ω
        (Real.log K) (le_of_not_gt hiω)
      have hsT : T ≤ (s : ℝ) / 4 := by
        linarith only [(le_max_left _ _).trans hkB', hsk]
      intro i j y y' hi hj hlo hhi hx hy hrel
      have hsmall' : H + w ≤ (Hc + 1) * K * w := by
        have h := le_mul_of_one_le_left (zero_le_one.trans hw) hK₁
        linarith only [hHH, h]
      refine old_cut_tests_budget μ t hL₂ (p := p) (Cp := Cp) (M := M) htest hC hK₁ hz hHc.le hB
        (by linarith only [hp, hp']) hCp.le (by dsimp [M]; positivity) hs₀ hIs.le
        (by dsimp only [U, C₁, C₂]; linarith only)
        ?_ ?_ i j y y' hi hj hlo hhi (hx.trans hsmall') (hy.trans hsmall') hrel
      · intro l hl hls
        have hlT := hsT.trans hl
        have hl₁ := hT.trans hlT
        have hl₀ := zero_lt_one.trans_le hl₁
        obtain ⟨hglo, hghi, _⟩ := hgrowth t ht' l s hl₁ hls
        have hql : 0 < scaleR μ l t := (mul_pos hg (Real.rpow_pos_of_pos hl₀ _)).trans_le
          (hgrowth t ht' l l hl₁ le_rfl).2.2
        have hrs₁ : 1 ≤ (s : ℝ) / l := (one_le_div hl₀).2 hls
        have hlo : g * scaleR μ l t ≤ Q := (mul_le_mul_of_nonneg_right
          (le_mul_of_one_le_right hg.le (Real.one_le_rpow hrs₁ (by norm_num))) hql.le).trans hglo
        have hh := pow_le_pow_left₀ hQ.le hghi 2
        rw [mul_pow, Real.sq_sqrt (by positivity)] at hh
        have hw' : w / 4 ≤ scaleW μ l t := by
          have hr₄ : (s : ℝ) / l ≤ 4 := (div_le_iff₀ hl₀).2 (by linarith only [hl])
          have hh' := hh.trans (mul_le_mul_of_nonneg_right hr₄ (sq_nonneg _))
          exact (div_le_iff₀ (by norm_num : (0 : ℝ) < 4)).2 (hh'.trans_eq (mul_comm _ _))
        refine ⟨hql, (le_inv_mul_iff₀ hg).2 hlo, hw', ?_⟩
        rw [mul_div_assoc]
        exact (mul_le_mul_of_nonneg_left (hsmall l hlT t ht') (by positivity)).trans_eq (by field_simp)
      · intro l hl _ y
        exact ((hprofile t ht' l (hT.trans (hsT.trans hl))).2 y).2
    · intro i z hh h0 hcol hlow hhigh
      have hz1 : |(z.1 : ℝ)| ≤ n := by
        rw [abs_of_nonneg (by exact_mod_cast h0)]
        exact (show (z.1 : ℝ) ≤ (ℓ : ℝ) * L by exact_mod_cast hcol).trans hIn
      have hz2 : |(z.2 0 : ℝ)| ≤ (1 + Hc * Dq) * n := by
        have hz := abs_mul t (z.1 : ℝ)
        have hlin : (z.2 0 : ℝ) = lineOffset t 0 z + t * z.1 := by unfold lineOffset; ring
        rw [hlin]
        refine (abs_add_le ..).trans ?_
        rw [hz]
        have h := mul_le_mul ht hz1 (abs_nonneg _) zero_le_one
        linarith only [h, hh.trans hHn]
      have hwidth' : (1 + Hc * Dq) * n ≤ n ^ 4 := by
        have hn' := (le_max_left _ _).trans ((le_max_right _ _).trans (hkB'.trans hkn))
        exact (mul_le_mul_of_nonneg_right hn' (by positivity)).trans (by
          rw [← pow_two]
          exact pow_le_pow_right₀ hn₁ (by decide))
      have he := heω
      simp only [BadEnd, Set.mem_compl_iff, not_not, Set.mem_ofPred_eq] at he
      have hh' : (z.2 0 : ℝ) + t * (((i : ℝ) + 1) * (k : ℝ) ^ (19 : ℕ) - z.1) =
            (z.2 0 : ℝ) - t * (z.1 - ((i : ℝ) + 1) * (k : ℝ) ^ (19 : ℕ)) := by ring
      have he' := he i z (hz1.trans (by exact le_self_pow₀ hn₁ (by norm_num))) (hz2.trans hwidth')
        (by simpa only [L, Nat.cast_pow] using hlow) (by simpa only [L, Nat.cast_pow] using hhigh)
      obtain ⟨⟨p, hp, hpC, _⟩, ⟨q', hq', hqC, _⟩⟩ := he'
      have hcost : Ce * Real.log n ^ Be * scaleR μ ((k : ℝ) ^ (19 : ℕ)) t ≤ Q := by
        exact old_layer_cost_le hg hk₁ (by simpa only [Nat.cast_pow] using hsg)
          (hEndCost k hkE) (by simpa only [L, Nat.cast_pow] using (hgrowth t ht' L s hL₁ hsL).1)
      have hcastL : (L : ℝ) = (k : ℝ) ^ (19 : ℕ) := by exact Nat.cast_pow k 19
      have hpC' : reducedCost μ t (deriv (slopeCost μ) t) ω p ≤ Q := by
        exact (show reducedCost μ t (deriv (slopeCost μ) t) ω p ≤
          Ce * Real.log n ^ Be * scaleR μ ((k : ℝ) ^ (19 : ℕ)) t by
          simpa only [q, n, Nat.cast_pow] using hpC).trans hcost
      have hqC' : reducedCost μ t (deriv (slopeCost μ) t) ω q' ≤ Q := by
        exact (show reducedCost μ t (deriv (slopeCost μ) t) ω q' ≤
          Ce * Real.log n ^ Be * scaleR μ ((k : ℝ) ^ (19 : ℕ)) t by
          simpa only [q, n, Nat.cast_pow] using hqC).trans hcost
      have hpEq :
          cutSite L i (round ((z.2 0 : ℝ) - t * (z.1 - i * (k : ℝ) ^ (19 : ℕ)))) =
          cutSite L i (round ((z.2 0 : ℝ) - t * (z.1 - i * (L : ℝ)))) := by rw [hcastL]
      have hqEq :
          cutSite L (i + 1) (round ((z.2 0 : ℝ) + t * (((i : ℝ) + 1) * (k : ℝ) ^ (19 : ℕ) - z.1))) =
          cutSite L (i + 1) (round ((z.2 0 : ℝ) - t * (z.1 - ((i : ℝ) + 1) * (L : ℝ)))) := by
        rw [hcastL, hh']
      exact ⟨old_reindex_connection hpEq rfl p hp hpC', old_reindex_connection rfl hqEq q' hq' hqC'⟩
    · intro m j hm hj x y p hx hy hnear
      let jj : Fin K := ⟨j, by omega⟩
      let mm : Fin (K + 1) := ⟨m - 1, by omega⟩
      have hcast : (mm : ℝ) + 1 = m := by
        change ((m - 1 : ℕ) : ℝ) + 1 = _
        rw [Nat.cast_sub hm, Nat.cast_one, sub_add_cancel]
      have hm' : (1 : ℝ) ≤ m := by exact_mod_cast hm
      have hgQ := (hgrowth t ht' s ((m : ℝ) * s) hs₁ (le_mul_of_one_le_left hs₀.le hm')).1
      have hlower : g * Q ≤ Qm m := by
        rw [mul_div_cancel_right₀ _ hs₀.ne'] at hgQ
        exact (mul_le_mul_of_nonneg_right
          (le_mul_of_one_le_right hg.le (Real.one_le_rpow hm' (by norm_num))) hQ.le).trans hgQ
      have hsq := pow_le_pow_left₀ (show 0 ≤ g * Q by positivity) hlower 2
      rw [mul_pow] at hsq
      have hN : 2 * H < N * scaleW μ ((m : ℝ) * s) t := by
        have hg2 : 0 < g ^ 2 := by positivity
        have h := Nat.le_ceil (2 * Hc / g ^ 2 * (K : ℝ))
        have hlt : 2 * Hc * K < (N : ℝ) * g ^ 2 := by
          apply (div_lt_iff₀ hg2).mp
          rw [show (2 * Hc * K) / g ^ 2 = 2 * Hc / g ^ 2 * (K : ℝ) by ring]
          dsimp only [N]
          rw [Nat.cast_add, Nat.cast_one]
          linarith only [h]
        calc
          _ ≤ (2 * Hc * K) * w := by linarith only [hHH]
          _ < ((N : ℝ) * g ^ 2) * w := mul_lt_mul_of_pos_right hlt (zero_lt_one.trans_le hw)
          _ ≤ _ := by
            rw [mul_assoc]
            exact mul_le_mul_of_nonneg_left hsq (Nat.cast_nonneg _)
      have hxt : (jj : ℝ) * s ≤ x.1 ∧ (x.1 : ℝ) ≤ jj * s + ((mm : ℝ) + 1) * s := by
        rw [hcast, ← add_mul]
        exact hx
      have hyt : (jj : ℝ) * s ≤ y.1 ∧ (y.1 : ℝ) ≤ jj * s + ((mm : ℝ) + 1) * s := by
        rw [hcast, ← add_mul]
        exact hy
      simpa only [hcast] using oldCellBadUnion_reducedCost_le μ t s H v c Ca jj mm hcω hc.le hCa.le hs₀
        (by simpa only [hcast] using hQm m hm) (by simpa only [hcast] using hN) p hxt hyt hnear
  have hOrigin : P {ω | ¬ ChannelOldTests μ t L 0 ℓ 0 K D c PK w (D₁ * w) Q Qm W ω} ≤
      ENNReal.ofReal η := by
    have hsub : {ω | ¬ ChannelOldTests μ t L 0 ℓ 0 K D c PK w (D₁ * w) Q Qm W ω} ⊆
        (BadCell ∪ BadInt) ∪ BadEnd := by
      intro ω hω
      by_contra! h
      rw [Set.mem_union, not_or, Set.mem_union, not_or] at h
      exact hω (hPass ω h.1.1 h.1.2 h.2)
    refine (measure_mono hsub).trans ((measure_union_le ..).trans
      ((add_le_add ((measure_union_le ..).trans (add_le_add hpCell hpInt)) hpEnd).trans ?_))
    rw [← ENNReal.ofReal_add hη₃.le hη₃.le,
      ← ENNReal.ofReal_add (add_nonneg hη₃.le hη₃.le) hη₃.le,
      show η / 3 + η / 3 + η / 3 = η by ring]
  let S : Set (Config 1) := {ω | ¬ ChannelOldTests μ t L 0 ℓ 0 K D c PK w (D₁ * w) Q Qm W ω}
  have hS : MeasurableSet S := (measurableSet_channelOldTests μ t L 0 ℓ 0 K D c PK w (D₁ * w) Q Qm W).compl
  let shift := CurvatureVariance.Infra.FPP.translate (cutSite L i₀ y₀)
  have hp := CurvatureVariance.Infra.FPP.IsIIDWeights.measurePreserving_translate hP (cutSite L i₀ y₀)
  have hset : {ω | ¬ ChannelOldTests μ t L i₀ ℓ y₀ K D c PK w (D₁ * w) Q Qm W ω} =
      shift ⁻¹' S := by
    ext ω
    exact not_congr (channelOldTests_translate μ t L (by omega) i₀ ℓ y₀ K D c PK w (D₁ * w) Q Qm W ω)
  change P {ω | ¬ ChannelOldTests μ t L i₀ ℓ y₀ K D c PK w (D₁ * w) Q Qm W ω} ≤ _
  rw [hset, hp.measure_preimage hS.nullMeasurableSet]
  exact hOrigin

end FPPCurvature
