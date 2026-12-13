module

public import FPPFluctuations.Lattice.Drop.Last
public import FPPFluctuations.Lattice.Erase.Defs
public import FPPFluctuations.Lattice.Drop.Tube
public import FPPFluctuations.Frozen.Lattice.Defs.MinWeight
public import FPPFluctuations.Lattice.Convex.Defs
import FPPFluctuations.Lattice.ApGeom.Bounds
import FPPFluctuations.Lattice.Crude.Balls
import FPPFluctuations.Lattice.Crude.ContactRoute
import FPPFluctuations.Lattice.Crude.Minima
import FPPFluctuations.Lattice.Crude.Radius
import FPPFluctuations.Lattice.Dirs.Estimates
import FPPFluctuations.Lattice.Drop.Count
import FPPFluctuations.Lattice.Drop.Reader
import FPPFluctuations.Lattice.Erase.Finish
import FPPFluctuations.Lattice.Erase.Integrated
import FPPFluctuations.Lattice.Erase.RefillLaw
import FPPFluctuations.Lattice.Erase.SquarePaths
import FPPFluctuations.Lattice.StripCompare.Crossing
import FPPFluctuations.Lattice.Exploration.Offers
import FPPFluctuations.Lattice.Likelihood.Reading
import FPPFluctuations.Lattice.Likelihood.Theorem
import FPPFluctuations.Lattice.Strip.Geodesic
import FPPFluctuations.Lattice.ThmD
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Probability.ProductMeasure
public import CurvatureVariance.Statements.Percolation.BondCriticalProb

/-! Regular-contact density from last labels, predictable likelihood and square erasure. -/

public section

namespace FPPLattice

open CurvatureVariance CurvatureVariance.Infra.FPP MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal BigOperators

