module

public import FPPFluctuations.Curvature.Profile.Defs.Basic

/-! The dual second differences and their right-hand limit (pl:3281–3315). -/

@[expose] public section

open Filter
open scoped Topology
open CurvatureVariance FPPLattice

namespace FPPCurvature

/-- `A(p, λ) = (2h(p) − h(p − λ) − h(p + λ))/λ²` (j:iterate, pl:3281–3285). -/
noncomputable def dualSecondDiff (μ : PtNorm 1) (p l : ℝ) : ℝ :=
  (2 * dualSlopeCost μ p - dualSlopeCost μ (p - l) - dualSlopeCost μ (p + l)) / l ^ 2

/-- `A₀(p) = lim_{λ ↓ 0} A(p, λ)` (pl:3311–3314). -/
noncomputable def dualCurv (μ : PtNorm 1) (p : ℝ) : ℝ :=
  limUnder (𝓝[>] (0 : ℝ)) (dualSecondDiff μ p)

end FPPCurvature
