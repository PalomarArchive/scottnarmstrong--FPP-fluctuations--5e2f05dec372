module

public import CurvatureVariance.Statements.Lattice.PassageTime
public import CurvatureVariance.Statements.TimeConstant.IsTimeConstant
public import CurvatureVariance.Statements.Weights.IsIIDWeights
public import FPPFluctuations.Lattice.ScScale.Defs
public import Mathlib.Probability.Moments.Variance
import FPPFluctuations.Frozen.Lattice.ScaleRSpec
import FPPFluctuations.Lattice.ScScale.Decay
import FPPFluctuations.Lattice.ScScale.Envelope
import FPPFluctuations.Lattice.ScScale.Rough
import FPPFluctuations.Lattice.ScScale.Testing
import FPPFluctuations.Lattice.ThmD
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Power bounds from a second difference at one slope

A power lower bound at a fixed slope yields the corresponding power upper bound
on the scale and its envelope. The envelope comparison gives the cost of shifting
the slope. The moment corollary uses the published Theorem A moment estimate as
an input.
-/

public section

namespace FPPLattice

open CurvatureVariance MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

private theorem scPowers_le_of_balance {s R p c : ℝ} (hs : 0 < s) (hR : 0 < R)
    (hp : 1 < p) (hc : 0 < c) (h : s * (c * (R ^ 2 / s) ^ p) ≤ R) :
    R ≤ (1 / c ^ (2 * p - 1)⁻¹) * s ^ ((p - 1) / (2 * p - 1)) := by
  let q := 2 * p - 1
  have hq : 0 < q := by dsimp [q]; linarith only [hp]
  have hsp := Real.rpow_pos_of_pos hs p
  have hsplit : s ^ (p - 1) * s = s ^ p := by
    rw [← Real.rpow_add_one hs.ne', sub_add_cancel]
  rw [Real.div_rpow (sq_nonneg R) hs.le, ← Real.rpow_two, ← Real.rpow_mul hR.le] at h
  have hscaled : c * R ^ (2 * p) ≤ R * s ^ (p - 1) := by
    calc
      c * R ^ (2 * p) = (s ^ (p - 1) * s) * (c * (R ^ (2 * p) / s ^ p)) := by
        rw [hsplit]
        field_simp [hsp.ne']
      _ = s ^ (p - 1) * (s * (c * (R ^ (2 * p) / s ^ p))) := mul_assoc ..
      _ ≤ s ^ (p - 1) * R := mul_le_mul_of_nonneg_left h (Real.rpow_nonneg hs.le _)
      _ = R * s ^ (p - 1) := mul_comm _ _
  have hqpow : R ^ q ≤ s ^ (p - 1) / c := by
    apply (le_div_iff₀ hc).2
    apply le_of_mul_le_mul_right _ hR
    calc
      R ^ q * c * R = c * R ^ (2 * p) := by
        rw [mul_right_comm, ← Real.rpow_add_one hR.ne']
        rw [show q + 1 = 2 * p by dsimp [q]; ring, mul_comm (R ^ (2 * p)) c]
      _ ≤ s ^ (p - 1) * R := by simpa only [mul_comm] using hscaled
  have hroot := Real.rpow_le_rpow (Real.rpow_nonneg hR.le _) hqpow (inv_pos.mpr hq).le
  rw [Real.rpow_rpow_inv hR.le hq.ne', Real.div_rpow (Real.rpow_nonneg hs.le _) hc.le,
    ← Real.rpow_mul hs.le, ← div_eq_mul_inv] at hroot
  simpa only [q, div_eq_mul_inv, one_mul, mul_comm] using hroot

private theorem scPowers_scaleR_le_rpow (μ : PtNorm 1)
    (hS : StrictConvex ℝ {x : Pt 1 | μ.1 x ≤ 1}) {ρ t₀ p c₀ u₀ : ℝ}
    (hρ : 0 < ρ) (hρ' : ρ < 1 / 2) (ht₀ : |t₀| ≤ 1) (hp : 1 < p)
    (hc₀ : 0 < c₀) (hu₀ : 0 < u₀)
    (hpow : ∀ u : ℝ, 0 < u → u ≤ u₀ → c₀ * u ^ p ≤ secondDiff μ t₀ u) :
    ∃ C : ℝ, 0 < C ∧ ∀ s : ℝ, 1 ≤ s → scaleR μ s t₀ ≤ C * s ^ ((p - 1) / (2 * p - 1)) := by
  let χ := (p - 1) / (2 * p - 1)
  have hχ : 0 ≤ χ := div_nonneg (sub_nonneg.mpr hp.le) (by linarith only [hp])
  have ht₄ : |t₀| ≤ 4 := ht₀.trans (by norm_num)
  obtain ⟨s₀, _, hdecay⟩ := envelopeB_le_mul_sqrt μ hS hρ hρ' hu₀
  obtain ⟨_, K, _, hK, hrough⟩ := scaleRA_rough μ
  let C₁ := 1 / c₀ ^ (2 * p - 1)⁻¹
  let C₂ := K * (1 + Real.sqrt s₀)
  have hC₁ : 0 < C₁ := one_div_pos.mpr (Real.rpow_pos_of_pos hc₀ _)
  have hC₂ : 0 < C₂ :=
    mul_pos hK (add_pos_of_pos_of_nonneg zero_lt_one (Real.sqrt_nonneg _))
  refine ⟨max C₁ C₂, hC₁.trans_le (le_max_left _ _), ?_⟩
  intro s hs
  have hspos := zero_lt_one.trans_le hs
  by_cases hlarge : s₀ ≤ s
  · obtain ⟨hR, heq⟩ := scaleR_spec μ hspos t₀
    have hu := (div_le_iff₀ hspos).2 (hdecay s hlarge t₀ ht₄).1
    have h := mul_le_mul_of_nonneg_left (hpow _ (div_pos (sq_pos_of_pos hR) hspos) hu) hspos.le
    rw [heq] at h
    exact (scPowers_le_of_balance hspos hR hp hc₀ h).trans
      (mul_le_mul_of_nonneg_right (le_max_left C₁ C₂) (Real.rpow_nonneg hspos.le _))
  · have hsmall := (hrough t₀ ht₄ 1 s le_rfl hspos).2
    rw [scaleRA_one, one_pow, one_mul] at hsmall
    calc
      scaleR μ s t₀ ≤ K * (1 + Real.sqrt s) := hsmall
      _ ≤ C₂ := mul_le_mul_of_nonneg_left
        (add_le_add_right (Real.sqrt_le_sqrt (le_of_not_ge hlarge)) 1) hK.le
      _ ≤ max C₁ C₂ := le_max_right _ _
      _ ≤ max C₁ C₂ * s ^ χ :=
        le_mul_of_one_le_right (hC₁.le.trans (le_max_left _ _)) (Real.one_le_rpow hs hχ)

private theorem scPowers_envelopeB_le_rpow (μ : PtNorm 1) {ρ χ t₀ C : ℝ}
    (hρχ : ρ ≤ χ) (hC : 0 ≤ C)
    (hscale : ∀ s : ℝ, 1 ≤ s → scaleR μ s t₀ ≤ C * s ^ χ)
    {s : ℝ} (hs : 1 ≤ s) : envelopeB μ ρ 1 s t₀ ≤ C * s ^ χ := by
  have hspos := zero_lt_one.trans_le hs
  apply envelopeB_le_of_forall μ hs t₀
  intro m hm hms
  have hmpos := zero_lt_one.trans_le hm
  rw [scaleRA_one]
  calc
    (s / m) ^ ρ * scaleR μ m t₀ ≤ (s / m) ^ ρ * (C * m ^ χ) :=
      mul_le_mul_of_nonneg_left (hscale m hm) (Real.rpow_nonneg (div_nonneg hspos.le hmpos.le) _)
    _ = C * (s ^ ρ * m ^ (χ - ρ)) := by
      rw [Real.div_rpow hspos.le hmpos.le, Real.rpow_sub hmpos]
      ring
    _ ≤ C * (s ^ ρ * s ^ (χ - ρ)) :=
      mul_le_mul_of_nonneg_left
        (mul_le_mul_of_nonneg_left (Real.rpow_le_rpow hmpos.le hms (sub_nonneg.mpr hρχ))
          (Real.rpow_nonneg hspos.le _)) hC
    _ = C * s ^ χ := by rw [← Real.rpow_add hspos, add_sub_cancel]

/-- The power corollary (scales.tex lines 107–118), conditional on the Theorem A moment bounds. -/
theorem passageTime_moments_le_rpow_of_secondDiff_ge_of_atom_lt_half_of_inputs
    (h_passageTime_moments_le_envelopeB_of_atom_lt_half :
      ∀ (F : Measure ℝ≥0) [IsProbabilityMeasure F]
        (_hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
        (_hatom : F {minWeight F} < 1 / 2) (P : Measure (Config 1)) [IsProbabilityMeasure P]
        (_hP : IsIIDWeights P F) (μ : PtNorm 1) (_hμ : IsTimeConstant P μ) (ρ : ℝ) (_hρ : 0 < ρ)
        (_hρ' : ρ < 1 / 2),
        ∃ C : ℝ, 0 < C ∧ ∀ n : ℕ, 1 ≤ n → ∀ y : ℤ, |(y : ℝ)| ≤ 2 * n →
          evariance (fun ω => (passageTime ω 0 (vtx n y) : ℝ)) P ≤
              ENNReal.ofReal ((C * envelopeB μ ρ 1 n ((y : ℝ) / n)) ^ 2) ∧
            (∫ ω, (passageTime ω 0 (vtx n y) : ℝ) ∂P) - n * slopeCost μ ((y : ℝ) / n) ≤
              C * envelopeB μ ρ 1 n ((y : ℝ) / n))
    (F : Measure ℝ≥0)
    [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) (t₀ p c₀ u₀ : ℝ)
    (ht₀ : |t₀| ≤ 1) (hp : 1 < p) (hc₀ : 0 < c₀) (hu₀ : 0 < u₀)
    (hpow : ∀ u : ℝ, 0 < u → u ≤ u₀ → c₀ * u ^ p ≤ secondDiff μ t₀ u) :
    ∃ C : ℝ, 0 < C ∧ ∀ n : ℕ, 1 ≤ n → ∀ y : ℤ, |(y : ℝ)| ≤ 2 * n →
      evariance (fun ω => (passageTime ω 0 (vtx n y) : ℝ)) P ≤
          ENNReal.ofReal ((C * ((n : ℝ) ^ ((p - 1) / (2 * p - 1)) +
            Real.sqrt (n * |(y : ℝ) / n - t₀|))) ^ 2) ∧
        (∫ ω, (passageTime ω 0 (vtx n y) : ℝ) ∂P) - n * slopeCost μ ((y : ℝ) / n) ≤
          C * ((n : ℝ) ^ ((p - 1) / (2 * p - 1)) + Real.sqrt (n * |(y : ℝ) / n - t₀|)) := by
  let χ := (p - 1) / (2 * p - 1)
  let ρ := min χ (1 / 4)
  have hχ : 0 < χ := div_pos (sub_pos.mpr hp) (by linarith only [hp])
  have hρ : 0 < ρ := lt_min hχ (by norm_num)
  have hρχ : ρ ≤ χ := min_le_left _ _
  have hρ' : ρ < 1 / 2 := (min_le_right χ (1 / 4)).trans_lt (by norm_num)
  have hS := strictConvex_timeConstant_of_atom_lt_half F hexp hatom P hP μ hμ
  obtain ⟨K, hK, hscale⟩ := scPowers_scaleR_le_rpow μ hS hρ hρ' ht₀ hp hc₀ hu₀ hpow
  obtain ⟨S, hSpos, hshift⟩ := envelopeB_shift μ hρ hρ'.le
  obtain ⟨M, hM, hmom⟩ :=
    h_passageTime_moments_le_envelopeB_of_atom_lt_half F hexp hatom P hP μ hμ ρ hρ hρ'
  let L := max K 1
  have hL : 0 < L := zero_lt_one.trans_le (le_max_right _ _)
  refine ⟨M * S * L, mul_pos (mul_pos hM hSpos) hL, ?_⟩
  intro n hn y hy
  let s : ℝ := n
  let t : ℝ := (y : ℝ) / n
  have hs : 1 ≤ s := by
    change (1 : ℝ) ≤ (n : ℝ)
    exact_mod_cast hn
  have hspos := zero_lt_one.trans_le hs
  have henv := scPowers_envelopeB_le_rpow μ hρχ hK.le hscale hs
  have hshift' := hshift t₀ t 1 s zero_lt_one hs
  rw [one_mul] at hshift'
  have hbound :
      M * envelopeB μ ρ 1 s t ≤ M * S * L * (s ^ χ + Real.sqrt (s * |t - t₀|)) := by
    calc
      M * envelopeB μ ρ 1 s t ≤ M * (S * (envelopeB μ ρ 1 s t₀ + Real.sqrt (s * |t - t₀|))) :=
        mul_le_mul_of_nonneg_left hshift' hM.le
      _ ≤ M * (S * (L * s ^ χ + L * Real.sqrt (s * |t - t₀|))) := by
        apply mul_le_mul_of_nonneg_left _ hM.le
        apply mul_le_mul_of_nonneg_left _ hSpos.le
        exact add_le_add
          (henv.trans (mul_le_mul_of_nonneg_right (le_max_left _ _) (Real.rpow_nonneg hspos.le _)))
          (le_mul_of_one_le_left (Real.sqrt_nonneg _) (le_max_right _ _))
      _ = _ := by ring
  have henvpos : 0 < envelopeB μ ρ 1 s t :=
    (scaleRA_spec μ zero_lt_one hspos t).1.trans_le (scaleRA_le_envelopeB μ hρ zero_lt_one hs t)
  obtain ⟨hvar, hmean⟩ := hmom n hn y hy
  exact ⟨hvar.trans (ENNReal.ofReal_le_ofReal (pow_le_pow_left₀ (mul_nonneg hM.le henvpos.le) hbound 2)),
    hmean.trans hbound⟩

end FPPLattice

end
