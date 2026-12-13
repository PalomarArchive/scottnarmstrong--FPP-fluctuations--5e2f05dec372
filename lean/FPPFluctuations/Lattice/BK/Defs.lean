module

public import CurvatureVariance.Statements.Lattice.PassageTime

/-! Strict finite-edge witnesses and their disjoint occurrence in planar lattice FPP. -/

@[expose] public section

namespace FPPLattice

open CurvatureVariance
open scoped BigOperators NNReal

/-- The witness event of a set `W` of strict cheap witnesses `(S, β)`: some finite edge set `S`
has total weight `< β`. -/
def witnessEvent (W : Set (Finset (Edge 1) × ℝ)) : Set (Config 1) :=
  {ω | ∃ p ∈ W, ∑ e ∈ p.1, (ω e : ℝ) < p.2}

/-- Disjoint occurrence of the witness events `W k`, `k < q`: witnesses with pairwise disjoint edge sets. -/
def disjointWitnessEvent {q : ℕ} (W : Fin q → Set (Finset (Edge 1) × ℝ)) : Set (Config 1) :=
  {ω | ∃ w : Fin q → Finset (Edge 1) × ℝ, (∀ k, w k ∈ W k) ∧
    Pairwise (fun k l => Disjoint (w k).1 (w l).1) ∧ ∀ k, ∑ e ∈ (w k).1, (ω e : ℝ) < (w k).2}

end FPPLattice
