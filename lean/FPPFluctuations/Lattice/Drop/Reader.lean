module

public import FPPFluctuations.Lattice.Exploration.Defs
public import FPPFluctuations.Lattice.Likelihood.Defs
public import CurvatureVariance.Statements.Percolation.BondCriticalProb
public import CurvatureVariance.Statements.Weights.IsIIDWeights
import FPPFluctuations.Lattice.Move.Trace
import FPPFluctuations.Lattice.Exploration.Offers
import FPPFluctuations.Lattice.Likelihood.Reading
import CurvatureVariance.Infra.FPP.Model
import Mathlib.Probability.Independence.InfinitePi

/-! Predictable finite reading with the exterior field as a parameter
(lattice.tex l.325–336, aperture.tex l.269). -/

public section

namespace FPPLattice

open CurvatureVariance MeasureTheory ProbabilityTheory Filter Set
open FPPFluctuations.Explore
open scoped NNReal ENNReal

noncomputable section

private def readerFirst {ι : Type*} [Fintype ι] (defaultIndex : ι) (s : Finset ι) : ι := by
  classical
  exact if h : s.Nonempty then
    (Fintype.equivFin ι).symm ((s.image (Fintype.equivFin ι)).min' (h.image _))
  else defaultIndex

private theorem readerFirst_mem {ι : Type*} [Fintype ι] (defaultIndex : ι) {s : Finset ι}
    (hs : s.Nonempty) : readerFirst defaultIndex s ∈ s := by
  classical
  rw [readerFirst, dite_eq_left hs]
  obtain ⟨i, hi, he⟩ := Finset.mem_image.mp (Finset.min'_mem _ (hs.image (Fintype.equivFin ι)))
  rw [← he, Equiv.symm_apply_apply]
  exact hi

private def readerRemaining {ι : Type*} [Fintype ι] {k : ℕ} (q : Fin k → ι) : Finset ι := by
  classical
  exact Finset.univ \ Finset.univ.image q

private theorem mem_readerRemaining {ι : Type*} [Fintype ι] {k : ℕ} (q : Fin k → ι) (i : ι) :
    i ∈ readerRemaining q ↔ ∀ j, q j ≠ i := by
  classical
  simp [readerRemaining]

private theorem readerRemaining_nonempty {ι : Type*} [Fintype ι] {k : ℕ} (q : Fin k → ι)
    (hk : k < Fintype.card ι) : (readerRemaining q).Nonempty := by
  classical
  by_contra h
  have hsurj : Function.Surjective q := by
    intro i
    by_contra hi
    apply h
    exact ⟨i, (mem_readerRemaining q i).2 fun j hj => hi ⟨j, hj⟩⟩
  have hc := Fintype.card_le_of_surjective q hsurj
  rw [Fintype.card_fin] at hc
  omega

-- Unread coordinates may be filled arbitrarily. The trace prefix up to the first unread
-- specified coordinate only uses the exterior and values already in the transcript.
private def readerFill {H I ι : Type*} {k : ℕ} (embed : ι ↪ I)
    (outside : H → I → ℝ≥0) (q : Fin k → ι) (η : H) (v : Fin k → ℝ≥0) (i : I) : ℝ≥0 := by
  classical
  let s := Finset.univ.filter (fun j => embed (q j) = i)
  exact if h : s.Nonempty then v (s.min' h) else outside η i

private theorem measurable_readerFill {H I ι : Type*} [MeasurableSpace H] {k : ℕ}
    (embed : ι ↪ I) (outside : H → I → ℝ≥0) (hm : ∀ i, Measurable (outside · i))
    (q : Fin k → ι) :
    Measurable (fun p : H × (Fin k → ℝ≥0) => readerFill embed outside q p.1 p.2) := by
  classical
  apply measurable_pi_iff.mpr
  intro i
  by_cases h : (Finset.univ.filter (fun j => embed (q j) = i)).Nonempty
  · simpa only [readerFill, dite_eq_left h, Function.comp_def] using
      (measurable_pi_apply (_ : Fin k)).comp (measurable_snd (α := H) (β := Fin k → ℝ≥0))
  · simpa only [readerFill, dite_eq_right h, Function.comp_def] using
      (hm i).comp (measurable_fst (α := H) (β := Fin k → ℝ≥0))

private theorem readerFill_eq {H I ι : Type*} [Fintype ι] {k : ℕ} (embed : ι ↪ I)
    (outside : H → I → ℝ≥0) (q : Fin k → ι) (η : H) (v : Fin k → ℝ≥0)
    (W : I → ℝ≥0) (hv : ∀ j, v j = W (embed (q j)))
    (hout : ∀ i, i ∉ range embed → outside η i = W i)
    {i : I} (hi : i ∉ embed '' (↑(readerRemaining q) : Set ι)) :
    readerFill embed outside q η v i = W i := by
  classical
  let s := Finset.univ.filter (fun j => embed (q j) = i)
  change (if h : s.Nonempty then v (s.min' h) else outside η i) = W i
  by_cases hs : s.Nonempty
  · rw [dite_eq_left hs, hv, (Finset.mem_filter.mp (Finset.min'_mem s hs)).2]
  · rw [dite_eq_right hs]
    apply hout
    rintro ⟨j, rfl⟩
    apply hi
    refine ⟨j, (mem_readerRemaining q j).2 ?_, rfl⟩
    intro l hl
    exact hs ⟨l, Finset.mem_filter.mpr ⟨Finset.mem_univ _, congrArg embed hl⟩⟩

private def readerHit {I ι : Type*} (R : ReadingRule I ℝ≥0)
    (embed : ι ↪ I) (s : Finset ι) (W : I → ℝ≥0) (n : ℕ) : Prop :=
  readIndex R W n ∈ embed '' (↑s : Set ι)

private def readerTime {I ι : Type*} (R : ReadingRule I ℝ≥0)
    (embed : ι ↪ I) (s : Finset ι) (W : I → ℝ≥0) : Option ℕ := by
  classical
  exact if h : ∃ n, readerHit R embed s W n then some (Nat.find h) else none

private theorem readerTime_eq_some {I ι : Type*} (R : ReadingRule I ℝ≥0)
    (embed : ι ↪ I) (s : Finset ι) (W : I → ℝ≥0) (n : ℕ) :
    readerTime R embed s W = some n ↔
      readerHit R embed s W n ∧ ∀ l < n, ¬readerHit R embed s W l := by
  classical
  by_cases h : ∃ n, readerHit R embed s W n
  · rw [readerTime, dite_eq_left h, Option.some.injEq, Nat.find_eq_iff]
  · simp only [readerTime, dite_eq_right h, reduceCtorEq, false_iff]
    exact fun hn => h ⟨n, hn.1⟩

private theorem measurableSet_readerTime {I ι : Type*} [Countable I] [Fintype ι]
    (R : ReadingRule I ℝ≥0) (embed : ι ↪ I) (s : Finset ι) (t : Option ℕ) :
    MeasurableSet {W | readerTime R embed s W = t} := by
  classical
  have hm (n : ℕ) : MeasurableSet {W | readerHit R embed s W n} := by
    have he : {W | readerHit R embed s W n} =
        ⋃ j : s, {W | readIndex R W n = embed j} := by
      ext W
      simp only [readerHit, mem_ofPred_eq, mem_image, Finset.mem_coe, mem_iUnion]
      exact ⟨fun ⟨i, hi, he⟩ => ⟨⟨i, hi⟩, he.symm⟩, fun ⟨i, he⟩ => ⟨i, i.2, he.symm⟩⟩
    rw [he]
    exact MeasurableSet.iUnion fun _ => measurableSet_readIndex R _ _
  cases t with
  | none =>
    have he : {W | readerTime R embed s W = none} =
        (⋃ n : ℕ, {W | readerHit R embed s W n})ᶜ := by
      ext W
      by_cases h : ∃ n, readerHit R embed s W n <;> simp [readerTime]
    rw [he]
    exact (MeasurableSet.iUnion hm).compl
  | some n =>
    have he : {W | readerTime R embed s W = some n} =
        {W | readerHit R embed s W n} ∩ ⋂ l : Fin n, {W | readerHit R embed s W l}ᶜ := by
      ext W
      simp only [mem_ofPred_eq, readerTime_eq_some, mem_inter_iff, mem_iInter, mem_compl_iff]
      exact and_congr_right fun _ => ⟨fun h l => h l l.isLt, fun h l hl => h ⟨l, hl⟩⟩
    rw [he]
    exact (hm n).inter (MeasurableSet.iInter fun l => (hm l).compl)

-- The first hit selects an unread coordinate. A fixed enumeration supplies the next unread
-- coordinate if this trace never returns to the specified set.
private def readerPick {I ι : Type*} [Fintype ι] [Nonempty ι] (R : ReadingRule I ℝ≥0)
    (lab : (n : ℕ) → (Fin n → ℝ≥0) → Bool) (typ : Bool)
    (embed : ι ↪ I) (defaultIndex : ι) (s : Finset ι) (W : I → ℝ≥0) : ι × Bool :=
  match readerTime R embed s W with
  | none => (readerFirst defaultIndex s, false)
  | some n => (Function.invFun embed (readIndex R W n), decide (lab n (readPrefix R W n) = typ))

private theorem measurable_readerPick {I ι : Type*} [Countable I] [Fintype ι] [Nonempty ι]
    [MeasurableSpace ι] (R : ReadingRule I ℝ≥0)
    (lab : (n : ℕ) → (Fin n → ℝ≥0) → Bool) (hl : ∀ n, Measurable (lab n)) (typ : Bool)
    (embed : ι ↪ I) (defaultIndex : ι) (s : Finset ι) :
    Measurable (readerPick R lab typ embed defaultIndex s) := by
  classical
  refine measurable_countable_choice (readerTime R embed s) (fun t W => match t with
    | none => (readerFirst defaultIndex s, false)
    | some n => (Function.invFun embed (readIndex R W n), decide (lab n (readPrefix R W n) = typ)))
    (measurableSet_readerTime R embed s) ?_
  intro t
  cases t with
  | none => exact measurable_const
  | some n =>
    exact (measurable_countable_choice (readIndex R · n)
      (fun i _ => Function.invFun embed i) (measurableSet_readIndex R n) fun _ =>
        measurable_const).prodMk
      ((measurable_of_countable (fun b : Bool => decide (b = typ))).comp
        ((hl n).comp (measurable_readPrefix R n)))

private theorem readerPick_mem {I ι : Type*} [Fintype ι] [Nonempty ι] (R : ReadingRule I ℝ≥0)
    (lab : (n : ℕ) → (Fin n → ℝ≥0) → Bool) (typ : Bool)
    (embed : ι ↪ I) (defaultIndex : ι) (s : Finset ι) (W : I → ℝ≥0) (hs : s.Nonempty) :
    (readerPick R lab typ embed defaultIndex s W).1 ∈ s := by
  cases h : readerTime R embed s W with
  | none => simpa only [readerPick, h] using readerFirst_mem defaultIndex hs
  | some n =>
    obtain ⟨i, hi, he⟩ := ((readerTime_eq_some R embed s W n).mp h).1
    change i ∈ s at hi
    simpa only [readerPick, h, ← he, Function.leftInverse_invFun embed.injective i] using hi

private theorem readerPick_realize {I ι : Type*} [Fintype ι] [Nonempty ι] (R : ReadingRule I ℝ≥0)
    (lab : (n : ℕ) → (Fin n → ℝ≥0) → Bool) (typ : Bool)
    (embed : ι ↪ I) (defaultIndex : ι) (s : Finset ι) (W V : I → ℝ≥0)
    (hs : s.Nonempty) (hW : Function.Surjective (readIndex R W))
    (hV : ∀ i ∉ embed '' (↑s : Set ι), V i = W i) :
    ∃ n, let p := readerPick R lab typ embed defaultIndex s V
      embed p.1 = readIndex R W n ∧ p.2 = decide (lab n (readPrefix R W n) = typ) := by
  classical
  obtain ⟨i, hi⟩ := hs
  obtain ⟨m, hm⟩ := hW (embed i)
  have he : ∃ n, readerHit R embed s W n := ⟨m, i, hi, hm.symm⟩
  let n := Nat.find he
  have hh : readerHit R embed s W n := Nat.find_spec he
  have hp (l : ℕ) (hl : l ≤ n) : readPrefix R V l = readPrefix R W l :=
    readPrefix_congr R fun j hj => hV _ (Nat.find_min he (hj.trans_le hl))
  have hind (l : ℕ) (hl : l ≤ n) : readIndex R V l = readIndex R W l :=
    congrArg (R.next l) (hp l hl)
  have ht : readerTime R embed s V = some n := by
    apply (readerTime_eq_some R embed s V n).2
    constructor
    · simpa only [readerHit, hind n le_rfl] using hh
    · intro l hl
      simpa only [readerHit, hind l hl.le] using Nat.find_min he hl
  obtain ⟨j, _, hj⟩ := hh
  refine ⟨n, ?_⟩
  simp only [readerPick, ht, hind n le_rfl, hp n le_rfl, ← hj,
    Function.leftInverse_invFun embed.injective j, and_self]

-- Reconstruct the previously selected indices from the shorter prefixes of this transcript.
private def readerRun {H I ι : Type*} [Fintype ι] [Nonempty ι] (R : ReadingRule I ℝ≥0)
    (lab : (n : ℕ) → (Fin n → ℝ≥0) → Bool) (typ : Bool) (embed : ι ↪ I)
    (defaultIndex : ι) (outside : H → I → ℝ≥0) (η : H) :
    (k : ℕ) → (Fin k → ℝ≥0) → ι × Bool
  | k, v =>
    let q : Fin k → ι := fun j =>
      (readerRun R lab typ embed defaultIndex outside η j (fun l =>
        v (Fin.castLE (le_of_lt j.isLt) l))).1
    readerPick R lab typ embed defaultIndex (readerRemaining q) (readerFill embed outside q η v)
termination_by k _ => k
decreasing_by exact j.isLt

private theorem measurable_readerRun {H I ι : Type*} [MeasurableSpace H] [Countable I]
    [Fintype ι] [Nonempty ι] [MeasurableSpace ι] [MeasurableSingletonClass ι] (R : ReadingRule I ℝ≥0)
    (lab : (n : ℕ) → (Fin n → ℝ≥0) → Bool) (hl : ∀ n, Measurable (lab n)) (typ : Bool)
    (embed : ι ↪ I) (defaultIndex : ι) (outside : H → I → ℝ≥0)
    (hm : ∀ i, Measurable (outside · i)) (k : ℕ) :
    Measurable (fun p : H × (Fin k → ℝ≥0) => readerRun R lab typ embed defaultIndex
      outside p.1 k p.2) := by
  induction k using Nat.strong_induction_on with
  | h k ih =>
    let history (p : H × (Fin k → ℝ≥0)) (j : Fin k) :=
      (readerRun R lab typ embed defaultIndex outside p.1 j (fun l =>
        p.2 (Fin.castLE (le_of_lt j.isLt) l))).1
    have hh : Measurable history := measurable_pi_iff.mpr fun j =>
      (ih j j.isLt).fst.comp (measurable_fst.prodMk (measurable_pi_iff.mpr fun l =>
        (measurable_pi_apply (Fin.castLE (le_of_lt j.isLt) l)).comp measurable_snd))
    rw [show (fun p : H × (Fin k → ℝ≥0) => readerRun R lab typ embed defaultIndex
      outside p.1 k p.2) = _ from funext fun p => readerRun.eq_1 ..]
    exact measurable_countable_choice history
      (fun q p => readerPick R lab typ embed defaultIndex (readerRemaining q)
        (readerFill embed outside q p.1 p.2))
      (fun q => hh (measurableSet_singleton q))
      (fun q => (measurable_readerPick R lab hl typ embed defaultIndex (readerRemaining q)).comp
        (measurable_readerFill embed outside hm q))

private def finiteTraceReader {H I ι : Type*} [MeasurableSpace H] [Countable I] [Fintype ι] [Nonempty ι]
    (R : ReadingRule I ℝ≥0) (lab : (n : ℕ) → (Fin n → ℝ≥0) → Bool)
    (hl : ∀ n, Measurable (lab n)) (typ : Bool) (embed : ι ↪ I) (defaultIndex : ι)
    (outside : H → I → ℝ≥0) (hm : ∀ i, Measurable (outside · i)) : ParamReadRule H ι where
  next η k v := (readerRun R lab typ embed defaultIndex outside η k v).1
  measurableSet_next k i := by
    let _ : MeasurableSpace ι := ⊤
    exact (measurable_readerRun R lab hl typ embed defaultIndex outside hm k).fst
      (measurableSet_singleton i)
  fresh η k v j hk := by
    let q : Fin k → ι := fun l =>
      (readerRun R lab typ embed defaultIndex outside η l (fun t =>
        v (Fin.castLE (le_of_lt l.isLt) t))).1
    have hf := (mem_readerRemaining q _).mp
      (readerPick_mem R lab typ embed defaultIndex (readerRemaining q)
        (readerFill embed outside q η v) (readerRemaining_nonempty q hk)) j
    rw [readerRun]
    exact Ne.symm hf
  lab η k v := (readerRun R lab typ embed defaultIndex outside η k v).2
  measurableSet_lab k := by
    let _ : MeasurableSpace ι := ⊤
    exact (measurable_readerRun R lab hl typ embed defaultIndex outside hm k).snd
      (measurableSet_singleton true)

private theorem finiteTraceReader_lab {H I ι : Type*} [MeasurableSpace H] [Countable I] [Fintype ι] [Nonempty ι]
    (R : ReadingRule I ℝ≥0) (lab : (n : ℕ) → (Fin n → ℝ≥0) → Bool)
    (hl : ∀ n, Measurable (lab n)) (typ : Bool) (embed : ι ↪ I) (defaultIndex : ι)
    (outside : H → I → ℝ≥0) (hm : ∀ i, Measurable (outside · i))
    (η : H) (W : I → ℝ≥0) (hW : Function.Surjective (readIndex R W))
    (hout : ∀ i ∉ range embed, outside η i = W i) (k : ℕ) (hk : k < Fintype.card ι) :
    let Q := finiteTraceReader R lab hl typ embed defaultIndex outside hm
    let x := W ∘ embed
    ∃ n, embed (Q.index η x k) = readIndex R W n ∧
      Q.lab η k (fun l => Q.values η x l) = decide (lab n (readPrefix R W n) = typ) := by
  dsimp only
  let Q := finiteTraceReader R lab hl typ embed defaultIndex outside hm
  let x := W ∘ embed
  let q : Fin k → ι := fun j => Q.index η x j
  let v : Fin k → ℝ≥0 := fun j => Q.values η x j
  let V := readerFill embed outside q η v
  obtain ⟨n, hn, hlab⟩ := readerPick_realize R lab typ embed defaultIndex
    (readerRemaining q) W V (readerRemaining_nonempty q hk) hW
    (fun _ hi => readerFill_eq embed outside q η v W (fun j => Q.values_eq_apply η x j) hout hi)
  have he : readerRun R lab typ embed defaultIndex outside η k v =
      readerPick R lab typ embed defaultIndex (readerRemaining q) V := by
    rw [readerRun]
    rfl
  change ∃ n, embed (readerRun R lab typ embed defaultIndex outside η k v).1 =
      readIndex R W n ∧ (readerRun R lab typ embed defaultIndex outside η k v).2 =
        decide (lab n (readPrefix R W n) = typ)
  rw [he]
  exact ⟨n, hn, hlab⟩

private def enumerationReader (H ι : Type*) [MeasurableSpace H] [Fintype ι]
    (defaultIndex : ι) (lab : Bool) : ParamReadRule H ι where
  next _ k _ := if hk : k < Fintype.card ι then (Fintype.equivFin ι).symm ⟨k, hk⟩
    else defaultIndex
  measurableSet_next _ _ := MeasurableSet.const _
  fresh _ _ _ j hk := by
    rw [dite_eq_left hk, dite_eq_left (j.isLt.trans hk)]
    exact fun h => (Nat.ne_of_gt j.isLt) (congrArg Fin.val ((Fintype.equivFin ι).symm.injective h))
  lab _ _ _ := lab
  measurableSet_lab _ := MeasurableSet.const _

private theorem enumerationReader_eligible {H ι : Type*} [MeasurableSpace H] [Fintype ι]
    (defaultIndex : ι) (lab : Bool) (η : H) (x : ι → ℝ≥0) (i : ι) :
    i ∈ (enumerationReader H ι defaultIndex lab).eligible η x ↔ lab = true := by
  let Q := enumerationReader H ι defaultIndex lab
  obtain ⟨k, hk⟩ := Q.index_surjective_fin η x i
  rw [← hk, Q.eligible_index_iff η x k.isLt]
  rfl

private theorem reader_offerTime_empty (a b : ℤ) (ω : Config 1)
    (o : Vertex 1 → ℝ) (x : Vertex 1) : offerTime a b ω ∅ o x = ⊤ := by
  simp [offerTime]

private theorem reader_edgeLabel_empty_left (a b : ℤ) (ω : Config 1)
    (oA : Vertex 1 → ℝ) (SB : Finset (Vertex 1)) (oB : Vertex 1 → ℝ) (e : Edge 1) :
    edgeLabel a b ω ∅ oA SB oB e = false := by
  classical
  simp [edgeLabel, reader_offerTime_empty]

private theorem reader_edgeLabel_empty_right {a b : ℤ} (hab : a + 2 ≤ b) (ω : Config 1)
    (SA : Finset (Vertex 1)) (hA : SA.Nonempty) (hSA : ∀ s ∈ SA, InStrip a b s)
    (oA oB : Vertex 1 → ℝ) {e : Edge 1} (he : e ∈ stripEdgeSet a b) :
    edgeLabel a b ω SA oA ∅ oB e = true := by
  classical
  have hlt (x : Vertex 1) (hx : x ∈ (e : Sym2 (Vertex 1))) :
      offerTime a b ω SA oA x < ⊤ := by
    obtain ⟨s, _, hs⟩ := exists_offerTime_eq_coe hab ω SA hA hSA oA (he.1 x hx)
    rw [hs]
    exact EReal.coe_lt_top _
  have hmin : ∃ x ∈ (e : Sym2 (Vertex 1)), ∀ y ∈ (e : Sym2 (Vertex 1)),
      offerTime a b ω SA oA x ≤ offerTime a b ω SA oA y := by
    generalize (e : Sym2 (Vertex 1)) = z
    induction z using Sym2.ind with
    | h x y =>
      simp only [Sym2.mem_iff, forall_eq_or_imp, forall_eq]
      rcases le_total (offerTime a b ω SA oA x) (offerTime a b ω SA oA y) with h | h
      · exact ⟨x, Or.inl rfl, le_rfl, h⟩
      · exact ⟨y, Or.inr rfl, h, le_rfl⟩
  obtain ⟨x, hx, hmin⟩ := hmin
  simp only [edgeLabel, decide_eq_true_eq, reader_offerTime_empty, min_eq_left le_top]
  exact ⟨x, hx, hlt x hx, hmin⟩

/-- The exterior and specified coordinates of an iid configuration have product law. -/
theorem map_specifiedEdgeFields_eq_prod (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (P : Measure (Config 1)) (hP : IsIIDWeights P F) (Sp : Finset (Edge 1)) :
    P.map (fun ω => ((fun e : {e : Edge 1 // e ∉ Sp} => ω e.1),
      (fun e : Sp => ω e.1))) =
      (Measure.infinitePi fun _ : {e : Edge 1 // e ∉ Sp} => F).prod
        (Measure.pi fun _ : Sp => F) := by
  let J : Bool → Type
    | false => {e : Edge 1 // e ∉ Sp}
    | true => Sp
  let edge : (b : Bool) × J b → Edge 1
    | ⟨false, e⟩ => e.1
    | ⟨true, e⟩ => e.1
  have he : Function.Injective edge := by
    rintro ⟨b, i⟩ ⟨c, j⟩ hij
    cases b <;> cases c
    · exact congrArg (Sigma.mk false) (Subtype.ext hij)
    · change i.1 = j.1 at hij
      exact (i.2 (hij.symm ▸ j.2)).elim
    · change i.1 = j.1 at hij
      exact (j.2 (hij ▸ i.2)).elim
    · exact congrArg (Sigma.mk true) (Subtype.ext hij)
  let fill (ω : Config 1) (i : (b : Bool) × J b) := ω (edge i)
  have hfill : Measurable fill := measurable_pi_iff.mpr fun _ => measurable_pi_apply _
  let curry := MeasurableEquiv.piCurry (fun (b : Bool) (_ : J b) => ℝ≥0)
  have hcurried : P.map (curry ∘ fill) =
      Measure.infinitePi (fun b => Measure.infinitePi (fun _ : J b => F)) := by
    rw [← Measure.map_map curry.measurable hfill, CurvatureVariance.Infra.FPP.IsIIDWeights.eq_infinitePi hP]
    change ((Measure.infinitePi fun _ : Edge 1 => F).map
      (fun ω i => ω (edge i))).map curry = _
    rw [Measure.map_infinitePi_infinitePi_of_inj he]
    exact Measure.infinitePi_map_piCurry (fun (b : Bool) (_ : J b) => F)
  let split (w : (b : Bool) → J b → ℝ≥0) := (w false, w true)
  have hsplit : Measurable split := (measurable_pi_apply false).prodMk (measurable_pi_apply true)
  change P.map (split ∘ (curry ∘ fill)) = _
  rw [← Measure.map_map hsplit (curry.measurable.comp hfill), hcurried]
  have hprod := Measure.infinitePi_map_eval_prod
    (P := fun b => Measure.infinitePi (fun _ : J b => F)) Bool.false_ne_true
  rw [Measure.infinitePi_eq_pi (ι := Sp)] at hprod
  exact hprod

/-- Predictable reading of a nonempty finite set of specified edges. -/
theorem exists_paramReadRule_edgeLabel_of_nonempty (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (h0 : F {0} < ENNReal.ofReal (bondCriticalProb 1)) (P : Measure (Config 1))
    [IsProbabilityMeasure P] (hP : IsIIDWeights P F) {a b : ℤ} (hab : a + 2 ≤ b)
    (SA SB : Finset (Vertex 1)) (hSA : ∀ s ∈ SA, InStrip a b s) (hSB : ∀ s ∈ SB, InStrip a b s)
    (oA oB : Vertex 1 → ℝ) (Sp : Finset (Edge 1)) (hne : Sp.Nonempty) (hSp : ↑Sp ⊆ stripEdgeSet a b)
    (typ : Bool) :
    ∃ R : ParamReadRule ({e : Edge 1 // e ∉ Sp} → ℝ≥0) Sp,
      ∀ᵐ ω ∂P, OfferNoTies a b ω SA oA SB oB → ∀ e : Sp,
        e ∈ R.eligible (fun e' => ω e'.1) (fun e' => ω e'.1) ↔
          edgeLabel a b ω SA oA SB oB e.1 = typ := by
  classical
  let H := {e : Edge 1 // e ∉ Sp} → ℝ≥0
  let _ : Nonempty Sp := by
    obtain ⟨i, hi⟩ := hne
    exact ⟨⟨i, hi⟩⟩
  let defaultIndex : Sp := Classical.arbitrary Sp
  by_cases hA : SA.Nonempty
  · by_cases hB : SB.Nonempty
    · obtain ⟨R, lab, hl, hTrace⟩ :=
        exists_strip_predictable_readTrace F h0 P hP hab SA SB hA hB hSA hSB oA oB
      let embed : Sp ↪ stripEdgeSet a b :=
        ⟨fun i => ⟨i.1, hSp i.2⟩, fun _ _ h => Subtype.ext (congrArg (fun i : stripEdgeSet a b => i.1) h)⟩
      let outside (η : H) (i : stripEdgeSet a b) : ℝ≥0 :=
        if hi : i.1 ∉ Sp then η ⟨i.1, hi⟩ else 0
      have hm (i : stripEdgeSet a b) : Measurable (outside · i) := by
        by_cases hi : i.1 ∉ Sp
        · simpa only [outside, dite_eq_left hi] using (measurable_pi_apply (⟨i.1, hi⟩ : {e // e ∉ Sp}))
        · simpa only [outside, dite_eq_right hi] using (measurable_const : Measurable (fun _ : H => (0 : ℝ≥0)))
      let Q := finiteTraceReader R lab hl typ embed defaultIndex outside hm
      refine ⟨Q, ?_⟩
      filter_upwards [hTrace] with ω hω hTie e
      let η : H := fun i => ω i.1
      let W := stripRestrict a b ω
      let x : Sp → ℝ≥0 := fun i => ω i.1
      have hout (i : stripEdgeSet a b) (hi : i ∉ range embed) : outside η i = W i := by
        have hn : i.1 ∉ Sp := fun h => hi ⟨⟨i.1, h⟩, Subtype.ext rfl⟩
        simp only [outside, dite_eq_left hn, η, W, stripRestrict]
      obtain ⟨k, hk⟩ := Q.index_surjective_fin η x e
      obtain ⟨n, hn, hlabel⟩ :=
        finiteTraceReader_lab R lab hl typ embed defaultIndex outside hm η W hω.1 hout k k.isLt
      change Q.lab η k (fun l => Q.values η x l) = _ at hlabel
      change embed (Q.index η x k) = _ at hn
      change Q.index η x k = e at hk
      rw [← hk, Q.eligible_index_iff η x k.isLt, hlabel, decide_eq_true_eq, hω.2 hTie n, ← hn]
      rfl
    · have hEmpty := Finset.not_nonempty_iff_eq_empty.mp hB
      refine ⟨enumerationReader H Sp defaultIndex (decide (true = typ)), ?_⟩
      filter_upwards with ω _ e
      rw [enumerationReader_eligible, decide_eq_true_eq, hEmpty,
        reader_edgeLabel_empty_right hab ω SA hA hSA oA oB (hSp e.2)]
  · have hEmpty := Finset.not_nonempty_iff_eq_empty.mp hA
    refine ⟨enumerationReader H Sp defaultIndex (decide (false = typ)), ?_⟩
    filter_upwards with ω _ e
    rw [enumerationReader_eligible, decide_eq_true_eq, hEmpty, reader_edgeLabel_empty_left]

end
end FPPLattice
