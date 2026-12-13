module

public import FPPFluctuations.Lattice.Defs
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Analysis.Calculus.Deriv.Basic
import FPPFluctuations.Lattice.C1.ComplexNorm
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Normed.Operator.Mul

/-!
# Angular regularity of lattice norms

Local polar coordinates use the complex logarithm after rotating the base point to the positive
real axis. On the unit circle, the differential is determined by its radial and tangential
values. Comparing these moving frames transfers the Hölder estimates in both directions.
-/

public section

namespace FPPLattice

open CurvatureVariance
open scoped NNReal

private noncomputable def angleCost (μ : PtNorm 1) (θ : ℝ) : ℝ :=
  latticeComplexNorm μ (latticeCircle θ)

private theorem norm_tangent (θ : ℝ) : ‖Complex.I * latticeCircle θ‖ = 1 := by
  rw [norm_mul, Complex.norm_I, latticeCircle_norm, mul_one]

private theorem norm_tangent_sub (θ φ : ℝ) :
    ‖Complex.I * latticeCircle θ - Complex.I * latticeCircle φ‖ =
      ‖latticeCircle θ - latticeCircle φ‖ := by
  rw [← mul_sub, norm_mul, Complex.norm_I, one_mul]

private theorem hasDerivAt_angleCost {μ : PtNorm 1} {θ : ℝ}
    (hd : DifferentiableAt ℝ (latticeComplexNorm μ) (latticeCircle θ)) :
    HasDerivAt (angleCost μ)
      (fderiv ℝ (latticeComplexNorm μ) (latticeCircle θ) (Complex.I * latticeCircle θ)) θ :=
  hd.hasFDerivAt.comp_hasDerivAt θ (latticeCircle_hasDerivAt θ)

private theorem differentiableAt_of_angleCost (μ : PtNorm 1)
    (hd : ∀ θ, DifferentiableAt ℝ (angleCost μ) θ) {z : ℂ} (hz : z ≠ 0) :
    DifferentiableAt ℝ (latticeComplexNorm μ) z := by
  let θ := z.arg
  let u := latticeCircle θ
  let q : ℂ → ℂ := fun w => w * u⁻¹
  have hu : ‖u‖ = 1 := latticeCircle_norm θ
  have hu0 : u ≠ 0 := norm_ne_zero_iff.mp (by rw [hu]; norm_num)
  have hzq : q z = (‖z‖ : ℂ) := by
    change z * u⁻¹ = _
    have he : z = ‖z‖ • u := latticeCircle_arg z
    calc
      z * u⁻¹ = (‖z‖ • u) * u⁻¹ := congrArg (· * u⁻¹) he
      _ = (‖z‖ : ℂ) := by rw [Complex.real_smul, mul_assoc, mul_inv_cancel₀ hu0, mul_one]
  have hslit : q z ∈ Complex.slitPlane := by
    rw [hzq]
    exact Complex.ofReal_mem_slitPlane.mpr (norm_pos_iff.mpr hz)
  have hlog : DifferentiableAt ℝ (fun w => Complex.log (q w)) z := by
    exact (Complex.hasStrictFDerivAt_log_real hslit).differentiableAt.comp z
      (differentiableAt_id.mul_const u⁻¹)
  have hnorm : DifferentiableAt ℝ (fun w => ‖q w‖) z := by
    have hex := ((Complex.reCLM.differentiableAt (x := Complex.log (q z))).comp z hlog).exp
    change DifferentiableAt ℝ (fun w => Real.exp (Complex.log (q w)).re) z at hex
    exact hex.congr_of_eventuallyEq (by
      filter_upwards [(continuous_id.mul_const u⁻¹).continuousAt.eventually_ne
        (show q z ≠ 0 by rw [hzq]; exact_mod_cast norm_ne_zero_iff.mpr hz)] with w hw
      rw [Complex.log_re]
      exact (Real.exp_log (norm_pos_iff.mpr (show q w ≠ 0 from hw))).symm)
  have harg : DifferentiableAt ℝ (fun w => θ + (q w).arg) z := by
    simpa only [Function.comp_def, Complex.imCLM_apply, Complex.log_im] using
      ((Complex.imCLM.differentiableAt (x := Complex.log (q z))).comp z hlog).const_add θ
  have hpol (w : ℂ) : latticeComplexNorm μ w = ‖q w‖ * angleCost μ (θ + (q w).arg) := by
    have he : w = ‖q w‖ • latticeCircle (θ + (q w).arg) := calc
      w = u * q w := by simp [q, mul_left_comm, hu0]
      _ = u * (‖q w‖ • latticeCircle (q w).arg) := congrArg (u * ·) (latticeCircle_arg (q w))
      _ = ‖q w‖ • latticeCircle (θ + (q w).arg) := by
        rw [latticeCircle_add, mul_smul_comm]
    conv_lhs => rw [he, latticeComplexNorm_smul, abs_norm]
    rfl
  have hall := hnorm.mul ((hd (θ + (q z).arg)).comp z harg)
  exact hall.congr_of_eventuallyEq (Filter.Eventually.of_forall hpol)

