module

public import FPPFluctuations.Lattice.Exploration.Defs
public import CurvatureVariance.Statements.Percolation.BondCriticalProb
public import CurvatureVariance.Statements.Weights.IsIIDWeights
import FPPFluctuations.Lattice.Exploration.Rule
import FPPFluctuations.Lattice.Strip.Geodesic
import FPPFluctuations.Explore.CopyCoupling
import CurvatureVariance.Infra.FPP.Model

/-! Predictable reads and copies couple the old and shifted strip environments. -/

public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

namespace FPPLattice

open CurvatureVariance CurvatureVariance.Infra.FPP
open FPPFluctuations

private theorem shiftDest_injective (σ : ℤ) (l : Bool) : Function.Injective (shiftDest σ l) := by
  cases l
  · intro _ _ h
    exact h
  · exact (CurvatureVariance.Infra.Percolation.latticeShift ((0 : ℤ), fun _ => σ)).mapEdgeSet.injective

private noncomputable def latticeCopySelection (a b σ : ℤ)
    (S : Bool → Finset (Vertex 1)) (o : Bool → Vertex 1 → ℝ)
    (k : ℕ) (v : Fin k → ℝ≥0) : Edge 1 × Edge 1 :=
  let p := latticeExplorationStep a b S o k v
  (p.1, shiftDest σ p.2 p.1)

private theorem measurableSet_latticeCopySelection (a b σ : ℤ)
    (S : Bool → Finset (Vertex 1)) (o : Bool → Vertex 1 → ℝ)
    (k : ℕ) (p : Edge 1 × Edge 1) :
    MeasurableSet {v | latticeCopySelection a b σ S o k v = p} := by
  have he : {v | latticeCopySelection a b σ S o k v = p} =
      ⋃ q : Edge 1 × Bool, {v | latticeExplorationStep a b S o k v = q} ∩
        {v | (q.1, shiftDest σ q.2 q.1) = p} := by
    ext v
    simp only [mem_ofPred_eq, mem_iUnion, mem_inter_iff]
    exact ⟨fun h => ⟨_, rfl, h⟩, fun ⟨_, hq, hp⟩ => by simpa [latticeCopySelection, hq] using hp⟩
  rw [he]
  exact MeasurableSet.iUnion fun q =>
    (measurableSet_latticeExplorationStep a b S o k q).inter (MeasurableSet.const _)

private theorem latticeCopySelection_fresh (a b σ : ℤ)
    (S : Bool → Finset (Vertex 1)) (o : Bool → Vertex 1 → ℝ)
    (k : ℕ) (v : Fin k → ℝ≥0) (j : Fin k) :
    (latticeCopySelection a b σ S o k v).1 ≠
      (latticeCopySelection a b σ S o j (fun l => v (Fin.castLE (le_of_lt j.isLt) l))).1 :=
  latticeExplorationStep_fresh a b S o k v j

