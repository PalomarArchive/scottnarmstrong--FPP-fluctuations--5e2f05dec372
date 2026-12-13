module

public import FPPFluctuations.Lattice.Exploration.Defs
public import CurvatureVariance.Statements.Percolation.BondCriticalProb
public import CurvatureVariance.Statements.Weights.IsIIDWeights
import FPPFluctuations.Lattice.Move.Trace
import FPPFluctuations.Explore.CopyCoupling
import CurvatureVariance.Infra.FPP.Model
import Mathlib.MeasureTheory.Measure.Prod

/-! The first request at each destination determines its donor in the shift coupling
(lattice.tex l.273–278 and aperture.tex l.287–288). -/

public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology BigOperators

namespace FPPLattice

open CurvatureVariance FPPFluctuations

private theorem shiftDest_mem_stripEdgeSet {a b : ℤ} (σ : ℤ) (l : Bool)
    (e : stripEdgeSet a b) : shiftDest σ l e.val ∈ stripEdgeSet a b := by
  cases l
  · exact e.property
  · let w : Vertex 1 := (0, fun _ => σ)
    change ((CurvatureVariance.Infra.Percolation.latticeShift w).mapEdgeSet e.val) ∈
      stripEdgeSet a b
    simp only [stripEdgeSet, Set.mem_ofPred, Infra.FPP.coe_latticeShift_mapEdgeSet]
    refine ⟨?_, ?_⟩
    · intro y hy
      obtain ⟨x, hx, rfl⟩ := Sym2.mem_map.mp hy
      simpa only [Prod.fst_add, show w.1 = 0 from rfl, add_zero] using e.property.1 x hx
    · rintro ⟨c, hc, h⟩
      refine e.property.2 ⟨c, hc, fun x hx => ?_⟩
      have hxc := h (x + w) (Sym2.mem_map.mpr ⟨x, hx, rfl⟩)
      simpa only [Prod.fst_add, show w.1 = 0 from rfl, add_zero] using hxc

private noncomputable def stripCopyDest {a b : ℤ} (σ : ℤ) (l : Bool)
    (e : stripEdgeSet a b) : stripEdgeSet a b :=
  ⟨shiftDest σ l e.val, shiftDest_mem_stripEdgeSet σ l e⟩

private theorem measurableSet_stripCopySelection {a b : ℤ} (σ : ℤ)
    (R : Explore.ReadingRule (stripEdgeSet a b) ℝ≥0)
    (label : (j : ℕ) → (Fin j → ℝ≥0) → Bool) (hm : ∀ j, Measurable (label j))
    (j : ℕ) (p : stripEdgeSet a b × stripEdgeSet a b) :
    MeasurableSet {v | (R.next j v, stripCopyDest σ (label j v) (R.next j v)) = p} := by
  have he :
      {v | (R.next j v, stripCopyDest σ (label j v) (R.next j v)) = p} =
        ⋃ l : Bool, {v | R.next j v = p.1} ∩ {v | label j v = l} ∩
          {v | stripCopyDest σ l p.1 = p.2} := by
    ext v
    simp only [Set.mem_ofPred_eq, Set.mem_iUnion, Set.mem_inter_iff]
    constructor
    · intro h
      have hf := congrArg Prod.fst h
      have hs := congrArg Prod.snd h
      exact ⟨label j v, ⟨hf, rfl⟩, hf ▸ hs⟩
    · rintro ⟨l, ⟨hf, hl⟩, hs⟩
      exact Prod.ext hf (by simpa only [hf, hl] using hs)
  rw [he]
  exact MeasurableSet.iUnion fun l =>
    ((R.measurableSet_next j p.1).inter (hm j (measurableSet_singleton l))).inter
      (MeasurableSet.const _)

private noncomputable def stripCopyRequest {a b : ℤ} (σ : ℤ)
    (R : Explore.ReadingRule (stripEdgeSet a b) ℝ≥0)
    (label : (j : ℕ) → (Fin j → ℝ≥0) → Bool)
    (w : stripEdgeSet a b → ℝ≥0) (j : ℕ) : stripEdgeSet a b :=
  stripCopyDest σ (label j (Explore.readPrefix R w j)) (Explore.readIndex R w j)

