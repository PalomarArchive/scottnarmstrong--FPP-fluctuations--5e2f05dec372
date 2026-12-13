module

public import FPPFluctuations.Final.Little
public import FPPFluctuations.Slab.Defs
import FPPFluctuations.Final.Contra
import FPPFluctuations.Flat.Mean
import FPPFluctuations.Flat.Moment
import FPPFluctuations.Flat.Confinement
import FPPFluctuations.Slab.Final

/-!
# (little) and the contradiction (growth.tex l.797–806), conditional only on (flatinc)

Assembly of the FINAL-2 twins with Lemma `flat` (FLAT-1) and Corollary `slab`.
-/

public section

open IsotropicVariance IsotropicVariance.Paper MeasureTheory Filter Topology Set
open FPPFluctuations.Strip FPPFluctuations.Record FPPFluctuations.Shift
open FPPFluctuations.Exp FPPFluctuations.Flat FPPFluctuations.Slab
open scoped ENNReal Topology

namespace FPPFluctuations.Final

universe u

attribute [local instance] NoiseModel.measurableSpace NoiseModel.isProbabilityMeasure

/-- **(little)** (l.797–805), conditional on (flatinc): `Var F(0) = o(Q²)` along new maxima. -/
theorem tendsto_variance_flatRV_div_of_flatinc (m M : ℝ) (X : Setting.{u} 1)
    (hnorm : X.IsNormalized) (hm : 0 < m) (hX : ∀ ω x, m ≤ X.ρ ω x ∧ X.ρ ω x ≤ M)
    (hinc : ∃ C : ℝ, ∀ n : ℝ, 1 ≤ n → ∀ a b : ℝ,
      ∫ ω, (flatRV X M n a ω - flatRV X M n b ω) ^ 2 ∂X.P ≤ C * (1 + |a - b|))
    (n : ℕ → ℝ) (hn : Tendsto n atTop atTop) (hrec : ∀ k, IsRecord X (n k))
    (hbig : Tendsto (fun k => qScale X (n k) / n k ^ ((1 : ℝ) / 3)) atTop atTop) :
    Tendsto (fun k => (∫ ω, (flatRV X M (n k) 0 ω - ∫ ω', flatRV X M (n k) 0 ω' ∂X.P) ^ 2 ∂X.P) /
      envelope X (n k) ^ 2) atTop (𝓝 0) :=
  tendsto_variance_flatRV_div_of_flatinc_of_flat m M X hnorm hm hX hinc
    (Flat.integral_flatRV_sub_pow_four_le m M X hnorm hm hX) (Flat.measure_flatEscape_le m M X hnorm hm hX) n hn hrec hbig

/-- **Contradiction** (l.806), conditional on (flatinc): `q(s) ≤ C s^{1/3}`. -/
theorem qScale_le_rpow_of_flatinc (m M : ℝ) (X : Setting.{u} 1) (hnorm : X.IsNormalized)
    (hm : 0 < m) (hX : ∀ ω x, m ≤ X.ρ ω x ∧ X.ρ ω x ≤ M)
    (hinc : ∃ C : ℝ, ∀ n : ℝ, 1 ≤ n → ∀ a b : ℝ,
      ∫ ω, (flatRV X M n a ω - flatRV X M n b ω) ^ 2 ∂X.P ≤ C * (1 + |a - b|)) :
    ∃ C : ℝ, ∀ s : ℝ, 1 ≤ s → qScale X s ≤ C * s ^ ((1 : ℝ) / 3) :=
  qScale_le_rpow_of_flatinc_of_flat_of_slab m M X hnorm hm hX hinc (Flat.le_integral_flatRV m M X hnorm hm hX)
    (Flat.integral_flatRV_sub_pow_four_le m M X hnorm hm hX) (Flat.measure_flatEscape_le m M X hnorm hm hX) (Slab.slab m M X hnorm hm hX)

end FPPFluctuations.Final