private theorem fderiv_radial {μ : PtNorm 1} (θ : ℝ)
    (hd : DifferentiableAt ℝ (latticeComplexNorm μ) (latticeCircle θ)) :
    fderiv ℝ (latticeComplexNorm μ) (latticeCircle θ) (latticeCircle θ) = angleCost μ θ := by
  let u := latticeCircle θ
  have huv : HasDerivAt (fun r : ℝ => r • u) u 1 := by
    simpa using (hasDerivAt_id (1 : ℝ)).smul_const u
  have hbase : HasFDerivAt (latticeComplexNorm μ)
      (fderiv ℝ (latticeComplexNorm μ) u) ((1 : ℝ) • u) := by
    rw [one_smul]
    exact hd.hasFDerivAt
  have hcomp := hbase.comp_hasDerivAt (1 : ℝ) huv
  have hlin : HasDerivAt (fun r : ℝ => latticeComplexNorm μ (r • u)) (angleCost μ θ) 1 := by
    have hlinear : HasDerivAt (fun r : ℝ => r * angleCost μ θ) (angleCost μ θ) 1 := by
      simpa only [one_mul, id_eq] using (hasDerivAt_id (1 : ℝ)).mul_const (angleCost μ θ)
    refine hlinear.congr_of_eventuallyEq ?_
    filter_upwards [Ioi_mem_nhds (show (0 : ℝ) < 1 by norm_num)] with r hr
    rw [latticeComplexNorm_smul, abs_of_pos (show 0 < r from hr)]
    rfl
  exact hcomp.unique hlin

private theorem norm_clm_le_frame (L : ℂ →L[ℝ] ℝ) {u : ℂ} (hu : ‖u‖ = 1) :
    ‖L‖ ≤ ‖L u‖ + ‖L (Complex.I * u)‖ := by
  refine L.opNorm_le_bound (by positivity) fun z => ?_
  have hu0 : u ≠ 0 := norm_ne_zero_iff.mp (by rw [hu]; norm_num)
  let q := z / u
  have hq : ‖q‖ = ‖z‖ := by rw [norm_div, hu, div_one]
  have he : z = q.re • u + q.im • (Complex.I * u) := calc
    z = q * u := (div_mul_cancel₀ z hu0).symm
    _ = (q.re • (1 : ℂ) + q.im • Complex.I) * u :=
      congrArg (· * u) (lattice_complex_decompose q)
    _ = _ := by rw [add_mul, smul_mul_assoc, smul_mul_assoc, one_mul]
  conv_lhs => rw [he, map_add, map_smul, map_smul]
  calc
    ‖q.re • L u + q.im • L (Complex.I * u)‖ ≤
        ‖q.re • L u‖ + ‖q.im • L (Complex.I * u)‖ := norm_add_le _ _
    _ ≤ (‖L u‖ + ‖L (Complex.I * u)‖) * ‖z‖ := by
      rw [norm_smul, norm_smul, add_mul, mul_comm ‖L u‖, mul_comm ‖L (Complex.I * u)‖, ← hq]
      exact add_le_add
        (mul_le_mul_of_nonneg_right (by rw [Real.norm_eq_abs]; exact Complex.abs_re_le_norm q)
          (norm_nonneg _))
        (mul_le_mul_of_nonneg_right (by rw [Real.norm_eq_abs]; exact Complex.abs_im_le_norm q)
          (norm_nonneg _))

