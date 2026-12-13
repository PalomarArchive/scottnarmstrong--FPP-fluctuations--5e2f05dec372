module

public import FPPFluctuations.Lattice.Drop.Last
public import FPPFluctuations.Lattice.Erase.Defs
import FPPFluctuations.Lattice.Contact.Bounds
import FPPFluctuations.Lattice.Contact.Lag
import FPPFluctuations.Lattice.Contact.Planar
public import FPPFluctuations.Lattice.Contact.PlanarCosts
import FPPFluctuations.Lattice.Crude.ContactRoute
import FPPFluctuations.Lattice.Crude.Minima
import FPPFluctuations.Lattice.Dirs.Estimates
import FPPFluctuations.Lattice.Erase.Pointwise
import FPPFluctuations.Lattice.Erase.SquarePaths
import FPPFluctuations.Lattice.Strip.Fields
import FPPFluctuations.Lattice.Strip.PassageTime
public import FPPFluctuations.Lattice.StripCompare.Boxes
import CurvatureVariance.Infra.FPP.TimeConstantNorm
import CurvatureVariance.Infra.FPP.Lattice
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.MeasureTheory.Measure.Prod

/-! Counting last-arrival labels and regular contacts near the strip faces. -/

public section

namespace FPPLattice

open CurvatureVariance CurvatureVariance.Infra.FPP MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal BigOperators

variable (K : StripCompetition)

theorem drop_measurable_costs :
    (∀ x, Measurable (fun z : ℝ × Config 1 => K.A₁ z.2 x)) ∧
    (∀ x, Measurable (fun z : ℝ × Config 1 => K.A₂ z.2 z.1 x)) ∧
    (∀ x, Measurable (fun z : ℝ × Config 1 => K.D z.2 z.1 x)) ∧
    (∀ x, Measurable (fun z : ℝ × Config 1 => K.V z.2 x)) ∧
    Measurable (fun z : ℝ × Config 1 => K.U z.2 z.1) := by
  have hd (x y : Vertex 1) : Measurable (fun z : ℝ × Config 1 => stripTime 0 K.N z.2 x y) :=
    (measurable_stripTime _ _ _ _).comp measurable_snd
  have hLag (g : ℝ) : Measurable (fun z : ℝ × Config 1 => ((g + z.1 : ℝ) : EReal)) :=
    (measurable_const.add measurable_fst).coe_real_ereal
  have hA₁ (x : Vertex 1) : Measurable (fun z : ℝ × Config 1 => K.A₁ z.2 x) :=
    Measurable.iInf fun i : ℤ => Measurable.iInf_Prop (i ∈ K.I₁) <|
      (measurable_const (a := (K.G₁ i : EReal))).add (hd (vtx 0 i) x).coe_ereal_ennreal
  have hA₂ (x : Vertex 1) : Measurable (fun z : ℝ × Config 1 => K.A₂ z.2 z.1 x) :=
    Measurable.iInf fun i : ℤ => Measurable.iInf_Prop (i ∈ K.I₂) <|
      (hLag (K.G₂ i)).add (hd (vtx 0 i) x).coe_ereal_ennreal
  have hU₁ : Measurable (fun z : ℝ × Config 1 => famMin K.N z.2 K.I₁ K.G₁ K.F) :=
    Measurable.iInf fun i : ℤ => Measurable.iInf_Prop (i ∈ K.I₁) <|
      Measurable.iInf fun j : ℤ =>
        ((measurable_const (a := (K.G₁ i : EReal))).add
          (hd (vtx 0 i) (vtx K.N j)).coe_ereal_ennreal).add (measurable_const (a := (K.F j : EReal)))
  have hU₂ : Measurable (fun z : ℝ × Config 1 =>
      famMin K.N z.2 K.I₂ (fun i => K.G₂ i + z.1) K.F) :=
    Measurable.iInf fun i : ℤ => Measurable.iInf_Prop (i ∈ K.I₂) <|
      Measurable.iInf fun j : ℤ =>
        ((hLag (K.G₂ i)).add (hd (vtx 0 i) (vtx K.N j)).coe_ereal_ennreal).add measurable_const
  exact ⟨hA₁, hA₂, fun x => (hA₁ x).min (hA₂ x), fun x =>
    Measurable.iInf fun j : ℤ => (hd x (vtx K.N j)).coe_ereal_ennreal.add measurable_const,
    hU₁.min hU₂⟩

