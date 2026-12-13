module

public import Mathlib.Topology.Algebra.InfiniteSum.ENNReal
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! A finite normalized supremum for the contact recurrence with its dyadic tail. -/

public section

namespace FPPLattice

open Filter Set
open scoped ENNReal Topology

private theorem jPoly_eventually_exp_mul_rpow_le (c ξ D p ε : ℝ)
    (hc : 0 < c) (hξ : 0 < ξ) (hε : 0 < ε) :
    ∃ T : ℝ, ∀ x : ℝ, T ≤ x → 1 ≤ x →
      D * Real.exp (-(c * x ^ ξ)) * x ^ p ≤ ε := by
  have ht := (tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero (p / ξ) c hc).comp
    (tendsto_rpow_atTop hξ)
  have ht' : Tendsto (fun x : ℝ => D * ((x ^ ξ) ^ (p / ξ) * Real.exp (-(c * x ^ ξ))))
      atTop (𝓝 0) := by
    simpa only [Function.comp_apply, neg_mul, mul_zero] using ht.const_mul D
  obtain ⟨T, hT⟩ := eventually_atTop.mp (ht'.eventually (gt_mem_nhds hε))
  refine ⟨T, fun x hx hx₁ => ?_⟩
  have h := (hT x hx).le
  rw [← Real.rpow_mul (by linarith only [hx₁] : 0 ≤ x),
    mul_div_cancel₀ p hξ.ne'] at h
  convert h using 1
  ring

private theorem jPoly_weighted_mass_le {J : ℝ≥0∞} {R L d w M e : ℝ}
    (hR : 1 ≤ R) (hRL : R ≤ L) (hd : (3 : ℝ) ≤ d)
    (hw : 0 ≤ w) (hM : 0 ≤ M) (hJ : J ≤ ENNReal.ofReal (M * L ^ d))
    (he : w * L ^ d ≤ e) :
    ENNReal.ofReal w * (ENNReal.ofReal (R ^ 3) + J) ≤
      ENNReal.ofReal (e * (1 + M)) := by
  have hL : 0 ≤ L := by linarith only [hR, hRL]
  have hLd : 0 ≤ L ^ d := Real.rpow_nonneg hL _
  have hpow : R ^ (3 : ℕ) ≤ L ^ d := by
    rw [← Real.rpow_natCast]
    norm_num only [Nat.cast_ofNat]
    exact (Real.rpow_le_rpow (by linarith only [hR]) hRL (by norm_num)).trans
      (Real.rpow_le_rpow_of_exponent_le (hR.trans hRL) hd)
  calc
    _ ≤ ENNReal.ofReal w * (ENNReal.ofReal (L ^ d) + ENNReal.ofReal (M * L ^ d)) :=
      mul_le_mul_right (add_le_add (ENNReal.ofReal_le_ofReal hpow) hJ) _
    _ = ENNReal.ofReal ((w * L ^ d) * (1 + M)) := by
      rw [← ENNReal.ofReal_add hLd (mul_nonneg hM hLd), ← ENNReal.ofReal_mul hw]
      congr 1
      ring
    _ ≤ _ := ENNReal.ofReal_le_ofReal (mul_le_mul_of_nonneg_right he (by linarith only [hM]))

private theorem jPoly_dyadic_sum_le {g : ℕ → ℝ≥0∞} {m : ℝ} (hm : 0 ≤ m)
    (hg : ∀ n : ℕ, g n ≤ ENNReal.ofReal (m / (2 : ℝ) ^ n)) :
    ∑' n, g n ≤ ENNReal.ofReal (2 * m) := by
  calc
    _ ≤ ∑' n : ℕ, ENNReal.ofReal m * (2⁻¹ : ℝ≥0∞) ^ n := by
      apply ENNReal.tsum_le_tsum
      intro n
      refine (hg n).trans_eq ?_
      rw [div_eq_mul_inv, ← inv_pow, ENNReal.ofReal_mul hm, ENNReal.ofReal_pow (by norm_num)]
      rw [ENNReal.ofReal_inv_of_pos (by norm_num)]
      norm_num
    _ = ENNReal.ofReal (2 * m) := by
      rw [ENNReal.tsum_mul_left, ENNReal.tsum_geometric_two, mul_comm, ENNReal.ofReal_mul (by norm_num)]
      norm_num

private theorem jPoly_large_scale_bound
    (B A E c ξ q η r : ℝ) (hB : 1 < B) (hA : 1 ≤ A) (hE : 1 ≤ E)
    (hc : 0 < c) (hξ : 0 < ξ) (hq : 0 < q) (hη : 0 < η) :
    ∃ d H : ℝ, 3 ≤ d ∧ 1 ≤ H ∧ r ≤ H ∧ ∀ (J : ℝ → ℝ≥0∞),
      (∃ U : ℝ, 0 < U ∧ ∀ h : ℝ, 1 ≤ h → J h ≤ ENNReal.ofReal (U * (1 + h) ^ 3)) →
      (∀ h : ℝ, r ≤ h → J h ≤
        ENNReal.ofReal (A * (h ^ B) ^ 4) + ENNReal.ofReal (A * Real.exp (-(c * h ^ ξ))) *
          (ENNReal.ofReal ((h ^ B) ^ 3) + J (A * h ^ B)) +
        ∑' n : ℕ, if h ^ B ≤ (2 : ℝ) ^ n then
          ENNReal.ofReal (E * Real.exp (-(q * ((2 : ℝ) ^ n) ^ η))) *
            (ENNReal.ofReal (((2 : ℝ) ^ n) ^ 3) + J (E * (2 : ℝ) ^ n))
        else 0) →
      ∀ h : ℝ, H ≤ h → J h ≤ ENNReal.ofReal ((2 * A + 1) * h ^ d) := by
  let d := 4 * B + 5
  have hd : (3 : ℝ) ≤ d := by dsimp [d]; linarith only [hB]
  have hd₄ : 4 * B ≤ d := by dsimp [d]; linarith
  obtain ⟨T₁, hT₁⟩ := jPoly_eventually_exp_mul_rpow_le c ξ (A * A ^ d) (B * d)
    (1 / 4) hc hξ (by norm_num)
  obtain ⟨T₂, hT₂⟩ := jPoly_eventually_exp_mul_rpow_le q η (E * E ^ d) (d + 1)
    (1 / 8) hq hη (by norm_num)
  let H := max 1 (max r (max T₁ T₂))
  have hH : 1 ≤ H := le_max_left _ _
  have hHr : r ≤ H := le_max_of_le_right (le_max_left _ _)
  have hHT₁ : T₁ ≤ H := le_max_of_le_right (le_max_of_le_right (le_max_left _ _))
  have hHT₂ : T₂ ≤ H := le_max_of_le_right (le_max_of_le_right (le_max_right _ _))
  refine ⟨d, H, hd, hH, hHr, ?_⟩
  intro J hcrude hrec
  obtain ⟨U, hU, hcrude⟩ := hcrude
  have hscale {x k : ℝ} (hx : 1 ≤ x) (hk : 1 ≤ k) : x ≤ k * x :=
    le_mul_of_one_le_left (by linarith only [hx]) hk
  have hfinite {h : ℝ} (hh : H ≤ h) : J h ≠ ⊤ :=
    ne_top_of_le_ne_top ENNReal.ofReal_ne_top (hcrude h (hH.trans hh))
  let S := (fun x : ℝ => (J x).toReal / x ^ d) '' Ici H
  have hS : S.Nonempty := ⟨_, H, le_rfl, rfl⟩
  have hbd : BddAbove S := by
    refine ⟨8 * U, ?_⟩
    rintro y ⟨x, hx, rfl⟩
    change H ≤ x at hx
    have hx₁ := hH.trans hx
    have hx₀ : 0 < x := by linarith only [hx₁]
    have hxd := Real.rpow_pos_of_pos hx₀ d
    have hcr := ENNReal.toReal_mono ENNReal.ofReal_ne_top (hcrude x hx₁)
    rw [ENNReal.toReal_ofReal (by positivity)] at hcr
    have hpow : (1 + x) ^ 3 ≤ 8 * x ^ d := by
      calc
        _ ≤ (2 * x) ^ 3 := by gcongr; linarith only [hx₁]
        _ = 8 * x ^ (3 : ℝ) := by rw [Real.rpow_ofNat]; ring
        _ ≤ _ := mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hx₁ hd)
          (by norm_num)
    apply (div_le_iff₀ hxd).mpr
    calc
      _ ≤ U * (1 + x) ^ 3 := hcr
      _ ≤ U * (8 * x ^ d) := mul_le_mul_of_nonneg_left hpow hU.le
      _ = _ := by ring
  let M := sSup S
  have hnorm {h : ℝ} (hh : H ≤ h) : (J h).toReal / h ^ d ≤ M :=
    le_csSup hbd ⟨h, hh, rfl⟩
  have hM : 0 ≤ M := (by positivity : 0 ≤ (J H).toReal / H ^ d).trans (hnorm le_rfl)
  have hJ {h : ℝ} (hh : H ≤ h) : J h ≤ ENNReal.ofReal (M * h ^ d) := by
    have hhp : 0 < h := by linarith only [hH.trans hh]
    rw [← ENNReal.ofReal_toReal (hfinite hh)]
    exact ENNReal.ofReal_le_ofReal ((div_le_iff₀ (Real.rpow_pos_of_pos hhp d)).mp (hnorm hh))
  have himproved {h : ℝ} (hh : H ≤ h) :
      J h ≤ ENNReal.ofReal ((A + (1 + M) / 2) * h ^ d) := by
    have hh₁ := hH.trans hh
    have hh₀ : 0 ≤ h := by linarith only [hh₁]
    let l := h ^ B
    have hhl : h ≤ l := by
      rw [← Real.rpow_one h]
      exact Real.rpow_le_rpow_of_exponent_le hh₁ hB.le
    have hl := hh₁.trans hhl
    have hl₀ : 0 ≤ l := by linarith only [hl]
    have hAL := hscale hl hA
    have hregular : ENNReal.ofReal (A * Real.exp (-(c * h ^ ξ))) *
          (ENNReal.ofReal (l ^ 3) + J (A * l)) ≤ ENNReal.ofReal ((1 + M) / 4) := by
      have hcoef : A * Real.exp (-(c * h ^ ξ)) * (A * l) ^ d ≤ 1 / 4 := by
        dsimp only [l]
        rw [Real.mul_rpow (by linarith only [hA]) (Real.rpow_nonneg hh₀ _), ← Real.rpow_mul hh₀]
        calc
          _ = (A * A ^ d) * Real.exp (-(c * h ^ ξ)) * h ^ (B * d) := by ring
          _ ≤ _ := hT₁ h (hHT₁.trans hh) hh₁
      have hb := jPoly_weighted_mass_le hl hAL hd (by positivity) hM
        (hJ (hh.trans (hhl.trans hAL))) hcoef
      convert hb using 2
      ring
    have hirregular : (∑' n : ℕ, if l ≤ (2 : ℝ) ^ n then
          ENNReal.ofReal (E * Real.exp (-(q * ((2 : ℝ) ^ n) ^ η))) *
            (ENNReal.ofReal (((2 : ℝ) ^ n) ^ 3) + J (E * (2 : ℝ) ^ n))
        else 0) ≤ ENNReal.ofReal ((1 + M) / 4) := by
      have hm : 0 ≤ (1 + M) / 8 := by positivity
      have hb := jPoly_dyadic_sum_le hm (g := fun n : ℕ => if l ≤ (2 : ℝ) ^ n then
        ENNReal.ofReal (E * Real.exp (-(q * ((2 : ℝ) ^ n) ^ η))) *
          (ENNReal.ofReal (((2 : ℝ) ^ n) ^ 3) + J (E * (2 : ℝ) ^ n)) else 0) (by
        intro n
        split_ifs with hn
        · let R := (2 : ℝ) ^ n
          have hR := hl.trans hn
          have hRp : 0 < R := by dsimp [R]; positivity
          have hER := hscale hR hE
          have hcoef : E * Real.exp (-(q * R ^ η)) * (E * R) ^ d ≤ (1 / 8) / R := by
            apply (le_div_iff₀ hRp).mpr
            rw [Real.mul_rpow (by linarith only [hE]) hRp.le]
            calc
              _ = (E * E ^ d) * Real.exp (-(q * R ^ η)) * (R ^ d * R) := by ring
              _ = (E * E ^ d) * Real.exp (-(q * R ^ η)) * R ^ (d + 1) := by
                rw [Real.rpow_add_one hRp.ne']
              _ ≤ _ := hT₂ R (hHT₂.trans (hh.trans (hhl.trans hn))) hR
          have hw := jPoly_weighted_mass_le hR hER hd (by positivity) hM
            (hJ (hh.trans (hhl.trans (hn.trans hER)))) hcoef
          convert hw using 2
          ring
        · exact bot_le)
      convert hb using 2
      ring
    have hfix : l ^ (4 : ℕ) ≤ h ^ d := by
      rw [← Real.rpow_natCast, ← Real.rpow_mul hh₀]
      exact Real.rpow_le_rpow_of_exponent_le hh₁ (by simpa only [Nat.cast_ofNat, mul_comm B] using hd₄)
    have hquarter : 0 ≤ (1 + M) / 4 := by positivity
    have hone : 1 ≤ h ^ d := Real.one_le_rpow hh₁ (by linarith only [hd])
    calc
      J h ≤ _ := hrec h (hHr.trans hh)
      _ ≤ ENNReal.ofReal (A * h ^ d) + ENNReal.ofReal ((1 + M) / 4) +
          ENNReal.ofReal ((1 + M) / 4) :=
        add_le_add (add_le_add (ENNReal.ofReal_le_ofReal
          (mul_le_mul_of_nonneg_left hfix (by linarith only [hA]))) hregular) hirregular
      _ ≤ _ := by
        rw [← ENNReal.ofReal_add (by positivity) hquarter,
          ← ENNReal.ofReal_add (by positivity) hquarter]
        apply ENNReal.ofReal_le_ofReal
        calc
          _ = A * h ^ d + (1 + M) / 2 := by ring
          _ ≤ A * h ^ d + ((1 + M) / 2) * h ^ d :=
            add_le_add_right (le_mul_of_one_le_right (by positivity : 0 ≤ (1 + M) / 2) hone) _
          _ = _ := by ring
  have hsup : M ≤ A + (1 + M) / 2 := by
    apply csSup_le hS
    rintro y ⟨x, hx, rfl⟩
    have hxp : 0 < x := by linarith only [hH.trans hx]
    have hxd := Real.rpow_pos_of_pos hxp d
    have h := ENNReal.toReal_mono ENNReal.ofReal_ne_top (himproved hx)
    rw [ENNReal.toReal_ofReal (by positivity)] at h
    exact (div_le_iff₀ hxd).mpr h
  intro h hh
  exact (hJ hh).trans (ENNReal.ofReal_le_ofReal (mul_le_mul_of_nonneg_right
    (by linarith only [hsup]) (Real.rpow_nonneg (by linarith only [hH.trans hh]) _)))

/-- A monotone mass with the regular and dyadic erasure bounds grows at a uniform power.
The initial cubic estimate can have any prefactor, even when it depends on the mass. -/
theorem exists_jPoly_le_of_recurrence
    (B A E c ξ q η r : ℝ) (hB : 1 < B) (hA : 1 ≤ A) (hE : 1 ≤ E)
    (hc : 0 < c) (hξ : 0 < ξ) (hq : 0 < q) (hη : 0 < η) :
    ∃ C : ℝ, 0 < C ∧ ∀ (J : ℝ → ℝ≥0∞), Monotone J →
      (∃ U : ℝ, 0 < U ∧ ∀ h : ℝ, 1 ≤ h → J h ≤ ENNReal.ofReal (U * (1 + h) ^ 3)) →
      (∀ h : ℝ, r ≤ h → J h ≤
        ENNReal.ofReal (A * (h ^ B) ^ 4) + ENNReal.ofReal (A * Real.exp (-(c * h ^ ξ))) *
          (ENNReal.ofReal ((h ^ B) ^ 3) + J (A * h ^ B)) +
        ∑' n : ℕ, if h ^ B ≤ (2 : ℝ) ^ n then
          ENNReal.ofReal (E * Real.exp (-(q * ((2 : ℝ) ^ n) ^ η))) *
            (ENNReal.ofReal (((2 : ℝ) ^ n) ^ 3) + J (E * (2 : ℝ) ^ n))
        else 0) →
      ∀ h : ℝ, 1 ≤ h → J h ≤ ENNReal.ofReal (C * h ^ C) := by
  obtain ⟨d, H, hd, hH, _, hlarge⟩ := jPoly_large_scale_bound B A E c ξ q η r hB hA hE hc hξ hq hη
  let C := max d ((2 * A + 1) * H ^ d)
  have hdC : d ≤ C := le_max_left _ _
  have hhC : (2 * A + 1) * H ^ d ≤ C := le_max_right _ _
  have hC : 0 < C := by linarith only [hd, hdC]
  have hAC : 2 * A + 1 ≤ C := (le_mul_of_one_le_right (by linarith only [hA])
    (Real.one_le_rpow hH (by linarith only [hd]))).trans hhC
  refine ⟨C, hC, ?_⟩
  intro J hmono hcrude hrec h hh
  by_cases hHh : H ≤ h
  · exact (hlarge J hcrude hrec h hHh).trans (ENNReal.ofReal_le_ofReal
      (mul_le_mul hAC (Real.rpow_le_rpow_of_exponent_le hh hdC) (by positivity) hC.le))
  · exact ((hmono (le_of_not_ge hHh)).trans (hlarge J hcrude hrec H le_rfl)).trans
      (ENNReal.ofReal_le_ofReal (hhC.trans (le_mul_of_one_le_right hC.le (Real.one_le_rpow hh hC.le))))

end FPPLattice