private theorem norm_clm_sub_apply_le (A B : ℂ →L[ℝ] ℝ) (u v : ℂ) :
    ‖(A - B) u‖ ≤ ‖A u - B v‖ + ‖B‖ * ‖u - v‖ := by
  rw [sub_apply, show A u - B u = A u - B v - B (u - v) by
    rw [map_sub]; ring]
  exact (norm_sub_le _ _).trans (add_le_add le_rfl (B.le_opNorm (u - v)))

private theorem angle_holder_of_complex {μ : PtNorm 1} {α : ℝ} (hα : 0 < α) (hα₁ : α ≤ 1)
    (hd : ∀ z : ℂ, z ≠ 0 → DifferentiableAt ℝ (latticeComplexNorm μ) z)
    (C : ℝ) (hC : ∀ z w : ℂ, ‖z‖ = 1 → ‖w‖ = 1 →
      ‖fderiv ℝ (latticeComplexNorm μ) z - fderiv ℝ (latticeComplexNorm μ) w‖ ≤ C * ‖z - w‖ ^ α) :
    ∃ B : ℝ, ∀ θ φ : ℝ, |deriv (angleCost μ) θ - deriv (angleCost μ) φ| ≤ B * |θ - φ| ^ α := by
  obtain ⟨K, hK⟩ := latticeComplexNorm_exists_lipschitz μ
  have hK0 : 0 ≤ (K : ℝ) := K.coe_nonneg
  have hD (θ : ℝ) := hasDerivAt_angleCost
    (hd (latticeCircle θ) (norm_ne_zero_iff.mp (by rw [latticeCircle_norm]; norm_num)))
  refine ⟨max C 0 + 2 * K, fun θ φ => ?_⟩
  let A := fderiv ℝ (latticeComplexNorm μ) (latticeCircle θ)
  let B := fderiv ℝ (latticeComplexNorm μ) (latticeCircle φ)
  let u := Complex.I * latticeCircle θ
  let v := Complex.I * latticeCircle φ
  have hA := latticeComplexNorm_fderiv_bound hK (latticeCircle θ)
  have hB := latticeComplexNorm_fderiv_bound hK (latticeCircle φ)
  rw [(hD θ).deriv, (hD φ).deriv, ← Real.norm_eq_abs]
  change ‖A u - B v‖ ≤ _
  by_cases hn : |θ - φ| ≤ 1
  · have hc := latticeCircle_chord_le θ φ
    have hr := Real.self_le_rpow_of_le_one (abs_nonneg (θ - φ)) hn hα₁
    calc
      ‖A u - B v‖ = ‖(A - B) u + B (u - v)‖ := by
        rw [sub_apply, map_sub]; ring_nf
      _ ≤ ‖A - B‖ * ‖u‖ + ‖B‖ * ‖u - v‖ :=
        (norm_add_le _ _).trans (add_le_add ((A - B).le_opNorm u) (B.le_opNorm (u - v)))
      _ ≤ (max C 0 + 2 * K) * |θ - φ| ^ α := by
        rw [show ‖u‖ = 1 from norm_tangent θ, mul_one, show ‖u - v‖ = _ from norm_tangent_sub θ φ]
        have hAB : ‖A - B‖ ≤ max C 0 * |θ - φ| ^ α := calc
          _ ≤ C * ‖latticeCircle θ - latticeCircle φ‖ ^ α :=
            hC _ _ (latticeCircle_norm θ) (latticeCircle_norm φ)
          _ ≤ max C 0 * ‖latticeCircle θ - latticeCircle φ‖ ^ α :=
            mul_le_mul_of_nonneg_right (le_max_left _ _) (Real.rpow_nonneg (norm_nonneg _) _)
          _ ≤ _ := mul_le_mul_of_nonneg_left (Real.rpow_le_rpow (norm_nonneg _) hc hα.le)
            (le_max_right _ _)
        have hBuv := mul_le_mul hB (hc.trans hr) (norm_nonneg _) hK0
        nlinarith only [hAB, hBuv, mul_nonneg hK0 (Real.rpow_nonneg (abs_nonneg (θ - φ)) α)]
  · have hpow : 1 ≤ |θ - φ| ^ α := Real.one_le_rpow (le_of_not_ge hn) hα.le
    calc
      ‖A u - B v‖ ≤ ‖A‖ * ‖u‖ + ‖B‖ * ‖v‖ :=
        (norm_sub_le _ _).trans (add_le_add (A.le_opNorm u) (B.le_opNorm v))
      _ ≤ 2 * K := by
        rw [show ‖u‖ = 1 from norm_tangent θ, show ‖v‖ = 1 from norm_tangent φ, mul_one, mul_one]
        linarith only [hA, hB]
      _ ≤ (max C 0 + 2 * K) * |θ - φ| ^ α := by
        calc
          2 * (K : ℝ) ≤ max C 0 + 2 * K := le_add_of_nonneg_left (le_max_right _ _)
          _ ≤ _ := le_mul_of_one_le_right (by positivity) hpow

