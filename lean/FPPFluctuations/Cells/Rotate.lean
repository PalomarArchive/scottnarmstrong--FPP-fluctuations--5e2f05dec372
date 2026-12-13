module

public import IsotropicVariance.Paper.Defs.Model
import IsotropicVariance.Infra.TimeConstant.Mean

/-!
# Rigid-motion invariance of the passage-time field

The law of the whole passage-time field is invariant under a simultaneous proper rigid
motion of its endpoints, as used in `paper/growth.tex` §3 (l.245).
-/

public section

open IsotropicVariance IsotropicVariance.Paper MeasureTheory
open scoped ENNReal NNReal

namespace FPPFluctuations.Cells

universe u

/-- Moving every endpoint pair by a proper rigid motion preserves the joint law of passage times. -/
theorem passTime_comp_rigid_identDistrib (X : Setting.{u} 1) (g : Pt 1 ≃ᵃⁱ[ℝ] Pt 1)
    (hg : IsProperRigidMotion g) :
    Measure.map (fun ω (p : Pt 1 × Pt 1) => X.passTime ω (g p.1) (g p.2)) X.P =
      Measure.map (fun ω (p : Pt 1 × Pt 1) => X.passTime ω p.1 p.2) X.P := by
  obtain ⟨a, b, ha, hab⟩ := X.bounds
  have hρ : Measurable (fun p : X.Ω × Pt 1 => ENNReal.ofReal (X.ρ p.1 p.2)) :=
    X.measurable_ρ.ennreal_ofReal
  have hbound (ω : X.Ω) (x : Pt 1) : ENNReal.ofReal (X.ρ ω x) ≤ (b.toNNReal : ℝ≥0∞) := by
    rw [← ENNReal.ofReal_coe_nnreal, Real.coe_toNNReal _ (ha.le.trans ((hab ω x).1.trans (hab ω x).2))]
    exact ENNReal.ofReal_le_ofReal (hab ω x).2
  obtain ⟨T, hT, _, hTae⟩ :=
    Infra.Measurability.exists_jointlyMeasurable_passageTime_version X.P hρ hbound
  let F (ω : X.Ω) (p : Pt 1 × Pt 1) := X.passTime ω (g p.1) (g p.2)
  have hF : AEMeasurable F X.P := by
    refine ⟨fun ω p => T ω (g p.1, g p.2), Measurable.of_eval fun p =>
      hT.comp (measurable_id.prodMk measurable_const), ?_⟩
    refine hTae.mono fun ω hω => funext fun p => ?_
    simpa only [F, Setting.passTime, ← Infra.TimeConstant.passage_eq_surface,
      Infra.TimeConstant.passage] using (hω (g p.1, g p.2)).symm
  have hact := X.measurePreserving_act g hg
  have hcov : F ∘ X.act g = fun ω (p : Pt 1 × Pt 1) => X.passTime ω p.1 p.2 :=
    funext fun ω => funext fun p =>
      Infra.TimeConstant.setting_passTime_covariant X g hg ω p.1 p.2
  change Measure.map F X.P = _
  rw [← hcov, ← AEMeasurable.map_map_of_aemeasurable (hact.map_eq.symm ▸ hF) hact.aemeasurable,
    hact.map_eq]

end FPPFluctuations.Cells
