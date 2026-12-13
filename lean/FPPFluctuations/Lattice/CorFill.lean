module

public import FPPFluctuations.Lattice.CorFill.Good
public import FPPFluctuations.Lattice.CorFill.Independence
public import FPPFluctuations.Lattice.CorFill.Refill
public import FPPFluctuations.Lattice.CorChart.Refill
import FPPFluctuations.Lattice.CorFill.ChainCount
import FPPFluctuations.Lattice.LocTest.Tail
public import CurvatureVariance.Statements.Percolation.BondCriticalProb

/-! Fine corridor certificates and the absence of long bad chains
(corridors.tex, lines 317–344). -/

public section

open MeasureTheory Set Filter
open scoped NNReal ENNReal Topology

namespace FPPLattice

open CurvatureVariance

theorem cor_measure_badChain_le (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hzero : F {0} < ENNReal.ofReal (bondCriticalProb 1)) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) (K : ℕ) (hK : 10 ≤ K) :
    ∃ (K' : ℕ) (U C c D : ℝ), K < K' ∧ 0 < U ∧ 2 ≤ C ∧ 0 < c ∧ 1 ≤ D ∧
      ∀ (k N : ℤ), |k| ≤ 1 → ∀ (L h : ℝ), 2 ≤ L → C * L ^ D ≤ h →
      let ℓ := ⌈L * h⌉₊
      10 * (ℓ : ℤ) ≤ N → ∀ (p : Vertex 1) (R : ℕ), 100 * ℓ ≤ R →
        let A : Set (Config 1) :=
          {ω | corBadChain P μ k N p R (K * ℓ) (K' * ℓ) h (U * h) ω}
        MeasurableSet A ∧
        (∀ ω ξ : Config 1, (∀ e ∈ corInternalEdges (corBox k p ((K' + 2) * R)),
            ω e = ξ e) → (ω ∈ A ↔ ξ ∈ A)) ∧
        P A ≤ ENNReal.ofReal (C * Real.exp (-(c * R / L ^ D))) := by
  obtain ⟨K', U, C₀, c₀, D₀, hKK', hU, hC₀, hc₀, hD₀, hgood⟩ :=
    cor_measure_not_good_le F hexp hzero P hP μ hμ K hK
  let J := (2 * (K' : ℝ) + 3)^2
  let D := 2 * D₀ + 2
  let c := c₀ / (32 * J)
  have hJ : 0 < J := by dsimp [J]; positivity
  have hc : 0 < c := by dsimp [c]; positivity
  have hc₄ : 0 < c₀ / 4 := by positivity
  obtain ⟨H, hH⟩ := eventually_atTop.mp
    (locTest_eventually_power_mul_exp_le (q := 1 / 2) (by norm_num) hc₄ 4)
  let a := 4 * Real.log (25 * C₀) / c₀
  let b := 4 * J * Real.log 36 / c₀
  let C := max 361 (max C₀ (max H (max (a^2) (b^2))))
  have hC : 361 ≤ C := le_max_left ..
  have hCC₀ : C₀ ≤ C := (le_max_left ..).trans (le_max_right ..)
  have hCH : H ≤ C := (le_max_left ..).trans ((le_max_right ..).trans (le_max_right ..))
  have hCa : a^2 ≤ C := (le_max_left ..).trans ((le_max_right ..).trans
    ((le_max_right ..).trans (le_max_right ..)))
  have hCb : b^2 ≤ C := (le_max_right ..).trans ((le_max_right ..).trans
    ((le_max_right ..).trans (le_max_right ..)))
  have hD : 1 ≤ D := by dsimp [D]; linarith
  refine ⟨K', U, C, c, D, hKK', hU, by linarith, hc, hD, ?_⟩
  intro k N hk L h hL hh ℓ hN p R hR A
  have hL₁ : 1 ≤ L := by linarith
  have hL₀ : 0 < L := by linarith
  have hDpow : 1 ≤ L ^ D := Real.one_le_rpow hL₁ (by linarith)
  have hCh : C ≤ h := (le_mul_of_one_le_right (by linarith) hDpow).trans hh
  have hh₁ : 1 ≤ h := by linarith
  have hh₀ : 0 < h := by linarith
  have hbase : C₀ * L ^ D₀ ≤ h := (mul_le_mul hCC₀ (Real.rpow_le_rpow_of_exponent_le hL₁
    (by dsimp only [D]; linarith)) (by positivity) (by linarith)).trans hh
  have hLh : L ≤ h := by
    have hl := Real.rpow_le_rpow_of_exponent_le hL₁ hD
    rw [Real.rpow_one] at hl
    exact hl.trans ((le_mul_of_one_le_left (by positivity) (by linarith : 1 ≤ C)).trans hh)
  have hell : (ℓ : ℝ) ≤ 2 * L * h := by
    have hceil := Nat.ceil_lt_add_one (mul_nonneg hL₀.le hh₀.le)
    dsimp only [ℓ]
    nlinarith only [hceil, hh₁, le_mul_of_one_le_left hh₀.le hL₁]
  have hℓ : 0 < ℓ := by
    have h := (mul_pos hL₀ hh₀).trans_le (Nat.le_ceil (L * h))
    exact_mod_cast h
  have hsqrtL : L ^ D₀ ≤ Real.sqrt h := by
    apply (Real.le_sqrt (by positivity) hh₀.le).mpr
    rw [sq, ← Real.rpow_add hL₀]
    exact (Real.rpow_le_rpow_of_exponent_le hL₁ (by dsimp only [D]; linarith)).trans
      ((le_mul_of_one_le_left (by positivity) (by linarith : 1 ≤ C)).trans hh)
  have hsqrth : Real.sqrt h ≤ h / L ^ D₀ := by
    apply (le_div_iff₀ (by positivity)).mpr
    calc
      _ ≤ Real.sqrt h * Real.sqrt h := mul_le_mul_of_nonneg_left hsqrtL (Real.sqrt_nonneg _)
      _ = h := Real.mul_self_sqrt hh₀.le
  let v := c₀ / 2 * (h / L ^ D₀)
  have hv : 0 ≤ v := by dsimp only [v]; positivity
  have hmark t : P (corFillTileMark P μ k N ℓ (K * ℓ) (K' * ℓ) h (U * h) t) ≤
      ENNReal.ofReal (Real.exp (-v)) := by
    refine (corFill_measure_tileMark_le P μ t hℓ fun x hx =>
      hgood k N hk L h hL hbase hN x hx).trans ?_
    rw [← ENNReal.ofReal_mul (by positivity)]
    apply ENNReal.ofReal_le_ofReal
    have hpoly : (2 * (ℓ : ℝ) + 1)^2 ≤ 25 * h^4 := by
      rw [show (25 : ℝ) * h^4 = (5 * h^2)^2 by ring]
      apply pow_le_pow_left₀ (by positivity)
      nlinarith only [hell, mul_le_mul_of_nonneg_right hLh hh₀.le, one_le_pow₀ hh₁ (n := 2)]
    have ha₀ : 0 ≤ a := by
      dsimp only [a]
      exact div_nonneg (mul_nonneg (by norm_num) (Real.log_nonneg (by linarith))) hc₀.le
    have ha : a ≤ Real.sqrt h := (Real.le_sqrt ha₀ hh₀.le).mpr (hCa.trans hCh)
    have hlog : Real.log (25 * C₀) ≤ c₀ / 4 * Real.sqrt h := by
      have hh' := (div_le_iff₀ hc₀).mp ha
      linarith
    have habs : (25 * C₀) * Real.exp (-(c₀ / 4 * Real.sqrt h)) ≤ 1 := by
      rw [← Real.exp_log (by linarith : 0 < 25 * C₀), ← Real.exp_add, Real.exp_le_one_iff]
      linarith
    have hpolyabs : h^4 * Real.exp (-(c₀ / 4 * Real.sqrt h)) ≤ 1 := by
      rw [Real.sqrt_eq_rpow]
      exact hH h (hCH.trans hCh)
    have hexponent : Real.exp (-(c₀ * h / L ^ D₀)) ≤
        Real.exp (-(c₀ / 4 * Real.sqrt h)) * Real.exp (-(c₀ / 4 * Real.sqrt h)) *
          Real.exp (-v) := by
      rw [← Real.exp_add, ← Real.exp_add]
      apply Real.exp_le_exp.mpr
      have hh' := mul_le_mul_of_nonneg_left hsqrth hc₀.le
      dsimp only [v]
      rw [mul_div_assoc]
      linarith
    calc
      _ ≤ (25 * h^4) * (C₀ * (Real.exp (-(c₀ / 4 * Real.sqrt h)) *
          Real.exp (-(c₀ / 4 * Real.sqrt h)) * Real.exp (-v))) := by
        exact mul_le_mul hpoly (mul_le_mul_of_nonneg_left hexponent (by linarith))
          (by positivity) (by positivity)
      _ = ((25 * C₀) * Real.exp (-(c₀ / 4 * Real.sqrt h))) *
          (h^4 * Real.exp (-(c₀ / 4 * Real.sqrt h))) * Real.exp (-v) := by ring
      _ ≤ _ := by
        simpa only [one_mul] using mul_le_mul_of_nonneg_right
          (mul_le_mul habs hpolyabs (by positivity) zero_le_one) (Real.exp_nonneg (-v))
  refine ⟨measurableSet_corBadChain .., ?_, ?_⟩
  · intro ω ξ he
    apply corBadChain_congr (Nat.mul_le_mul_right ℓ hKK'.le) _ he
    have hℓR : ℓ ≤ R := by omega
    simpa only [Nat.add_mul, add_comm] using Nat.add_le_add_right
      (Nat.mul_le_mul_left K' hℓR) (2 * R)
  have hprob := corFill_measure_badChain_le_of_tileMark F P hP μ hk hℓ hKK'.le hv p R hmark
  refine hprob.trans (ENNReal.ofReal_le_ofReal ?_)
  apply mul_le_mul hC (Real.exp_le_exp.mpr ?_) (Real.exp_nonneg _) (by linarith)
  let q := R / (4 * ℓ)
  change (q : ℝ) * Real.log 36 - v * ((q + 1 : ℝ) / J) ≤ -(c * R / L ^ D)
  have hb₀ : 0 ≤ b := by
    dsimp only [b]
    exact div_nonneg (mul_nonneg (by positivity) (Real.log_nonneg (by norm_num))) hc₀.le
  have hb : b ≤ h / L ^ D₀ :=
    ((Real.le_sqrt hb₀ hh₀.le).mpr (hCb.trans hCh)).trans hsqrth
  have hentropy : Real.log 36 ≤ v / (2 * J) := by
    apply (le_div_iff₀ (by positivity)).mpr
    have hh' := (div_le_iff₀ hc₀).mp hb
    dsimp only [b, v] at *
    linarith
  have hqR : R < (q + 1) * (4 * ℓ) :=
    (Nat.div_lt_iff_lt_mul (by positivity)).mp (Nat.lt_succ_self q)
  have hqR' : (R : ℝ) ≤ (q + 1) * (4 * ℓ) := by exact_mod_cast hqR.le
  have hRcap : (R : ℝ) ≤ (q + 1) * (8 * L * h) := by
    refine hqR'.trans (mul_le_mul_of_nonneg_left ?_ (by positivity))
    linarith
  have hscale : c * (R : ℝ) / L ^ D ≤ (v / (2 * J)) * (q + 1) := by
    have hD' : D₀ + 1 ≤ D := by dsimp only [D]; linarith
    calc
      _ ≤ c * (R : ℝ) / L ^ (D₀ + 1) :=
        div_le_div_of_nonneg_left (by positivity) (by positivity)
          (Real.rpow_le_rpow_of_exponent_le hL₁ hD')
      _ ≤ c * ((q + 1) * (8 * L * h)) / L ^ (D₀ + 1) :=
        div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hRcap hc.le) (by positivity)
      _ = _ := by
        rw [Real.rpow_add hL₀, Real.rpow_one]
        dsimp only [c, v]
        field_simp
        ring
  have hqent := mul_le_mul_of_nonneg_left hentropy (Nat.cast_nonneg (α := ℝ) q)
  have hzero : 0 ≤ v / (2 * J) := by positivity
  rw [show v * ((q + 1 : ℝ) / J) = 2 * (v / (2 * J) * (q + 1)) by ring]
  nlinarith only [hqent, hscale, hzero]

end FPPLattice