private theorem complex_holder_of_angle {μ : PtNorm 1} {α : ℝ} (hα : 0 < α) (hα₁ : α ≤ 1)
    (hd : ∀ z : ℂ, z ≠ 0 → DifferentiableAt ℝ (latticeComplexNorm μ) z)
    (C : ℝ) (hC : ∀ θ φ : ℝ,
      |deriv (angleCost μ) θ - deriv (angleCost μ) φ| ≤ C * |θ - φ| ^ α) :
    ∃ B : ℝ, ∀ z w : ℂ, ‖z‖ = 1 → ‖w‖ = 1 →
      ‖fderiv ℝ (latticeComplexNorm μ) z - fderiv ℝ (latticeComplexNorm μ) w‖ ≤ B * ‖z - w‖ ^ α := by
  obtain ⟨K, hK⟩ := latticeComplexNorm_exists_lipschitz μ
  have hK0 : 0 ≤ (K : ℝ) := K.coe_nonneg
  refine ⟨6 * K + max C 0 * (Real.pi / 2) ^ α, fun z w hz hw => ?_⟩
  obtain ⟨θ, φ, rfl, rfl, hang⟩ := latticeCircle_close_angles hz hw
  let z := latticeCircle θ
  let w := latticeCircle φ
  let A := fderiv ℝ (latticeComplexNorm μ) z
  let B := fderiv ℝ (latticeComplexNorm μ) w
  have hdz := hd z (norm_ne_zero_iff.mp (by rw [hz]; norm_num))
  have hdw := hd w (norm_ne_zero_iff.mp (by rw [hw]; norm_num))
  have hB : ‖B‖ ≤ K := latticeComplexNorm_fderiv_bound hK w
  have hr : ‖A z - B w‖ ≤ K * ‖z - w‖ := by
    rw [fderiv_radial θ hdz, fderiv_radial φ hdw]
    simpa only [angleCost, dist_eq_norm] using hK.dist_le_mul z w
  have ht : ‖A (Complex.I * z) - B (Complex.I * w)‖ ≤
      (max C 0 * (Real.pi / 2) ^ α) * ‖z - w‖ ^ α := by
    rw [← (hasDerivAt_angleCost hdz).deriv, ← (hasDerivAt_angleCost hdw).deriv, Real.norm_eq_abs]
    calc
      _ ≤ C * |θ - φ| ^ α := hC θ φ
      _ ≤ max C 0 * |θ - φ| ^ α :=
        mul_le_mul_of_nonneg_right (le_max_left _ _) (Real.rpow_nonneg (abs_nonneg _) _)
      _ ≤ max C 0 * ((Real.pi / 2) * ‖z - w‖) ^ α :=
        mul_le_mul_of_nonneg_left (Real.rpow_le_rpow (abs_nonneg _) hang hα.le) (le_max_right _ _)
      _ = _ := by rw [Real.mul_rpow (by positivity) (norm_nonneg _), mul_assoc]
  have hscale : ‖z - w‖ ≤ 2 * ‖z - w‖ ^ α := by
    by_cases h : ‖z - w‖ ≤ 1
    · have hself := Real.self_le_rpow_of_le_one (norm_nonneg _) h hα₁
      linarith only [hself, Real.rpow_nonneg (norm_nonneg (z - w)) α]
    · have hpow := Real.one_le_rpow (le_of_not_ge h) hα.le
      have htwo := norm_sub_le z w
      rw [hz, hw] at htwo
      linarith only [hpow, htwo]
  change ‖A - B‖ ≤ _
  calc
    ‖A - B‖ ≤ ‖(A - B) z‖ + ‖(A - B) (Complex.I * z)‖ := norm_clm_le_frame _ hz
    _ ≤ ‖A z - B w‖ + ‖B‖ * ‖z - w‖ +
        (‖A (Complex.I * z) - B (Complex.I * w)‖ + ‖B‖ * ‖z - w‖) := by
      exact add_le_add (norm_clm_sub_apply_le A B z w)
        (by rw [← show ‖Complex.I * z - Complex.I * w‖ = ‖z - w‖ from norm_tangent_sub θ φ]
            exact norm_clm_sub_apply_le A B (Complex.I * z) (Complex.I * w))
    _ ≤ (6 * K + max C 0 * (Real.pi / 2) ^ α) * ‖z - w‖ ^ α := by
      have hb := mul_le_mul_of_nonneg_right hB (norm_nonneg (z - w))
      have hs := mul_le_mul_of_nonneg_left hscale hK0
      nlinarith only [hr, ht, hb, hs]

