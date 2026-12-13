module

public import FPPFluctuations.Lattice.Defs

/-!
# Coordinates and linear centering for scale cells

These are the scaled chart and the linear cost from the coordinates of
`scales.tex`.
-/

public section

namespace FPPLattice

open CurvatureVariance

@[expose] noncomputable def scLinear (μ : PtNorm 1) (t b : ℝ) (z : Vertex 1) : ℝ :=
  (z.1 : ℝ) * slopeCost μ t + b * ((z.2 0 : ℝ) - t * z.1)

@[expose] noncomputable def scCoordR (n : ℝ) (z : Vertex 1) : ℝ := (z.1 : ℝ) / n

@[expose] noncomputable def scCoordY (t w : ℝ) (z : Vertex 1) : ℝ :=
  ((z.2 0 : ℝ) - t * z.1) / w

end FPPLattice
