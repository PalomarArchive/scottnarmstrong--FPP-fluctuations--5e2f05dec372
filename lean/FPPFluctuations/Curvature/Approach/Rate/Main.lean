module

public import FPPFluctuations.Curvature.Approach.Defs.Approach
public import FPPFluctuations.Curvature.Found.Useful.Defs
public import FPPFluctuations.Curvature.Profile.Defs.Walks
import FPPFluctuations.Curvature.Approach.Rate.Band
import FPPFluctuations.Curvature.Approach.Rate.Scales
import FPPFluctuations.Curvature.Approach.Rate.Threshold
import FPPFluctuations.Curvature.Approach.Rate.Trials
import FPPFluctuations.Curvature.Profile.Defs.BasicAPI
import FPPFluctuations.Lattice.Scale
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-! Uniform saving and conditional failure estimates for the approach change, pl:3864–3898. -/

public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology BigOperators

namespace FPPCurvature

open CurvatureVariance FPPLattice

private theorem rate_trial_power {ε : ℝ} (hε : 0 < ε) (K J : ℕ) :
    (ENNReal.ofReal ε) ^ (K * J) = ENNReal.ofReal
      (Real.exp (-(-((J : ℝ) * Real.log ε) * K))) := by
  rw [← ENNReal.ofReal_pow hε.le]
  congr 1
  rw [show -(-((J : ℝ) * Real.log ε) * K) = ((K * J : ℕ) : ℝ) * Real.log ε by push_cast; ring,
    Real.exp_nat_mul, Real.exp_log hε]

private theorem rate_trial_amplification {μ : PtNorm 1} {t s l c₁ B : ℝ} {K J : ℕ}
    (hQl : 0 ≤ scaleR μ l t) (hJ : 2 * B ≤ c₁ * Real.sqrt J)
    (hB : 0 ≤ B) (hQ : scaleR μ s t ≤ Real.sqrt J * scaleR μ l t) :
    2 * B * ((K : ℝ) * scaleR μ s t) ≤ (K * J : ℕ) * (c₁ * scaleR μ l t) := by
  have h₁ := mul_le_mul_of_nonneg_left hQ (show 0 ≤ 2 * B * (K : ℝ) by positivity)
  have h₂ := mul_le_mul_of_nonneg_right hJ
    (show 0 ≤ Real.sqrt J * ((K : ℝ) * scaleR μ l t) by positivity)
  calc 2 * B * ((K : ℝ) * scaleR μ s t)
    _ ≤ 2 * B * Real.sqrt J * ((K : ℝ) * scaleR μ l t) := by
      convert h₁ using 1 <;> ring
    _ ≤ (c₁ * Real.sqrt J) * (Real.sqrt J * ((K : ℝ) * scaleR μ l t)) := by
      convert h₂ using 1
      ring
    _ = _ := by
      push_cast
      rw [show (c₁ * √(J : ℝ)) * (√(J : ℝ) * ((K : ℝ) * scaleR μ l t)) =
        c₁ * (√(J : ℝ)) ^ 2 * ((K : ℝ) * scaleR μ l t) by ring, Real.sq_sqrt (Nat.cast_nonneg _)]
      ring

private theorem rate_long_cost {μ : PtNorm 1} {t r s c B₁ D K A : ℝ}
    (hc : 0 ≤ c) (hQ : 0 < scaleR μ s t)
    (hwidth : D * K * scaleW μ s t ≤ scaleW μ r t)
    (hD : 18 * B₁ ≤ c * D) (hA : A ≤ B₁ * (K * scaleR μ s t)) (hK : 0 ≤ K) :
    8 * B₁ * (K * scaleR μ s t) ≤ c * (scaleW μ r t / 2) / scaleR μ s t - A := by
  have hw := div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left
    (div_le_div_of_nonneg_right hwidth (by norm_num : (0 : ℝ) ≤ 2)) hc) hQ.le
  have he : c * (D * K * scaleW μ s t / 2) / scaleR μ s t = (c * D / 2) * (K * scaleR μ s t) := by
    unfold scaleW
    field_simp
  rw [he] at hw
  have hh := mul_le_mul_of_nonneg_right (div_le_div_of_nonneg_right hD (by norm_num : (0 : ℝ) ≤ 2))
    (mul_nonneg hK hQ.le)
  linarith only [hw, hh, hA]

private theorem rate_exp_bound {c v C A : ℝ} {K : ℕ}
    (hlarge : A * (K : ℝ) ^ 2 * Real.exp (-(c * v * K)) ≤ Real.exp (-(c * v / 2 * K)))
    (hv : 3 * C ≤ c * v / 2) :
    ENNReal.ofReal (A * (K : ℝ) ^ 2 * Real.exp (-(c * v * K))) ≤
      ENNReal.ofReal (Real.exp (-(3 * C * K))) := by
  apply ENNReal.ofReal_le_ofReal (hlarge.trans (Real.exp_le_exp.mpr ?_))
  exact neg_le_neg (mul_le_mul_of_nonneg_right hv (Nat.cast_nonneg _))

