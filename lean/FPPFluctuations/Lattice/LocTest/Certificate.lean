module

public import FPPFluctuations.Lattice.LocTest.Defs
import CurvatureVariance.Infra.FPP.Walks

/-! The local certificates are measurable and only use edges inside the test square. -/

public section

open MeasureTheory Set
open scoped NNReal ENNReal

namespace FPPLattice

open CurvatureVariance CurvatureVariance.Infra.FPP SimpleGraph

private theorem locTest_dart_endpoints {Cs R : ℝ} {p x y : Vertex 1}
    {γ : (latticeGraph 1).Walk x y} (hγ : ∀ z ∈ γ.support, InTestSquare Cs p R z)
    {d : (latticeGraph 1).Dart} (hd : d ∈ γ.darts) :
    ∀ z ∈ d.edge, InTestSquare Cs p R z := by
  intro z hz
  rcases Sym2.mem_iff.mp hz with rfl | rfl
  · exact hγ _ (γ.dart_fst_mem_support_of_mem_darts hd)
  · exact hγ _ (γ.dart_snd_mem_support_of_mem_darts hd)

private theorem locTest_walkCost_congr {Cs R : ℝ} {p x y : Vertex 1} {ω ω' : Config 1}
    (h : ∀ e : Edge 1, (∀ z ∈ (e : Sym2 (Vertex 1)), InTestSquare Cs p R z) → ω e = ω' e)
    (γ : (latticeGraph 1).Walk x y) (hγ : ∀ z ∈ γ.support, InTestSquare Cs p R z) :
    walkCost ω γ = walkCost ω' γ := by
  apply walkCost_congr
  intro e he
  rw [Walk.edges, List.mem_map] at he
  obtain ⟨d, hd, heq⟩ := he
  exact h e (heq ▸ locTest_dart_endpoints hγ hd)

private theorem locTest_heavyCount_congr {Cs R : ℝ} {p x y : Vertex 1} {ω ω' : Config 1}
    (h : ∀ e : Edge 1, (∀ z ∈ (e : Sym2 (Vertex 1)), InTestSquare Cs p R z) → ω e = ω' e)
    (v : ℝ≥0) (γ : (latticeGraph 1).Walk x y)
    (hγ : ∀ z ∈ γ.support, InTestSquare Cs p R z) :
    heavyCount v ω γ = heavyCount v ω' γ := by
  unfold heavyCount
  congr 1
  apply List.filter_congr
  intro d hd
  rw [h _ (locTest_dart_endpoints hγ hd)]

/-- The tests are determined by the edges with both endpoints in the test square. -/
theorem locGood_congr (μ : PtNorm 1) (v : ℝ≥0) (θ aS C c₁ Cs : ℝ) (N : ℤ) (p : Vertex 1)
    (R : ℝ) {ω ω' : Config 1}
    (h : ∀ e : Edge 1, (∀ z ∈ (e : Sym2 (Vertex 1)), InTestSquare Cs p R z) → ω e = ω' e) :
    LocGood μ v θ aS C c₁ Cs N p R ω ↔ LocGood μ v θ aS C c₁ Cs N p R ω' := by
  have ht (strip : Bool) (x y : Vertex 1) :
      squareTime Cs p R N strip ω x y = squareTime Cs p R N strip ω' x y :=
    iInf_congr fun γ => iInf_congr fun hγ =>
      congrArg ((↑) : ℝ≥0 → ℝ≥0∞) (locTest_walkCost_congr h γ hγ.1)
  have hc (α β : Config 1)
      (ht' : ∀ strip x y, squareTime Cs p R N strip α x y = squareTime Cs p R N strip β x y)
      (hw : ∀ {x y : Vertex 1} (γ : (latticeGraph 1).Walk x y),
        (∀ z ∈ γ.support, InTestSquare Cs p R z) → walkCost α γ = walkCost β γ)
      (hh : ∀ {x y : Vertex 1} (γ : (latticeGraph 1).Walk x y),
        (∀ z ∈ γ.support, InTestSquare Cs p R z) → heavyCount v α γ = heavyCount v β γ)
      (hg : LocGood μ v θ aS C c₁ Cs N p R α) :
      LocGood μ v θ aS C c₁ Cs N p R β := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro x y hx hy
      rw [← ht']
      exact hg.1 x y hx hy
    · intro x y hx γ hp hs hl
      rw [← hw γ hs]
      exact hg.2.1 x y hx γ hp hs hl
    · intro x y hx hy hxs hys
      rw [← ht']
      exact hg.2.2.1 x y hx hy hxs hys
    · intro x y hx γ hp hs hl
      rw [← hh γ hs]
      exact hg.2.2.2 x y hx γ hp hs hl
  exact ⟨hc ω ω' ht (locTest_walkCost_congr h) (locTest_heavyCount_congr h v),
    hc ω' ω (fun s x y => (ht s x y).symm)
      (fun γ hγ => (locTest_walkCost_congr h γ hγ).symm)
      (fun γ hγ => (locTest_heavyCount_congr h v γ hγ).symm)⟩

private theorem measurable_squareTime (Cs : ℝ) (p : Vertex 1) (R : ℝ) (N : ℤ) (strip : Bool)
    (x y : Vertex 1) : Measurable fun ω => squareTime Cs p R N strip ω x y :=
  Measurable.iInf fun γ => Measurable.iInf fun _ => (measurable_walkCost γ).coe_nnreal_ennreal

private theorem locTest_measurable_heavyCount (v : ℝ≥0) {x y : Vertex 1}
    (γ : (latticeGraph 1).Walk x y) : Measurable fun ω => heavyCount v ω γ := by
  unfold heavyCount
  induction γ.darts with
  | nil => exact measurable_const
  | cons d ds ih =>
    have hm : MeasurableSet {ω : Config 1 | v ≤ ω ⟨d.edge, d.edge_mem⟩} :=
      measurableSet_le measurable_const (measurable_pi_apply _)
    have hcons : (fun ω : Config 1 =>
        ((d :: ds).filter fun t => decide (v ≤ ω ⟨t.edge, t.edge_mem⟩)).length) =
        {ω : Config 1 | v ≤ ω ⟨d.edge, d.edge_mem⟩}.piecewise
          (fun ω => ((ds.filter fun t => decide (v ≤ ω ⟨t.edge, t.edge_mem⟩)).length).succ)
          (fun ω => (ds.filter fun t => decide (v ≤ ω ⟨t.edge, t.edge_mem⟩)).length) := by
      funext ω
      by_cases hw : v ≤ ω ⟨d.edge, d.edge_mem⟩ <;> simp [Set.piecewise, hw]
    rw [hcons]
    exact (Measurable.of_discrete.comp ih).piecewise hm ih

private theorem locTest_measurableSet_forall {ι Ω : Type*} [Countable ι] [MeasurableSpace Ω]
    {f : ι → Ω → Prop} (h : ∀ i, MeasurableSet {ω | f i ω}) :
    MeasurableSet {ω | ∀ i, f i ω} := by
  rw [show {ω | ∀ i, f i ω} = ⋂ i, {ω | f i ω} by ext ω; simp]
  exact MeasurableSet.iInter h

theorem measurableSet_locGood (μ : PtNorm 1) (v : ℝ≥0) (θ aS C c₁ Cs : ℝ) (N : ℤ)
    (p : Vertex 1) (R : ℝ) : MeasurableSet {ω | LocGood μ v θ aS C c₁ Cs N p R ω} := by
  classical
  have ht (s : Bool) (x y : Vertex 1) := measurable_squareTime Cs p R N s x y
  have hm (s : Bool) (x y : Vertex 1) : Measurable (fun ω =>
      |(squareTime Cs p R N s ω x y).toReal - μ.1 (point y - point x)|) :=
    continuous_abs.measurable.comp ((ht s x y).ennreal_toReal.sub_const _)
  have imp {a : Prop} {f : Config 1 → Prop} (hf : MeasurableSet {ω | f ω}) :
      MeasurableSet {ω | a → f ω} := by
    by_cases ha : a
    · simpa only [ha, true_implies] using hf
    · simp [ha]
  unfold LocGood
  refine MeasurableSet.inter ?_ (MeasurableSet.inter ?_ (MeasurableSet.inter ?_ ?_))
  · refine locTest_measurableSet_forall fun x => locTest_measurableSet_forall fun y => imp (imp ?_)
    exact measurableSet_le (hm false x y) measurable_const
  · refine locTest_measurableSet_forall fun x => locTest_measurableSet_forall fun y =>
      imp (locTest_measurableSet_forall fun γ => imp (imp (imp ?_)))
    exact measurableSet_lt measurable_const (measurable_walkCost γ).coe_nnreal_real
  · refine locTest_measurableSet_forall fun x => locTest_measurableSet_forall fun y =>
      imp (imp (imp (imp (MeasurableSet.inter ?_ (MeasurableSet.inter ?_
        (MeasurableSet.inter ?_ ?_))))))
    · exact measurableSet_le (ht true x y).ennreal_toReal measurable_const
    · exact imp (imp (imp (measurableSet_le (hm true x y) measurable_const)))
    · exact imp (imp (imp (imp (measurableSet_le (ht true x y).ennreal_toReal measurable_const))))
    · exact measurableSet_lt (ht true x y) measurable_const
  · refine locTest_measurableSet_forall fun x => locTest_measurableSet_forall fun y =>
      imp (locTest_measurableSet_forall fun γ => imp (imp (imp ?_)))
    exact measurableSet_le measurable_const (Measurable.of_discrete.comp
      (locTest_measurable_heavyCount v γ))

end FPPLattice
