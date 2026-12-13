module

public import FPPFluctuations.Curvature.Exchange.YDefs.Frame

/-! The completed assignment and the field used to test the old option. -/

@[expose] public section

namespace FPPCurvature

open CurvatureVariance FPPLattice

/-- The changed pair refilled in the hole, expressed in the coordinates of sample `e`. -/
noncomputable def restoreCompletedAssignment (μ : PtNorm 1) (t r D h : ℝ) (L d : ℕ)
    (o ō : Site) (z' ζ : PairSample) (e f : Bool) : RSample :=
  assignment (scaledBox t r (scaleW μ r t) 1 D (siteVertex L d o)) (siteShift L d o ō) e f
    (completion (scaledBox t r (scaleW μ r t) h D (siteVertex L d o)) (siteShift L d o ō) z' ζ)

/-- In the old option test, the completed field is used inside the hole, the original
assignment outside it, and the option field in its central layer. -/
noncomputable def restorePastedField (t : ℝ) (L d : ℕ) (o : Site) (σ : ℤ)
    (κ : OptionKind) (changed old : RSample) : Config 1 :=
  fun x => if layerOf L x = o.1
    then κ.field L t d o.1 (primaryField changed) (auxField changed) x
    else if (o.1 : ℤ) - σ ≤ layerOf L x ∧ layerOf L x < o.1 + σ
      then primaryField changed x else primaryField old x

end FPPCurvature
