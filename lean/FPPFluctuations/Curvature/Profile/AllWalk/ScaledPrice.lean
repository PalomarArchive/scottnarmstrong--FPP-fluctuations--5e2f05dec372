module

public import FPPFluctuations.Curvature.Profile.Defs.Basic
import FPPFluctuations.Curvature.Profile.Defs.BasicAPI
import FPPFluctuations.Lattice.Convex.Basic
import FPPFluctuations.Lattice.Scale

/-! Upper and lower bounds for the deterministic scaled price (pl:2336–2339). -/

public section

open MeasureTheory ProbabilityTheory Filter Set CurvatureVariance FPPLattice
open scoped NNReal ENNReal Topology BigOperators

namespace FPPCurvature

/-- Inside the unit-slope cone the tangent price is at most twice the scaled time. -/
theorem allWalk_scaled_price_le (μ : PtNorm 1) (t : ℝ) {m r x : ℝ}
    (hm : 0 < m) (hr : 0 < r) (hx : |x| ≤ r)
    (hb : ∀ y : ℝ, slopeCost μ t + deriv (slopeCost μ) t * (y - t) ≤ slopeCost μ y) :
    m * r / scaleR μ m t * regTangent μ t (deriv (slopeCost μ) t) (x * scaleU μ m t / r) ≤ 2 * r := by
  let u := scaleU μ m t
  let q := scaleR μ m t
  let z := x * u / r
  have hu : 0 < u := scaleU_pos μ hm t
  have hq := (Provider.scaleR_spec μ hm t).1
  have hz : |z| ≤ u := by
    rw [show |z| = |x| * u / r by simp only [z, abs_div, abs_mul, abs_of_pos hu, abs_of_pos hr]]
    exact (div_le_iff₀ hr).2 (by nlinarith only [mul_le_mul_of_nonneg_right hx hu.le])
  have ht : 0 ≤ regTangent μ t (deriv (slopeCost μ) t) (-z) := by
    have hh := hb (t + -z)
    unfold regTangent
    linarith only [hh, show t + -z - t = -z by ring]
  have hs : regTangent μ t (deriv (slopeCost μ) t) z +
      regTangent μ t (deriv (slopeCost μ) t) (-z) = 2 * secondDiff μ t |z| := by
    have hh : secondDiff μ t |z| = secondDiff μ t z := by
      rcases abs_choice z with h | h
      · rw [h]
      · rw [h, secondDiff_neg_right]
    rw [hh]
    unfold regTangent secondDiff
    rw [sub_eq_add_neg t z]
    ring
  have hdiff := secondDiff_monotoneOn μ t (show |z| ∈ Ici 0 from abs_nonneg z)
    (show u ∈ Ici 0 from hu.le) hz
  calc
    _ ≤ m * r / q * (2 * secondDiff μ t u) :=
      mul_le_mul_of_nonneg_left (by linarith only [ht, hs, hdiff]) (by positivity)
    _ = 2 * r := by
      have he := mul_secondDiff_scaleU μ hm t
      change m * secondDiff μ t u = q at he
      rw [show m * r / q * (2 * secondDiff μ t u) =
        2 * r * (m * secondDiff μ t u / q) by ring, he, div_self hq.ne', mul_one]

/-- At transverse distance at least ten, the price grows with the lower curvature exponent. -/
theorem allWalk_scaled_price_ge (μ : PtNorm 1) (t : ℝ) {m r x c p U : ℝ}
    (hm : 0 < m) (hr : 1 ≤ r) (hr₁ : r ≤ 10) (hx : 10 ≤ |x|) (hc : 0 < c) (hp : 0 ≤ p)
    (hxU : |x| * scaleU μ m t / r ≤ U)
    (htangent : ∀ u : ℝ, 0 < u → u ≤ U →
      c * secondDiff μ t u ≤ regTangent μ t (deriv (slopeCost μ) t) u ∧
      c * secondDiff μ t u ≤ regTangent μ t (deriv (slopeCost μ) t) (-u))
    (hpower : ∀ u v : ℝ, 0 < u → u ≤ v → v ≤ U →
      c * (v / u) ^ p * secondDiff μ t u ≤ secondDiff μ t v) :
    c ^ 2 * (|x| / 10) ^ p ≤
      m * r / scaleR μ m t * regTangent μ t (deriv (slopeCost μ) t) (x * scaleU μ m t / r) := by
  let u := scaleU μ m t
  let q := scaleR μ m t
  let z := x * u / r
  have hu : 0 < u := scaleU_pos μ hm t
  have hq := (Provider.scaleR_spec μ hm t).1
  have hr₀ := zero_lt_one.trans_le hr
  have hz : |z| = |x| * u / r := by simp only [z, abs_div, abs_mul, abs_of_pos hu, abs_of_pos hr₀]
  have huz : u ≤ |z| := by
    rw [hz, le_div_iff₀ hr₀]
    nlinarith only [mul_le_mul_of_nonneg_right (hr₁.trans hx) hu.le]
  have ht : c * secondDiff μ t |z| ≤ regTangent μ t (deriv (slopeCost μ) t) z := by
    have hh := htangent |z| (hu.trans_le huz) (hz ▸ hxU)
    rcases abs_choice z with h | h
    · simpa only [h] using hh.1
    · simpa only [h, neg_neg] using hh.2
  have hpw := hpower u |z| hu huz (hz ▸ hxU)
  have he : |z| / u = |x| / r := by rw [hz]; field_simp [hu.ne']
  have hpow : (|x| / 10) ^ p ≤ (|z| / u) ^ p := by
    rw [he]
    exact Real.rpow_le_rpow (by positivity)
      (div_le_div_of_nonneg_left (abs_nonneg x) hr₀ hr₁) hp
  have hdiff := mul_secondDiff_scaleU μ hm t
  change m * secondDiff μ t u = q at hdiff
  calc
    _ ≤ c ^ 2 * (|z| / u) ^ p := mul_le_mul_of_nonneg_left hpow (sq_nonneg _)
    _ ≤ r * (c ^ 2 * (|z| / u) ^ p) := le_mul_of_one_le_left (by positivity) hr
    _ = (m * r / q) * (c * (c * (|z| / u) ^ p * secondDiff μ t u)) := by
      rw [show (m * r / q) * (c * (c * (|z| / u) ^ p * secondDiff μ t u)) =
        r * (c ^ 2 * (|z| / u) ^ p) * (m * secondDiff μ t u / q) by ring,
        hdiff, div_self hq.ne', mul_one]
    _ ≤ _ := mul_le_mul_of_nonneg_left
      ((mul_le_mul_of_nonneg_left hpw hc.le).trans ht) (by positivity)

end FPPCurvature