theorem drop_measurableSet_isLastContact (m : ℕ) (h l B Q L : ℝ) (p : Vertex 1) :
    MeasurableSet {z : ℝ × Config 1 | K.IsLastContact z.2 z.1 m h l B Q L p} := by
  obtain ⟨hA₁, hA₂, hD, hV, hU⟩ := drop_measurable_costs K
  have hd (x y : Vertex 1) : Measurable (fun z : ℝ × Config 1 => stripTime 0 K.N z.2 x y) :=
    (measurable_stripTime _ _ _ _).comp measurable_snd
  have hcontact (x : Vertex 1) :
      MeasurableSet {z : ℝ × Config 1 | K.IsContactAt z.2 z.1 m h x} := by
    have h₁ : MeasurableSet {z : ℝ × Config 1 | ∃ y : Vertex 1,
        stripTime 0 K.N z.2 x y ≤ ENNReal.ofReal h ∧ K.A₁ z.2 y < K.A₂ z.2 z.1 y} := by
      rw [Set.ofPred_exists]
      exact MeasurableSet.iUnion fun y => (measurableSet_le (hd x y) measurable_const).inter
        (measurableSet_lt (hA₁ y) (hA₂ y))
    have h₂ : MeasurableSet {z : ℝ × Config 1 | ∃ y : Vertex 1,
        stripTime 0 K.N z.2 x y ≤ ENNReal.ofReal h ∧ K.A₂ z.2 z.1 y < K.A₁ z.2 y} := by
      rw [Set.ofPred_exists]
      exact MeasurableSet.iUnion fun y => (measurableSet_le (hd x y) measurable_const).inter
        (measurableSet_lt (hA₂ y) (hA₁ y))
    exact (measurableSet_le ((hD x).add (hV x)) (hU.add measurable_const)).inter (h₁.inter h₂)
  have hlast : MeasurableSet {z : ℝ × Config 1 | ∀ q : Vertex 1, K.IsContactAt z.2 z.1 m h q →
      K.D z.2 z.1 q ≤ K.D z.2 z.1 p + ((B * l : ℝ) : EReal)} := by
    rw [Set.ofPred_forall]
    apply MeasurableSet.iInter
    intro q
    simp_rw [imp_iff_not_or]
    exact (hcontact q).compl.union (measurableSet_le (hD q) ((hD p).add measurable_const))
  have hball : MeasurableSet {z : ℝ × Config 1 | ∀ q : Vertex 1,
      stripTime 0 K.N z.2 p q ≤ ENNReal.ofReal (Q * l) → ‖point q - point p‖ ≤ L * l} := by
    rw [Set.ofPred_forall]
    apply MeasurableSet.iInter
    intro q
    simp_rw [imp_iff_not_or]
    exact (measurableSet_le (hd p q) measurable_const).compl.union (MeasurableSet.const _)
  exact (hcontact p).inter (hlast.inter hball)

/-- Both starting configurations use the same planar distance estimate. -/
theorem drop_planar_distance (hN : 2 ≤ K.N) {a b : ℤ} (hstarts : ApertureOrderedStarts K a b)
    (ω : Config 1)
    (hgeo : ∀ x y : Vertex 1, InStrip 0 K.N x → InStrip 0 K.N y →
      ∃ γ : (latticeGraph 1).Walk x y, IsStripWalk 0 K.N γ ∧ γ.IsPath ∧
        (walkCost ω γ : ℝ≥0∞) = stripTime 0 K.N ω x y)
    (hV : ∀ x : Vertex 1, InStrip 0 K.N x → ∃ j : ℤ,
      K.V ω x = (stripTime 0 K.N ω x (vtx K.N j) : EReal) + (K.F j : EReal))
    (hball : ∀ (x : Vertex 1) (r : ℝ≥0∞), r < ⊤ → {y | stripTime 0 K.N ω x y ≤ r}.Finite)
    {c h : ℝ} (hh : 1 ≤ h) {p q : Vertex 1} (hp : K.IsContact ω c h p) (hq : K.IsContact ω c h q) :
    contactDist K.N ω p q ≤ |(K.D ω c p).toReal - (K.D ω c q).toReal| + 10 * h := by
  have hn := (apertureOrderedStarts_nonempty hstarts).1
  apply (contactDist_le_iff hN ω (K.contact_inStrip ω hp) (K.contact_inStrip ω hq)
    (by linarith only [abs_nonneg ((K.D ω c p).toReal - (K.D ω c q).toReal), hh])).mpr
  rcases hstarts.2 with ⟨_, he, hmono⟩ | ⟨hlt, ha, hb⟩
  · exact K.stripTime_le_of_isContact_of_strictMono hN he.symm hn hmono ω hgeo hV hball hh hp hq
  · exact K.stripTime_le_of_isContact_of_lt hN hlt ha hb ω hgeo hV hball hh hp hq