private theorem rate_failure_measure {P : Measure (Config 1)} [IsProbabilityMeasure P]
    (E A B : Set (Config 1)) {p η δ ξ : ℝ}
    (hδ : 0 ≤ δ) (hξ : 0 ≤ ξ) (hp : 0 ≤ p) (hp₁ : p ≤ 1) (hpf : p ≤ (P A).toReal)
    (hδp : δ ≤ p ^ 3) (hgrid : (P B).toReal ^ 2 ≤ η * (P A).toReal)
    (herr : 1250 * η + 3 * p ^ 2 ≤ ξ / 2)
    (hE : P E ≤ ENNReal.ofReal δ + (25 * P B + ENNReal.ofReal δ) ^ 2) :
    P E ≤ ENNReal.ofReal (ξ / 2) * P A := by
  have hA := ENNReal.ofReal_toReal (measure_ne_top P A)
  have hB := ENNReal.ofReal_toReal (measure_ne_top P B)
  rw [← hA]
  apply hE.trans
  rw [← hB, ← ENNReal.ofReal_ofNat (n := 25), ← ENNReal.ofReal_mul (by norm_num : (0 : ℝ) ≤ 25),
    ← ENNReal.ofReal_add (by positivity) hδ, ← ENNReal.ofReal_pow (by positivity),
    ← ENNReal.ofReal_add hδ (sq_nonneg _), ← ENNReal.ofReal_mul (by positivity)]
  exact ENNReal.ofReal_le_ofReal (approach_rate_mul_error_bound ENNReal.toReal_nonneg hp hpf hp₁
    hδ hδp hgrid herr)