/-- The gradient form is the angular form: `IsC1HolderOnCircle μ α` iff `h(θ) = μ(cos θ, sin θ)` is
differentiable with `α`-Hölder derivative. -/
theorem isC1HolderOnCircle_iff_angle (μ : PtNorm 1) {α : ℝ} (hα : 0 < α) (hα₁ : α ≤ 1) :
    IsC1HolderOnCircle μ α ↔
      (∀ θ : ℝ, DifferentiableAt ℝ (fun φ : ℝ => μ.1 (pt2 (Real.cos φ) (Real.sin φ))) θ) ∧
        ∃ C : ℝ, ∀ θ φ : ℝ,
          |deriv (fun ψ : ℝ => μ.1 (pt2 (Real.cos ψ) (Real.sin ψ))) θ -
              deriv (fun ψ : ℝ => μ.1 (pt2 (Real.cos ψ) (Real.sin ψ))) φ| ≤ C * |θ - φ| ^ α := by
  rw [isC1HolderOnCircle_iff_complex]
  change _ ↔ (∀ θ, DifferentiableAt ℝ (angleCost μ) θ) ∧ _
  constructor
  · rintro ⟨hd, C, hC⟩
    exact ⟨fun θ => (hasDerivAt_angleCost
      (hd (latticeCircle θ) (norm_ne_zero_iff.mp (by rw [latticeCircle_norm]; norm_num)))).differentiableAt,
      angle_holder_of_complex hα hα₁ hd C hC⟩
  · rintro ⟨hd, C, hC⟩
    have hdiff : ∀ z : ℂ, z ≠ 0 → DifferentiableAt ℝ (latticeComplexNorm μ) z :=
      fun _ => differentiableAt_of_angleCost μ hd
    exact ⟨hdiff, complex_holder_of_angle hα hα₁ hdiff C hC⟩

end FPPLattice