theorem drop_terminal_eq_of_walk (ω : Config 1) {x : Vertex 1} {j : ℤ} (γ : (latticeGraph 1).Walk x (vtx K.N j))
    (hγ : IsStripWalk 0 K.N γ)
    (hv : K.V ω x = (((walkCost ω γ : ℝ) + K.F j : ℝ) : EReal)) :
    K.V ω x = (stripTime 0 K.N ω x (vtx K.N j) : EReal) + (K.F j : EReal) := by
  refine le_antisymm (iInf_le _ j) ?_
  rw [hv, EReal.coe_add, ← EReal.coe_nnreal_eq_coe_real]
  exact add_le_add_left (EReal.coe_ennreal_le_coe_ennreal_iff.mpr
    (stripTime_le_walkCost 0 K.N ω γ hγ)) _

theorem drop_box_card_le (p : Vertex 1) {L l : ℝ} (hL : 0 ≤ L) (hl : 1 ≤ l) :
    ((stripCompare_box p ⌈L * l⌉₊).card : ℝ≥0∞) ≤ ENNReal.ofReal ((2 * L + 3) ^ 2 * l ^ 2) := by
  rw [← ENNReal.ofReal_natCast]
  apply ENNReal.ofReal_le_ofReal
  have hn : 2 * (⌈L * l⌉₊ : ℝ) + 1 ≤ (2 * L + 3) * l := by
    linarith only [Nat.ceil_lt_add_one (mul_nonneg hL (zero_le_one.trans hl)), hl]
  calc
    _ ≤ (2 * (⌈L * l⌉₊ : ℝ) + 1) ^ 2 := by exact_mod_cast stripCompare_card_box_le p ⌈L * l⌉₊
    _ ≤ ((2 * L + 3) * l) ^ 2 := by gcongr
    _ = _ := by ring

