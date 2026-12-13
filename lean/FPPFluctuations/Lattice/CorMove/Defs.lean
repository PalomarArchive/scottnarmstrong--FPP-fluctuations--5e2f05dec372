module

public import FPPFluctuations.Lattice.CorContact.Defs
public import CurvatureVariance.Infra.FPP.Translation

/-! The winning family of an explored corridor edge and its copy destination. -/

@[expose] public section

open MeasureTheory Set Filter
open scoped NNReal ENNReal Topology

namespace FPPLattice

open CurvatureVariance

noncomputable def corFirstFamilyEdge (k N : ℤ) (S T : Finset ℤ) (G H : ℤ → ℝ)
    (c : ℝ) (ω : Config 1) (e : Edge 1) : Bool := by
  classical
  exact decide (∃ x ∈ (e : Sym2 (Vertex 1)),
    corArrival k N (↑S) G 0 ω x < corArrival k N (↑T) H c ω x ∧
    ∀ y ∈ (e : Sym2 (Vertex 1)),
      corArrivalMin k N (↑S) (↑T) G H c ω x ≤ corArrivalMin k N (↑S) (↑T) G H c ω y)

noncomputable def corShiftDest (k σ : ℤ) (a : Bool) (e : Edge 1) : Edge 1 :=
  if a then (CurvatureVariance.Infra.Percolation.latticeShift (corVtx k 0 σ)).mapEdgeSet e else e

end FPPLattice