/-- **The shift coupling** (lattice.tex Proposition `shift` l.274–276; aperture.tex l.288): there is
a coupling of two fields with the i.i.d. law in which every strip edge's weight is copied to its
destination, unless that destination is the destination of another strip edge of the opposite
label (which then lies one vertical unit away). -/
theorem exists_shift_coupling (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (h0 : F {0} < ENNReal.ofReal (bondCriticalProb 1)) (P : Measure (Config 1))
    [IsProbabilityMeasure P] (hP : IsIIDWeights P F) {a b : ℤ} (hab : a + 2 ≤ b)
    (SA SB : Finset (Vertex 1)) (hSA : ∀ s ∈ SA, InStrip a b s) (hSB : ∀ s ∈ SB, InStrip a b s)
    (oA oB : Vertex 1 → ℝ) {σ : ℤ} (_hσ : σ = 1 ∨ σ = -1) :
    ∃ π : Measure (Config 1 × Config 1), π.map Prod.fst = P ∧ π.map Prod.snd = P ∧
      ∀ᵐ q ∂π, OfferNoTies a b q.1 SA oA SB oB → ∀ e ∈ stripEdgeSet a b,
        q.2 (shiftDest σ (edgeLabel a b q.1 SA oA SB oB e) e) = q.1 e ∨
          ∃ e' ∈ stripEdgeSet a b, e' ≠ e ∧
            edgeLabel a b q.1 SA oA SB oB e' ≠ edgeLabel a b q.1 SA oA SB oB e ∧
            shiftDest σ (edgeLabel a b q.1 SA oA SB oB e') e' =
              shiftDest σ (edgeLabel a b q.1 SA oA SB oB e) e := by
  let S : Bool → Finset (Vertex 1) := fun l => if l then SA else SB
  let o : Bool → Vertex 1 → ℝ := fun l => if l then oA else oB
  have hS (l : Bool) (s : Vertex 1) : s ∈ S l → InStrip a b s := by
    cases l
    · exact hSB s
    · exact hSA s
  let sel := latticeCopySelection a b σ S o
  have hm := measurableSet_latticeCopySelection a b σ S o
  have hf := latticeCopySelection_fresh a b σ S o
  let R := Explore.oldRule sel hm hf
  have hR (k : ℕ) (v : Fin k → ℝ≥0) :
      R.next k v = (latticeExplorationStep a b S o k v).1 := rfl
  obtain ⟨π, hfst, hsnd, hcopy⟩ := Explore.exists_copy_coupling F sel hm hf
  rw [← IsIIDWeights.eq_infinitePi hP] at hfst hsnd
  refine ⟨π, hfst, hsnd, ?_⟩
  have hgeo := ae_exists_isStripWalk_isPath_walkCost_eq_stripTime F h0 P hP
  have hball := ae_exploration_finite_offer_balls F h0 P hP hab
  rw [← hfst] at hgeo hball
  filter_upwards [hcopy, ae_of_ae_map measurable_fst.aemeasurable hgeo,
    ae_of_ae_map measurable_fst.aemeasurable hball] with q hc hg hb htie e he
  let p (k : ℕ) := latticeExplorationStep a b S o k (Explore.readPrefix R q.1 k)
  have heq (k : ℕ) : Explore.readIndex R q.1 k = (p k).1 := rfl
  have hrun (k : ℕ) := latticeExplorationStep_realized hab q.1 (hg a b hab) S o hS htie
    (fun l => hb (S l) (hS l) (o l)) R hR k
  have hstrip (k : ℕ) : Explore.readIndex R q.1 k ∈ stripEdgeSet a b := (hrun k).1
  have hlabel (k : ℕ) : edgeLabel a b q.1 SA oA SB oB (Explore.readIndex R q.1 k) = (p k).2 :=
    (hrun k).2.1
  have hdest (k : ℕ) : (sel k (Explore.readPrefix R q.1 k)).2 =
      shiftDest σ (edgeLabel a b q.1 SA oA SB oB (Explore.readIndex R q.1 k))
        (Explore.readIndex R q.1 k) := by
    change shiftDest σ (p k).2 (p k).1 = _
    rw [hlabel, heq]
  obtain ⟨k, hk⟩ := latticeExploration_exhausts hab q.1 (hg a b hab) S o hS htie
    (fun l => hb (S l) (hS l) (o l)) R hR he
  by_cases h : ∀ j < k, (sel j (Explore.readPrefix R q.1 j)).2 ≠ (sel k (Explore.readPrefix R q.1 k)).2
  · left
    have hh := hc k h
    change q.2 (sel k (Explore.readPrefix R q.1 k)).2 = q.1 (Explore.readIndex R q.1 k) at hh
    rwa [hdest, hk] at hh
  · right
    push Not at h
    obtain ⟨j, hj, hjk⟩ := h
    rw [hdest, hdest, hk] at hjk
    have hne : Explore.readIndex R q.1 j ≠ e := by
      rw [← hk]
      exact (Explore.readIndex_ne_of_lt R q.1 hj).symm
    refine ⟨Explore.readIndex R q.1 j, hstrip j, hne, ?_, hjk⟩
    intro hl
    rw [hl] at hjk
    exact hne (shiftDest_injective σ _ hjk)

end FPPLattice
