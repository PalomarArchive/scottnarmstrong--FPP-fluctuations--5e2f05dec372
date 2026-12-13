module

public import FPPFluctuations.Curvature.Exchange.YDefs.Basic
import FPPFluctuations.Curvature.Exchange.Upper.Midpoints

/-! Edges between a band and a window lie strictly outside the refilled hole. -/

public section

namespace FPPCurvature

open CurvatureVariance FPPLattice Set

/-- Layer faces align with the windows. The midpoint is strictly between the faces of its layer,
so even a dart in a layer adjacent to a window uses an unrefilled coordinate. -/
theorem splice_annulus_membership (t r W h D : ℝ) (L d : ℕ) (hL : 1 ≤ L)
    (o ō : Site) (f : Bool) (j : ℤ)
    (x : Edge 1) (hx : InLayer L j x)
    (ha : ((siteVertex L d (pairSite o ō f)).1 : ℝ) - r ≤ ((j * L : ℤ) : ℝ))
    (hb : (((j + 1) * L : ℤ) : ℝ) ≤ ((siteVertex L d (pairSite o ō f)).1 : ℝ) + r)
    (hside : (((j + 1) * L : ℤ) : ℝ) ≤ ((siteVertex L d (pairSite o ō f)).1 : ℝ) - h * r ∨
      ((siteVertex L d (pairSite o ō f)).1 : ℝ) + h * r ≤ ((j * L : ℤ) : ℝ))
    (hheight : |relHeight t (siteVertex L d (pairSite o ō f)) (edgeMidpoint x)| ≤ D * W) :
    (f, (WeightKind.primary, x)) ∈
        pairRegion (scaledBox t r W 1 D (siteVertex L d o)) (siteShift L d o ō) ∧
      (f, (WeightKind.primary, x)) ∉
        pairRegion (scaledBox t r W h D (siteVertex L d o)) (siteShift L d o ō) := by
  obtain ⟨hl, hh⟩ := upper_layer_midpoint_strict hL j x hx
  rw [upper_pairRegion_scaledBox_iff, upper_pairRegion_scaledBox_iff]
  refine ⟨⟨?_, hheight⟩, ?_⟩
  · rw [one_mul, abs_le]
    exact ⟨by linarith only [ha, hl], by linarith only [hb, hh]⟩
  · intro hm
    obtain ⟨hlo, hhi⟩ := abs_le.mp hm.1
    rcases hside with hs | hs
    · linarith only [hs, hh, hlo]
    · linarith only [hs, hl, hhi]

end FPPCurvature