private theorem exists_stripCopy_donors {a b : ℤ} (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (σ : ℤ) (R : Explore.ReadingRule (stripEdgeSet a b) ℝ≥0)
    (label : (j : ℕ) → (Fin j → ℝ≥0) → Bool) (hm : ∀ j, Measurable (label j)) :
    ∃ π : Measure ((stripEdgeSet a b → ℝ≥0) × (stripEdgeSet a b → ℝ≥0)),
      π.map Prod.fst = Measure.infinitePi (fun _ : stripEdgeSet a b => F) ∧
      π.map Prod.snd = Measure.infinitePi (fun _ : stripEdgeSet a b => F) ∧
      ∀ᵐ q ∂π, ∀ j, ∃ k,
        stripCopyRequest σ R label q.1 k = stripCopyRequest σ R label q.1 j ∧
        q.2 (stripCopyRequest σ R label q.1 j) = q.1 (Explore.readIndex R q.1 k) := by
  let sel (j : ℕ) (v : Fin j → ℝ≥0) :=
    (R.next j v, stripCopyDest σ (label j v) (R.next j v))
  have hs := measurableSet_stripCopySelection σ R label hm
  obtain ⟨π, hfst, hsnd, hcopy⟩ := Explore.exists_copy_coupling F sel hs R.fresh
  refine ⟨π, hfst, hsnd, ?_⟩
  have hrule : Explore.oldRule sel hs R.fresh = R := rfl
  rw [hrule] at hcopy
  filter_upwards [hcopy] with q hq j
  let d := stripCopyRequest σ R label q.1
  have hj : ∃ k, d k = d j := ⟨j, rfl⟩
  classical
  have he : d (Nat.find hj) = d j := Nat.find_spec hj
  refine ⟨Nat.find hj, he, ?_⟩
  calc
    q.2 (d j) = q.2 (d (Nat.find hj)) := congrArg q.2 he.symm
    _ = q.1 (Explore.readIndex R q.1 (Nat.find hj)) :=
      hq (Nat.find hj) fun l hl h => Nat.find_min hj hl (h.trans he)

/-- Independent arrays on the two summands combine into the i.i.d. array on the sum. -/
private theorem map_prod_sumPi_infinitePi {I J : Type*}
    (F : Measure ℝ≥0) [IsProbabilityMeasure F] :
    ((Measure.infinitePi fun _ : I => F).prod (Measure.infinitePi fun _ : J => F)).map
        (MeasurableEquiv.sumPiEquivProdPi (fun _ : I ⊕ J => ℝ≥0)).symm =
      Measure.infinitePi fun _ : I ⊕ J => F := by
  classical
  let E := MeasurableEquiv.sumPiEquivProdPi (fun _ : I ⊕ J => ℝ≥0)
  apply Measure.eq_infinitePi
  intro s t ht
  have hpre :
      E.symm ⁻¹' (s : Set (I ⊕ J)).pi t =
        ((s.toLeft : Set I).pi fun i => t (.inl i)) ×ˢ
          ((s.toRight : Set J).pi fun j => t (.inr j)) := by
    ext q
    constructor
    · intro h
      refine ⟨fun i hi => ?_, fun j hj => ?_⟩
      · exact h (Sum.inl i) (Finset.mem_toLeft.mp hi)
      · exact h (Sum.inr j) (Finset.mem_toRight.mp hj)
    · rintro ⟨hI, hJ⟩ (i | j) h
      · exact hI i (Finset.mem_toLeft.mpr h)
      · exact hJ j (Finset.mem_toRight.mpr h)
  rw [Measure.map_apply E.symm.measurable
      (MeasurableSet.pi s.countable_toSet fun i _ => ht i), hpre, Measure.prod_prod,
    Measure.infinitePi_pi _ (fun i _ => ht (.inl i)),
    Measure.infinitePi_pi _ (fun j _ => ht (.inr j)),
    Finset.prod_sum_eq_prod_toLeft_mul_prod_toRight]

/-- Assemble a full field from an array on the selected set and an array on its complement. -/
private noncomputable def copyAssemble (S : Set (Edge 1)) :
    ((S → ℝ≥0) × ((Sᶜ : Set (Edge 1)) → ℝ≥0)) ≃ᵐ Config 1 := by
  classical
  exact (MeasurableEquiv.sumPiEquivProdPi (fun _ : S ⊕ (Sᶜ : Set (Edge 1)) => ℝ≥0)).symm.trans
    (MeasurableEquiv.piCongrLeft (fun _ : Edge 1 => ℝ≥0) (Equiv.Set.sumCompl S))

private theorem copyAssemble_apply (S : Set (Edge 1)) (q : (S → ℝ≥0) × ((Sᶜ : Set (Edge 1)) → ℝ≥0))
    (e : S) : copyAssemble S q e.val = q.1 e := by
  classical
  change MeasurableEquiv.piCongrLeft (fun _ : Edge 1 => ℝ≥0) (Equiv.Set.sumCompl S)
    ((MeasurableEquiv.sumPiEquivProdPi (fun _ : S ⊕ (Sᶜ : Set (Edge 1)) => ℝ≥0)).symm q)
      ((Equiv.Set.sumCompl S) (Sum.inl e)) = q.1 e
  rw [MeasurableEquiv.piCongrLeft_apply_apply]
  rfl

private theorem measurePreserving_copyAssemble (S : Set (Edge 1))
    (F : Measure ℝ≥0) [IsProbabilityMeasure F] :
    MeasurePreserving (copyAssemble S)
      ((Measure.infinitePi fun _ : S => F).prod
        (Measure.infinitePi fun _ : (Sᶜ : Set (Edge 1)) => F))
      (Measure.infinitePi fun _ : Edge 1 => F) := by
  classical
  refine ⟨(copyAssemble S).measurable, ?_⟩
  let E := MeasurableEquiv.sumPiEquivProdPi (fun _ : S ⊕ (Sᶜ : Set (Edge 1)) => ℝ≥0)
  let G := MeasurableEquiv.piCongrLeft (fun _ : Edge 1 => ℝ≥0) (Equiv.Set.sumCompl S)
  change Measure.map (G ∘ E.symm) _ = _
  rw [← Measure.map_map G.measurable E.symm.measurable, map_prod_sumPi_infinitePi]
  exact Measure.infinitePi_map_piCongrLeft (fun _ : Edge 1 => F) (Equiv.Set.sumCompl S)

private theorem exists_extend_stripCopy (a b : ℤ)
    (F : Measure ℝ≥0) [IsProbabilityMeasure F] (P : Measure (Config 1)) (hP : IsIIDWeights P F)
    (π : Measure ((stripEdgeSet a b → ℝ≥0) × (stripEdgeSet a b → ℝ≥0)))
    (hfst : π.map Prod.fst = Measure.infinitePi (fun _ : stripEdgeSet a b => F))
    (hsnd : π.map Prod.snd = Measure.infinitePi (fun _ : stripEdgeSet a b => F)) :
    ∃ πFull : Measure (Config 1 × Config 1), πFull.map Prod.fst = P ∧ πFull.map Prod.snd = P ∧
      πFull.map (Prod.map (stripRestrict a b) (stripRestrict a b)) = π := by
  let S := stripEdgeSet a b
  let W := S → ℝ≥0
  let V := (Sᶜ : Set (Edge 1)) → ℝ≥0
  let ν : Measure V := Measure.infinitePi fun _ : (Sᶜ : Set (Edge 1)) => F
  let ρ := ν.prod ν
  let merge := copyAssemble S
  let combine (p : (W × W) × (V × V)) : Config 1 × Config 1 :=
    (merge (p.1.1, p.2.1), merge (p.1.2, p.2.2))
  have hm : Measurable combine :=
    (merge.measurable.comp (measurable_fst.prodMap measurable_fst)).prodMk
      (merge.measurable.comp (measurable_snd.prodMap measurable_snd))
  let μ : Measure W := Measure.infinitePi fun _ => F
  have hp₁ : MeasurePreserving Prod.fst π μ := ⟨measurable_fst, hfst⟩
  have hp₂ : MeasurePreserving Prod.snd π μ := ⟨measurable_snd, hsnd⟩
  have hν : IsProbabilityMeasure ν := by
    dsimp only [ν]
    infer_instance
  have hρ : IsProbabilityMeasure ρ := by
    dsimp only [ρ]
    infer_instance
  have hπ : IsProbabilityMeasure π := by
    refine ⟨?_⟩
    calc
      π univ = π.map Prod.fst univ := by rw [Measure.map_apply measurable_fst .univ, preimage_univ]
      _ = 1 := by rw [hfst, measure_univ]
  have hmerge : MeasurePreserving merge (μ.prod ν) P := by
    rw [Infra.FPP.IsIIDWeights.eq_infinitePi hP]
    exact measurePreserving_copyAssemble S F
  refine ⟨(π.prod ρ).map combine, ?_, ?_, ?_⟩
  · rw [Measure.map_map measurable_fst hm]
    exact (hmerge.comp (hp₁.prod (measurePreserving_fst (μ := ν) (ν := ν)))).map_eq
  · rw [Measure.map_map measurable_snd hm]
    exact (hmerge.comp (hp₂.prod (measurePreserving_snd (μ := ν) (ν := ν)))).map_eq
  · have hr : Measurable (stripRestrict a b) :=
      measurable_pi_iff.mpr fun e => measurable_pi_apply e.val
    have hc : Prod.map (stripRestrict a b) (stripRestrict a b) ∘ combine = Prod.fst := by
      funext p
      refine Prod.ext (funext fun e => ?_) (funext fun e => ?_)
      · exact copyAssemble_apply S (p.1.1, p.2.1) e
      · exact copyAssemble_apply S (p.1.2, p.2.2) e
    rw [Measure.map_map (hr.prodMap hr) hm, hc]
    exact (measurePreserving_fst (μ := π) (ν := ρ)).map_eq

/-- The exact copy-or-discard property of the exploration coupling, at each used destination. -/
theorem exists_shift_coupling_eq_of_claim (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (h0 : F {0} < ENNReal.ofReal (bondCriticalProb 1)) (P : Measure (Config 1))
    [IsProbabilityMeasure P] (hP : IsIIDWeights P F) {a b : ℤ} (hab : a + 2 ≤ b)
    (SA SB : Finset (Vertex 1)) (hA : SA.Nonempty) (hB : SB.Nonempty)
    (hSA : ∀ s ∈ SA, InStrip a b s) (hSB : ∀ s ∈ SB, InStrip a b s)
    (oA oB : Vertex 1 → ℝ) {σ : ℤ} (_hσ : σ = 1 ∨ σ = -1) :
    ∃ π : Measure (Config 1 × Config 1), π.map Prod.fst = P ∧ π.map Prod.snd = P ∧
      ∀ᵐ q ∂π, OfferNoTies a b q.1 SA oA SB oB → ∀ e ∈ stripEdgeSet a b,
        ∃ e' ∈ stripEdgeSet a b,
          shiftDest σ (edgeLabel a b q.1 SA oA SB oB e') e' =
            shiftDest σ (edgeLabel a b q.1 SA oA SB oB e) e ∧
          q.2 (shiftDest σ (edgeLabel a b q.1 SA oA SB oB e) e) = q.1 e' := by
  obtain ⟨R, label, hm, htrace⟩ :=
    exists_strip_predictable_readTrace F h0 P hP hab SA SB hA hB hSA hSB oA oB
  obtain ⟨π, hfst, hsnd, hcopy⟩ := exists_stripCopy_donors F σ R label hm
  obtain ⟨πFull, h₁, h₂, hπ⟩ := exists_extend_stripCopy a b F P hP π hfst hsnd
  refine ⟨πFull, h₁, h₂, ?_⟩
  have hr : Measurable (stripRestrict a b) :=
    measurable_pi_iff.mpr fun e => measurable_pi_apply e.val
  rw [← h₁] at htrace
  rw [← hπ] at hcopy
  filter_upwards [ae_of_ae_map measurable_fst.aemeasurable htrace,
    ae_of_ae_map (hr.prodMap hr).aemeasurable hcopy] with q hq hc hties e he
  let w := stripRestrict a b q.1
  let source := Explore.readIndex R w
  let dest := stripCopyRequest σ R label w
  obtain ⟨j, hj⟩ := hq.1 (⟨e, he⟩ : stripEdgeSet a b)
  obtain ⟨k, hk, hweight⟩ := hc j
  have hlabel (i : ℕ) :
      (dest i).val = shiftDest σ (edgeLabel a b q.1 SA oA SB oB (source i).val) (source i).val := by
    change shiftDest σ (label i (Explore.readPrefix R w i)) (source i).val = _
    rw [hq.2 hties i]
  have hd : (dest j).val = shiftDest σ (edgeLabel a b q.1 SA oA SB oB e) e := by
    rw [hlabel j, show source j = ⟨e, he⟩ from hj]
  refine ⟨(source k).val, (source k).property, ?_, ?_⟩
  · rw [← hlabel k, show dest k = dest j from hk, hd]
  · change q.2 (dest j).val = q.1 (source k).val at hweight
    rwa [hd] at hweight

end FPPLattice