/-- The uniform saving and conditional failure estimates of e:make, conditional on
the published layered trial, regional span, and scale growth estimates. -/
theorem approach_rate_of_useful_of_inputs
    (h_layered_trial_of_useful : ∀ (F : Measure ℝ≥0) [IsProbabilityMeasure F] (_hU : UsefulLaw F)
    (P : Measure (Config 1)) [IsProbabilityMeasure P] (_hP : IsIIDWeights P F)
    (μ : PtNorm 1) (_hμ : IsTimeConstant P μ),
    ∃ c₁ C₁ : ℝ, 0 < c₁ ∧ 0 < C₁ ∧ ∃ k₀ : ℕ, ∀ k : ℕ, k₀ ≤ k → ∀ t : ℝ, |t| ≤ 5 / 4 →
      ∀ m : ℕ, 1 ≤ m → ((m * k ^ 19 : ℕ) : ℝ) ≤ 4 * ((k ^ 20 : ℕ) : ℝ) ^ (1.01 : ℝ) →
      ∀ (κ : ℤ) (h : ℝ) (y₀ y₁ : ℤ), |lineOffset t h (cutSite (k ^ 19) κ y₀)| ≤ 1 →
        |lineOffset t h (cutSite (k ^ 19) (κ + m) y₁)| ≤ 1 →
        ENNReal.ofReal c₁ ≤ P {ω | ∃ π : (latticeGraph 1).Walk (cutSite (k ^ 19) κ y₀)
            (cutSite (k ^ 19) (κ + m) y₁),
          IsLayeredWalk (k ^ 19) κ (κ + m) π ∧
          reducedCost μ t (deriv (slopeCost μ) t) ω π ≤ -(c₁ * scaleR μ (m * k ^ 19 : ℕ) t) ∧
          ∀ v ∈ π.support, |lineOffset t h v| ≤ C₁ * scaleW μ (m * k ^ 19 : ℕ) t})
    (h_region_reducedCost_span_of_useful : ∀ (F : Measure ℝ≥0) [IsProbabilityMeasure F] (_hU : UsefulLaw F)
    (P : Measure (Config 1)) [IsProbabilityMeasure P] (_hP : IsIIDWeights P F)
    (μ : PtNorm 1) (_hμ : IsTimeConstant P μ),
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ t : ℝ, |t| ≤ 5 / 4 → ∀ s : ℝ, 1 ≤ s →
      ∀ k D v : ℝ, 1 ≤ k → 1 ≤ D → 1 ≤ v → ∀ a b : ℝ,
      P {ω | ∃ (x y : Vertex 1) (π : (latticeGraph 1).Walk x y),
          (∀ z ∈ π.support, a ≤ z.1 ∧ (z.1 : ℝ) ≤ a + k * s ∧
            b ≤ lineOffset t 0 z ∧ lineOffset t 0 z ≤ b + D * k * scaleW μ s t) ∧
          reducedCost μ t (deriv (slopeCost μ) t) ω π <
            c * transverseSpan t π / scaleR μ s t - C * v * k * scaleR μ s t} ≤
        ENNReal.ofReal (C * (1 + D) * k ^ 2 * Real.exp (-(c * v * k))))
    (h_scaleR_growth : ∀ (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (_hF : UsefulLaw F) (P : Measure (Config 1)) [IsProbabilityMeasure P] (_hP : IsIIDWeights P F)
    (μ : PtNorm 1) (_hμ : IsTimeConstant P μ) (K : ℝ) (_hK : 1 ≤ K),
    ∃ c : ℝ, 0 < c ∧ ∀ t : ℝ, |t| ≤ K → ∀ r s : ℝ, 1 ≤ r → r ≤ s →
      c * (s / r) ^ (1 / 10 : ℝ) * scaleR μ r t ≤ scaleR μ s t ∧
      scaleR μ s t ≤ Real.sqrt (s / r) * scaleR μ r t ∧
      c * s ^ (1 / 4 : ℝ) ≤ scaleR μ s t)
    (F : Measure ℝ≥0) [IsProbabilityMeasure F] (hU : UsefulLaw F)
    (P : Measure (Config 1)) [IsProbabilityMeasure P] (hP : IsIIDWeights P F)
    (μ : PtNorm 1) (hμ : IsTimeConstant P μ) :
    ∀ M₀ : ℝ, 1 ≤ M₀ → ∀ ξ : ℝ, 0 < ξ → ∃ Hmax CF : ℝ, 0 < Hmax ∧ 1 ≤ CF ∧ ∃ k₀ ρ₀ : ℕ,
    ∃ (b : ℕ → ℝ → ℕ → ℕ) (hgt : ℕ → ℝ → ℕ → ℝ),
    ∀ k : ℕ, k₀ ≤ k → ∀ t : ℝ, |t| ≤ 5 / 4 → ∀ ρ : ℕ, ρ₀ ≤ ρ →
      ((ρ * k ^ 19 : ℕ) : ℝ) ≤ 4 * ((k ^ 20 : ℕ) : ℝ) ^ (1.01 : ℝ) →
      1 ≤ b k t ρ ∧ 2 * b k t ρ ≤ ρ ∧
      2 * M₀ * scaleR μ (ρ * k ^ 19 : ℕ) t ≤ hgt k t ρ ∧
      hgt k t ρ ≤ Hmax * scaleR μ (ρ * k ^ 19 : ℕ) t ∧
      ∀ κ y : ℤ,
        ENNReal.ofReal CF⁻¹ ≤ P {ω | ∃ (u v : Vertex 1) (π : (latticeGraph 1).Walk u v),
          IsSegmentIn (k ^ 19) κ (κ + b k t ρ) (bandRegion μ t (k ^ 19) ρ (b k t ρ) κ y 1) π ∧
          hgt k t ρ ≤ -reducedCost μ t (deriv (slopeCost μ) t) ω π} ∧
        P ({ω | ∃ (u v : Vertex 1) (π : (latticeGraph 1).Walk u v),
            IsSegmentIn (k ^ 19) κ (κ + b k t ρ) (bandRegion μ t (k ^ 19) ρ (b k t ρ) κ y 1) π ∧
            hgt k t ρ ≤ -reducedCost μ t (deriv (slopeCost μ) t) ω π} ∩
          {ω | ¬ MakeGood μ t (k ^ 19) ρ (b k t ρ) κ y (hgt k t ρ) Hmax M₀ ω}) ≤
        ENNReal.ofReal (ξ / 2) * P {ω | ∃ (u v : Vertex 1) (π : (latticeGraph 1).Walk u v),
          IsSegmentIn (k ^ 19) κ (κ + b k t ρ) (bandRegion μ t (k ^ 19) ρ (b k t ρ) κ y 1) π ∧
          hgt k t ρ ≤ -reducedCost μ t (deriv (slopeCost μ) t) ω π} := by
  classical
  intro M₀ hM ξ hξ
  obtain ⟨c₁, C₁, hc₁, hC₁, kt, htrial⟩ := h_layered_trial_of_useful F hU P hP μ hμ
  obtain ⟨c, C, hc, hC, hregional⟩ := h_region_reducedCost_span_of_useful F hU P hP μ hμ
  obtain ⟨g, hg, hgrowth⟩ := h_scaleR_growth F hU P hP μ hμ (5 / 4) (by norm_num)
  -- The narrow-band upper estimate uses the span bound at v = 1.
  let B := C + 2
  have hB : 0 < B := by dsimp only [B]; positivity
  have hBC : C < B := by dsimp only [B]; linarith
  obtain ⟨J₀, hJ₀⟩ := exists_nat_ge ((2 * B / c₁) ^ 2)
  let J := max 1 J₀
  have hJ : 1 ≤ J := le_max_left _ _
  have hJgain : 2 * B ≤ c₁ * Real.sqrt J := by
    have hj : ((2 * B / c₁) ^ 2) ≤ (J : ℝ) :=
      hJ₀.trans (by exact_mod_cast le_max_right 1 J₀)
    have h := Real.sqrt_le_sqrt hj
    rw [Real.sqrt_sq (by positivity)] at h
    have hl := (div_le_iff₀ hc₁).mp h
    simpa only [mul_comm] using hl
  let ε := min (1 / 2 : ℝ) c₁
  have hε : 0 < ε := lt_min (by norm_num) hc₁
  have hε₁ : ε < 1 := (min_le_left _ _).trans_lt (by norm_num)
  have hεc : ε ≤ c₁ := min_le_right _ _
  -- The lower probability is ε^(KJ), so its exponential rate is independent of D.
  let CB := -((J : ℝ) * Real.log ε)
  have hCB : 0 < CB := neg_pos.mpr (mul_neg_of_pos_of_neg
    (by exact_mod_cast (show 0 < J by omega)) (Real.log_neg hε hε₁))
  let γ := c / 2
  have hγ : 0 < γ := by dsimp only [γ]; positivity
  obtain ⟨N₀, hN₀⟩ := exists_nat_ge (CB / (γ / 2))
  let N := max 1 N₀
  have hN : 1 ≤ N := le_max_left _ _
  have hNgrid : CB ≤ (N : ℝ) * (γ / 2) :=
    (div_le_iff₀ (by positivity : 0 < γ / 2)).mp (hN₀.trans (by exact_mod_cast le_max_right 1 N₀))
  let θ := B / N
  have hθ : 0 < θ := div_pos hB (by exact_mod_cast (show 0 < N by omega))
  let v := max 1 (6 * CB / c)
  have hv : 1 ≤ v := le_max_left _ _
  have hvpos : 0 < v := zero_lt_one.trans_le hv
  have hvCB : 3 * CB ≤ c * v / 2 := by
    have hh := (div_le_iff₀ hc).mp (le_max_right 1 (6 * CB / c))
    change 6 * CB ≤ v * c at hh
    linarith only [hh, mul_comm c v]
  let B₁ := max (2 * B) (C * v)
  have hB₁ : 0 < B₁ := (show 0 < 2 * B by positivity).trans_le (le_max_left _ _)
  have hB₁B : 2 * B ≤ B₁ := le_max_left _ _
  have hB₁C : C * v ≤ B₁ := le_max_right _ _
  let D := max 2 (max C₁ (18 * B₁ / c))
  have hD : 2 ≤ D := le_max_left _ _
  have hDpos : 0 < D := (by norm_num : (0 : ℝ) < 2).trans_le hD
  have hDC : C₁ ≤ D := (le_max_left _ _).trans (le_max_right _ _)
  have hDB : 18 * B₁ ≤ c * D := by
    have hh : 18 * B₁ / c ≤ D := (le_max_right _ _).trans (le_max_right _ _)
    simpa only [mul_comm] using (div_le_iff₀ hc).mp hh
  let A := C * (1 + 12 * D)
  obtain ⟨Ka, hKa⟩ := approach_rate_exp_absorb (A := A) hc
  obtain ⟨Kb, hKb⟩ := approach_rate_exp_absorb (A := A) (mul_pos hc hvpos)
  obtain ⟨Kc, hKc⟩ := approach_rate_errors_eventually hCB hγ hξ
  let qmin := 2 * M₀ / θ + 2 * M₀ / B + 1
  have hMpos : 0 < M₀ := zero_lt_one.trans_le hM
  have hqmin : 0 < qmin := by dsimp only [qmin]; positivity
  obtain ⟨Kd, hKd⟩ := exists_nat_ge (2 * D * qmin ^ 2)
  let K := max 1 (max Ka (max Kb (max Kc Kd)))
  have hK : 1 ≤ K := le_max_left _ _
  have hKpos : (0 : ℝ) < K := by exact_mod_cast (show 0 < K by omega)
  have hKreal : (1 : ℝ) ≤ K := by exact_mod_cast hK
  have hgmin : qmin ≤ Real.sqrt ((K : ℝ) / (2 * D)) := by
    have hk : 2 * D * qmin ^ 2 ≤ (K : ℝ) := hKd.trans (by
      have hk : Kd ≤ K := by dsimp only [K]; omega
      exact_mod_cast hk)
    have hsqrt := Real.sqrt_le_sqrt ((le_div_iff₀ (by positivity : 0 < 2 * D)).mpr
      (by simpa only [mul_comm] using hk))
    simpa only [Real.sqrt_sq hqmin.le] using hsqrt
  have hgB : 2 * M₀ ≤ B * Real.sqrt ((K : ℝ) / (2 * D)) := by
    have hq : 2 * M₀ / B ≤ qmin := by
      have h := div_nonneg (show 0 ≤ 2 * M₀ by positivity) hθ.le
      dsimp only [qmin]
      linarith only [h]
    simpa only [mul_comm] using (div_le_iff₀ hB).mp (hq.trans hgmin)
  have hgθ : 2 * M₀ ≤ θ * Real.sqrt ((K : ℝ) / (2 * D)) := by
    have hq : 2 * M₀ / θ ≤ qmin := by
      have h := div_nonneg (show 0 ≤ 2 * M₀ by positivity) hB.le
      dsimp only [qmin]
      linarith only [h]
    simpa only [mul_comm] using (div_le_iff₀ hθ).mp (hq.trans hgmin)
  have hhalf : Real.sqrt ((K : ℝ) / D) ≤ 2 * Real.sqrt ((K : ℝ) / (2 * D)) := by
    apply (sq_le_sq₀ (Real.sqrt_nonneg _) (by positivity)).mp
    rw [mul_pow, Real.sq_sqrt (by positivity), Real.sq_sqrt (by positivity)]
    have he : (2 : ℝ) ^ 2 * ((K : ℝ) / (2 * D)) = 2 * (K / D) := by field_simp
    rw [he]
    have hn : 0 ≤ (K : ℝ) / D := by positivity
    linarith only [hn]
  let Hmax := B₁ * Real.sqrt ((K : ℝ) / D)
  have hHmax : 0 < Hmax := mul_pos hB₁ (Real.sqrt_pos.mpr (by positivity))
  let pmin := Real.exp (-(CB * (K : ℝ)))
  let δ := Real.exp (-(3 * CB * (K : ℝ)))
  let η := Real.exp (-(γ * (K : ℝ) / 2))
  have hpmin : 0 < pmin := Real.exp_pos _
  have hpmin₁ : pmin ≤ 1 := Real.exp_le_one_iff.mpr (neg_nonpos.mpr (by positivity))
  have hδeq : δ = pmin ^ 3 := by
    dsimp only [δ, pmin]
    rw [← Real.exp_nat_mul]
    push_cast
    ring_nf
  have herr : 1250 * η + 3 * pmin ^ 2 ≤ ξ / 2 := by
    dsimp only [η, pmin]
    rw [← Real.exp_nat_mul]
    have he : (2 : ℕ) * (-(CB * (K : ℝ))) = -(2 * CB * K) := by push_cast; ring
    rw [he]
    exact hKc K (by dsimp only [K]; omega)
  have hsmall : A * (K : ℝ) ^ 2 * Real.exp (-(c * K)) ≤ Real.exp (-(γ * K)) :=
    hKa K (by dsimp only [K]; omega)
  have hlarge := rate_exp_bound (hKb K (by dsimp only [K]; omega)) hvCB
  obtain ⟨ρ₀, hpick⟩ := approachTrialBlockCount_spec μ g D K hg hD hKreal hJ
  have hlim : Tendsto (fun k : ℕ => g * (((k : ℝ) ^ 19) ^ (1 / 4 : ℝ))) atTop atTop := by
    have hk := (tendsto_rpow_atTop (show (0 : ℝ) < (19 : ℕ) by norm_num)).comp
      tendsto_natCast_atTop_atTop
    simpa only [Function.comp_def, Real.rpow_natCast] using
      ((tendsto_rpow_atTop (by norm_num : (0 : ℝ) < 1 / 4)).comp hk).const_mul_atTop hg
  obtain ⟨kw, hkw⟩ := eventually_atTop.mp (hlim.eventually_ge_atTop 2)
  let k₀ := max 1 (max kt kw)
  let ρmin := max 1 ρ₀
  -- Both choices depend on the scale data. Stationarity gives the same threshold at every base point.
  let M (k : ℕ) (t : ℝ) (ρ : ℕ) := approachTrialBlockCount μ t (k ^ 19) ρ J D K
  let band (k : ℕ) (t : ℝ) (ρ : ℕ) := (K * J) * M k t ρ
  let T (k : ℕ) (t : ℝ) (ρ : ℕ) :=
    (K : ℝ) * scaleR μ ((M k t ρ * J : ℕ) * ((k ^ 19 : ℕ) : ℝ)) t
  let a (i : ℕ) : ℝ := B + i * θ
  let saving (k : ℕ) (t : ℝ) (ρ : ℕ) (i : ℕ) :=
    segmentSavingEvent μ t (k ^ 19) 0 (band k t ρ)
      (bandRegion μ t (k ^ 19) ρ (band k t ρ) 0 0 1) (a i * T k t ρ)
  let index (k : ℕ) (t : ℝ) (ρ : ℕ) :=
    Nat.findGreatest (fun i => i < N ∧
      (P (saving k t ρ i)).toReal ^ 2 ≤ η * (P (saving k t ρ (i + 1))).toReal) N
  let height (k : ℕ) (t : ℝ) (ρ : ℕ) := a (index k t ρ + 1) * T k t ρ
  refine ⟨Hmax, Real.exp (CB * K), hHmax, Real.one_le_exp_iff.mpr (by positivity),
    k₀, ρmin, band, height, ?_⟩
  intro k hk t ht ρ hρ hrCap
  let L := k ^ 19
  let m := M k t ρ
  let b := band k t ρ
  let s := (m * J : ℕ) * (L : ℝ)
  let l := (m : ℝ) * L
  let r := (ρ : ℝ) * L
  let Q := scaleR μ s t
  let Qr := scaleR μ r t
  let T₀ := T k t ρ
  have hk₁ : 1 ≤ k := by dsimp only [k₀] at hk; omega
  have hL : 1 ≤ L := one_le_pow₀ hk₁
  have hLpos : (0 : ℝ) < L := by exact_mod_cast (show 0 < L by omega)
  have hρ₁ : 1 ≤ ρ := by dsimp only [ρmin] at hρ; omega
  have hr₁ : 1 ≤ r := one_le_mul_of_one_le_of_one_le (by exact_mod_cast hρ₁) (by exact_mod_cast hL)
  have hrpos : 0 < r := zero_lt_one.trans_le hr₁
  have hQr : 0 < Qr := (FPPLattice.Provider.scaleR_spec μ hrpos t).1
  have hT : T₀ = K * Q := rfl
  have hW : 4 ≤ scaleW μ r t := by
    have hk' : kw ≤ k := by dsimp only [k₀] at hk; omega
    have hl := hkw k hk'
    have hpow : ((k : ℝ) ^ 19) ^ (1 / 4 : ℝ) ≤ r ^ (1 / 4 : ℝ) := by
      apply Real.rpow_le_rpow (by positivity) _ (by norm_num)
      have hl' : (L : ℝ) ≤ r := by
        dsimp only [r]
        exact le_mul_of_one_le_left hLpos.le (by exact_mod_cast hρ₁)
      simpa only [L, Nat.cast_pow] using hl'
    have hq := (mul_le_mul_of_nonneg_left hpow hg.le).trans (hgrowth t ht 1 r le_rfl hr₁).2.2
    exact (by norm_num : (4 : ℝ) = 2 ^ 2) ▸
      pow_le_pow_left₀ (by norm_num) (hl.trans hq) 2
  obtain ⟨hm, hs, hband, hWlo, hWhi⟩ := hpick (t := t)
    (fun u w hu huw => ⟨(hgrowth t ht u w hu huw).1, (hgrowth t ht u w hu huw).2.1⟩)
    (L := L) (ρ := ρ) hL (le_trans (le_max_right 1 ρ₀) hρ)
  change 1 ≤ m at hm
  change 1 ≤ s at hs
  change 2 * (K : ℝ) * (m * J : ℕ) ≤ ρ at hband
  change D * (K : ℝ) * scaleW μ s t ≤ scaleW μ r t at hWlo
  change scaleW μ r t ≤ 2 * D * (K : ℝ) * scaleW μ s t at hWhi
  have hspos : 0 < s := zero_lt_one.trans_le hs
  have hQ : 0 < Q := (FPPLattice.Provider.scaleR_spec μ hspos t).1
  have hTpos : 0 < T₀ := mul_pos hKpos hQ
  have hb₁ : 1 ≤ b := one_le_mul_of_one_le_of_one_le (one_le_mul_of_one_le_of_one_le hK hJ) hm
  have hb₂ : 2 * b ≤ ρ := by
    have hb' : (2 : ℝ) * b ≤ ρ := by
      dsimp only [b, band, m] at hband ⊢
      push_cast at hband ⊢
      linarith only [hband]
    exact_mod_cast hb'
  have hlen : (b : ℝ) * L = K * s := by
    dsimp only [b, band, s, m]
    push_cast
    ring
  obtain ⟨hgain₁, hgain₂⟩ := approach_gain_bounds μ t hrpos hspos hDpos hKpos hWlo hWhi
  change Real.sqrt ((K : ℝ) / (2 * D)) * Qr ≤ T₀ at hgain₁
  change T₀ ≤ Real.sqrt ((K : ℝ) / D) * Qr at hgain₂
  have hHlo : B₁ * T₀ ≤ Hmax * Qr := by
    simpa only [Hmax, mul_assoc] using mul_le_mul_of_nonneg_left hgain₂ hB₁.le
  have hHhi : Hmax * Qr ≤ 2 * B₁ * T₀ := by
    calc
      Hmax * Qr = B₁ * (Real.sqrt ((K : ℝ) / D) * Qr) := by
        dsimp only [Hmax]
        rw [mul_assoc]
      _ ≤ B₁ * ((2 * Real.sqrt ((K : ℝ) / (2 * D))) * Qr) :=
        mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hhalf hQr.le) hB₁.le
      _ = 2 * B₁ * (Real.sqrt ((K : ℝ) / (2 * D)) * Qr) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left hgain₁ (by positivity)
  have hwidthCost : 8 * B₁ * T₀ ≤ c * (scaleW μ r t / 2) / Q - C * v * T₀ := by
    rw [hT]
    exact rate_long_cost hc.le hQ hWlo hDB (mul_le_mul_of_nonneg_right hB₁C hTpos.le) hKpos.le
  have hspan_pos : 0 < c * (scaleW μ r t / 2) / Q - C * v * T₀ :=
    (show 0 < 8 * B₁ * T₀ by positivity).trans_le hwidthCost
  have hBad (κ y : ℤ) (v' : ℝ) (hv' : 1 ≤ v') :
      P (approachSpanBadEvent μ t (bandRegion μ t L ρ b κ y 3) c Q (C * v' * T₀)) ≤
        ENNReal.ofReal (A * (K : ℝ) ^ 2 * Real.exp (-(c * v' * K))) := by
    have hD' : 1 ≤ 12 * D := by linarith only [hD]
    have hh := hregional t ht s hs K (12 * D) v' hKreal hD' hv'
      (((κ * (L : ℤ) : ℤ) : ℝ)) (lineOffset t 0 (cutSite L κ y) - 3 * scaleW μ r t)
    have he : C * v' * T₀ = C * v' * (K : ℝ) * scaleR μ s t := by rw [hT]; ring
    rw [he]
    exact (measure_mono (approachSpanBadEvent_subset_rectangle μ t κ y hlen hWhi c _)).trans hh
  have hBadSmall : P (approachSpanBadEvent μ t (bandRegion μ t L ρ b 0 0 3) c Q (C * T₀)) ≤
      ENNReal.ofReal (Real.exp (-(γ * (K : ℝ)))) := by
    have h := hBad 0 0 1 le_rfl
    simp only [mul_one] at h
    exact h.trans (ENNReal.ofReal_le_ofReal hsmall)
  have hBadLarge (κ y : ℤ) :
      P (approachSpanBadEvent μ t (bandRegion μ t L ρ b κ y 3) c Q (C * v * T₀)) ≤
        ENNReal.ofReal δ := (hBad κ y v hv).trans hlarge
  have haLo (i : ℕ) : B ≤ a i := le_add_of_nonneg_right (by positivity)
  have haHi (i : ℕ) (hi : i ≤ N) : a i ≤ 2 * B := by
    have hn : (N : ℝ) * θ = B := by
      dsimp only [θ]
      field_simp
    have hi' : (i : ℝ) * θ ≤ N * θ := mul_le_mul_of_nonneg_right (by exact_mod_cast hi) hθ.le
    dsimp only [a]
    linarith only [hn, hi']
  have hUp (i : ℕ) : P (saving k t ρ i) ≤ ENNReal.ofReal (Real.exp (-(γ * (K : ℝ)))) := by
    have hpen := mul_lt_mul_of_pos_right (hBC.trans_le (haLo i)) hTpos
    simpa only [zero_add] using
      (measure_mono (segmentSavingEvent_subset_approachSpanBadEvent 0 0 hc.le hQ.le
        ((by norm_num : (0 : ℝ) ≤ 4).trans hW) hpen)).trans hBadSmall
  have hl₁ : 1 ≤ l := one_le_mul_of_one_le_of_one_le (by exact_mod_cast hm) (by exact_mod_cast hL)
  have hlpos : 0 < l := zero_lt_one.trans_le hl₁
  have hQl : 0 < scaleR μ l t := (FPPLattice.Provider.scaleR_spec μ hlpos t).1
  have hsForm : s = (J : ℝ) * l := by dsimp only [s, l]; push_cast; ring
  have hls : l ≤ s := by
    rw [hsForm]
    exact le_mul_of_one_le_left hlpos.le (by exact_mod_cast hJ)
  have hlr : l ≤ r := by
    apply mul_le_mul_of_nonneg_right _ hLpos.le
    have hmρ : m ≤ ρ := by
      have hmB : m ≤ b := Nat.le_mul_of_pos_left _ (Nat.mul_pos (by omega) (by omega))
      omega
    exact_mod_cast hmρ
  have hlCap : ((m * k ^ 19 : ℕ) : ℝ) ≤ 4 * ((k ^ 20 : ℕ) : ℝ) ^ (1.01 : ℝ) := by
    simpa only [l, r, L, Nat.cast_mul] using hlr.trans (by simpa only [r, L, Nat.cast_mul] using hrCap)
  have hWall : C₁ * scaleW μ l t ≤ scaleW μ r t := by
    have hWls : scaleW μ l t ≤ scaleW μ s t :=
      pow_le_pow_left₀ hQl.le (scaleR_mono μ hlpos hls t) 2
    have hClever : C₁ ≤ D * (K : ℝ) := hDC.trans (le_mul_of_one_le_right hDpos.le hKreal)
    exact (mul_le_mul hClever hWls (scaleW_pos μ hlpos t).le (by positivity)).trans hWlo
  have hQlratio : Q ≤ Real.sqrt J * scaleR μ l t := by
    have he : s / l = (J : ℝ) := by rw [hsForm, mul_div_cancel_right₀ _ hlpos.ne']
    have hh := (hgrowth t ht l s hl₁ hls).2.1
    rwa [he] at hh
  have hglue := measure_segmentSavingEvent_band_lower hP μ t (ρ := ρ) (m := m) (q := K * J)
    hL 0 0 (C₁ * scaleW μ l t) (c₁ * scaleR μ l t) ε hWall
    (scaleW_pos μ hrpos t).le
  have hTrialBound :
      (ENNReal.ofReal ε) ^ (K * J) ≤
        P (segmentSavingEvent μ t L 0 b (bandRegion μ t L ρ b 0 0 1)
          ((K * J : ℕ) * (c₁ * scaleR μ l t))) := by
    have hh := hglue (fun κ intercept y₀ y₁ hy₀ hy₁ => by
      have ht' := htrial k (by dsimp only [k₀] at hk; omega) t ht m hm hlCap κ intercept y₀ y₁ hy₀ hy₁
      exact (ENNReal.ofReal_le_ofReal hεc).trans (by simpa only [Nat.cast_mul, l, L] using ht'))
    simpa only [zero_add] using hh
  have hLo (i : ℕ) (hi : i ≤ N) : ENNReal.ofReal pmin ≤ P (saving k t ρ i) := by
    have hsav := (mul_le_mul_of_nonneg_right (haHi i hi) hTpos.le).trans
      (rate_trial_amplification hQl.le hJgain hB.le hQlratio)
    calc ENNReal.ofReal pmin
      _ = (ENNReal.ofReal ε) ^ (K * J) := (rate_trial_power hε K J).symm
      _ ≤ _ := hTrialBound.trans (measure_mono (segmentSavingEvent_subset (Subset.rfl) hsav))
  obtain ⟨i₀, hi₀, hiGrid⟩ := approach_rate_log_grid hKpos hγ hNgrid
    (fun i => (P (saving k t ρ i)).toReal)
    (fun i hi => by
      simpa only [ENNReal.toReal_ofReal hpmin.le] using
        ENNReal.toReal_mono (measure_ne_top P _) (hLo i hi))
    (fun i _ => by
      simpa only [ENNReal.toReal_ofReal (Real.exp_pos _).le] using
        ENNReal.toReal_mono ENNReal.ofReal_ne_top (hUp i))
  have hiSpec : index k t ρ < N ∧
      (P (saving k t ρ (index k t ρ))).toReal ^ 2 ≤
        η * (P (saving k t ρ (index k t ρ + 1))).toReal :=
    Nat.findGreatest_spec (P := fun j => j < N ∧ (P (saving k t ρ j)).toReal ^ 2 ≤
      η * (P (saving k t ρ (j + 1))).toReal) hi₀.le ⟨hi₀, hiGrid⟩
  -- The extra margin makes the BK witnesses strict even when the law has atoms.
  let i := index k t ρ
  let h := height k t ρ
  have hsav : a i * T₀ < h - M₀ * Qr := by
    have hθQ : 2 * M₀ * Qr ≤ θ * T₀ := by
      have hh := mul_le_mul_of_nonneg_right hgθ hQr.le
      exact hh.trans (by rw [mul_assoc]; exact mul_le_mul_of_nonneg_left hgain₁ hθ.le)
    have he : h = a i * T₀ + θ * T₀ := by
      change a (i + 1) * T₀ = _
      dsimp only [a]
      push_cast
      ring
    rw [he]
    linarith only [hθQ, mul_pos hMpos hQr]
  have hheightLo : 2 * M₀ * Qr ≤ h := by
    calc 2 * M₀ * Qr
      _ ≤ B * (Real.sqrt ((K : ℝ) / (2 * D)) * Qr) := by
        rw [← mul_assoc]
        exact mul_le_mul_of_nonneg_right hgB hQr.le
      _ ≤ B * T₀ := mul_le_mul_of_nonneg_left hgain₁ hB.le
      _ ≤ h := mul_le_mul_of_nonneg_right (haLo (i + 1)) hTpos.le
  have hheightHi : h ≤ Hmax * Qr :=
    (mul_le_mul_of_nonneg_right ((haHi (i + 1) hiSpec.1).trans hB₁B) hTpos.le).trans hHlo
  refine ⟨hb₁, hb₂, ?_, ?_, ?_⟩
  · simpa only [Qr, r, L, Nat.cast_mul] using hheightLo
  · simpa only [Qr, r, L, Nat.cast_mul] using hheightHi
  intro κ y
  let S := segmentSavingEvent μ t L κ (κ + b) (bandRegion μ t L ρ b κ y 1) h
  have htrans : P S = P (saving k t ρ (i + 1)) :=
    measure_segmentSavingEvent_band_translate hP μ t hL ρ b κ y 1 h
  have hSlo : ENNReal.ofReal pmin ≤ P S := htrans ▸ hLo (i + 1) hiSpec.1
  constructor
  · change ENNReal.ofReal (Real.exp (CB * K))⁻¹ ≤ P S
    rw [← Real.exp_neg]
    exact hSlo
  · let E := S ∩ {ω | ¬ MakeGood μ t L ρ b κ y h Hmax M₀ ω}
    change P E ≤ ENNReal.ofReal (ξ / 2) * P S
    have hup :
        P (segmentSavingEvent μ t L κ (κ + b) (bandRegion μ t L ρ b κ y 3) (a i * T₀)) ≤
          25 * P (saving k t ρ i) + ENNReal.ofReal δ :=
      (measure_segmentSavingEvent_wider_band_le hP μ t hL κ y hc.le hQ
        (mul_nonneg (hB.le.trans (haLo i)) hTpos.le) hW hspan_pos).trans
        (add_le_add le_rfl (hBadLarge κ y))
    have hSB := approach_makeGood_failure_subset μ t L ρ b κ y (h := h) (M₀ := M₀)
      hc.le hQ hW
      ((mul_le_mul_of_nonneg_right hB₁C hTpos.le).trans hHlo)
      (by
        have hh := mul_le_mul_of_nonneg_left hHhi (by norm_num : (0 : ℝ) ≤ 4)
        linarith only [hh, hwidthCost])
    have hfail : P E ≤ ENNReal.ofReal δ + (25 * P (saving k t ρ i) + ENNReal.ofReal δ) ^ 2 := by
      apply (measure_mono hSB).trans ((measure_union_le _ _).trans ?_)
      apply add_le_add (hBadLarge κ y)
      have hd := measure_disjointSegmentSavingEvent_le hP μ t L κ (κ + b)
        (bandRegion μ t L ρ b κ y 3) hsav
      exact hd.trans (pow_le_pow_left' hup 2)
    exact rate_failure_measure E S (saving k t ρ i) (Real.exp_pos _).le hξ.le hpmin.le hpmin₁
      (by simpa only [ENNReal.toReal_ofReal hpmin.le] using ENNReal.toReal_mono (measure_ne_top P S) hSlo)
      hδeq.le (by rw [htrans]; exact hiSpec.2) herr hfail

end FPPCurvature
