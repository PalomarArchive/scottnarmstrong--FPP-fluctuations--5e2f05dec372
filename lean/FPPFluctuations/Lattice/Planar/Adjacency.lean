module

public import FPPFluctuations.Lattice.Planar.Defs
import AhlbergHoffman.Bridge.Basic
import AhlbergHoffman.Infra.Planar.Lattice

/-! Adjacency in the two coordinates of the planar lattice. -/

public section

namespace FPPLattice

open CurvatureVariance
open AhlbergHoffman.Bridge

/-- Adjacency in dimension two is unit Manhattan distance. -/
theorem latticeGraph_adj_iff (x y : Vertex 1) :
    (latticeGraph 1).Adj x y ↔ |x.1 - y.1| + |vtxY x - vtxY y| = 1 := by
  calc
    (latticeGraph 1).Adj x y ↔
        AhlbergHoffman.grid.Adj (gridIso.symm x) (gridIso.symm y) :=
      gridIso.symm.map_adj_iff.symm
    _ ↔ _ := by
      change AhlbergHoffman.grid.Adj (toVertex.symm x) (toVertex.symm y) ↔ _
      have h : AhlbergHoffman.grid = AhlbergHoffman.Planar.squareLattice :=
        AhlbergHoffman.Planar.squareLattice_eq_fromRel.symm
      rw [h]
      exact AhlbergHoffman.Planar.squareLattice_adj

end FPPLattice