/-- Count a section of a vertex event known to lie in a finite box. -/
theorem drop_tsum_indicator_le_card {E : Vertex 1 → Prop} (Q : Finset (Vertex 1))
    (hQ : ∀ p, E p → p ∈ Q) :
    (∑' p, ({q | E q} : Set (Vertex 1)).indicator (fun _ => (1 : ℝ≥0∞)) p) ≤ Q.card := by
  classical
  have hz (p : Vertex 1) (hp : p ∉ Q) :
      ({q | E q} : Set (Vertex 1)).indicator (fun _ => (1 : ℝ≥0∞)) p = 0 :=
    indicator_of_notMem (fun he => hp (hQ p he)) _
  rw [tsum_eq_sum hz]
  calc
    _ ≤ ∑ _p ∈ Q, (1 : ℝ≥0∞) := Finset.sum_le_sum fun p _ => by
      exact indicator_le_self' (fun _ _ => zero_le) p
    _ = _ := by simp

theorem drop_tsum_indicator_le_of_diameter {E : Vertex 1 → Prop} {L l : ℝ}
    (hL : 0 ≤ L) (hl : 1 ≤ l) (hdiam : ∀ p q, E p → E q → ‖point q - point p‖ ≤ L * l) :
    (∑' p, ({q | E q} : Set (Vertex 1)).indicator (fun _ => (1 : ℝ≥0∞)) p) ≤
      ENNReal.ofReal ((2 * L + 3) ^ 2 * l ^ 2) := by
  classical
  by_cases h : ∃ p, E p
  · obtain ⟨p, hp⟩ := h
    exact (drop_tsum_indicator_le_card _ (fun q hq =>
      stripCompare_mem_box ((hdiam p q hp hq).trans (Nat.le_ceil _)))).trans (drop_box_card_le p hL hl)
  · simp only [not_exists] at h
    have he : {q | E q} = (∅ : Set (Vertex 1)) := Set.eq_empty_iff_forall_notMem.mpr h
    simp only [he, indicator_empty, tsum_zero, zero_le]

theorem drop_last_diameter (hN : 2 ≤ K.N) {a b : ℤ} (hstarts : ApertureOrderedStarts K a b)
    (ω : Config 1)
    (hgeo : ∀ x y : Vertex 1, InStrip 0 K.N x → InStrip 0 K.N y →
      ∃ γ : (latticeGraph 1).Walk x y, IsStripWalk 0 K.N γ ∧ γ.IsPath ∧
        (walkCost ω γ : ℝ≥0∞) = stripTime 0 K.N ω x y)
    (hV : ∀ x : Vertex 1, InStrip 0 K.N x → ∃ j : ℤ,
      K.V ω x = (stripTime 0 K.N ω x (vtx K.N j) : EReal) + (K.F j : EReal))
    (hball : ∀ (x : Vertex 1) (r : ℝ≥0∞), r < ⊤ → {y | stripTime 0 K.N ω x y ≤ r}.Finite)
    {m : ℕ} {c h l B A L : ℝ} (hh : 1 ≤ h) (hhl : h ≤ l) (hm : (m : ℝ) ≤ A * l)
    {p q : Vertex 1} (hp : K.IsLastContact ω c m h l B (B + 10 * (A + 1)) L p)
    (hq : K.IsLastContact ω c m h l B (B + 10 * (A + 1)) L q) :
    ‖point q - point p‖ ≤ L * l := by
  have hi := (apertureOrderedStarts_nonempty hstarts).1
  have hp' := hp.1.isContact (le_add_of_nonneg_right (zero_le_one.trans hh))
    (le_add_of_nonneg_left (Nat.cast_nonneg m))
  have hq' := hq.1.isContact (le_add_of_nonneg_right (zero_le_one.trans hh))
    (le_add_of_nonneg_left (Nat.cast_nonneg m))
  have hps := K.contact_inStrip ω hp'
  have hqs := K.contact_inStrip ω hq'
  have h₁ := hp.2.1 q hq.1
  have h₂ := hq.2.1 p hp.1
  rw [← K.contactD_coe hN hi ω c hps, ← K.contactD_coe hN hi ω c hqs,
    ← EReal.coe_add, EReal.coe_le_coe_iff] at h₁ h₂
  have hd := drop_planar_distance K hN hstarts ω hgeo hV hball
    (show 1 ≤ (m : ℝ) + h from by linarith only [hh, Nat.cast_nonneg (α := ℝ) m]) hp' hq'
  have ha : |(K.D ω c p).toReal - (K.D ω c q).toReal| ≤ B * l :=
    abs_le.mpr ⟨by linarith only [h₁], by linarith only [h₂]⟩
  have hb : contactDist K.N ω p q ≤ (B + 10 * (A + 1)) * l := by
    linarith only [hd, ha, hm, hhl]
  have hpos : 0 ≤ (B + 10 * (A + 1)) * l := ENNReal.toReal_nonneg.trans hb
  exact hp.2.2 q ((contactDist_le_iff hN ω hps hqs hpos).mp hb)

/-- Integrate a uniform section count over the common contact lag band. -/
theorem drop_lintegral_count_le (P : Measure (Config 1)) [IsProbabilityMeasure P]
    {H : ℝ} (hH : 0 ≤ H) (E : Vertex 1 → Set (ℝ × Config 1))
    (hme : ∀ p, MeasurableSet (E p))
    (hsub : ∀ (p : Vertex 1) (z : ℝ × Config 1), z ∈ E p → K.IsContact z.2 z.1 H p)
    (hfin : ∀ᵐ ω ∂P, ∃ a b : ℝ, famMin K.N ω K.I₁ K.G₁ K.F = (a : EReal) ∧
      famMin K.N ω K.I₂ K.G₂ K.F = (b : EReal))
    (M : ℝ≥0∞) (hcount : ∀ᵐ ω ∂P, ∀ c : ℝ,
      (∑' p, (E p).indicator (fun _ => (1 : ℝ≥0∞)) (c, ω)) ≤ M) :
    (∫⁻ c : ℝ, ∑' p, P (Prod.mk c ⁻¹' E p)) ≤ M * ENNReal.ofReal (6 * H) := by
  let f (z : ℝ × Config 1) := ∑' p, (E p).indicator (fun _ => (1 : ℝ≥0∞)) z
  have hf : Measurable f := Measurable.tsum fun p => measurable_const.indicator (hme p)
  have hf₁ (c : ℝ) : (∑' p, P (Prod.mk c ⁻¹' E p)) = ∫⁻ ω, f (c, ω) ∂P := by
    have hm (p : Vertex 1) : MeasurableSet (Prod.mk c ⁻¹' E p) :=
      measurable_prodMk_left (hme p)
    change _ = ∫⁻ ω, ∑' p : Vertex 1,
      (Prod.mk c ⁻¹' E p).indicator (fun _ => (1 : ℝ≥0∞)) ω ∂P
    rw [lintegral_tsum (fun p => (measurable_const.indicator (hm p)).aemeasurable)]
    exact tsum_congr fun p => ((lintegral_indicator_const (hm p) 1).trans (one_mul _)).symm
  simp_rw [hf₁]
  rw [lintegral_lintegral_swap (f := fun c ω => f (c, ω)) hf.aemeasurable]
  calc
    _ ≤ ∫⁻ _ω : Config 1, M * ENNReal.ofReal (6 * H) ∂P := by
      apply lintegral_mono_ae
      filter_upwards [hfin, hcount] with ω ⟨a, b, ha, hb⟩ hc
      let S : Set ℝ := {c | ∃ p, K.IsContact ω c H p}
      have hs : MeasurableSet S := by
        rw [show S = ⋃ p : Vertex 1, {c | K.IsContact ω c H p} by ext c; simp [S]]
        exact MeasurableSet.iUnion fun p => measurable_prodMk_right (K.crude_measurableSet_isContact H p)
      have hband := K.volume_setOf_exists_isContact_le ω hH
        (ha.symm ▸ EReal.coe_ne_bot a) (ha.symm ▸ EReal.coe_ne_top a)
        (hb.symm ▸ EReal.coe_ne_bot b) (hb.symm ▸ EReal.coe_ne_top b)
      calc
        _ ≤ ∫⁻ c, S.indicator (fun _ => M) c := by
          apply lintegral_mono
          intro c
          by_cases h : c ∈ S
          · rw [indicator_of_mem h]
            exact hc c
          · rw [indicator_of_notMem h]
            change ¬ ∃ p, K.IsContact ω c H p at h
            have H' (p : Vertex 1) : (c, ω) ∉ E p := by
              intro hp
              have hc' : K.IsContact ω c H p := hsub p (c, ω) hp
              exact h ⟨p, hc'⟩
            have hz : f (c, ω) = 0 := by
              change (∑' p, (E p).indicator (fun _ => (1 : ℝ≥0∞)) (c, ω)) = 0
              calc
                _ = ∑' _p : Vertex 1, (0 : ℝ≥0∞) := tsum_congr fun p => indicator_of_notMem (H' p) _
                _ = 0 := tsum_zero
            exact hz.le
        _ ≤ _ := by
          rw [lintegral_indicator_const hs]
          exact mul_le_mul_right hband _
    _ = _ := by rw [lintegral_const, measure_univ, mul_one]

private theorem drop_shape_vertical (μ : PtNorm 1) (x y : Vertex 1) :
    μ.1 (pt2 0 1) * |(vtxY y : ℝ) - vtxY x| ≤
      μ.1 (point y - point x) + μ.1 (pt2 1 0) * |(y.1 : ℝ) - x.1| := by
  have he : ((vtxY y : ℝ) - vtxY x) • pt2 0 1 =
      (point y - point x) + (-((y.1 : ℝ) - x.1)) • pt2 1 0 := by
    apply pt_ext
    · simp [point, pt2, vtxY]
    · ext j
      fin_cases j
      simp [point, pt2, vtxY]
  have h := map_add_le_add μ.1 (point y - point x) (-((y.1 : ℝ) - x.1) • pt2 1 0)
  rw [← he, map_smul_eq_mul, map_smul_eq_mul, Real.norm_eq_abs, Real.norm_eq_abs, abs_neg] at h
  simpa only [mul_comm] using h

private theorem drop_terminal_lower {μ : PtNorm 1} {κ l : ℝ}
    (hκ : 0 < κ) (hl : 1 ≤ l) (ω : Config 1) (p : Vertex 1) (hp : InStrip 0 K.N p)
    (hnear : ((K.N - p.1 : ℤ) : ℝ) ≤ 4 * l) (hN : 2 ≤ K.N)
    (hF : ∀ i j : ℤ, |K.F i - K.F j| ≤ (μ.1 (pt2 0 1) - κ) * |(i : ℝ) - j|)
    (hfree : ∀ y, l ≤ max l ‖point y - point p‖ →
      μ.1 (point y - point p) - (κ / 2) * max l ‖point y - point p‖ ≤ (passageTime ω p y : ℝ)) :
    ((K.F (vtxY p) - (4 * μ.1 (pt2 1 0) + 5 * κ / 2) * l : ℝ) : EReal) ≤ K.V ω p := by
  refine le_iInf fun j => ?_
  let y := vtx K.N j
  have hy : InStrip 0 K.N y := crude_inStrip_vtx_right (by omega) _
  have hx : |(y.1 : ℝ) - p.1| ≤ 4 * l := by
    rw [abs_of_nonneg (by exact_mod_cast sub_nonneg.mpr hp.2)]
    change (K.N : ℝ) - p.1 ≤ _
    simpa only [Int.cast_sub] using hnear
  have hdist : ‖point y - point p‖ ≤ 4 * l + |(j : ℝ) - vtxY p| := by
    have H := erase_point_dist_le_coordinates p y
    simp only [Int.cast_sub] at H
    change ‖point y - point p‖ ≤ |(y.1 : ℝ) - p.1| + |(vtxY y : ℝ) - vtxY p| at H
    exact H.trans (add_le_add_left hx _)
  have hr : max l ‖point y - point p‖ ≤ 5 * l + |(j : ℝ) - vtxY p| :=
    max_le (by linarith only [hl, abs_nonneg ((j : ℝ) - vtxY p)]) (by linarith only [hl, hdist])
  have he := drop_shape_vertical μ p y
  have hform := hfree y (le_max_left _ _)
  have hd := ENNReal.toReal_mono (contact_stripTime_lt_top hN ω hp hy).ne
    (passageTime_le_stripTime 0 K.N ω p y)
  rw [ENNReal.coe_toReal] at hd
  change (passageTime ω p y : ℝ) ≤ contactDist K.N ω p y at hd
  change _ ≤ (stripTime 0 K.N ω p y : EReal) + (K.F j : EReal)
  rw [← contactDist_coe hN ω hp hy, ← EReal.coe_add, EReal.coe_le_coe_iff]
  change μ.1 (pt2 0 1) * |(j : ℝ) - vtxY p| ≤ _ at he
  linarith only [hd, he, hform, (abs_le.mp (hF j (vtxY p))).1,
    mul_le_mul_of_nonneg_left hr (half_pos hκ).le,
    mul_le_mul_of_nonneg_left hx (apply_nonneg μ.1 (pt2 1 0)),
    mul_nonneg (half_pos hκ).le (abs_nonneg ((j : ℝ) - vtxY p))]

/-- Terminal contacts have uniformly bounded Euclidean diameter in a single lag section. -/
theorem exists_drop_terminal_diameter (μ : PtNorm 1) (κ : ℝ) (hκ : 0 < κ)
    (v : ℝ≥0) (θ aS C c₁ Cs : ℝ) (hθ : 0 < θ) (haS : 1 / 2 < aS) (haS₁ : aS < 0.6)
    (hC : 0 < C) (hc₁ : 0 < c₁) (hCs : 0 < Cs) :
    ∃ L l₀ : ℝ, 1 ≤ L ∧ 1 ≤ l₀ ∧ ∀ (K : StripCompetition),
      2 ≤ K.N → K.I₁.Nonempty → K.I₂.Nonempty →
      (∀ i j : ℤ, |K.F i - K.F j| ≤ (μ.1 (pt2 0 1) - κ) * |(i : ℝ) - j|) →
      ∀ (ω : Config 1) (c h l : ℝ), l₀ ≤ l → 1 ≤ h → h ≤ l →
      (∀ p q, K.IsContact ω c h p → K.IsContact ω c h q →
        contactDist K.N ω p q ≤ |(K.D ω c p).toReal - (K.D ω c q).toReal| + 10 * h) →
      ∀ p q, K.IsContact ω c h p → K.IsContact ω c h q →
        RegAbove μ v θ aS C c₁ Cs K.N p l ω → RegAbove μ v θ aS C c₁ Cs K.N q l ω →
        ((K.N - p.1 : ℤ) : ℝ) ≤ 4 * l → ((K.N - q.1 : ℤ) : ℝ) ≤ 4 * l →
        ‖point q - point p‖ ≤ L * l := by
  obtain ⟨T, l₁, hT, hl₁, hreg⟩ := exists_regAbove_estimates μ v θ aS C c₁ Cs hθ haS haS₁ hC hc₁ hCs
  have ha : aS < 1 := by linarith only [haS₁]
  have hevent : ∀ᶠ t : ℝ in atTop, T * t ^ aS ≤ (κ / 2) * t := by
    filter_upwards [(tendsto_rpow_atTop (sub_pos.mpr ha)).eventually_ge_atTop (T / (κ / 2)),
      eventually_gt_atTop (0 : ℝ)] with t ht ht₀
    have hh := mul_le_mul_of_nonneg_right ((div_le_iff₀ (half_pos hκ)).mp ht)
      (Real.rpow_nonneg ht₀.le aS)
    rwa [mul_comm _ (κ / 2), mul_assoc, ← Real.rpow_add ht₀, sub_add_cancel, Real.rpow_one] at hh
  obtain ⟨l₂, hl₂⟩ := eventually_atTop.mp hevent
  let l₀ := max l₁ l₂
  let J := 4 * μ.1 (pt2 1 0) + 5 * κ / 2
  let A := 8 * T + J + 11
  let L := 4 + (A + J) / (κ / 2)
  have hJ : 0 ≤ J := by dsimp [J]; positivity
  have hA : 0 ≤ A := by dsimp [A]; linarith only [hT, hJ]
  have hL : 1 ≤ L := by
    dsimp only [L]
    linarith only [div_nonneg (add_nonneg hA hJ) (half_pos hκ).le]
  refine ⟨L, l₀, hL, hl₁.trans (le_max_left _ _), ?_⟩
  intro K hN hI hI₂ hF ω c h l hl hh hhl hplan p q hp hq hrp hrq htp htq
  have hl' : l₁ ≤ l := (le_max_left _ _).trans hl
  have hlone := hl₁.trans hl'
  have hex (p : Vertex 1) (hrp : RegAbove μ v θ aS C c₁ Cs K.N p l ω) (y : Vertex 1) :
      μ.1 (point y - point p) - (κ / 2) * max l ‖point y - point p‖ ≤ (passageTime ω p y : ℝ) := by
    let r := max l ‖point y - point p‖
    have hlr : l ≤ r := le_max_left _ _
    have hpr : ‖point p - point p‖ ≤ r := by
      rw [sub_self, norm_zero]
      exact (zero_le_one.trans hlone).trans hlr
    have hlo := (abs_le.mp (hreg K.N hN p l hl' ω hrp r hlr p y hpr (le_max_right _ _)).1).1
    have hpw := hl₂ r ((le_max_right _ _).trans (hl.trans hlr))
    linarith only [hlo, hpw]
  have hv (p : Vertex 1) (hps : InStrip 0 K.N p) (hrp : RegAbove μ v θ aS C c₁ Cs K.N p l ω)
      (htp : ((K.N - p.1 : ℤ) : ℝ) ≤ 4 * l) :
      ((K.F (vtxY p) - J * l : ℝ) : EReal) ≤ K.V ω p ∧
        K.V ω p ≤ ((K.F (vtxY p) + 8 * T * l : ℝ) : EReal) := by
    refine ⟨drop_terminal_lower K hκ hlone ω p hps htp hN hF (fun z _ => hex p hrp z), ?_⟩
    let y := vtx K.N (vtxY p)
    have hys : InStrip 0 K.N y := crude_inStrip_vtx_right (by omega) _
    have hyr : ‖point y - point p‖ ≤ 4 * l := by
      have hh := erase_point_dist_le_coordinates p y
      simp only [Int.cast_sub] at hh
      change ‖point y - point p‖ ≤ |(K.N : ℝ) - p.1| + |(vtxY p : ℝ) - vtxY p| at hh
      rw [sub_self, abs_zero, add_zero, abs_of_nonneg (by exact_mod_cast sub_nonneg.mpr hps.2)] at hh
      exact hh.trans (by simpa only [Int.cast_sub] using htp)
    have hpr : ‖point p - point p‖ ≤ 4 * l := by rw [sub_self, norm_zero]; positivity
    have hup := ((hreg K.N hN p l hl' ω hrp (4 * l) (by linarith only [hlone]) p y hpr hyr).2.2.2 hps hys).1
    have hpow : (4 * l) ^ aS ≤ 4 * l := by
      simpa only [Real.rpow_one] using Real.rpow_le_rpow_of_exponent_le
        (show 1 ≤ 4 * l by linarith only [hlone]) ha.le
    refine (iInf_le _ (vtxY p) : K.V ω p ≤ _).trans ?_
    rw [← contactDist_coe hN ω hps hys, ← EReal.coe_add, EReal.coe_le_coe_iff]
    change contactDist K.N ω p y ≤ _ at hup
    linarith only [hup, mul_le_mul_of_nonneg_left (add_le_add hyr hpow) (zero_le_one.trans hT)]
  have hps := K.contact_inStrip ω hp
  have hqs := K.contact_inStrip ω hq
  obtain ⟨hvp, hvp'⟩ := hv p hps hrp htp
  obtain ⟨hvq, hvq'⟩ := hv q hqs hrq htq
  have hDbound {x y : Vertex 1} (hx : InStrip 0 K.N x) (hy : InStrip 0 K.N y)
      (hcx : K.IsContact ω c h x)
      (hvx : ((K.F (vtxY x) - J * l : ℝ) : EReal) ≤ K.V ω x)
      (hvy : K.V ω y ≤ ((K.F (vtxY y) + 8 * T * l : ℝ) : EReal)) :
      (K.D ω c x).toReal - (K.D ω c y).toReal ≤
        K.F (vtxY y) - K.F (vtxY x) + (A - 10) * l := by
    have hlo := K.U_le_D_add_V hN hI hI₂ ω c hy
    have hh' := (add_le_add_right hvx (K.D ω c x)).trans
      (hcx.1.trans (add_le_add_left (hlo.trans (add_le_add_right hvy (K.D ω c y))) _))
    rw [← K.contactD_coe hN hI ω c hx, ← K.contactD_coe hN hI ω c hy,
      ← EReal.coe_add, ← EReal.coe_add, ← EReal.coe_add, EReal.coe_le_coe_iff] at hh'
    dsimp only [A]
    linarith only [hh', hhl]
  let d := |(vtxY q : ℝ) - vtxY p|
  have hF' := abs_le.mp (hF (vtxY q) (vtxY p))
  have hDp := hDbound hps hqs hp hvp hvq'
  have hDq := hDbound hqs hps hq hvq hvp'
  have hupper : contactDist K.N ω p q ≤ (μ.1 (pt2 0 1) - κ) * d + A * l := by
    have H := hplan p q hp hq
    have hd : |(K.D ω c p).toReal - (K.D ω c q).toReal| ≤
        (μ.1 (pt2 0 1) - κ) * d + (A - 10) * l :=
      abs_le.mpr ⟨by linarith only [hDq, hF'.1], by linarith only [hDp, hF'.2]⟩
    linarith only [H, hd, hhl]
  have hx : |(q.1 : ℝ) - p.1| ≤ 4 * l := by
    apply abs_le.mpr
    push_cast at htp htq
    have hp₀ : (p.1 : ℝ) ≤ K.N := by exact_mod_cast hps.2
    have hq₀ : (q.1 : ℝ) ≤ K.N := by exact_mod_cast hqs.2
    exact ⟨by linarith only [hp₀, htq], by linarith only [hq₀, htp]⟩
  have hnorm : ‖point q - point p‖ ≤ 4 * l + d :=
    (by simpa only [Int.cast_sub, d, vtxY] using erase_point_dist_le_coordinates p q :
      ‖point q - point p‖ ≤ |(q.1 : ℝ) - p.1| + d).trans (add_le_add_left hx _)
  have hmax : max l ‖point q - point p‖ ≤ 5 * l + d :=
    max_le (by linarith only [hlone, abs_nonneg ((vtxY q : ℝ) - vtxY p)])
      (by linarith only [hlone, hnorm])
  have hlo := ENNReal.toReal_mono (contact_stripTime_lt_top hN ω hps hqs).ne
    (passageTime_le_stripTime 0 K.N ω p q)
  rw [ENNReal.coe_toReal] at hlo
  change (passageTime ω p q : ℝ) ≤ contactDist K.N ω p q at hlo
  have hfin : (κ / 2) * d ≤ (A + J) * l := by
    dsimp only [J]
    linarith only [hupper, hlo, hex p hrp q, drop_shape_vertical μ p q,
      mul_le_mul_of_nonneg_left hmax (half_pos hκ).le,
      mul_le_mul_of_nonneg_left hx (apply_nonneg μ.1 (pt2 1 0))]
  have hd : d ≤ (A + J) * l / (κ / 2) :=
    (le_div_iff₀ (half_pos hκ)).mpr (by rwa [mul_comm])
  calc
    _ ≤ 4 * l + d := hnorm
    _ ≤ 4 * l + (A + J) * l / (κ / 2) := add_le_add_right (hd : d ≤ _) _
    _ = L * l := by dsimp only [L]; ring

end FPPLattice