private def drop_split (S : Finset (Edge 1)) (ω : Config 1) :
    ({e : Edge 1 // e ∉ S} → ℝ≥0) × (S → ℝ≥0) :=
  (fun e => ω e.1, fun e => ω e.1)

private noncomputable def drop_join (S : Finset (Edge 1))
    (q : ({e : Edge 1 // e ∉ S} → ℝ≥0) × (S → ℝ≥0)) : Config 1 := by
  classical
  exact fun e => if he : e ∈ S then q.2 ⟨e, he⟩ else q.1 ⟨e, he⟩

private theorem drop_split_measurable (S : Finset (Edge 1)) : Measurable (drop_split S) :=
  (measurable_pi_iff.mpr fun _ => measurable_pi_apply _).prodMk
    (measurable_pi_iff.mpr fun _ => measurable_pi_apply _)

private theorem drop_join_measurable (S : Finset (Edge 1)) : Measurable (drop_join S) := by
  classical
  apply measurable_pi_iff.mpr
  intro e
  by_cases he : e ∈ S
  · simpa only [drop_join, dite_eq_left he, Function.comp_def] using (measurable_pi_apply (⟨e, he⟩ : S)).comp measurable_snd
  · simpa only [drop_join, dite_eq_right he, Function.comp_def] using
      (measurable_pi_apply (⟨e, he⟩ : {e : Edge 1 // e ∉ S})).comp measurable_fst

private theorem drop_join_split (S : Finset (Edge 1)) (ω : Config 1) :
    drop_join S (drop_split S ω) = ω := by
  classical
  funext e
  by_cases he : e ∈ S
  · simp only [drop_join, dite_eq_left he, drop_split]
  · simp only [drop_join, dite_eq_right he, drop_split]

private theorem drop_law_probability (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (S : Finset (Edge 1)) : IsProbabilityMeasure (apertureDropLaw F S) := by
  unfold apertureDropLaw
  infer_instance

private theorem drop_split_prod {F : Measure ℝ≥0} [IsProbabilityMeasure F]
    {P : Measure (Config 1)} [IsProbabilityMeasure P] (hP : IsIIDWeights P F)
    (S : Finset (Edge 1)) {Ω : Type} [MeasurableSpace Ω] (ν : Measure Ω) [IsProbabilityMeasure ν] :
    (P.prod ν).map (fun q => ((drop_split S q.1).1, (drop_split S q.1).2, q.2)) =
      (Measure.infinitePi fun _ : {e : Edge 1 // e ∉ S} => F).prod
        ((Measure.pi fun _ : S => F).prod ν) := by
  let ρ := Measure.infinitePi fun _ : {e : Edge 1 // e ∉ S} => F
  let μ := Measure.pi fun _ : S => F
  let assoc := (MeasurableEquiv.prodAssoc :
    ((({e : Edge 1 // e ∉ S} → ℝ≥0) × (S → ℝ≥0)) × Ω) ≃ᵐ
      ({e : Edge 1 // e ∉ S} → ℝ≥0) × (S → ℝ≥0) × Ω)
  have hspl : P.map (drop_split S) = ρ.prod μ := map_specifiedEdgeFields_eq_prod F P hP S
  change (P.prod ν).map (assoc ∘ Prod.map (drop_split S) id) = _
  rw [← Measure.map_map assoc.measurable ((drop_split_measurable S).prodMap measurable_id),
    ← Measure.map_prod_map P ν (drop_split_measurable S) measurable_id, hspl, Measure.map_id]
  exact (measurePreserving_prodAssoc ρ μ ν).map_eq

private theorem drop_likelihood_refill {F : Measure ℝ≥0} [IsProbabilityMeasure F]
    {P : Measure (Config 1)} [IsProbabilityMeasure P] (hP : IsIIDWeights P F)
    (S : Finset (Edge 1)) (Q : Set (Edge 1)) (hSQ : ↑S ⊆ Q)
    (J : Set (({e : Edge 1 // e ∉ S} → ℝ≥0) × (S → ℝ≥0) ×
      ((S → unitInterval) × (S → ℝ≥0)))) (hJ : MeasurableSet J)
    {t : ℝ≥0∞}
    (ht : ∀ η, ((Measure.pi fun _ : S => F).prod (apertureDropLaw F S))
      (Prod.mk η ⁻¹' J) ≤ t) (ω : Config 1) :
    (P.prod (apertureDropLaw F S))
      {q | ((drop_split S (apertureRefill Q ω q.1)).1,
        (drop_split S (apertureRefill Q ω q.1)).2, q.2) ∈ J} ≤ t := by
  classical
  let H := {e : Edge 1 // e ∉ S} → ℝ≥0
  let ρ : Measure H := Measure.infinitePi fun _ => F
  let ν := Measure.pi fun _ : S => F
  let law := apertureDropLaw F S
  let : IsProbabilityMeasure law := drop_law_probability F S
  let out (η : H) (e : {e : Edge 1 // e ∉ S}) := if e.1 ∈ Q then η e else ω e.1
  have hout : Measurable out := by
    refine measurable_pi_iff.mpr fun e => ?_
    by_cases he : e.1 ∈ Q
    · simpa only [out, ite_eq_left he] using measurable_pi_apply e
    · simpa only [out, ite_eq_right he] using measurable_const (a := ω e.1)
  have heq (fresh : Config 1) :
      drop_split S (apertureRefill Q ω fresh) = (out (drop_split S fresh).1, (drop_split S fresh).2) := by
    apply Prod.ext
    · funext e
      by_cases he : e.1 ∈ Q
      · simp only [out, drop_split, ite_eq_left he, apertureRefill_apply_mem _ _ _ he]
      · simp only [out, drop_split, ite_eq_right he, apertureRefill_apply_notMem _ _ _ he]
    · funext e
      exact apertureRefill_apply_mem Q ω fresh (hSQ e.2)
  let J' := (Prod.map out id) ⁻¹' J
  have hJ' : MeasurableSet J' := (hout.prodMap measurable_id) hJ
  let f (z : Config 1 × ((S → unitInterval) × (S → ℝ≥0))) :=
    ((drop_split S z.1).1, (drop_split S z.1).2, z.2)
  have hmap : (P.prod law).map f = ρ.prod (ν.prod law) := drop_split_prod hP S law
  have hfm : Measurable f :=
    (((drop_split_measurable S).comp measurable_fst).fst).prodMk
      ((((drop_split_measurable S).comp measurable_fst).snd).prodMk measurable_snd)
  have hevent : {q | ((drop_split S (apertureRefill Q ω q.1)).1,
        (drop_split S (apertureRefill Q ω q.1)).2, q.2) ∈ J} = f ⁻¹' J' := by
    ext q
    change ((drop_split S (apertureRefill Q ω q.1)).1,
        (drop_split S (apertureRefill Q ω q.1)).2, q.2) ∈ J ↔
      (out (drop_split S q.1).1, (drop_split S q.1).2, q.2) ∈ J
    rw [heq]
  rw [hevent, ← Measure.map_apply hfm hJ', hmap, Measure.prod_apply hJ']
  exact (lintegral_mono (fun η => ht (out η))).trans_eq (by simp [ρ])

private theorem drop_likelihood :
    ∃ c₀ c₁ : ℝ, 0 < c₀ ∧ 0 < c₁ ∧
      ∀ (F : Measure ℝ≥0) [IsProbabilityMeasure F]
        (P : Measure (Config 1)) [IsProbabilityMeasure P] (_hP : IsIIDWeights P F)
        (_h0 : F {0} < ENNReal.ofReal (bondCriticalProb 1))
        (K : StripCompetition) (_hN : 2 ≤ K.N) (c : ℝ)
        (_hTie : ∀ᵐ ω ∂P, OfferNoTies 0 K.N ω (K.I₁.image (vtx 0)) (fun x => K.G₁ (vtxY x))
          (K.I₂.image (vtx 0)) (fun x => K.G₂ (vtxY x) + c))
        (S : Finset (Edge 1)) (_hne : S.Nonempty) (_hS : ↑S ⊆ stripEdgeSet 0 K.N)
        (ε : ℝ) (_hε : 0 < ε) (_hε₁ : ε ≤ 1 / 2) (_hcard : (S.card : ℝ) * ε ^ 2 ≤ c₀) (typ : Bool),
        ∃ (E : Set (Config 1 × ((S → unitInterval) × (S → ℝ≥0))))
          (modify : Config 1 × ((S → unitInterval) × (S → ℝ≥0)) → Config 1),
          MeasurableSet E ∧ Measurable modify ∧
          (∀ᵐ ω ∂P, ∀ q, modify (ω, q) = K.dropConfig S ε ω c typ q) ∧
          (∀ G : Set (Config 1), MeasurableSet G →
            (P.prod (apertureDropLaw F S)) {q | modify q ∈ G ∧ q ∉ E} ≤ 2 * P G) ∧
          (∀ Q : Set (Edge 1), ↑S ⊆ Q → ∀ ω : Config 1,
            (P.prod (apertureDropLaw F S)) {q | (apertureRefill Q ω q.1, q.2) ∈ E} ≤
              ENNReal.ofReal (Real.exp (-(c₁ / ((S.card : ℝ) * ε ^ 2))))) := by
  classical
  obtain ⟨c₀, c₁, hc₀, hc₁, hlik⟩ := exists_likelihood_event
  refine ⟨c₀, c₁, hc₀, hc₁, ?_⟩
  intro F _ P _ hP h0 K hN c hTie S hne hS ε hε hε₁ hcard typ
  let H := {e : Edge 1 // e ∉ S} → ℝ≥0
  let ρ : Measure H := Measure.infinitePi fun _ => F
  let ν := Measure.pi fun _ : S => F
  let law := apertureDropLaw F S
  let : IsProbabilityMeasure law := drop_law_probability F S
  have hstart (i : ℤ) := crude_inStrip_vtx_left (by omega : 0 ≤ K.N) i
  obtain ⟨R, hR⟩ := exists_paramReadRule_edgeLabel_of_nonempty F h0 P hP
    (a := 0) (b := K.N) (by simpa only [zero_add] using hN) (K.I₁.image (vtx 0))
    (SB := K.I₂.image (vtx 0))
    (fun s hs => by obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hs; exact hstart i)
    (fun s hs => by obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hs; exact hstart i)
    (fun x => K.G₁ (vtxY x)) (fun x => K.G₂ (vtxY x) + c) S hne hS typ
  obtain ⟨J, hJ, hgood, hbad⟩ := hlik ρ F R ε hε hε₁
  rw [Fintype.card_coe] at hbad
  let f (q : Config 1 × ((S → unitInterval) × (S → ℝ≥0))) :=
    ((drop_split S q.1).1, (drop_split S q.1).2, q.2)
  let f' (q : H × (S → ℝ≥0) × ((S → unitInterval) × (S → ℝ≥0))) :=
    (q.1, R.lower ε q.1 q.2.1 q.2.2.1 q.2.2.2)
  have hfm : Measurable f :=
    (((drop_split_measurable S).comp measurable_fst).fst).prodMk
      ((((drop_split_measurable S).comp measurable_fst).snd).prodMk measurable_snd)
  have hmap : (P.prod law).map f = ρ.prod (ν.prod law) := drop_split_prod hP S law
  let modify := drop_join S ∘ f' ∘ f
  refine ⟨f ⁻¹' J, modify, hfm hJ,
    (drop_join_measurable S).comp ((measurable_fst.prodMk (R.measurable_lower ε)).comp hfm), ?_, ?_, ?_⟩
  · filter_upwards [hR, hTie] with ω hR hTie
    intro q
    funext e
    by_cases he : e ∈ S
    · have hlabel := hR hTie ⟨e, he⟩
      simp only [modify, Function.comp_apply, f, f', drop_join, dite_eq_left he, drop_split,
        ParamReadRule.lower, StripCompetition.dropConfig, hlabel]
    · simp only [modify, Function.comp_apply, f, f', drop_join, dite_eq_right he, drop_split,
        StripCompetition.dropConfig]
  · intro G hG
    let G' := drop_join S ⁻¹' G
    have hG' := drop_join_measurable S hG
    let U := (f' ⁻¹' G') ∩ Jᶜ
    have hU : MeasurableSet U := ((measurable_fst.prodMk (R.measurable_lower ε)) hG').inter hJ.compl
    change (P.prod law) (f ⁻¹' U) ≤ _
    rw [← Measure.map_apply hfm hU, hmap]
    have htarget : (ρ.prod ν) G' = P G := by
      have hspl : P.map (drop_split S) = ρ.prod ν := map_specifiedEdgeFields_eq_prod F P hP S
      rw [← hspl, Measure.map_apply (drop_split_measurable S) hG']
      exact congrArg (P : Set (Config 1) → ℝ≥0∞) (by
        ext ω
        change drop_join S (drop_split S ω) ∈ G ↔ ω ∈ G
        rw [drop_join_split])
    rw [← htarget]
    exact hgood G' hG'
  · intro Q hQ ω
    exact drop_likelihood_refill hP S Q hQ J hJ (hbad hcard) ω

private def drop_label (K : StripCompetition) (h l B A L : ℝ) (p : Vertex 1) :
    Set (ℝ × Config 1) :=
  {z | ∃ m : ℕ, (m : ℝ) ≤ A * l ∧
    K.IsLastContact z.2 z.1 m h l B (B + 10 * (A + 1)) L p}

private theorem drop_label_measurable (K : StripCompetition) (h l B A L : ℝ) (p : Vertex 1) :
    MeasurableSet (drop_label K h l B A L p) := by
  unfold drop_label
  rw [Set.ofPred_exists]
  exact MeasurableSet.iUnion fun m => (MeasurableSet.const _).inter
    (drop_measurableSet_isLastContact K m h l B (B + 10 * (A + 1)) L p)

private theorem drop_count_section (E : Vertex 1 → Set (ℝ × Config 1)) (c : ℝ) (ω : Config 1) :
    (∑' p, (E p).indicator (fun _ => (1 : ℝ≥0∞)) (c, ω)) =
      ∑' p, ({q | (c, ω) ∈ E q} : Set (Vertex 1)).indicator (fun _ => (1 : ℝ≥0∞)) p := by
  classical
  exact tsum_congr fun p => by simp only [Set.indicator, Set.mem_ofPred_eq]

private theorem drop_count_last_section (K : StripCompetition) (ω : Config 1) (c : ℝ)
    {h l B A L : ℝ} (hl : 1 ≤ l) (hA : 1 ≤ A) (hL : 1 ≤ L)
    (hdiam : ∀ (m : ℕ), (m : ℝ) ≤ A * l → ∀ p q,
      K.IsLastContact ω c m h l B (B + 10 * (A + 1)) L p →
      K.IsLastContact ω c m h l B (B + 10 * (A + 1)) L q →
      ‖point q - point p‖ ≤ L * l) :
    (∑' p, (drop_label K h l B A L p).indicator (fun _ => (1 : ℝ≥0∞)) (c, ω)) ≤
      ENNReal.ofReal ((A + 1) * (2 * L + 3) ^ 2 * l ^ 3) := by
  classical
  let J := Finset.range (⌊A * l⌋₊ + 1)
  let E (m : ℕ) : Set (Vertex 1) :=
    {p | K.IsLastContact ω c m h l B (B + 10 * (A + 1)) L p}
  have hAl : 0 ≤ A * l := by positivity
  have hc : ((J.card : ℕ) : ℝ) ≤ (A + 1) * l := by
    simp only [J, Finset.card_range, Nat.cast_add, Nat.cast_one]
    linarith only [Nat.floor_le hAl, hl]
  calc
    _ ≤ ∑' p : Vertex 1, ∑ m ∈ J, (E m).indicator (fun _ => (1 : ℝ≥0∞)) p := by
      apply ENNReal.tsum_le_tsum
      intro p
      by_cases hp : (c, ω) ∈ drop_label K h l B A L p
      · obtain ⟨m, hm, hp'⟩ := hp
        have hmem : m ∈ J := Finset.mem_range.mpr (Nat.lt_succ_of_le ((Nat.le_floor_iff hAl).mpr hm))
        rw [indicator_of_mem (show (c, ω) ∈ drop_label K h l B A L p from ⟨m, hm, hp'⟩)]
        have hle : (E m).indicator (fun _ => (1 : ℝ≥0∞)) p ≤
            ∑ n ∈ J, (E n).indicator (fun _ => (1 : ℝ≥0∞)) p :=
          Finset.single_le_sum (f := fun m => (E m).indicator (fun _ => (1 : ℝ≥0∞)) p)
            (fun _ _ => zero_le) hmem
        rwa [indicator_of_mem (show p ∈ E m from hp')] at hle
      · rw [indicator_of_notMem hp]
        exact zero_le
    _ = ∑ m ∈ J, ∑' p : Vertex 1, (E m).indicator (fun _ => (1 : ℝ≥0∞)) p := by
      have hsum (Q : Finset ℕ) :
          (∑' (p : Vertex 1), ∑ m ∈ Q, (E m).indicator (fun _ => (1 : ℝ≥0∞)) p) =
            ∑ m ∈ Q, ∑' (p : Vertex 1), (E m).indicator (fun _ => (1 : ℝ≥0∞)) p := by
        induction Q using Finset.induction_on with
        | empty => simp only [Finset.sum_empty, tsum_zero]
        | insert m Q hm ih =>
          simp only [Finset.sum_insert hm, ENNReal.tsum_add, ih]
      exact hsum J
    _ ≤ ∑ _m ∈ J, ENNReal.ofReal ((2 * L + 3) ^ 2 * l ^ 2) := by
      refine Finset.sum_le_sum fun m hm => drop_tsum_indicator_le_of_diameter
        (zero_le_one.trans hL) hl (hdiam m ?_)
      exact (Nat.le_floor_iff hAl).mp (Nat.le_of_lt_succ (Finset.mem_range.mp hm))
    _ = (J.card : ℝ≥0∞) * ENNReal.ofReal ((2 * L + 3) ^ 2 * l ^ 2) := by
      rw [Finset.sum_const, nsmul_eq_mul]
    _ ≤ _ := by
      rw [← ENNReal.ofReal_natCast, ← ENNReal.ofReal_mul (Nat.cast_nonneg _)]
      apply ENNReal.ofReal_le_ofReal
      convert mul_le_mul_of_nonneg_right hc (by positivity : 0 ≤ (2 * L + 3) ^ 2 * l ^ 2) using 1
      ring

private theorem drop_count_start_section {E : Vertex 1 → Prop} {a b : ℤ} {L l : ℝ}
    (hL : 0 ≤ L) (hl : 1 ≤ l) (he : ∀ p, E p → apertureEraseEnd a b L l p) :
    (∑' p, ({q | E q} : Set (Vertex 1)).indicator (fun _ => (1 : ℝ≥0∞)) p) ≤
      ENNReal.ofReal (2 * (2 * L + 3) ^ 2 * l ^ 2) := by
  classical
  let Q₁ := stripCompare_box (vtx 0 a) ⌈L * l⌉₊
  let Q₂ := stripCompare_box (vtx 0 b) ⌈L * l⌉₊
  have hQ (p : Vertex 1) (hp : E p) : p ∈ Q₁ ∪ Q₂ :=
    Finset.mem_union.mpr ((he p hp).imp
      (fun h => stripCompare_mem_box (h.trans (Nat.le_ceil _)))
      (fun h => stripCompare_mem_box (h.trans (Nat.le_ceil _))))
  calc
    _ ≤ ((Q₁ ∪ Q₂).card : ℝ≥0∞) := drop_tsum_indicator_le_card _ hQ
    _ ≤ (Q₁.card : ℝ≥0∞) + Q₂.card := by exact_mod_cast Finset.card_union_le Q₁ Q₂
    _ ≤ ENNReal.ofReal ((2 * L + 3) ^ 2 * l ^ 2) + ENNReal.ofReal ((2 * L + 3) ^ 2 * l ^ 2) :=
      add_le_add (drop_box_card_le _ hL hl) (drop_box_card_le _ hL hl)
    _ = _ := by rw [← ENNReal.ofReal_add (by positivity) (by positivity)]; congr 1; ring

private theorem drop_gain_payment {Ω : Type} [MeasurableSpace Ω]
    (P : Measure (Config 1)) [IsProbabilityMeasure P] (ν : Measure Ω) [IsProbabilityMeasure ν]
    (I : Set (Config 1)) (hI : MeasurableSet I) (M₀ M₁ : Set (Config 1 × Ω))
    (hM₀ : MeasurableSet M₀) (hM₁ : MeasurableSet M₁)
    (hs : ∀ᵐ ω ∂P, ω ∈ I → 1 / 2 ≤ ν (Prod.mk ω ⁻¹' M₀) + ν (Prod.mk ω ⁻¹' M₁)) :
    P I ≤ 2 * ((P.prod ν) M₀ + (P.prod ν) M₁) := by
  have h := calc
    (1 / 2 : ℝ≥0∞) * P I = ∫⁻ ω, I.indicator (fun _ => (1 / 2 : ℝ≥0∞)) ω ∂P :=
      (lintegral_indicator_const hI _).symm
    _ ≤ ∫⁻ ω, ν (Prod.mk ω ⁻¹' M₀) + ν (Prod.mk ω ⁻¹' M₁) ∂P := by
      apply lintegral_mono_ae
      filter_upwards [hs] with ω hω
      by_cases h : ω ∈ I
      · rw [indicator_of_mem h]; exact hω h
      · rw [indicator_of_notMem h]
        exact zero_le
    _ = _ := by rw [lintegral_add_left (measurable_measure_prodMk_left hM₀),
      ← Measure.prod_apply hM₀, ← Measure.prod_apply hM₁]
  have h' := mul_le_mul_right h (2 : ℝ≥0∞)
  rwa [← mul_assoc, show (2 : ℝ≥0∞) * (1 / 2) = 1 by
    rw [one_div, ENNReal.mul_inv_cancel (by norm_num) (by norm_num)], one_mul] at h'

private theorem drop_integral_split {f g₁ g₂ g₃ g₄ : ℝ → ℝ≥0∞}
    (h₁ : Measurable g₁) (h₂ : Measurable g₂) (h₃ : Measurable g₃)
    (h : ∀ᵐ c : ℝ, f c ≤ g₁ c + g₂ c + g₃ c + g₄ c) :
    (∫⁻ c, f c) ≤ (∫⁻ c, g₁ c) + (∫⁻ c, g₂ c) + (∫⁻ c, g₃ c) + ∫⁻ c, g₄ c := by
  refine (lintegral_mono_ae h).trans_eq ?_
  rw [lintegral_add_left (f := fun c => g₁ c + g₂ c + g₃ c) ((h₁.add h₂).add h₃),
    lintegral_add_left (f := fun c => g₁ c + g₂ c) (h₁.add h₂), lintegral_add_left h₁]

private theorem drop_pay_both_types {Ω : Type} [MeasurableSpace Ω]
    (P : Measure (Config 1)) [IsProbabilityMeasure P] (ν : Measure Ω) [IsProbabilityMeasure ν]
    {I G : Set (Config 1)} (hI : MeasurableSet I) (hG : MeasurableSet G)
    (modified : Bool → Config 1 → Ω → Config 1) {β J : ℝ≥0∞}
    (hs : ∀ᵐ ω ∂P, ω ∈ I → ∃ typ, 1 / 2 ≤ ν {q | modified typ ω q ∈ G})
    (hlik : ∀ typ : Bool, ∃ (E : Set (Config 1 × Ω)) (f : Config 1 × Ω → Config 1),
      Measurable f ∧ (∀ᵐ ω ∂P, ∀ q, f (ω, q) = modified typ ω q) ∧
      (P.prod ν) {q | f q ∈ G ∧ q ∉ E} ≤ 2 * P G ∧
      (P.prod ν) {q | q.1 ∈ I ∧ q ∈ E} ≤ 2 * β * J) :
    P I ≤ 8 * P G + 8 * β * J := by
  obtain ⟨E₀, f₀, hf₀, hmod₀, hgood₀, hbad₀⟩ := hlik false
  obtain ⟨E₁, f₁, hf₁, hmod₁, hgood₁, hbad₁⟩ := hlik true
  let M₀ : Set (Config 1 × Ω) := {q | q.1 ∈ I ∧ f₀ q ∈ G}
  let M₁ : Set (Config 1 × Ω) := {q | q.1 ∈ I ∧ f₁ q ∈ G}
  have hg (f : Config 1 × Ω → Config 1) (E : Set (Config 1 × Ω))
      (hgood : (P.prod ν) {q | f q ∈ G ∧ q ∉ E} ≤ 2 * P G)
      (hbad : (P.prod ν) {q | q.1 ∈ I ∧ q ∈ E} ≤ 2 * β * J) :
      (P.prod ν) {q | q.1 ∈ I ∧ f q ∈ G} ≤ 2 * P G + 2 * β * J := by
    refine ((measure_mono (t := {q | f q ∈ G ∧ q ∉ E} ∪ {q | q.1 ∈ I ∧ q ∈ E}) ?_).trans
      (measure_union_le _ _)).trans (add_le_add hgood hbad)
    intro q hq
    by_cases h : q ∈ E
    · exact Or.inr ⟨hq.1, h⟩
    · exact Or.inl ⟨hq.2, h⟩
  have hp := drop_gain_payment P ν I hI M₀ M₁ ((measurable_fst hI).inter (hf₀ hG))
    ((measurable_fst hI).inter (hf₁ hG)) (by
      filter_upwards [hs, hmod₀, hmod₁] with ω hs hmod₀ hmod₁
      intro hω
      obtain ⟨typ, htyp⟩ := hs hω
      cases typ
      · exact le_add_of_le_left (htyp.trans (measure_mono (fun q hq =>
          ⟨hω, (hmod₀ q).symm ▸ hq⟩)))
      · exact le_add_of_le_right (htyp.trans (measure_mono (fun q hq =>
          ⟨hω, (hmod₁ q).symm ▸ hq⟩))))
  refine hp.trans ((mul_le_mul_right (add_le_add (hg f₀ E₀ hgood₀ hbad₀)
    (hg f₁ E₁ hgood₁ hbad₁)) _).trans_eq ?_)
  ring

private theorem drop_tube_inside {N : ℤ} {p : Vertex 1} {t₀ η L l Cs R : ℝ}
    (hp : InStrip 0 N p) (hgap : 4 * l ≤ ((N - p.1 : ℤ) : ℝ)) (hl : 0 < l)
    (hwidth : L * l ^ (1 - η) < l / 2) (hR : 3 * l ≤ Cs * R) :
    (↑(apertureDropTube N p t₀ η L l) : Set (Edge 1)) ⊆ stripEdgeSet 0 N ∧
      (↑(apertureDropTube N p t₀ η L l) : Set (Edge 1)) ⊆ apertureTestEdges Cs p R := by
  constructor
  · intro e he
    have H := mem_apertureDropTube.mp he
    refine ⟨fun x hx => (H x hx).1, ?_⟩
    rintro ⟨j, hj, hj'⟩
    obtain ⟨x, hx⟩ : ∃ x, x ∈ (e : Sym2 (Vertex 1)) := by
      generalize (e : Sym2 (Vertex 1)) = s
      induction s using Sym2.ind with
      | h x y => exact ⟨x, Sym2.mem_mk_left _ _⟩
    obtain ⟨_, hforward, hlow, hupp, hw⟩ := H x hx
    rcases (show j = 0 ∨ j = N from hj) with rfl | rfl
    · have hxp : x.1 = p.1 := by have := hp.1; have := hj' x hx; omega
      have hnorm := erase_point_dist_le_coordinates p x
      simp only [hxp, sub_self, Int.cast_zero, abs_zero, zero_add, Int.cast_sub] at hnorm
      change ‖point x - point p‖ ≤ |(vtxY x : ℝ) - vtxY p| at hnorm
      rw [hxp, sub_self, mul_zero, sub_zero] at hw
      linarith only [hnorm, hlow, hw, hwidth]
    · have hxnorm := stripCompare_abs_fst_le_norm (point x - point p)
      change |(x.1 : ℝ) - p.1| ≤ _ at hxnorm
      rw [hj' x hx, abs_of_nonneg (by exact_mod_cast sub_nonneg.mpr hp.2)] at hxnorm
      push_cast at hgap
      linarith only [hxnorm, hgap, hupp, hl]
  · intro e he z hz
    have h := (mem_apertureDropTube.mp he z hz).2.2.2.1
    have hf := (stripCompare_abs_fst_le_norm (point z - point p)).trans (h.trans hR)
    have hs := (stripCompare_abs_snd_le_norm (point z - point p)).trans (h.trans hR)
    change |(z.1 : ℝ) - p.1| ≤ Cs * R at hf
    change |(z.2 0 : ℝ) - p.2 0| ≤ Cs * R at hs
    exact ⟨by simpa only [Int.cast_sub] using hf, by simpa only [Int.cast_sub] using hs⟩

private theorem drop_tube_scale_arithmetic {h B η : ℝ} (hh : 0 < h) :
    (h ^ B) ^ (2 - η) * (h ^ 2 / h ^ B) ^ 2 = h ^ (-(B * η - 4)) := by
  have he : h ^ 2 / h ^ B = h ^ ((2 : ℝ) - B) := by
    rw [Real.rpow_sub hh, Real.rpow_two]
  rw [← Real.rpow_mul hh.le, he, ← Real.rpow_two (h ^ ((2 : ℝ) - B)),
    ← Real.rpow_mul hh.le, ← Real.rpow_add hh]
  congr 1
  ring

private theorem drop_offer_gap {g : ℤ → ℝ} {a s k U : ℝ}
    (hs : |s| + a ≤ U - k)
    (hg : ∀ i j : ℤ, |(g i - s * i) - (g j - s * j)| ≤ a * |(i : ℝ) - j|) :
    ∀ i j : ℤ, |g i - g j| ≤ (U - k) * |(i : ℝ) - j| := by
  intro i j
  rw [show g i - g j = ((g i - s * i) - (g j - s * j)) + s * ((i : ℝ) - j) by ring]
  refine (abs_add_le _ _).trans ((add_le_add (hg i j) (abs_mul s _).le).trans ?_)
  rw [← add_mul, add_comm a]
  exact mul_le_mul_of_nonneg_right hs (abs_nonneg _)

private theorem drop_integrate_density (K : StripCompetition) (P : Measure (Config 1))
    [IsProbabilityMeasure P] (μ : PtNorm 1) (v : ℝ≥0) (θ aS C c₁ Cs : ℝ)
    {a b : ℤ} {h l B A L Ls Lt U : ℝ} (hh : 1 ≤ h) (hhl : h ≤ l)
    (hA : 1 ≤ A) (hL : 1 ≤ L) (hLs : 1 ≤ Ls) (hLt : 1 ≤ Lt)
    (hfin : ∀ᵐ ω ∂P, ∃ a b : ℝ, famMin K.N ω K.I₁ K.G₁ K.F = (a : EReal) ∧
      famMin K.N ω K.I₂ K.G₂ K.F = (b : EReal))
    (hgeom : ∀ᵐ ω ∂P,
      (∀ (c : ℝ) (m : ℕ), (m : ℝ) ≤ A * l → ∀ p q,
        K.IsLastContact ω c m h l B (B + 10 * (A + 1)) L p →
        K.IsLastContact ω c m h l B (B + 10 * (A + 1)) L q →
        ‖point q - point p‖ ≤ L * l) ∧
      (∀ (c : ℝ) (p q : Vertex 1), K.IsContact ω c h p → K.IsContact ω c h q →
        RegAbove μ v θ aS C c₁ Cs K.N p l ω → RegAbove μ v θ aS C c₁ Cs K.N q l ω →
        ((K.N - p.1 : ℤ) : ℝ) ≤ 4 * l → ((K.N - q.1 : ℤ) : ℝ) ≤ 4 * l →
        ‖point q - point p‖ ≤ Lt * l))
    {β : ℝ≥0∞}
    (hpay : ∀ᵐ c : ℝ, ∀ p : Vertex 1, 4 * l ≤ ((K.N - p.1 : ℤ) : ℝ) →
      ¬ apertureEraseEnd a b Ls l p →
      P {ω | K.IsContact ω c h p ∧ RegAbove μ v θ aS C c₁ Cs K.N p l ω} ≤
        8 * P (Prod.mk c ⁻¹' drop_label K h l B A L p) +
          8 * β * P {ω | K.IsContact ω c U p}) :
    (∫⁻ c : ℝ, ∑' p : Vertex 1, P {ω | K.IsContact ω c h p ∧
        RegAbove μ v θ aS C c₁ Cs K.N p l ω}) ≤
      ENNReal.ofReal ((6 * (2 * Lt + 3) ^ 2 + 12 * (2 * Ls + 3) ^ 2 +
        48 * (A + 1) ^ 2 * (2 * L + 3) ^ 2) * l ^ 4) + 8 * β * K.contactMass P U := by
  let E (p : Vertex 1) : Set (ℝ × Config 1) :=
    {z | K.IsContact z.2 z.1 h p ∧ RegAbove μ v θ aS C c₁ Cs K.N p l z.2}
  let T (p : Vertex 1) : Set (ℝ × Config 1) :=
    {z | z ∈ E p ∧ ((K.N - p.1 : ℤ) : ℝ) ≤ 4 * l}
  let S (p : Vertex 1) : Set (ℝ × Config 1) := {z | z ∈ E p ∧ apertureEraseEnd a b Ls l p}
  let G := drop_label K h l B A L
  let mass (E' : Vertex 1 → Set (ℝ × Config 1)) (c : ℝ) := ∑' p, P (Prod.mk c ⁻¹' E' p)
  have hE (p : Vertex 1) : MeasurableSet (E p) := (K.crude_measurableSet_isContact h p).inter
    (measurable_snd (measurableSet_erase_regAbove μ v θ aS C c₁ Cs K.N p l))
  have hT (p : Vertex 1) : MeasurableSet (T p) := (hE p).inter (MeasurableSet.const _)
  have hS (p : Vertex 1) : MeasurableSet (S p) := (hE p).inter (MeasurableSet.const _)
  have hG := drop_label_measurable K h l B A L
  have hm (E' : Vertex 1 → Set (ℝ × Config 1)) (he : ∀ p, MeasurableSet (E' p)) :
      Measurable (mass E') :=
    Measurable.tsum fun p => measurable_measure_prodMk_left (he p)
  have hl := hh.trans hhl
  have hterm := drop_lintegral_count_le K P (zero_le_one.trans hh) T hT
    (fun p z hz => (hz.1 : z ∈ E p).1) hfin (ENNReal.ofReal ((2 * Lt + 3) ^ 2 * l ^ 2)) (by
      filter_upwards [hgeom] with ω hω c
      rw [drop_count_section T c ω]
      apply drop_tsum_indicator_le_of_diameter (zero_le_one.trans hLt) hl
      intro p q hp hq
      have hp' : (c, ω) ∈ T p := hp
      have hq' : (c, ω) ∈ T q := hq
      exact hω.2 c p q hp'.1.1 hq'.1.1 hp'.1.2 hq'.1.2 hp'.2 hq'.2)
  have hstart := drop_lintegral_count_le K P (zero_le_one.trans hh) S hS
    (fun p z hz => (hz.1 : z ∈ E p).1) hfin (ENNReal.ofReal (2 * (2 * Ls + 3) ^ 2 * l ^ 2)) (by
      apply ae_of_all
      intro ω c
      rw [drop_count_section S c ω]
      exact drop_count_start_section (zero_le_one.trans hLs) hl
        (fun p hp => (show (c, ω) ∈ S p from hp).2))
  have hlast := drop_lintegral_count_le K P (H := (A + 1) * l) (by positivity) G hG
    (by
      rintro p z ⟨m, hm, hz⟩
      exact hz.1.isContact (by linarith only [hm, hl]) (by nlinarith only [hhl, hA, hl]))
    hfin (ENNReal.ofReal ((A + 1) * (2 * L + 3) ^ 2 * l ^ 3)) (by
      filter_upwards [hgeom] with ω hω c
      exact drop_count_last_section K ω c hl hA hL (hω.1 c))
  let J (c : ℝ) := ∑' p, P {ω | K.IsContact ω c U p}
  have hpoint : ∀ᵐ c : ℝ, mass E c ≤ mass T c + mass S c + 8 * mass G c + 8 * β * J c := by
    filter_upwards [hpay] with c hc
    dsimp only [mass, J]
    rw [← ENNReal.tsum_mul_left, ← ENNReal.tsum_mul_left, ← ENNReal.tsum_add,
      ← ENNReal.tsum_add, ← ENNReal.tsum_add]
    apply ENNReal.tsum_le_tsum
    intro p
    by_cases ht : ((K.N - p.1 : ℤ) : ℝ) ≤ 4 * l
    · have heq : T p = E p := by ext z; exact ⟨fun hz => hz.1, fun hz => ⟨hz, ht⟩⟩
      rw [heq]
      exact le_self_add.trans le_self_add |>.trans le_self_add
    by_cases hs : apertureEraseEnd a b Ls l p
    · have heq : S p = E p := by ext z; exact ⟨fun hz => hz.1, fun hz => ⟨hz, hs⟩⟩
      rw [heq]
      exact le_add_self.trans le_self_add |>.trans le_self_add
    · exact (hc p (le_of_not_ge ht) hs).trans (by
        rw [add_assoc]
        exact le_add_self)
  have hi := drop_integral_split (hm T hT) (hm S hS) (measurable_const.mul (hm G hG)) hpoint
  change (∫⁻ c, mass E c) ≤ (∫⁻ c, mass T c) + (∫⁻ c, mass S c) +
    (∫⁻ c, (8 : ℝ≥0∞) * mass G c) + ∫⁻ c, 8 * β * J c at hi
  have hJ : Measurable J := Measurable.tsum fun p =>
    measurable_measure_prodMk_left (K.crude_measurableSet_isContact U p)
  rw [lintegral_const_mul 8 (hm G hG), lintegral_const_mul (8 * β) hJ] at hi
  refine hi.trans (add_le_add_left (add_le_add (add_le_add hterm hstart) (mul_le_mul_right hlast _)) _)
    |>.trans ?_
  apply add_le_add_left
  rw [← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_mul (by positivity),
    ← ENNReal.ofReal_mul (by positivity), show (8 : ℝ≥0∞) = ENNReal.ofReal (8 : ℝ) by exact (ENNReal.ofReal_natCast 8).symm,
    ← ENNReal.ofReal_mul (by norm_num : (0 : ℝ) ≤ 8),
    ← ENNReal.ofReal_add (by positivity) (by positivity), ← ENNReal.ofReal_add (by positivity) (by positivity)]
  apply ENNReal.ofReal_le_ofReal
  have h₃ : l ^ 3 ≤ l ^ 4 := by
    exact pow_le_pow_right₀ hl (by decide : (3 : ℕ) ≤ 4)
  have ht := mul_le_mul_of_nonneg_left hhl (by positivity : 0 ≤ 6 * (2 * Lt + 3) ^ 2 * l ^ 2)
  have hs := mul_le_mul_of_nonneg_left hhl (by positivity : 0 ≤ 12 * (2 * Ls + 3) ^ 2 * l ^ 2)
  nlinarith only [ht, hs,
    mul_le_mul_of_nonneg_left h₃ (by positivity : 0 ≤ 6 * (2 * Lt + 3) ^ 2 + 12 * (2 * Ls + 3) ^ 2)]


/-- The integrated density of regular contacts, conditional on the aperture drop gain. -/
theorem exists_lintegral_regular_contacts_le_of_bounds_of_inputs
    (h_exists_apertureDrop_gain_of_bounds : ∀ (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (_hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (_hzero : F {0} < ENNReal.ofReal (bondCriticalProb 1)) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (_hP : IsIIDWeights P F) (μ : PtNorm 1) (_hμ : IsTimeConstant P μ) (t₀ : ℝ) (_ht₀ : |t₀| ≤ 1)
    (d₀ D₀ b₀ δ r : ℝ) (_hd₀ : 0 < d₀) (_hD₀ : 0 < D₀) (_hδ : 1 / 2 < δ) (_hδ₁ : δ ≤ 1) (_hr : 0 < r)
    (_hG : ∀ v : ℝ, |v| ≤ r →
      d₀ * v ^ 2 ≤ slopeCost μ (t₀ + v) - slopeCost μ t₀ - b₀ * v ∧
        slopeCost μ (t₀ + v) - slopeCost μ t₀ - b₀ * v ≤ D₀ * |v| ^ (1 + δ))
    (α : ℝ) (_hα : 0 < α) (v : ℝ≥0) (_hv : minWeight F < v) (θ aS C c₁ Cs : ℝ)
    (_hθ : 0 < θ) (_haS : 1 / 2 < aS) (_haS₁ : aS < 0.6) (_haSδ : aS < δ)
    (_hC : 0 < C) (_hc₁ : 0 < c₁) (_hCs : 0 < Cs),
    ∃ B η L A N₀ h₀ : ℝ, 0 < η ∧ η < 1 / 10 ∧ 10 / η < B ∧ 1 ≤ L ∧ 1 ≤ A ∧
      2 ≤ N₀ ∧ 1 ≤ h₀ ∧
      ∀ (K : StripCompetition), N₀ ≤ K.N → K.I₁.Nonempty → K.I₂.Nonempty →
      (∀ i j : ℤ, |(K.F i + b₀ * i) - (K.F j + b₀ * j)| ≤ (K.N : ℝ) ^ (-α) * |(i : ℝ) - j|) →
      ∀ (h c : ℝ) (p : Vertex 1), h₀ ≤ h → let l := h ^ B
      4 * l ≤ ((K.N - p.1 : ℤ) : ℝ) →
      let S := apertureDropTube K.N p t₀ η L l
      let ε := h ^ 2 / l
      ∀ᵐ ω ∂P, K.IsContact ω c h p → RegAbove μ v θ aS C c₁ Cs K.N p l ω →
        S.Nonempty ∧
        (∀ typ q, let ω' := K.dropConfig S ε ω c typ q
          K.D ω' c p = K.D ω c p ∧ K.HasStrictWitnesses ω' c h p ∧
          K.U ω' c ≤ K.U ω c ∧ K.U ω c ≤ K.U ω' c + ((A * l : ℝ) : EReal) ∧
          (∀ x y : Vertex 1, InStrip 0 K.N x → InStrip 0 K.N y →
            stripTime 0 K.N ω x y ≤ stripTime 0 K.N ω' x y + ENNReal.ofReal (A * l))) ∧
        ∃ typ : Bool, 1 / 2 ≤ apertureDropLaw F S {q |
          let ω' := K.dropConfig S ε ω c typ q
          K.D ω' c p + K.V ω' p ≤ K.U ω c - ((20 * h : ℝ) : EReal)})
    (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hzero : F {0} < ENNReal.ofReal (bondCriticalProb 1)) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) (t₀ : ℝ) (ht₀ : |t₀| ≤ 1)
    (d₀ D₀ b₀ δ r : ℝ) (hd₀ : 0 < d₀) (hD₀ : 0 < D₀) (hδ : 1 / 2 < δ) (hδ₁ : δ ≤ 1) (hr : 0 < r)
    (hG : ∀ v : ℝ, |v| ≤ r →
      d₀ * v ^ 2 ≤ slopeCost μ (t₀ + v) - slopeCost μ t₀ - b₀ * v ∧
        slopeCost μ (t₀ + v) - slopeCost μ t₀ - b₀ * v ≤ D₀ * |v| ^ (1 + δ))
    (α : ℝ) (hα : 0 < α) (v : ℝ≥0) (hv : minWeight F < v) (θ aS C c₁ Cs : ℝ)
    (hθ : 0 < θ) (haS : 1 / 2 < aS) (haS₁ : aS < 0.6) (haSδ : aS < δ)
    (hC : 0 < C) (hc₁ : 0 < c₁) (hCs : 0 < Cs) :
    ∃ B A c ξ N₀ h₀ : ℝ, 1 < B ∧ 1 ≤ A ∧ 0 < c ∧ 0 < ξ ∧ 2 ≤ N₀ ∧ 1 ≤ h₀ ∧
      ∀ (K : StripCompetition) (a b : ℤ), N₀ ≤ K.N → ApertureOrderedStarts K a b →
      (∀ i j : ℤ, |(K.G₁ i - b₀ * i) - (K.G₁ j - b₀ * j)| ≤ (K.N : ℝ) ^ (-α) * |(i : ℝ) - j|) →
      (∀ i j : ℤ, |(K.G₂ i - b₀ * i) - (K.G₂ j - b₀ * j)| ≤ (K.N : ℝ) ^ (-α) * |(i : ℝ) - j|) →
      (∀ i j : ℤ, |(K.F i + b₀ * i) - (K.F j + b₀ * j)| ≤ (K.N : ℝ) ^ (-α) * |(i : ℝ) - j|) →
      ∀ h : ℝ, h₀ ≤ h → let l := h ^ B
        (∫⁻ lag : ℝ, ∑' p : Vertex 1, P {ω | K.IsContact ω lag h p ∧
            RegAbove μ v θ aS C c₁ Cs K.N p l ω}) ≤
          ENNReal.ofReal (A * l ^ 4) + ENNReal.ofReal (A * Real.exp (-(c * h ^ ξ))) *
            (ENNReal.ofReal (l ^ 3) + K.contactMass P (A * l)) := by
  classical
  have h0 := hzero
  obtain ⟨B, η, Ltube, Ag, Ng, hg₀, hη, hη', hB, hLtube, hAg, hNg, hhg₀, hgain⟩ :=
    h_exists_apertureDrop_gain_of_bounds F hexp hzero P hP μ hμ t₀ ht₀ d₀ D₀ b₀ δ r
      hd₀ hD₀ hδ hδ₁ hr hG α hα v hv θ aS C c₁ Cs hθ haS haS₁ haSδ hC hc₁ hCs
  have hBη : 10 < B * η := (div_lt_iff₀ hη).mp hB
  have hB₂ : 2 < B := by
    refine (lt_div_iff₀ hη).mpr ?_ |>.trans hB
    linarith only [hη']
  let ξ := B * η - 4
  have hξ : 0 < ξ := by dsimp [ξ]; linarith only [hBη]
  obtain ⟨M, hM, htubeCard⟩ := exists_card_apertureDropTube_le η Ltube hη
    (by linarith only [hη']) (zero_lt_one.trans_le hLtube)
  obtain ⟨k₀, k₁, hk₀, hk₁, hlik⟩ := drop_likelihood
  let c₀ := k₁ / M
  have hc₀ : 0 < c₀ := div_pos hk₁ hM
  have hstrict := abs_lt_norm_e2_of_bounds μ t₀ d₀ D₀ b₀ δ r hd₀ hD₀ hδ hδ₁ hr hG
  let κ := (μ.1 (pt2 0 1) - |b₀|) / 2
  have hκ : 0 < κ := half_pos (sub_pos.mpr hstrict)
  obtain ⟨Ne, hNe⟩ := eventually_atTop.mp
    ((tendsto_rpow_neg_atTop hα).eventually_lt_const hκ)
  obtain ⟨Be, Le, Re, hBe, hLe, hRe, herase⟩ :=
    exists_measure_apertureErase_le F hexp hzero P hP μ hμ κ hκ v θ aS C c₁ Cs hθ haS haS₁ hC hc₁ hCs
  obtain ⟨Bl, Ll, ll, hBl, hLl, hll, hlast⟩ :=
    exists_isLastContact_of_apertureDrop_gain F hexp hzero P hP μ hμ κ hκ v θ aS C c₁ Cs Ag
      hθ haS haS₁ hC hc₁ hCs hAg
  obtain ⟨Lt, lt, hLt, hlt, hterminal⟩ :=
    exists_drop_terminal_diameter μ κ hκ v θ aS C c₁ Cs hθ haS haS₁ hC hc₁ hCs
  let N₀ := max Ng Ne
  let D := 4 * max 1 (3 / Cs)
  let Ls := Le * D
  let A := max (max 8 (Be * D))
    (6 * (2 * Lt + 3) ^ 2 + 12 * (2 * Ls + 3) ^ 2 + 48 * (Ag + 1) ^ 2 * (2 * Ll + 3) ^ 2)
  have hD : 1 ≤ D := by dsimp only [D]; linarith only [le_max_left (1 : ℝ) (3 / Cs)]
  have hLs : 1 ≤ Ls := one_le_mul_of_one_le_of_one_le hLe hD
  have hA₈ : 8 ≤ A := (le_max_left _ _).trans (le_max_left _ _)
  have hA : 1 ≤ A := (by norm_num : (1 : ℝ) ≤ 8).trans hA₈
  have hB₀ : 0 < B := by linarith only [hB₂]
  have hev₁ := (tendsto_rpow_atTop hB₀).eventually_ge_atTop (max ll (max lt Re))
  have hev₂ : ∀ᶠ h : ℝ in atTop, Ltube * h ^ (-(B * η)) < 1 / 2 := by
    have H := (tendsto_rpow_neg_atTop (mul_pos hB₀ hη)).const_mul Ltube
    rw [mul_zero] at H
    exact H.eventually_lt_const (by norm_num)
  have hev₃ : ∀ᶠ h : ℝ in atTop, M * h ^ (-ξ) < k₀ := by
    have H := (tendsto_rpow_neg_atTop hξ).const_mul M
    rw [mul_zero] at H
    exact H.eventually_lt_const hk₀
  have hev₄ := (tendsto_rpow_neg_atTop (sub_pos.mpr hB₂)).eventually_lt_const
    (by norm_num : (0 : ℝ) < 1 / 2)
  obtain ⟨h₁, hlarge⟩ := eventually_atTop.mp (hev₁.and (hev₂.and (hev₃.and hev₄)))
  let h₀ := max hg₀ h₁
  refine ⟨B, A, c₀, ξ, N₀, h₀, by linarith only [hB₂], hA, hc₀, hξ,
    hNg.trans (le_max_left _ _), hhg₀.trans (le_max_left _ _), ?_⟩
  intro K a b hKN hstarts hG₁ hG₂ hF h hh₀ l
  have hNreal : (2 : ℝ) ≤ (K.N : ℝ) := hNg.trans ((le_max_left Ng Ne).trans hKN)
  have hN : 2 ≤ K.N := by exact_mod_cast hNreal
  obtain ⟨hI₁, hI₂⟩ := apertureOrderedStarts_nonempty hstarts
  have hsmall := hNe _ ((le_max_right _ _).trans hKN)
  have hFgap : ∀ i j : ℤ, |K.F i - K.F j| ≤ (μ.1 (pt2 0 1) - κ) * |(i : ℝ) - j| :=
    drop_offer_gap (U := μ.1 (pt2 0 1)) (k := κ) (a := (K.N : ℝ) ^ (-α)) (s := -b₀) (by rw [abs_neg]; dsimp only [κ] at hsmall ⊢; linarith only [hsmall])
      (by simpa only [neg_mul, sub_neg_eq_add] using hF)
  have hgap : |b₀| + (K.N : ℝ) ^ (-α) ≤ μ.1 (pt2 0 1) - κ := by
    dsimp only [κ] at hsmall ⊢
    linarith only [hsmall]
  have hg₁ := drop_offer_gap hgap hG₁
  have hg₂ := drop_offer_gap hgap hG₂
  have hhg := (le_max_left _ _).trans hh₀
  have hh := hhg₀.trans hhg
  have hhpos := zero_lt_one.trans_le hh
  have hhl : h ≤ l := by
    change h ≤ h ^ B
    calc
      h = h ^ (1 : ℝ) := (Real.rpow_one h).symm
      _ ≤ h ^ B := Real.rpow_le_rpow_of_exponent_le hh (by linarith only [hB₂])
  have hl := hh.trans hhl
  have hlpos := zero_lt_one.trans_le hl
  obtain ⟨hlmin, hwidth₀, hcard₀, hε₀⟩ := hlarge h ((le_max_right _ _).trans hh₀)
  have hlLast : ll ≤ l := (le_max_left _ _).trans hlmin
  have hlTerminal : lt ≤ l := le_trans (le_max_of_le_right (le_max_left _ _)) hlmin
  have hlErase : Re ≤ l := le_trans (le_max_of_le_right (le_max_right _ _)) hlmin
  let ε := h ^ 2 / l
  have hε : 0 < ε := div_pos (sq_pos_of_pos hhpos) hlpos
  have hε₁ : ε ≤ 1 / 2 := by
    dsimp only [ε, l]
    rw [← Real.rpow_two h, ← Real.rpow_sub hhpos, ← neg_sub]
    exact hε₀.le
  have hwidth : Ltube * l ^ (1 - η) < l / 2 := by
    have hlη : l ^ (-η) = h ^ (-(B * η)) := by
      dsimp only [l]
      rw [← Real.rpow_mul hhpos.le, mul_neg]
    rw [show 1 - η = 1 + (-η) by ring, Real.rpow_add hlpos, Real.rpow_one, hlη]
    nlinarith only [mul_lt_mul_of_pos_left hwidth₀ hlpos]
  obtain ⟨d, hR₁, hR₂⟩ := dirs_exists_dyadic
    (one_le_mul_of_one_le_of_one_le (le_max_left (1 : ℝ) (3 / Cs)) hl)
  let R : ℝ := (2 : ℝ) ^ d
  have hlR : l ≤ R := (le_mul_of_one_le_left hlpos.le (le_max_left _ _)).trans hR₁
  have hRD : R ≤ D * l := hR₂.trans_eq (by dsimp only [D]; ring)
  have hRCs : 3 * l ≤ Cs * R := by
    have h := mul_le_mul_of_nonneg_left
      ((mul_le_mul_of_nonneg_right (le_max_right (1 : ℝ) (3 / Cs)) hlpos.le).trans hR₁) hCs.le
    rwa [← mul_assoc, mul_comm Cs, div_mul_cancel₀ _ hCs.ne'] at h
  have hU : Be * R ≤ A * l :=
    (mul_le_mul_of_nonneg_left hRD (zero_le_one.trans hBe)).trans
      (by
        rw [← mul_assoc]
        exact mul_le_mul_of_nonneg_right ((le_max_right _ _).trans (le_max_left _ _)) hlpos.le)
  let β := ENNReal.ofReal (Real.exp (-(c₀ * h ^ ξ)))
  have hfin : ∀ᵐ ω ∂P, ∃ a b : ℝ, famMin K.N ω K.I₁ K.G₁ K.F = (a : EReal) ∧
      famMin K.N ω K.I₂ K.G₂ K.F = (b : EReal) := by
    filter_upwards [ae_exists_famMin_eq_of_vertical_gap F hexp hzero P hP μ hμ κ hκ] with ω hw
    obtain ⟨_, _, _, _, _, _, h₁⟩ := hw K.N hN K.I₁ hI₁ K.G₁ K.F hFgap
    obtain ⟨_, _, _, _, _, _, h₂⟩ := hw K.N hN K.I₂ hI₂ K.G₂ K.F hFgap
    exact ⟨_, _, h₁, h₂⟩
  have hgeo (ω : Config 1)
      (hg : ∀ a b : ℤ, a + 2 ≤ b → ∀ u v : Vertex 1, InStrip a b u → InStrip a b v →
        ∃ p : (latticeGraph 1).Walk u v, IsStripWalk a b p ∧ p.IsPath ∧
          (walkCost ω p : ℝ≥0∞) = stripTime a b ω u v) :=
    hg 0 K.N (by simpa only [zero_add] using hN)
  have htermAe := ae_exists_termCost_eq_of_vertical_gap F hexp hzero P hP μ hμ κ hκ
  have hgeoAe := ae_exists_isStripWalk_isPath_walkCost_eq_stripTime F h0 P hP
  have hballs := ae_finite_stripBall F hexp hzero P hP
  have hgeom : ∀ᵐ ω ∂P,
      (∀ (c : ℝ) (m : ℕ), (m : ℝ) ≤ Ag * l → ∀ p q,
        K.IsLastContact ω c m h l Bl (Bl + 10 * (Ag + 1)) Ll p →
        K.IsLastContact ω c m h l Bl (Bl + 10 * (Ag + 1)) Ll q →
        ‖point q - point p‖ ≤ Ll * l) ∧
      (∀ (c : ℝ) (p q : Vertex 1), K.IsContact ω c h p → K.IsContact ω c h q →
        RegAbove μ v θ aS C c₁ Cs K.N p l ω → RegAbove μ v θ aS C c₁ Cs K.N q l ω →
        ((K.N - p.1 : ℤ) : ℝ) ≤ 4 * l → ((K.N - q.1 : ℤ) : ℝ) ≤ 4 * l →
        ‖point q - point p‖ ≤ Lt * l) := by
    filter_upwards [htermAe, hgeoAe, hballs] with ω ht hg hb
    have hV (p : Vertex 1) (hp : InStrip 0 K.N p) : ∃ j : ℤ,
        K.V ω p = (stripTime 0 K.N ω p (vtx K.N j) : EReal) + (K.F j : EReal) := by
      obtain ⟨j, γ, hγ, _, hv⟩ := ht K.N hN K.F hFgap p hp
      exact ⟨j, drop_terminal_eq_of_walk K ω γ hγ hv⟩
    exact ⟨fun c m hm _ _ hp hq => drop_last_diameter K hN hstarts ω (hgeo ω hg)
      hV (hb 0 K.N) hh hhl hm hp hq, fun c =>
      hterminal K hN hI₁ hI₂ hFgap ω c h l hlTerminal hh hhl
        (fun _ _ hp hq => drop_planar_distance K hN hstarts ω (hgeo ω hg) hV (hb 0 K.N) hh hp hq)⟩
  have hstart (i : ℤ) := crude_inStrip_vtx_left (by omega : 0 ≤ K.N) i
  have hstarts_strip (I : Finset ℤ) : ∀ s ∈ I.image (vtx 0), InStrip 0 K.N s := by
    intro s hs
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hs
    exact hstart i
  have htie := ae_ae_offerNoTies P (by simpa only [zero_add] using hN)
    (K.I₁.image (vtx 0)) (K.I₂.image (vtx 0)) (hI₁.image _) (hI₂.image _)
    (hstarts_strip K.I₁) (hstarts_strip K.I₂) (fun x => K.G₁ (vtxY x)) (fun x => K.G₂ (vtxY x))
  have hpays : ∀ᵐ c : ℝ, ∀ p : Vertex 1, 4 * l ≤ ((K.N - p.1 : ℤ) : ℝ) →
      ¬ apertureEraseEnd a b Ls l p →
      P {ω | K.IsContact ω c h p ∧ RegAbove μ v θ aS C c₁ Cs K.N p l ω} ≤
        8 * P (Prod.mk c ⁻¹' drop_label K h l Bl Ag Ll p) +
          8 * β * P {ω | K.IsContact ω c (Be * R) p} := by
    filter_upwards [htie] with c hTie
    intro p hpFar hpStart
    let I : Set (Config 1) := {ω | K.IsContact ω c h p ∧ RegAbove μ v θ aS C c₁ Cs K.N p l ω}
    let G := Prod.mk c ⁻¹' drop_label K h l Bl Ag Ll p
    have hI : MeasurableSet I := (measurable_prodMk_left (K.crude_measurableSet_isContact h p)).inter
      (measurableSet_erase_regAbove μ v θ aS C c₁ Cs K.N p l)
    have hGm : MeasurableSet G := measurable_prodMk_left (drop_label_measurable K h l Bl Ag Ll p)
    have hgainp := hgain K ((le_max_left _ _).trans hKN) hI₁ hI₂ hF h c p hhg hpFar
    let S := apertureDropTube K.N p t₀ η Ltube l
    have hIne : ∀ᵐ ω ∂P, ω ∈ I → S.Nonempty ∧ InStrip 0 K.N p := by
      filter_upwards [hgainp] with ω hw hω
      exact ⟨(hw hω.1 hω.2).1, K.contact_inStrip ω hω.1⟩
    by_cases hgood : S.Nonempty ∧ InStrip 0 K.N p
    swap
    · have hnull : P I = 0 := by
        have hn : ∀ᵐ ω ∂P, ω ∉ I := hIne.mono fun _ hw hω => hgood (hw hω)
        have he : {ω | ¬ (ω ∉ I)} = I := by ext ω; exact not_not
        exact he ▸ ae_iff.mp hn
      change P I ≤ _
      rw [hnull]
      exact zero_le
    obtain ⟨hne, hp⟩ := hgood
    obtain ⟨hsStrip, hsSquare⟩ := drop_tube_inside hp hpFar hlpos hwidth hRCs
    have hcard : (S.card : ℝ) * ε ^ 2 ≤ M * h ^ (-ξ) :=
      (mul_le_mul_of_nonneg_right (htubeCard K.N p t₀ l ht₀ hl) (sq_nonneg _)).trans_eq (by
        dsimp only [ε, l, ξ]
        rw [mul_assoc, drop_tube_scale_arithmetic hhpos])
    have hβ : ENNReal.ofReal (Real.exp (-(k₁ / ((S.card : ℝ) * ε ^ 2)))) ≤ β := by
      apply ENNReal.ofReal_le_ofReal (Real.exp_le_exp.mpr (neg_le_neg ?_))
      have hd : 0 < (S.card : ℝ) * ε ^ 2 := mul_pos
        (by exact_mod_cast Finset.card_pos.mpr hne) (sq_pos_of_pos hε)
      have hhξ := Real.rpow_pos_of_pos hhpos ξ
      rw [Real.rpow_neg hhpos.le, ← div_eq_mul_inv] at hcard
      apply (le_div_iff₀ hd).mpr
      have hh' := mul_le_mul_of_nonneg_left ((le_div_iff₀ hhξ).mp hcard) hc₀.le
      calc
        c₀ * h ^ ξ * ((S.card : ℝ) * ε ^ 2) ≤ c₀ * M := by linarith only [hh']
        _ = k₁ := div_mul_cancel₀ _ hM.ne'
    let law := apertureDropLaw F S
    let : IsProbabilityMeasure law := drop_law_probability F S
    change P I ≤ 8 * P G + 8 * β * P {ω | K.IsContact ω c (Be * R) p}
    apply drop_pay_both_types P law hI hGm (fun typ ω q => K.dropConfig S ε ω c typ q)
    · filter_upwards [hlast K hN hI₁ hI₂ hFgap, hgainp, hTie] with ω hlast hgain hno hω
      obtain ⟨_, hkeep, typ, hprob⟩ := hgain hω.1 hω.2
      refine ⟨typ, hprob.trans (measure_mono ?_)⟩
      intro q hq
      obtain ⟨hpD, hpW, _, hpU, hdist⟩ := hkeep typ q
      have hball : ∀ e ∈ S, ∀ z ∈ (e : Sym2 (Vertex 1)), ‖point z - point p‖ ≤ 3 * l :=
        fun e he z hz => (mem_apertureDropTube.mp he z hz).2.2.2.1
      exact hlast c h l p hlLast hh hhl hω.1 hω.2 hno S ε typ q hball hpD hpW hpU hdist hq
    · intro typ
      obtain ⟨E, f, hE, hf, hmod, hgood, hbad⟩ :=
        hlik F P hP h0 K hN c hTie S hne hsStrip ε hε hε₁ (hcard.trans hcard₀.le) typ
      refine ⟨E, f, hf, hmod, hgood G hGm, ?_⟩
      have hout : ¬ apertureEraseEnd a b Le R p := by
        intro he
        apply hpStart
        have hle : Le * R ≤ Ls * l :=
          (mul_le_mul_of_nonneg_left hRD (zero_le_one.trans hLe)).trans_eq (by dsimp only [Ls]; ring)
        exact he.imp (fun h => h.trans hle) (fun h => h.trans hle)
      have hEβ := herase K a b hN hstarts hg₁ hg₂ hFgap d h c p
        (hlErase.trans hlR) hh (hhl.trans hlR) hout law E β hE
        (ae_of_all _ fun ω => (hbad (apertureTestEdges Cs p R) hsSquare ω).trans hβ)
      refine (measure_mono ?_).trans hEβ
      intro q hq
      refine ⟨hq.1.1, ?_, hq.2⟩
      intro k hk
      apply hq.1.2 k
      exact (hlR.trans (by linarith only [hl, hlR])).trans hk
  have hresult := drop_integrate_density K P μ v θ aS C c₁ Cs hh hhl hAg hLl hLs hLt
    hfin hgeom hpays
  refine hresult.trans (add_le_add (ENNReal.ofReal_le_ofReal ?_) ?_)
  · exact mul_le_mul_of_nonneg_right (le_max_right _ _) (by positivity)
  · have hfactor : 8 * β ≤ ENNReal.ofReal (A * Real.exp (-(c₀ * h ^ ξ))) := by
      rw [show (8 : ℝ≥0∞) = ENNReal.ofReal (8 : ℝ) by exact (ENNReal.ofReal_natCast 8).symm]
      dsimp only [β]
      rw [← ENNReal.ofReal_mul (by norm_num : (0 : ℝ) ≤ 8)]
      exact ENNReal.ofReal_le_ofReal (mul_le_mul_of_nonneg_right hA₈ (Real.exp_pos _).le)
    exact mul_le_mul hfactor ((erase_contactMass_mono K P hU).trans le_add_self) zero_le zero_le

end FPPLattice
