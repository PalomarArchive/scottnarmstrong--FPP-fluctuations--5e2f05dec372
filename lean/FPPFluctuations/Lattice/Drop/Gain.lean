module

public import FPPFluctuations.Lattice.Drop.Lower
public import FPPFluctuations.Lattice.Drop.Tube
public import FPPFluctuations.Lattice.LocTest.Defs
public import CurvatureVariance.Statements.Weights.IsIIDWeights
public import CurvatureVariance.Statements.TimeConstant.IsTimeConstant
public import Mathlib.Geometry.Euclidean.Angle.Unoriented.Basic
import FPPFluctuations.Lattice.Contact.Bounds
import FPPFluctuations.Lattice.Contact.PlanarCosts
import FPPFluctuations.Lattice.Erase.Bypass
import FPPFluctuations.Lattice.Strip.PassageTime
import FPPFluctuations.Lattice.StripCompare.Crossing
import CurvatureVariance.Infra.FPP.Walks
import CurvatureVariance.Infra.FPP.ConcentrationRestricted
import FPPFluctuations.Lattice.RegPredictable.Heavy
import CurvatureVariance.Infra.FPP.Lattice
import Mathlib.Algebra.Order.Floor.Semiring
import FPPFluctuations.Lattice.ApGeom.AngleChart
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import FPPFluctuations.Lattice.CorSavings.Trials
import Mathlib.Probability.Moments.Variance
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import FPPFluctuations.Lattice.Crude.Radius
import FPPFluctuations.Lattice.Crude.Minima
import FPPFluctuations.Lattice.ApGeom.Bounds
public import CurvatureVariance.Statements.Percolation.BondCriticalProb

/-! Arrival preservation and gain from lowering in the forward annulus tube. -/

public section

namespace FPPLattice

open CurvatureVariance CurvatureVariance.Infra.FPP MeasureTheory ProbabilityTheory Filter Set
open SimpleGraph
open scoped NNReal ENNReal Topology BigOperators RealInnerProductSpace

private theorem drop_gain_cap_cost (K : StripCompetition) {ω ω' : Config 1}
    {S : Finset (Edge 1)} (hout : ∀ e ∉ S, ω' e = ω e)
    (c T : ℝ) (hgap : ∀ e ∈ S, ∀ z ∈ (e : Sym2 (Vertex 1)), (T : EReal) ≤ K.D ω c z)
    (I : Finset ℤ) (G : ℤ → ℝ)
    (hoff : ∀ x, K.D ω c x ≤ famArrival K.N ω I G x) :
    ∀ x, min (famArrival K.N ω I G x) (T : EReal) ≤ famArrival K.N ω' I G x := by
  intro x
  refine le_iInf₂ fun i hi => ?_
  have hsub (y : EReal) := EReal.sub_le_iff_le_add
    (a := min (famArrival K.N ω I G x) (T : EReal))
    (b := (G i : EReal)) (c := y) (Or.inl (EReal.coe_ne_bot _)) (Or.inl (EReal.coe_ne_top _))
  rw [add_comm]
  apply (hsub _).mp
  let t := min (famArrival K.N ω I G x) (T : EReal) - (G i : EReal)
  change t ≤ _
  by_cases ht : 0 ≤ t
  swap
  · exact (le_of_not_ge ht).trans (EReal.coe_ennreal_nonneg _)
  rw [← EReal.coe_toENNReal ht, EReal.coe_ennreal_le_coe_ennreal_iff]
  refine le_iInf₂ fun γ hγ => ?_
  rw [← EReal.coe_ennreal_le_coe_ennreal_iff, EReal.coe_toENNReal ht]
  apply (hsub _).mpr
  by_cases h : ∃ e : Edge 1, (e : Sym2 (Vertex 1)) ∈ γ.edges ∧ ω' e ≠ ω e
  · obtain ⟨u, v, hadj, pre, post, hγeq, hcost, hne⟩ := drop_exists_first_changed γ h
    have hpre : IsStripWalk 0 K.N pre := fun d hd =>
      hγ d (by rw [hγeq, Walk.darts_append]; exact List.mem_append_left _ hd)
    have hmem : (⟨s(u, v), hadj⟩ : Edge 1) ∈ S := by
      by_contra hn
      exact hne (hout _ hn)
    calc
      _ ≤ (T : EReal) := min_le_right _ _
      _ ≤ K.D ω c u := hgap _ hmem u (Sym2.mem_mk_left _ _)
      _ ≤ famArrival K.N ω I G u := hoff u
      _ ≤ (G i : EReal) + ↑(stripTime 0 K.N ω (vtx 0 i) u) := famArrival_le_offer _ _ _ hi _
      _ ≤ ((walkCost ω pre : ℝ≥0∞) : EReal) + (G i : EReal) := by
        rw [add_comm]
        exact add_le_add_left
          (EReal.coe_ennreal_le_coe_ennreal_iff.mpr (stripTime_le_walkCost _ _ _ _ hpre)) _
      _ ≤ _ := by
        rw [hγeq, walkCost_append, ← hcost]
        exact add_le_add_left (EReal.coe_ennreal_le_coe_ennreal_iff.mpr (by
          rw [ENNReal.coe_add]
          exact le_self_add)) _
  · have heq : walkCost ω' γ = walkCost ω γ :=
      walkCost_congr ω' γ fun e he => not_not.mp fun hn => h ⟨e, he, hn⟩
    rw [heq, add_comm]
    exact (min_le_left _ _).trans ((famArrival_le_offer _ _ _ hi _).trans
      (add_le_add_right
        (EReal.coe_ennreal_le_coe_ennreal_iff.mpr (stripTime_le_walkCost _ _ _ _ hγ)) _))
private theorem drop_gain_fam_mono {ω₁ ω₂ : Config 1} (h : ω₁ ≤ ω₂)
    (N : ℤ) (I : Finset ℤ) (G : ℤ → ℝ) (x : Vertex 1) :
    famArrival N ω₁ I G x ≤ famArrival N ω₂ I G x := by
  refine le_iInf₂ fun i hi => (famArrival_le_offer N ω₁ G hi x).trans ?_
  exact add_le_add_right (EReal.coe_ennreal_le_coe_ennreal_iff.mpr (drop_stripTime_mono h _ _ _)) _

/-- Below the arrival level of the modified edges, the minimum arrival and either strict
preference persist. -/
theorem drop_arrival_preserved_below (K : StripCompetition) {ω ω' : Config 1}
    {S : Finset (Edge 1)} (hout : ∀ e ∉ S, ω' e = ω e) (hmono : ω' ≤ ω)
    (c T : ℝ) (hgap : ∀ e ∈ S, ∀ z ∈ (e : Sym2 (Vertex 1)), (T : EReal) ≤ K.D ω c z)
    (x : Vertex 1) (hx : K.D ω c x < (T : EReal)) :
    K.D ω' c x = K.D ω c x ∧ (K.A₁ ω x < K.A₂ ω c x → K.A₁ ω' x < K.A₂ ω' c x) ∧
      (K.A₂ ω c x < K.A₁ ω x → K.A₂ ω' c x < K.A₁ ω' x) := by
  have ha : min (K.A₁ ω x) (T : EReal) ≤ K.A₁ ω' x :=
    drop_gain_cap_cost K hout c T hgap K.I₁ K.G₁ (fun _ => min_le_left _ _) x
  have hb : min (K.A₂ ω c x) (T : EReal) ≤ K.A₂ ω' c x :=
    drop_gain_cap_cost K hout c T hgap K.I₂ (fun i => K.G₂ i + c) (fun _ => min_le_right _ _) x
  have ha' : K.A₁ ω' x ≤ K.A₁ ω x := drop_gain_fam_mono hmono _ _ _ _
  have hb' : K.A₂ ω' c x ≤ K.A₂ ω c x := drop_gain_fam_mono hmono _ _ _ _
  refine ⟨le_antisymm (min_le_min ha' hb') (le_min ?_ ?_), ?_, ?_⟩
  · exact (le_min (min_le_left _ _) hx.le).trans ha
  · exact (le_min (min_le_right _ _) hx.le).trans hb
  · intro h
    have hT : K.A₁ ω x < (T : EReal) := by rwa [StripCompetition.D, min_eq_left h.le] at hx
    exact ha'.trans_lt ((lt_min h hT).trans_le hb)
  · intro h
    have hT : K.A₂ ω c x < (T : EReal) := by rwa [StripCompetition.D, min_eq_right h.le] at hx
    exact hb'.trans_lt ((lt_min h hT).trans_le ha)

/-- A bound for the old cost of crossing the coordinate box containing the tube
gives a bypass bound for every strip distance. -/
theorem drop_tube_bypass {N : ℤ} {p : Vertex 1} {t₀ η L l : ℝ}
    {ω ω' : Config 1} {M : ℝ≥0∞}
    (hout : ∀ e ∉ apertureDropTube N p t₀ η L l, ω' e = ω e)
    (hbox : ∀ x y, InStrip 0 N x → InStrip 0 N y → InTestSquare 3 p l x →
      InTestSquare 3 p l y → stripTime 0 N ω x y ≤ M)
    {x y : Vertex 1} (hx : InStrip 0 N x) :
    stripTime 0 N ω x y ≤ stripTime 0 N ω' x y + M := by
  apply erase_stripTime_le_add_of_exterior (Cs := 3) (R := l) (p := p) ?_ hbox hx
  intro e he
  apply hout
  intro h
  apply he
  intro z hz
  have hn := (mem_apertureDropTube.mp h z hz).2.2.2.1
  have hf := (stripCompare_abs_fst_le_norm (point z - point p)).trans hn
  have hs := (stripCompare_abs_snd_le_norm (point z - point p)).trans hn
  change |(z.1 : ℝ) - p.1| ≤ 3 * l at hf
  change |(z.2 0 : ℝ) - p.2 0| ≤ 3 * l at hs
  exact ⟨by simpa only [Int.cast_sub] using hf, by simpa only [Int.cast_sub] using hs⟩

private theorem drop_gain_min_bounds (K : StripCompetition) (hN : 2 ≤ K.N)
    {ω ω' : Config 1} {M : ℝ} (hM : 0 ≤ M) (hmono : ω' ≤ ω)
    (hb : ∀ x y, InStrip 0 K.N x → InStrip 0 K.N y →
      stripTime 0 K.N ω x y ≤ stripTime 0 K.N ω' x y + ENNReal.ofReal M)
    (c : ℝ) : K.U ω' c ≤ K.U ω c ∧ K.U ω c ≤ K.U ω' c + (M : EReal) := by
  have hf (I : Finset ℤ) (G : ℤ → ℝ) :
      famMin K.N ω' I G K.F ≤ famMin K.N ω I G K.F ∧
        famMin K.N ω I G K.F ≤ famMin K.N ω' I G K.F + (M : EReal) := by
    constructor
    · refine le_iInf₂ fun i hi => le_iInf fun j => (iInf₂_le_of_le i hi (iInf_le _ j)).trans ?_
      gcongr
      exact EReal.coe_ennreal_le_coe_ennreal_iff.mpr (drop_stripTime_mono hmono _ _ _)
    · apply (EReal.sub_le_iff_le_add (Or.inl (EReal.coe_ne_bot M))
        (Or.inl (EReal.coe_ne_top M))).mp
      refine le_iInf₂ fun i hi => le_iInf fun j => ?_
      apply (EReal.sub_le_iff_le_add (Or.inl (EReal.coe_ne_bot M))
        (Or.inl (EReal.coe_ne_top M))).mpr
      have h := EReal.coe_ennreal_le_coe_ennreal_iff.mpr
        (hb (vtx 0 i) (vtx K.N j) ⟨le_rfl, by change 0 ≤ K.N; omega⟩
          ⟨by change 0 ≤ K.N; omega, le_rfl⟩)
      rw [EReal.coe_ennreal_add, ← EReal.coe_ennreal_toReal ENNReal.ofReal_ne_top,
        ENNReal.toReal_ofReal hM] at h
      refine (iInf₂_le_of_le i hi (iInf_le _ j)).trans ?_
      have hh := add_le_add_left (add_le_add_right h (G i : EReal)) (K.F j : EReal)
      simpa only [← add_assoc, add_right_comm _ (M : EReal) (K.F j : EReal)] using hh
  have hf₁ := hf K.I₁ K.G₁
  have hf₂ := hf K.I₂ (fun i => K.G₂ i + c)
  refine ⟨min_le_min hf₁.1 hf₂.1, ?_⟩
  rcases le_total (famMin K.N ω' K.I₁ K.G₁ K.F)
      (famMin K.N ω' K.I₂ (fun i => K.G₂ i + c) K.F) with h | h
  · exact (min_le_left _ _).trans (hf₁.2.trans_eq (by rw [StripCompetition.U, min_eq_left h]))
  · exact (min_le_right _ _).trans (hf₂.2.trans_eq (by rw [StripCompetition.U, min_eq_right h]))

private theorem drop_gain_independent_count {ι X : Type*} [Fintype ι] [MeasurableSpace X]
    (M : Measure X) [IsProbabilityMeasure M] (S : Finset ι) (G : Set X)
    (hG : MeasurableSet G) (p : ℝ) (hp : M.real G = p) (hsize : 8 ≤ (S.card : ℝ) * p) :
    (2 : ℝ≥0∞)⁻¹ ≤ (Measure.pi (fun _ : ι => M))
      {u | (S.card : ℝ) * p / 2 ≤ ∑ e ∈ S, G.indicator (fun _ => (1 : ℝ)) (u e)} := by
  let Q : Measure (ι → X) := Measure.infinitePi fun _ => M
  let Y : ι → (ι → X) → ℝ := fun e u => G.indicator (fun _ => 1) (u e)
  let Z : (ι → X) → ℝ := fun u => ∑ e ∈ S, Y e u
  let m := (S.card : ℝ) * p
  have hZ : Z = ∑ e ∈ S, Y e := by ext u; simp [Z]
  have hY (e : ι) : Measurable (Y e) := (measurable_const.indicator hG).comp (measurable_pi_apply e)
  have hYn (e : ι) (u : ι → X) : Y e u ∈ Icc (0 : ℝ) 1 := by
    by_cases h : u e ∈ G <;> simp [Y, h]
  have hLp (e : ι) : MemLp (Y e) 2 Q := memLp_of_bounded (ae_of_all Q (hYn e)) (hY e).aestronglyMeasurable 2
  have hmean (e : ι) : ∫ u, Y e u ∂Q = p := by
    change ∫ u, (G.indicator (fun _ => (1 : ℝ))) ((fun u : ι → X => u e) u) ∂Q = p
    rw [← integral_map (measurable_pi_apply e).aemeasurable
      (measurable_const.indicator hG).aestronglyMeasurable, Measure.infinitePi_map_eval]
    change ∫ y, G.indicator (1 : X → ℝ) y ∂M = p
    rw [integral_indicator_one hG, hp]
  have hmeanZ : ∫ u, Z u ∂Q = m := by
    dsimp only [Z]
    rw [integral_finsetSum _ (fun e _ => (hLp e).integrable (by norm_num))]
    simp only [hmean, Finset.sum_const, nsmul_eq_mul, m]
  have hind : iIndepFun Y Q := iIndepFun_infinitePi (fun _ => measurable_const.indicator hG)
  have hvar (e : ι) : variance (Y e) Q ≤ p := by
    have hh := variance_le_sub_mul_sub (μ := Q) (ae_of_all Q (hYn e)) (hY e).aemeasurable
    rw [hmean, sub_zero] at hh
    nlinarith only [hh, sq_nonneg p]
  have hvarZ : variance Z Q ≤ m := by
    rw [hZ, IndepFun.variance_sum (fun e _ => hLp e) (fun _ _ _ _ h => hind.indepFun h)]
    simpa only [Finset.sum_const, nsmul_eq_mul, m] using
      Finset.sum_le_sum (s := S) (fun e _ => hvar e)
  have hm : 0 < m := lt_of_lt_of_le (by norm_num) hsize
  have hm₂ : 0 < m / 2 := by positivity
  rw [← Measure.infinitePi_eq_pi]
  change (2 : ℝ≥0∞)⁻¹ ≤ Q {u | m / 2 ≤ Z u}
  apply corSavings_measure_half_of_compl (measurableSet_le measurable_const
    (Finset.measurable_sum _ fun e _ => hY e))
  have hs : {u | m / 2 ≤ Z u}ᶜ ⊆ {u | m / 2 ≤ |Z u - ∫ v, Z v ∂Q|} := by
    intro u hu
    change ¬ m / 2 ≤ Z u at hu
    rw [mem_ofPred_eq, hmeanZ]
    linarith only [neg_le_abs (Z u - m), lt_of_not_ge hu]
  have hLZ : MemLp Z 2 Q := hZ ▸ (memLp_finsetSum' _ fun e _ => hLp e)
  refine (measure_mono hs).trans ((meas_ge_le_variance_div_sq hLZ hm₂).trans ?_)
  have hb : variance Z Q / (m / 2) ^ 2 ≤ 1 / 2 := by
    apply (div_le_iff₀ (sq_pos_of_pos hm₂)).mpr
    have h := mul_le_mul_of_nonneg_right hsize hm.le
    change 8 * m ≤ m * m at h
    nlinarith only [h, hvarZ]
  exact (ENNReal.ofReal_le_ofReal hb).trans_eq (by
    rw [ENNReal.ofReal_div_of_pos (by norm_num : (0 : ℝ) < 2)]
    norm_num)

private theorem drop_gain_coin_count (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (S : Finset (Edge 1)) (H : Finset S) (ε : unitInterval) (v₀ : ℝ≥0)
    (hcount : 8 ≤ (H.card : ℝ) * ((ε : ℝ) * (F (Iic v₀)).toReal)) :
    (2 : ℝ≥0∞)⁻¹ ≤ apertureDropLaw F S {q |
      (H.card : ℝ) * ((ε : ℝ) * (F (Iic v₀)).toReal) / 2 ≤
        ∑ e ∈ H, (Iio ε ×ˢ Iic v₀).indicator (fun _ => (1 : ℝ)) (q.1 e, q.2 e)} := by
  let M := (volume : Measure unitInterval).prod F
  let G := Iio ε ×ˢ Iic v₀
  have hG : MeasurableSet G := measurableSet_Iio.prod measurableSet_Iic
  have hprob : M.real G = (ε : ℝ) * (F (Iic v₀)).toReal := by
    simp only [measureReal_def, G, M, Measure.prod_prod, unitInterval.volume_Iio,
      ENNReal.toReal_mul, ENNReal.toReal_ofReal ε.2.1]
  have h := drop_gain_independent_count M H G hG _ hprob hcount
  let E := MeasurableEquiv.arrowProdEquivProdArrow unitInterval ℝ≥0 S
  have hE := measurePreserving_arrowProdEquivProdArrow unitInterval ℝ≥0 S
    (fun _ => (volume : Measure unitInterval)) (fun _ => F)
  change MeasurePreserving E (Measure.pi fun _ : S => M) (apertureDropLaw F S) at hE
  have hs : MeasurableSet {q : (S → unitInterval) × (S → ℝ≥0) |
      (H.card : ℝ) * ((ε : ℝ) * (F (Iic v₀)).toReal) / 2 ≤
        ∑ e ∈ H, G.indicator (fun _ => (1 : ℝ)) (q.1 e, q.2 e)} :=
    measurableSet_le measurable_const (Finset.measurable_sum _ fun e _ =>
      (measurable_const.indicator hG).comp
        (((measurable_pi_apply e).comp measurable_fst).prodMk
          ((measurable_pi_apply e).comp measurable_snd)))
  rw [← hE.map_eq, Measure.map_apply E.measurable hs]
  exact h

private theorem drop_radial_step {p x : Vertex 1} (γ : (latticeGraph 1).Walk p x)
    {i : ℕ} (hi : i < γ.length) :
    ‖point (γ.getVert (i + 1)) - point p‖ ≤ ‖point (γ.getVert i) - point p‖ + 1 := by
  have he := (norm_point_sub_point_of_adj (γ.adj_getVert_succ hi).symm).le
  linarith only [norm_sub_le_norm_sub_add_norm_sub (point (γ.getVert (i + 1)))
    (point (γ.getVert i)) (point p), he]
private theorem drop_radial_hit {p x : Vertex 1} (γ : (latticeGraph 1).Walk p x)
    {r : ℝ} (hr : 0 < r) (hx : r ≤ ‖point x - point p‖) :
    ∃ j ≤ γ.length, r ≤ ‖point (γ.getVert j) - point p‖ ∧ ‖point (γ.getVert j) - point p‖ ≤ r + 1 ∧
      ∀ i < j, ‖point (γ.getVert i) - point p‖ < r := by
  classical
  have h : ∃ j, r ≤ ‖point (γ.getVert j) - point p‖ := ⟨γ.length, by simpa using hx⟩
  let j := Nat.find h
  have hj : j ≤ γ.length := Nat.find_min' h (by simpa using hx)
  have hlo : r ≤ ‖point (γ.getVert j) - point p‖ := Nat.find_spec h
  have hj₀ : 0 < j := by
    by_contra! hh
    rw [Nat.eq_zero_of_le_zero hh, Walk.getVert_zero, sub_self, norm_zero] at hlo
    exact hr.not_ge hlo
  have hpre (i : ℕ) (hi : i < j) : ‖point (γ.getVert i) - point p‖ < r := lt_of_not_ge (Nat.find_min h hi)
  have hs := drop_radial_step γ (i := j - 1) (by omega)
  rw [show j - 1 + 1 = j by omega] at hs
  have hp := hpre (j - 1) (by omega)
  exact ⟨j, hj, hlo, by linarith only [hs, hp], hpre⟩
private theorem drop_annulus_indices {p x : Vertex 1} (γ : (latticeGraph 1).Walk p x)
    {l : ℝ} (hl : 2 ≤ l) (hx : 2 * l ≤ ‖point x - point p‖) :
    ∃ i j : ℕ, i ≤ j ∧ j ≤ γ.length ∧ ‖point (γ.getVert i) - point p‖ ≤ l + 1 ∧
      2 * l ≤ ‖point (γ.getVert j) - point p‖ ∧
      ∀ k, i ≤ k → k ≤ j →
        l ≤ ‖point (γ.getVert k) - point p‖ ∧ ‖point (γ.getVert k) - point p‖ ≤ 2 * l + 1 := by
  classical
  obtain ⟨j, hj, hjl, hju, hjfirst⟩ := drop_radial_hit γ (by linarith) hx
  let Q : ℕ → Prop := fun k => ‖point (γ.getVert (j - k)) - point p‖ < l
  have hex : ∃ k, Q k := ⟨j, by simp [Q]; linarith⟩
  let k := Nat.find hex
  have hk : Q k := Nat.find_spec hex
  have hkj : k ≤ j := Nat.find_min' hex (by simp [Q]; linarith)
  have hk₀ : 0 < k := by
    by_contra! hh
    rw [Nat.eq_zero_of_le_zero hh] at hk
    simp only [Q, Nat.sub_zero] at hk
    linarith
  let i := j - (k - 1)
  have hi : i ≤ j := Nat.sub_le _ _
  have hs := drop_radial_step γ (i := j - k) (by omega)
  have he : j - k + 1 = i := by dsimp [i]; omega
  rw [he] at hs
  refine ⟨i, j, hi, hj, by dsimp [Q] at hk; linarith only [hk, hs], hjl, ?_⟩
  intro n hin hnj
  constructor
  · by_contra! h
    have hqn : Q (j - n) := by
      dsimp [Q]
      rwa [show j - (j - n) = n by omega]
    exact Nat.find_min hex (show j - n < k by dsimp [i] at hin; omega) hqn
  · rcases hnj.eq_or_lt with rfl | hn
    · exact hju
    · linarith only [hjfirst n hn]

private theorem drop_walk_annulus {p x : Vertex 1} (γ : (latticeGraph 1).Walk p x)
    (hγ : γ.IsPath) {l : ℝ} (hl : 4 ≤ l) (hx : 2 * l ≤ ‖point x - point p‖) :
    ∃ (u v : Vertex 1) (σ : (latticeGraph 1).Walk u v), σ.IsPath ∧ (∀ d ∈ σ.darts, d ∈ γ.darts) ∧
      (∀ z ∈ σ.support, z ∈ γ.support ∧ l ≤ ‖point z - point p‖ ∧ ‖point z - point p‖ ≤ 3 * l) ∧
      l / 2 ≤ σ.length ∧ (σ.length : ℝ) ≤ l := by
  obtain ⟨i, j, hij, hj, hi₀, hj₀, hregion⟩ := drop_annulus_indices γ (by linarith) hx
  let τ := (γ.take j).drop i
  have hend : ‖point (γ.getVert j) - point (γ.getVert i)‖ ≤ (τ.length : ℝ) := by
    have h := norm_point_sub_le_length τ
    have he : (γ.take j).getVert i = γ.getVert i := by
      rw [Walk.getVert_eq_support_getElem _ (by simpa [Walk.take_length, min_eq_left hj] using hij),
        Walk.getVert_eq_support_getElem _ (hij.trans hj)]
      simp [Walk.support_take]
    rw [norm_sub_rev] at h
    exact he ▸ h
  have hlen : l - 1 ≤ (τ.length : ℝ) := by
    linarith only [hi₀, hj₀, hend,
      norm_sub_le_norm_sub_add_norm_sub (point (γ.getVert j)) (point (γ.getVert i)) (point p)]
  let m := ⌊l - 1⌋₊
  let σ := τ.take m
  have hm : m ≤ τ.length := Nat.floor_le_of_le hlen
  have hσ : σ.length = m := by simp [σ, Walk.take_length, min_eq_left hm]
  have hτ : τ.IsPath := (hγ.take j).drop i
  refine ⟨_, _, σ, hτ.take m, ?_, ?_, ?_, ?_⟩
  · intro d hd
    rw [Walk.darts_take, Walk.darts_drop, Walk.darts_take] at hd
    exact List.mem_of_mem_take (List.mem_of_mem_drop (List.mem_of_mem_take hd))
  · intro z hz
    have hzτ := List.mem_of_mem_take (Walk.support_take τ m ▸ hz)
    rw [Walk.drop_support_eq_support_drop_min, Walk.take_length, min_eq_left hj,
      min_eq_left hij, Walk.support_take] at hzτ
    obtain ⟨k, hk, hzk⟩ := List.mem_iff_getElem.mp hzτ
    simp only [List.length_drop, List.length_take, Walk.length_support] at hk
    have hkj : i + k ≤ j := by omega
    have hzi : z = γ.getVert (i + k) := by
      rw [Walk.getVert_eq_support_getElem _ (hkj.trans hj)]
      simpa only [List.getElem_drop, List.getElem_take, Nat.add_comm] using hzk.symm
    rw [hzi]
    obtain ⟨hlo, hhi⟩ := hregion (i + k) (by omega) hkj
    exact ⟨γ.getVert_mem_support _, hlo, hhi.trans (by linarith)⟩
  · rw [hσ]
    have h := Nat.lt_floor_add_one (l - 1)
    dsimp [m]
    linarith
  · rw [hσ]
    exact (Nat.floor_le (by linarith : 0 ≤ l - 1)).trans (by linarith)

private theorem drop_pt2_coords (w : Pt 1) : pt2 w.fst (w.snd 0) = w := by
  apply pt_ext
  · rfl
  · ext j
    rw [Subsingleton.elim j 0]
    rfl

private theorem drop_norm_upper (μ : PtNorm 1) :
    ∃ B : ℝ, 1 ≤ B ∧ ∀ w : Pt 1, μ.1 w ≤ B * ‖w‖ := by
  refine ⟨1 + μ.1 (pt2 1 0) + μ.1 (pt2 0 1), by
    linarith [apply_nonneg μ.1 (pt2 1 0), apply_nonneg μ.1 (pt2 0 1)], ?_⟩
  intro w
  have hw : w = w.fst • pt2 1 0 + (w.snd 0) • pt2 0 1 := by
    apply pt_ext
    · simp [pt2]
    · ext j
      rw [Subsingleton.elim j 0]
      simp [pt2]
  calc
    μ.1 w ≤ μ.1 (w.fst • pt2 1 0) + μ.1 ((w.snd 0) • pt2 0 1) := by
      conv_lhs => rw [hw]
      exact map_add_le_add μ.1 _ _
    _ ≤ _ := by
      rw [map_smul_eq_mul, map_smul_eq_mul, Real.norm_eq_abs, Real.norm_eq_abs]
      have h₁ := mul_le_mul_of_nonneg_right (stripCompare_abs_fst_le_norm w)
        (apply_nonneg μ.1 (pt2 1 0))
      have h₂ := mul_le_mul_of_nonneg_right (stripCompare_abs_snd_le_norm w)
        (apply_nonneg μ.1 (pt2 0 1))
      linarith only [h₁, h₂, norm_nonneg w]

private theorem drop_norm_sub_ray (w e : Pt 1) (he : e ≠ 0) :
    ‖w - (‖w‖ / ‖e‖) • e‖ ≤ ‖w‖ * InnerProductGeometry.angle w e := by
  open InnerProductGeometry in
  by_cases hw : w = 0
  · simp [hw]
  have hw₀ := norm_pos_iff.mpr hw
  have he₀ := norm_pos_iff.mpr he
  let k := ‖w‖ / ‖e‖
  let q := angle w e
  have hk : 0 < k := div_pos hw₀ he₀
  have hnorm : ‖k • e‖ = ‖w‖ := by
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos hk]
    exact div_mul_cancel₀ _ he₀.ne'
  have hi := cos_angle_mul_norm_mul_norm w (k • e)
  rw [angle_smul_right_of_pos _ _ hk, hnorm] at hi
  have hsq := norm_sub_sq_real w (k • e)
  rw [hnorm, ← hi] at hsq
  change _ = _ - 2 * (Real.cos q * _) + _ at hsq
  have hcos := Real.one_sub_sq_div_two_le_cos (x := q)
  have hbound := mul_le_mul_of_nonneg_left hcos (sq_nonneg ‖w‖)
  have hs : ‖w - k • e‖ ^ 2 ≤ (‖w‖ * q) ^ 2 := by nlinarith only [hsq, hbound]
  exact le_of_sq_le_sq hs (mul_nonneg (norm_nonneg w) (angle_nonneg w e))

private theorem drop_ray_nonzero (t : ℝ) : pt2 1 t ≠ 0 := by
  intro h
  have hh := congrArg (fun w : Pt 1 => w.fst) h
  change (1 : ℝ) = 0 at hh
  norm_num at hh
private theorem drop_ray_norm_le {t : ℝ} (ht : |t| ≤ 1) : ‖pt2 1 t‖ ≤ 2 := by
  rw [apGeom_pt2_norm, Real.sqrt_le_left (by norm_num)]
  nlinarith only [(abs_le.mp ht).1, (abs_le.mp ht).2,
    mul_nonneg (show 0 ≤ 1 - t by linarith [(abs_le.mp ht).2])
      (show 0 ≤ 1 + t by linarith [(abs_le.mp ht).1])]

private theorem drop_ray_residual {w : Pt 1} {t E : ℝ} (ht : |t| ≤ 1)
    (hE : ‖w - (‖w‖ / ‖pt2 1 t‖) • pt2 1 t‖ ≤ E) :
    |w.snd 0 - t * w.fst| ≤ 2 * E := by
  let k := ‖w‖ / ‖pt2 1 t‖
  have h₁ := (stripCompare_abs_fst_le_norm _).trans hE
  have h₂ := (stripCompare_abs_snd_le_norm _).trans hE
  change |w.fst - k * 1| ≤ E at h₁
  change |w.snd 0 - k * t| ≤ E at h₂
  rw [mul_one] at h₁
  have h₃ : |t * (w.fst - k)| ≤ E := by
    rw [abs_mul]
    exact (mul_le_of_le_one_left (abs_nonneg _) ht).trans h₁
  have h := abs_sub (w.snd 0 - k * t) (t * (w.fst - k))
  rw [show (w.snd 0 - k * t) - t * (w.fst - k) = w.snd 0 - t * w.fst by ring] at h
  linarith only [h, h₂, h₃]
private theorem drop_ray_fst_pos {w : Pt 1} {t E : ℝ} (ht : |t| ≤ 1)
    (hE : ‖w - (‖w‖ / ‖pt2 1 t‖) • pt2 1 t‖ ≤ E) (hw : E < ‖w‖ / 2) :
    0 < w.fst := by
  have hf := (stripCompare_abs_fst_le_norm _).trans hE
  change |w.fst - (‖w‖ / ‖pt2 1 t‖) * 1| ≤ E at hf
  have hc := div_le_div_of_nonneg_left (norm_nonneg w) (norm_pos_iff.mpr (drop_ray_nonzero t))
    (drop_ray_norm_le ht : ‖pt2 1 t‖ ≤ 2)
  rw [mul_one] at hf
  linarith only [hc, (abs_le.mp hf).1, hw]
private theorem drop_ray_of_residual (w : Pt 1) (t : ℝ) (hw : 0 ≤ w.fst) :
    ‖w - (‖w‖ / ‖pt2 1 t‖) • pt2 1 t‖ ≤ 2 * |w.snd 0 - t * w.fst| := by
  let e := pt2 1 t
  let k := ‖w‖ / ‖e‖
  have he : 0 < ‖e‖ := norm_pos_iff.mpr (drop_ray_nonzero t)
  have hf : ‖w - w.fst • e‖ = |w.snd 0 - t * w.fst| := by
    rw [← drop_pt2_coords (w - w.fst • e), apGeom_pt2_norm]
    change Real.sqrt ((w.fst - w.fst * 1) ^ 2 + (w.snd 0 - w.fst * t) ^ 2) = _
    rw [mul_one, sub_self, zero_pow (by decide : (2 : ℕ) ≠ 0), zero_add, Real.sqrt_sq_eq_abs, mul_comm w.fst t]
  have hg : ‖w.fst • e - k • e‖ ≤ ‖w - w.fst • e‖ := by
    rw [← sub_smul, norm_smul, Real.norm_eq_abs, ← abs_of_nonneg he.le, ← abs_mul]
    rw [sub_mul, show k * ‖e‖ = ‖w‖ from div_mul_cancel₀ _ he.ne']
    have hh := abs_norm_sub_norm_le (w.fst • e) w
    rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg hw, norm_sub_rev] at hh
    exact hh
  linarith only [norm_sub_le_norm_sub_add_norm_sub w (w.fst • e) (k • e), hf, hg]

private theorem drop_ray_shape_gap (μ : PtNorm 1) (B : ℝ)
    (hB : ∀ w : Pt 1, μ.1 w ≤ B * ‖w‖) (hB₀ : 0 ≤ B)
    {e u w : Pt 1} (he : e ≠ 0) (huw : ‖u‖ ≤ ‖w‖)
    {Eu Ew : ℝ} (hu : ‖u - (‖u‖ / ‖e‖) • e‖ ≤ Eu)
    (hw : ‖w - (‖w‖ / ‖e‖) • e‖ ≤ Ew) :
    μ.1 e / ‖e‖ * ‖u‖ - B * (2 * Ew + Eu) ≤ μ.1 w - μ.1 (w - u) := by
  let a := ‖u‖ / ‖e‖
  let b := ‖w‖ / ‖e‖
  have he₀ := norm_pos_iff.mpr he
  have hb : 0 ≤ b := by positivity
  have hab : a ≤ b := div_le_div_of_nonneg_right huw he₀.le
  have hwl : b * μ.1 e ≤ μ.1 w + B * Ew := by
    have hh := map_add_le_add μ.1 w (b • e - w)
    rw [add_sub_cancel, map_smul_eq_mul, Real.norm_eq_abs, abs_of_nonneg hb] at hh
    have hw' : ‖b • e - w‖ ≤ Ew := by rwa [norm_sub_rev]
    have h := (hB (b • e - w)).trans (mul_le_mul_of_nonneg_left hw' hB₀)
    linarith only [hh, h]
  have hwu : μ.1 (w - u) ≤ (b - a) * μ.1 e + B * (Ew + Eu) := by
    have heq : w - u = (b - a) • e + ((w - b • e) - (u - a • e)) := by
      rw [sub_smul]
      abel
    conv_lhs => rw [heq]
    apply (map_add_le_add μ.1 _ _).trans
    rw [map_smul_eq_mul, Real.norm_eq_abs, abs_of_nonneg (sub_nonneg.mpr hab)]
    exact add_le_add_right ((hB _).trans (mul_le_mul_of_nonneg_left
      ((norm_sub_le _ _).trans (add_le_add hw hu)) hB₀)) _
  have ha : a * μ.1 e = μ.1 e / ‖e‖ * ‖u‖ := by dsimp [a]; ring
  linarith only [hwl, hwu, ha]

private theorem drop_gain_heavy_finset {u v : Vertex 1} (γ : (latticeGraph 1).Walk u v)
    (hγ : γ.IsPath) (ω : Config 1) (b : ℝ≥0) :
    ((walkEdgeFinset γ).filter fun e => b ≤ ω e).card = heavyCount b ω γ := by
  classical
  have hn : (γ.darts.map (fun d => (⟨d.edge, d.edge_mem⟩ : Edge 1))).Nodup := by
    refine List.Nodup.of_map Subtype.val ?_
    simpa only [Walk.edges, List.map_map, Function.comp_def] using hγ.isTrail.edges_nodup
  unfold walkEdgeFinset heavyCount
  have hf : ({e ∈ (γ.darts.map (fun d => (⟨d.edge, d.edge_mem⟩ : Edge 1))).toFinset |
      b ≤ ω e}) = ((γ.darts.map (fun d => (⟨d.edge, d.edge_mem⟩ : Edge 1))).filter
        (fun e => decide (b ≤ ω e))).toFinset := by
    rw [List.toFinset_filter]
    ext e
    simp
  rw [hf, List.toFinset_card_of_nodup (hn.filter _), List.filter_map, List.length_map]
  rfl
private theorem drop_gain_savings (K : StripCompetition) (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (ω : Config 1) (S : Finset (Edge 1)) (c : ℝ) (ε : unitInterval)
    {v₀ v : ℝ≥0} (hv : v₀ < v) {a b x y : Vertex 1}
    (γ : (latticeGraph 1).Walk a b) (hγ : γ.IsPath)
    (σ : (latticeGraph 1).Walk x y) (hσ : σ.IsPath)
    (hsub : walkEdgeFinset σ ⊆ walkEdgeFinset γ) (hS : walkEdgeFinset σ ⊆ S)
    (k g : ℝ) (hk : k ≤ heavyCount v ω σ)
    (hsize : 8 ≤ (k / 2) * ((ε : ℝ) * (F (Iic v₀)).toReal))
    (hgain : g ≤ ((v : ℝ) - v₀) * ((k / 2) * ((ε : ℝ) * (F (Iic v₀)).toReal) / 2)) :
    S.Nonempty ∧ ∃ typ : Bool, (2 : ℝ≥0∞)⁻¹ ≤ apertureDropLaw F S {q |
      (walkCost (K.dropConfig S ε ω c typ q) γ : ℝ) + g ≤ (walkCost ω γ : ℝ)} := by
  classical
  let label := edgeLabel 0 K.N ω (K.I₁.image (vtx 0)) (fun x => K.G₁ (vtxY x))
    (K.I₂.image (vtx 0)) (fun x => K.G₂ (vtxY x) + c)
  let W := (walkEdgeFinset σ).filter (fun e => v ≤ ω e)
  let W₁ := W.filter (fun e => label e = true)
  let W₂ := W.filter (fun e => label e = false)
  have hc : W₁.card + W₂.card = W.card := by
    simpa only [W₁, W₂, Bool.not_eq_true] using
      Finset.card_filter_add_card_filter_not (s := W) (p := fun e => label e = true)
  obtain ⟨typ, ht⟩ : ∃ typ : Bool,
      k / 2 ≤ ((W.filter fun e => label e = typ).card : ℝ) := by
    have hc' : (W₁.card : ℝ) + W₂.card = W.card := by exact_mod_cast hc
    have hk' : k ≤ (W.card : ℝ) := by rwa [drop_gain_heavy_finset σ hσ ω v]
    rcases le_total (W₁.card : ℝ) W₂.card with h | h
    · exact ⟨false, show k / 2 ≤ (W₂.card : ℝ) by linarith only [hk', hc', h]⟩
    · exact ⟨true, show k / 2 ≤ (W₁.card : ℝ) by linarith only [hk', hc', h]⟩
  let T := W.filter (fun e => label e = typ)
  let H := S.attach.filter (fun e : S => e.1 ∈ T)
  have hTS : T ⊆ S := fun e he => hS ((Finset.mem_filter.mp (Finset.mem_filter.mp he).1).1)
  have hTγ : T ⊆ walkEdgeFinset γ := fun e he => hsub ((Finset.mem_filter.mp (Finset.mem_filter.mp he).1).1)
  have hHT : H.image Subtype.val = T := by
    ext e
    simp only [H, Finset.mem_image, Finset.mem_filter, Finset.mem_attach, true_and]
    exact ⟨fun ⟨a, ha, he⟩ => he ▸ ha, fun he => ⟨⟨e, hTS he⟩, he, rfl⟩⟩
  have hcard : H.card = T.card := by
    rw [← hHT, Finset.card_image_of_injective _ Subtype.val_injective]
  let P₀ := (ε : ℝ) * (F (Iic v₀)).toReal
  have hP₀ : 0 ≤ P₀ := mul_nonneg ε.2.1 ENNReal.toReal_nonneg
  have hbound := mul_le_mul_of_nonneg_right ht hP₀
  change k / 2 * P₀ ≤ (T.card : ℝ) * P₀ at hbound
  rw [← hcard] at hbound
  have hsz : 8 ≤ (H.card : ℝ) * P₀ := hsize.trans hbound
  have hH : H.Nonempty := by
    rw [← Finset.card_pos]
    by_contra! h
    rw [Nat.eq_zero_of_le_zero h, Nat.cast_zero, zero_mul] at hsz
    norm_num at hsz
  obtain ⟨e, _⟩ := hH
  refine ⟨⟨e.1, e.2⟩, typ, (drop_gain_coin_count F S H ε v₀ hsz).trans (measure_mono ?_)⟩
  intro q hq
  let G := Iio ε ×ˢ Iic v₀
  let ω' := K.dropConfig S ε ω c typ q
  have hm := K.dropConfig_le S ε ω c typ q
  have he (e : S) (he : e ∈ H) : ((v : ℝ) - v₀) *
      G.indicator (fun _ => (1 : ℝ)) (q.1 e, q.2 e) ≤ (ω e.1 : ℝ) - ω' e.1 := by
    have hT : e.1 ∈ T := (Finset.mem_filter.mp he).2
    have hlabel := (Finset.mem_filter.mp hT).2
    have hweight := (Finset.mem_filter.mp (Finset.mem_filter.mp hT).1).2
    by_cases h : (q.1 e, q.2 e) ∈ G
    · have hcoin : (q.1 e : ℝ) < ε := h.1
      have hfresh : q.2 e ≤ v₀ := h.2
      have hw : q.2 e ≤ ω e.1 := hfresh.trans (hv.le.trans hweight)
      have hpatch : ω' e.1 = q.2 e := by
        dsimp only [ω', StripCompetition.dropConfig]
        rw [dite_eq_left e.2, ite_eq_left ⟨hlabel, hcoin⟩, min_eq_right hw]
      rw [Set.indicator_of_mem h, mul_one, hpatch]
      exact sub_le_sub (by exact_mod_cast hweight) (by exact_mod_cast hfresh)
    · rw [Set.indicator_of_notMem h, mul_zero]
      exact sub_nonneg.mpr (by exact_mod_cast hm e.1)
  have hsum : ((v : ℝ) - v₀) *
      (∑ e ∈ H, G.indicator (fun _ => (1 : ℝ)) (q.1 e, q.2 e)) ≤
        (walkCost ω γ : ℝ) - (walkCost ω' γ : ℝ) := by
    rw [Finset.mul_sum, walkCost_eq_sum_walkEdgeFinset ω γ hγ,
      walkCost_eq_sum_walkEdgeFinset ω' γ hγ, ← Finset.sum_sub_distrib]
    refine (Finset.sum_le_sum he).trans ?_
    rw [← Finset.sum_image (s := H) (f := fun e : Edge 1 => (ω e : ℝ) - ω' e) (by
      intro a _ b _ hab
      exact Subtype.ext hab), hHT]
    exact Finset.sum_le_sum_of_subset_of_nonneg hTγ (fun e _ _ =>
      sub_nonneg.mpr (by exact_mod_cast hm e))
  have hd : 0 ≤ (v : ℝ) - v₀ := sub_nonneg.mpr (by exact_mod_cast hv.le)
  have hq' : (H.card : ℝ) * P₀ / 2 ≤
      ∑ e ∈ H, G.indicator (fun _ => (1 : ℝ)) (q.1 e, q.2 e) := hq
  have hle := hgain.trans ((mul_le_mul_of_nonneg_left
    ((div_le_div_of_nonneg_right hbound (by norm_num)).trans hq') hd).trans hsum)
  change (walkCost ω' γ : ℝ) + g ≤ _
  linarith only [hle]

private theorem drop_sublinear {a : ℝ} (ha : a < 1) (C : ℝ) {k : ℝ} (hk : 0 < k) :
    ∀ᶠ l : ℝ in atTop, C * l ^ a ≤ k * l := by
  filter_upwards [(tendsto_rpow_atTop (sub_pos.mpr ha)).eventually_ge_atTop (C / k),
    eventually_gt_atTop (0 : ℝ)] with l hl hl₀
  have hh := (div_le_iff₀ hk).mp hl
  have hh' := mul_le_mul_of_nonneg_right hh (Real.rpow_nonneg hl₀.le a)
  rw [mul_comm _ k, mul_assoc, ← Real.rpow_add hl₀, sub_add_cancel, Real.rpow_one] at hh'
  exact hh'
private theorem drop_box_norm {p x : Vertex 1} {l : ℝ} (hx : InTestSquare 3 p l x) :
    ‖point x - point p‖ ≤ 6 * l := by
  rw [← drop_pt2_coords (point x - point p), apGeom_pt2_norm]
  obtain ⟨h₁, h₂⟩ := hx
  push_cast at h₁ h₂
  change Real.sqrt (((x.1 : ℝ) - p.1) ^ 2 + ((x.2 0 : ℝ) - p.2 0) ^ 2) ≤ 6 * l
  have hl : 0 ≤ l := by linarith only [h₁, abs_nonneg ((x.1 : ℝ) - p.1)]
  rw [Real.sqrt_le_left (by positivity)]
  have h₁' := mul_le_mul h₁ h₁ (abs_nonneg _) (by positivity : 0 ≤ 3 * l)
  have h₂' := mul_le_mul h₂ h₂ (abs_nonneg _) (by positivity : 0 ≤ 3 * l)
  nlinarith only [h₁', h₂', sq_abs ((x.1 : ℝ) - p.1), sq_abs ((x.2 0 : ℝ) - p.2 0), sq_nonneg l]

private theorem drop_kept_at_contact (K : StripCompetition) (hN : 2 ≤ K.N) (h₁ : K.I₁.Nonempty)
    (ω : Config 1) (c h : ℝ) (p : Vertex 1) (hh : 0 ≤ h) (hc : K.IsContact ω c h p)
    (T : ℝ) (hT : (K.D ω c p).toReal + h < T) {S : Finset (Edge 1)} {ω' : Config 1}
    (hout : ∀ e ∉ S, ω' e = ω e) (hmono : ω' ≤ ω)
    (hgap : ∀ e ∈ S, ∀ z ∈ (e : Sym2 (Vertex 1)), (T : EReal) ≤ K.D ω c z) :
    K.D ω' c p = K.D ω c p ∧ K.HasStrictWitnesses ω' c h p := by
  have hp := K.contact_inStrip ω hc
  have keep x (hx : stripTime 0 K.N ω p x ≤ ENNReal.ofReal h) := by
    have hxs := contact_inStrip_of_dist_lt_top hp (hx.trans_lt ENNReal.ofReal_lt_top)
    refine drop_arrival_preserved_below K hout hmono c T hgap x ?_
    rw [← K.contactD_coe hN h₁ ω c hxs, EReal.coe_lt_coe_iff]
    exact (K.contactD_le_add_dist hN h₁ ω c hp hxs).trans_lt
      ((add_le_add_right ((contactDist_le_iff hN ω hp hxs hh).mpr hx) _).trans_lt hT)
  have hDp : K.D ω c p < (T : EReal) := by
    rw [← K.contactD_coe hN h₁ ω c hp, EReal.coe_lt_coe_iff]
    linarith only [hT, hh]
  obtain ⟨_, ⟨x, hx, hx'⟩, ⟨y, hy, hy'⟩⟩ := hc
  exact ⟨(drop_arrival_preserved_below K hout hmono c T hgap p hDp).1,
    ⟨x, (drop_stripTime_mono hmono _ _ _).trans hx, (keep x hx).2.1 hx'⟩,
    ⟨y, (drop_stripTime_mono hmono _ _ _).trans hy, (keep y hy).2.2 hy'⟩⟩

/-- A successful drop at a regular contact with sufficient remaining strip width. -/
theorem exists_apertureDrop_gain_of_bounds_of_inputs
    (h_exists_angle_le_of_regAbove_of_bounds :
      ∀ (μ : PtNorm 1) (t₀ : ℝ) (_ht₀ : |t₀| ≤ 1)
          (d₀ D₀ b₀ δ r : ℝ) (_hd₀ : 0 < d₀) (_hD₀ : 0 < D₀) (_hδ : 1 / 2 < δ) (_hδ₁ : δ ≤ 1) (_hr : 0 < r)
          (_hG : ∀ v : ℝ, |v| ≤ r → d₀ * v ^ 2 ≤ slopeCost μ (t₀ + v) - slopeCost μ t₀ - b₀ * v ∧
              slopeCost μ (t₀ + v) - slopeCost μ t₀ - b₀ * v ≤ D₀ * |v| ^ (1 + δ))
          (α L : ℝ) (_hα : 0 < α) (_hL : 0 < L)
          (v : ℝ≥0) (θ aS C c₁ Cs : ℝ) (_hθ : 0 < θ) (_haS : 1 / 2 < aS)
          (_haS₁ : aS < 0.6) (_haSδ : aS < δ) (_hC : 0 < C) (_hc₁ : 0 < c₁) (_hCs : 0 < Cs),
          ∃ A η l₀ : ℝ, 0 < A ∧ 0 < η ∧ η < 1 / 10 ∧ 1 ≤ l₀ ∧
            (∀ (N : ℤ), 2 ≤ N → ∀ (p : Vertex 1), InStrip 0 N p →
              ∀ l : ℝ, l₀ ≤ l → 4 * l ≤ ((N - p.1 : ℤ) : ℝ) →
              ∀ (ω : Config 1), RegAbove μ v θ aS C c₁ Cs N p l ω →
              ∀ f : ℤ → ℝ,
                (∀ i j : ℤ, |(f i + b₀ * i) - (f j + b₀ * j)| ≤ L * (N : ℝ) ^ (-α) * |(i : ℝ) - j|) →
                ∀ (j : ℤ) (γ : (latticeGraph 1).Walk p (vtx N j)),
                  IsStripWalk 0 N γ → γ.IsPath →
                  (((walkCost ω γ : ℝ) + f j : ℝ) : EReal) = termCost N ω f p →
                  ∀ z ∈ γ.support, l ≤ ‖point z - point p‖ →
                    InnerProductGeometry.angle (point z - point p) (pt2 1 t₀) ≤
                      A * ‖point z - point p‖ ^ (-η)) ∧
            (∀ (N : ℤ), 2 ≤ N → ∀ a i j : ℤ,
              |((j : ℝ) - i) / N - t₀| ≤ L * (N : ℝ) ^ (-α) →
              ∀ l : ℝ, l₀ ≤ l → 4 * l ≤ N → ∀ ω : Config 1,
              RegAbove μ v θ aS C c₁ Cs N (vtx a i) l ω →
              RegAbove μ v θ aS C c₁ Cs N (vtx (a + N) j) l ω →
              ∀ γ : (latticeGraph 1).Walk (vtx a i) (vtx (a + N) j), γ.IsPath →
                walkCost ω γ = passageTime ω (vtx a i) (vtx (a + N) j) →
                ∀ z ∈ γ.support,
                  (l ≤ ‖point z - point (vtx a i)‖ →
                    InnerProductGeometry.angle (point z - point (vtx a i)) (pt2 1 t₀) ≤
                      A * ‖point z - point (vtx a i)‖ ^ (-η)) ∧
                  (l ≤ ‖point (vtx (a + N) j) - point z‖ →
                    InnerProductGeometry.angle (point (vtx (a + N) j) - point z) (pt2 1 t₀) ≤
                      A * ‖point (vtx (a + N) j) - point z‖ ^ (-η))))
    (h_exists_regAbove_estimates :
      ∀ (μ : PtNorm 1) (v : ℝ≥0) (θ aS C c₁ Cs : ℝ)
          (_hθ : 0 < θ) (_haS : 1 / 2 < aS) (_haS₁ : aS < 0.6)
          (_hC : 0 < C) (_hc₁ : 0 < c₁) (_hCs : 0 < Cs),
          ∃ A l₀ : ℝ, 1 ≤ A ∧ 1 ≤ l₀ ∧ ∀ (N : ℤ), 2 ≤ N → ∀ (p : Vertex 1) (l : ℝ), l₀ ≤ l → ∀ ω : Config 1,
            RegAbove μ v θ aS C c₁ Cs N p l ω →
            ∀ R : ℝ, l ≤ R → ∀ x y : Vertex 1,
              ‖point x - point p‖ ≤ R → ‖point y - point p‖ ≤ R →
              |(passageTime ω x y : ℝ) - μ.1 (point y - point x)| ≤ A * R ^ aS ∧
              (∀ γ : (latticeGraph 1).Walk x y, γ.IsPath → walkCost ω γ = passageTime ω x y →
                (γ.length : ℝ) ≤ A * (‖point y - point x‖ + R ^ aS)) ∧
              (∀ γ : (latticeGraph 1).Walk x y, γ.IsPath →
                A * R ^ aS ≤ (γ.length : ℝ) → (γ.length : ℝ) ≤ A * R →
                θ * γ.length ≤ heavyCount v ω γ) ∧
              (InStrip 0 N x → InStrip 0 N y →
                (stripTime 0 N ω x y).toReal ≤ A * (‖point y - point x‖ + R ^ aS) ∧
                ((A * R) ^ (0.9 : ℝ) ≤ N →
                  |(stripTime 0 N ω x y).toReal - μ.1 (point y - point x)| ≤ A * R ^ (0.85 : ℝ))))
    (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hzero : F {0} < ENNReal.ofReal (bondCriticalProb 1)) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) (t₀ : ℝ) (ht₀ : |t₀| ≤ 1)
    (d₀ D₀ b₀ δ r : ℝ) (hd₀ : 0 < d₀) (hD₀ : 0 < D₀) (hδ : 1 / 2 < δ) (hδ₁ : δ ≤ 1) (hr : 0 < r)
    (hG : ∀ v : ℝ, |v| ≤ r → d₀ * v ^ 2 ≤ slopeCost μ (t₀ + v) - slopeCost μ t₀ - b₀ * v ∧
        slopeCost μ (t₀ + v) - slopeCost μ t₀ - b₀ * v ≤ D₀ * |v| ^ (1 + δ))
    (α : ℝ) (hα : 0 < α) (v : ℝ≥0) (hv : minWeight F < v) (θ aS C c₁ Cs : ℝ)
    (hθ : 0 < θ) (haS : 1 / 2 < aS) (haS₁ : aS < 0.6) (haSδ : aS < δ)
    (hC : 0 < C) (hc₁ : 0 < c₁) (hCs : 0 < Cs) :
    ∃ B η L A N₀ h₀ : ℝ, 0 < η ∧ η < 1 / 10 ∧ 10 / η < B ∧ 1 ≤ L ∧ 1 ≤ A ∧ 2 ≤ N₀ ∧ 1 ≤ h₀ ∧
      ∀ (K : StripCompetition), N₀ ≤ K.N → K.I₁.Nonempty → K.I₂.Nonempty →
      (∀ i j : ℤ, |(K.F i + b₀ * i) - (K.F j + b₀ * j)| ≤ (K.N : ℝ) ^ (-α) * |(i : ℝ) - j|) →
      ∀ (h c : ℝ) (p : Vertex 1), h₀ ≤ h → let l := h ^ B
      4 * l ≤ ((K.N - p.1 : ℤ) : ℝ) →
      let S := apertureDropTube K.N p t₀ η L l
      let ε := h ^ 2 / l
      ∀ᵐ ω ∂P, K.IsContact ω c h p → RegAbove μ v θ aS C c₁ Cs K.N p l ω → S.Nonempty ∧
        (∀ typ q, let ω' := K.dropConfig S ε ω c typ q
          K.D ω' c p = K.D ω c p ∧ K.HasStrictWitnesses ω' c h p ∧
          K.U ω' c ≤ K.U ω c ∧ K.U ω c ≤ K.U ω' c + ((A * l : ℝ) : EReal) ∧
          (∀ x y : Vertex 1, InStrip 0 K.N x → InStrip 0 K.N y →
            stripTime 0 K.N ω x y ≤ stripTime 0 K.N ω' x y + ENNReal.ofReal (A * l))) ∧
        ∃ typ : Bool, 1 / 2 ≤ apertureDropLaw F S {q |
          let ω' := K.dropConfig S ε ω c typ q
          K.D ω' c p + K.V ω' p ≤ K.U ω c - ((20 * h : ℝ) : EReal)} := by
  classical
  obtain ⟨Aₜ, η, lₜ, hAₜ, hη, hη₁, hlₜ, hangle, _⟩ :=
    h_exists_angle_le_of_regAbove_of_bounds μ t₀ ht₀ d₀ D₀ b₀ δ r hd₀ hD₀ hδ hδ₁ hr hG α 1 hα one_pos
      v θ aS C c₁ Cs hθ haS haS₁ haSδ hC hc₁ hCs
  obtain ⟨Aᵣ, lᵣ, hAᵣ, hlᵣ, hreg⟩ := h_exists_regAbove_estimates μ v θ aS C c₁ Cs hθ haS haS₁ hC hc₁ hCs
  obtain ⟨D, hD, hnorm⟩ := drop_norm_upper μ
  obtain ⟨v₀, hv₀, hv₀v⟩ := exists_between hv
  let ρ := (F (Iic v₀)).toReal
  have hρ : 0 < ρ := reg_measure_Iic_pos_of_minWeight_lt F hv₀
  let s := (v : ℝ) - v₀
  have hs : 0 < s := sub_pos.mpr (by exact_mod_cast hv₀v)
  let e := pt2 1 t₀
  have he := drop_ray_nonzero t₀
  let m := μ.1 e / ‖e‖
  have hm : 0 < m := div_pos (lt_of_le_of_ne (apply_nonneg μ.1 e)
    (fun h => he (μ.2 e h.symm))) (norm_pos_iff.mpr he)
  let κ := m / 8
  have hκ : 0 < κ := by positivity
  let L := 1 + 8 * Aₜ
  let B := max 3 (10 / η + 1)
  have hB : 2 ≤ B := (by norm_num : (2 : ℝ) ≤ 3).trans (le_max_left _ _)
  let A := 24 * Aᵣ
  have hvertical := abs_lt_norm_e2_of_bounds μ t₀ d₀ D₀ b₀ δ r hd₀ hD₀ hδ hδ₁ hr hG
  let k₀ := (μ.1 (pt2 0 1) - |b₀|) / 2
  have hk₀ : 0 < k₀ := by dsimp [k₀]; linarith
  obtain ⟨N₁, hN₁⟩ := eventually_atTop.mp (drop_sublinear (a := 1 - α) (by linarith) 1 hk₀)
  obtain ⟨R₀, hR₀⟩ := eventually_atTop.mp (show ∀ᶠ l : ℝ in atTop,
      (4 * Aₜ) * l ^ (1 - η) ≤ (1 / 4) * l ∧
      (D * (8 * Aₜ + 2 * L)) * l ^ (1 - η) ≤ κ * l ∧
      (2 * Aᵣ * 8 ^ (0.85 : ℝ)) * l ^ (0.85 : ℝ) ≤ κ * l ∧
      (8 * Aᵣ) ^ (0.9 : ℝ) * l ^ (0.9 : ℝ) ≤ l ∧
      (Aᵣ * 8 ^ aS) * l ^ aS ≤ (1 / 2) * l from by
    filter_upwards [drop_sublinear (a := 1 - η) (by linarith) (4 * Aₜ) (k := 1 / 4) (by norm_num),
      drop_sublinear (a := 1 - η) (by linarith) (D * (8 * Aₜ + 2 * L)) hκ,
      drop_sublinear (a := 0.85) (by norm_num) (2 * Aᵣ * 8 ^ (0.85 : ℝ)) hκ,
      drop_sublinear (a := 0.9) (by norm_num) ((8 * Aᵣ) ^ (0.9 : ℝ)) one_pos,
      drop_sublinear (a := aS) (by linarith) (Aᵣ * 8 ^ aS) (k := 1 / 2) (by norm_num)] with l h₁ h₂ h₃ h₄ h₅
    exact ⟨h₁, h₂, h₃, by simpa only [one_mul] using h₄, h₅⟩)
  let N₀ := max 2 N₁
  let h₀ := max (max 4 (max lₜ (max lᵣ R₀))) (max (2 / κ) (max (32 / (θ * ρ)) (168 / (s * θ * ρ))))
  have hh₀ : 4 ≤ h₀ := (le_max_left _ _).trans (le_max_left _ _)
  refine ⟨B, η, L, A, N₀, h₀, hη, hη₁, ?_, ?_, ?_, le_max_left _ _, (by norm_num : (1 : ℝ) ≤ 4).trans hh₀, ?_⟩
  · exact (lt_add_one _).trans_le (le_max_right _ _)
  · dsimp [L]; linarith
  · dsimp [A]; linarith
  intro K hKN h₁ h₂ hF h c p hh l hwidth S ε
  have hNreal : (2 : ℝ) ≤ K.N := (le_max_left _ _).trans hKN
  have hN : 2 ≤ K.N := by exact_mod_cast hNreal
  have hh₄ := hh₀.trans hh
  have hh₁ : 1 ≤ h := by linarith
  have hl₂ : h ^ 2 ≤ l := by
    dsimp [l]
    rw [← Real.rpow_natCast]
    exact Real.rpow_le_rpow_of_exponent_le hh₁ (by exact_mod_cast hB)
  have hhl : h ≤ l := (by nlinarith only [sq_nonneg (h - 1), hh₁] : h ≤ h ^ 2).trans hl₂
  have hl₄ := hh₄.trans hhl
  have hl₁ := hh₁.trans hhl
  have hlpos := zero_lt_one.trans_le hl₁
  have h₀l := hh.trans hhl
  have htl : lₜ ≤ l := (le_max_left _ _).trans ((le_max_right _ _).trans
    ((le_max_left _ _).trans h₀l))
  have hrl : lᵣ ≤ l := (le_max_left _ _).trans ((le_max_right _ _).trans
    ((le_max_right _ _).trans ((le_max_left _ _).trans h₀l)))
  have hRl : R₀ ≤ l := (le_max_right _ _).trans ((le_max_right _ _).trans
    ((le_max_right _ _).trans ((le_max_left _ _).trans h₀l)))
  obtain ⟨herr₁, herr₂, herr₃, herr₄, herr₅⟩ := hR₀ l hRl
  have heps : ε ∈ unitInterval := ⟨by dsimp [ε]; positivity,
    (div_le_iff₀ hlpos).mpr (by simpa only [one_mul] using hl₂)⟩
  let eps : unitInterval := ⟨ε, heps⟩
  have hsmall : h ≤ κ * l / 2 := by
    have hhκ : 2 / κ ≤ h := (le_max_left _ _).trans ((le_max_right _ _).trans hh)
    have hκh := (div_le_iff₀ hκ).mp hhκ
    nlinarith only [mul_le_mul_of_nonneg_right hκh (show 0 ≤ h by positivity),
      mul_le_mul_of_nonneg_left hl₂ hκ.le]
  have hNα : (K.N : ℝ) ^ (-α) ≤ k₀ := by
    have hn := hN₁ (K.N : ℝ) ((le_max_right _ _).trans hKN)
    have hn₀ : 0 < (K.N : ℝ) := by linarith
    have heq : (K.N : ℝ) ^ (1 - α) = (K.N : ℝ) ^ (-α) * K.N := by
      rw [show 1 - α = -α + 1 by ring, Real.rpow_add_one hn₀.ne']
    rw [one_mul, heq] at hn
    exact le_of_mul_le_mul_right hn hn₀
  have hFl : ∀ i j : ℤ, |K.F i - K.F j| ≤
      (μ.1 (pt2 0 1) - k₀) * |(i : ℝ) - j| := by
    intro i j
    have hhF := hF i j
    have h := abs_sub ((K.F i + b₀ * i) - (K.F j + b₀ * j)) (b₀ * ((i : ℝ) - j))
    rw [show (K.F i + b₀ * i) - (K.F j + b₀ * j) - b₀ * ((i : ℝ) - j) =
      K.F i - K.F j by ring, abs_mul] at h
    calc
      _ ≤ ((K.N : ℝ) ^ (-α) + |b₀|) * |(i : ℝ) - j| := by
        rw [add_mul]
        linarith only [h, hhF]
      _ ≤ _ := mul_le_mul_of_nonneg_right (by dsimp [k₀] at hNα ⊢; linarith) (abs_nonneg _)
  filter_upwards [ae_exists_termCost_eq_of_vertical_gap F hexp hzero P hP μ hμ k₀ hk₀] with ω hω
  intro hc hregω
  have hp := K.contact_inStrip ω hc
  obtain ⟨j, γ, hγs, hγ, hV⟩ := hω K.N hN K.F hFl p hp
  change K.V ω p = ((↑(walkCost ω γ) + K.F j : ℝ) : EReal) at hV
  have hj := crude_inStrip_vtx_right (by omega : 0 ≤ K.N) j
  have hy₀ : 4 * l ≤ ‖point (vtx K.N j) - point p‖ := by
    have h := stripCompare_abs_fst_le_norm (point (vtx K.N j) - point p)
    change |(K.N : ℝ) - p.1| ≤ _ at h
    rw [Int.cast_sub] at hwidth
    exact (hwidth.trans (le_abs_self _)).trans h
  have hcost : (walkCost ω γ : ℝ≥0∞) = stripTime 0 K.N ω p (vtx K.N j) := by
    refine le_antisymm ?_ (stripTime_le_walkCost _ _ _ _ hγs)
    have ht : K.V ω p ≤ (stripTime 0 K.N ω p (vtx K.N j) : EReal) + (K.F j : EReal) := iInf_le _ j
    rw [hV, ← contactDist_coe hN ω hp hj, ← EReal.coe_add, EReal.coe_le_coe_iff] at ht
    have hh' : (walkCost ω γ : ℝ) ≤ contactDist K.N ω p (vtx K.N j) := by linarith
    exact (ENNReal.toReal_le_toReal ENNReal.coe_ne_top (contact_stripTime_lt_top hN ω hp hj).ne).mp
      (by simpa only [ENNReal.coe_toReal, contactDist] using hh')
  have htail z hz hzl := hangle K.N hN p hp l htl hwidth ω hregω K.F
      (by simpa only [one_mul] using hF) j γ hγs hγ hV.symm z hz hzl
  have hnear (z : Vertex 1) (hz : z ∈ γ.support) (hlo : l ≤ ‖point z - point p‖)
      (hhi : ‖point z - point p‖ ≤ 4 * l) :
      ‖(point z - point p) - (‖point z - point p‖ / ‖e‖) • e‖ ≤ (4 * Aₜ) * l ^ (1 - η) := by
    let d := ‖point z - point p‖
    have hd : 0 < d := hlpos.trans_le hlo
    refine (drop_norm_sub_ray _ _ he).trans ?_
    have hmon := Real.rpow_le_rpow_of_nonpos hlpos hlo (show -η ≤ 0 by linarith)
    have h := (mul_le_mul_of_nonneg_left (htail z hz hlo) hd.le).trans
      (mul_le_mul hhi (mul_le_mul_of_nonneg_left hmon hAₜ.le)
        (by positivity) (by positivity))
    have heq : (4 * l) * (Aₜ * l ^ (-η)) = (4 * Aₜ) * l ^ (1 - η) := by
      rw [show l ^ (1 - η) = l * l ^ (-η) by
        rw [show 1 - η = 1 + -η by ring, Real.rpow_add hlpos, Real.rpow_one]]
      ring
    exact h.trans_eq heq
  obtain ⟨i, _, hiy, hiY, _⟩ := drop_radial_hit γ (r := 3.5 * l) (by positivity)
    (by linarith only [hy₀, hlpos])
  let y := γ.getVert i
  have hy : y ∈ γ.support := γ.getVert_mem_support i
  have hys := contact_support_inStrip γ hγs hp hy
  have hry : ‖point y - point p‖ ≤ 4 * l := by linarith only [hiY, hl₄]
  have hηy := hnear y hy (by linarith only [hiy, hlpos]) hry
  let R := 8 * l
  have hR : l ≤ R := by dsimp [R]; linarith
  have hR₁ : 1 ≤ R := hl₁.trans hR
  have htR : (Aᵣ * R) ^ (0.9 : ℝ) ≤ K.N := by
    rw [show Aᵣ * R = (8 * Aᵣ) * l by dsimp [R]; ring, Real.mul_rpow (by positivity) hlpos.le]
    rw [Int.cast_sub] at hwidth
    have hp₀ : 0 ≤ (p.1 : ℝ) := by exact_mod_cast hp.1
    linarith only [herr₄, hwidth, hp₀, hlpos]
  have hg (x z : Vertex 1) (hx : ‖point x - point p‖ ≤ R) (hz : ‖point z - point p‖ ≤ R) :=
    hreg K.N hN p l hrl ω hregω R hR x z hx hz
  have hysR : ‖point y - point p‖ ≤ R := hry.trans (by dsimp [R]; linarith)
  have hshape x z hx hz hxs hzs := ((hg x z hx hz).2.2.2 hxs hzs).2 htR
  let T := (K.D ω c p).toReal + κ * l
  have hT (f : Edge 1) (hf : f ∈ S) (x : Vertex 1) (hxf : x ∈ (f : Sym2 (Vertex 1))) :
      (T : EReal) ≤ K.D ω c x := by
    obtain ⟨hxs, hxp, hxl, hxu, hres⟩ := mem_apertureDropTube.mp hf x hxf
    have hxfst : 0 ≤ (point x - point p).fst := by
      change 0 ≤ (x.1 : ℝ) - p.1
      exact sub_nonneg.mpr (by exact_mod_cast hxp)
    have heₓ := drop_ray_of_residual (point x - point p) t₀ hxfst
    have hsx : |(point x - point p).snd 0 - t₀ * (point x - point p).fst| ≤ L * l ^ (1 - η) := hres
    have hnormgap := drop_ray_shape_gap μ D hnorm (by linarith) he
      (show ‖point x - point p‖ ≤ ‖point y - point p‖ by linarith only [hxu, hiy, hlpos])
      (heₓ.trans (mul_le_mul_of_nonneg_left hsx (by norm_num))) hηy
    rw [show point y - point p - (point x - point p) = point y - point x by abel] at hnormgap
    have hxyR : ‖point x - point p‖ ≤ R := hxu.trans (by dsimp [R]; linarith)
    have hpy := (abs_le.mp (hshape p y (by simpa using (show 0 ≤ R by positivity)) hysR hp hys)).1
    have hxy := (abs_le.mp (hshape x y hxyR hysR hxs hys)).2
    have hpV : K.V ω p = (stripTime 0 K.N ω p (vtx K.N j) : EReal) + (K.F j : EReal) := by
      rw [hV, EReal.coe_add, ← EReal.coe_nnreal_eq_coe_real, hcost]
    have hD₁ := K.contactD_tail_bound hN h₁ h₂ ω hp hc hpV γ hγs hcost hy
    have hD₂ := K.contactD_le_add_dist hN h₁ ω c hxs hys
    rw [← K.contactD_coe hN h₁ ω c hxs, EReal.coe_le_coe_iff]
    have hshapeErr : 2 * (Aᵣ * R ^ (0.85 : ℝ)) ≤ κ * l := by
      dsimp [R]
      rw [Real.mul_rpow (by norm_num : (0 : ℝ) ≤ 8) hlpos.le]
      linarith only [herr₃]
    have hnormErr : D * (2 * ((4 * Aₜ) * l ^ (1 - η)) + 2 * (L * l ^ (1 - η))) ≤ κ * l :=
      le_of_eq_of_le (by ring) herr₂
    have hml := mul_le_mul_of_nonneg_left hxl hm.le
    change m * ‖point x - point p‖ - _ ≤ _ at hnormgap
    change -(Aᵣ * R ^ (0.85 : ℝ)) ≤ contactDist K.N ω p y - _ at hpy
    change contactDist K.N ω x y - _ ≤ _ at hxy
    dsimp only [T, κ] at hnormErr hshapeErr hsmall ⊢
    linarith only [hnormgap, hnormErr, hml, hshapeErr, hpy, hxy, hD₁, hD₂, hsmall, mul_pos hm hlpos]
  have hkept (typ : Bool) (q : (S → unitInterval) × (S → ℝ≥0)) :=
    drop_kept_at_contact K hN h₁ ω c h p (by positivity) hc T
      (by dsimp [T]; linarith only [hsmall, mul_pos hκ hlpos])
      (fun _ hn => K.dropConfig_eq_of_not_mem S ε ω c typ q hn) (K.dropConfig_le S ε ω c typ q) hT
  have hb (typ : Bool) (q : (S → unitInterval) × (S → ℝ≥0)) :
      ∀ x z, InStrip 0 K.N x → InStrip 0 K.N z →
        stripTime 0 K.N ω x z ≤ stripTime 0 K.N (K.dropConfig S ε ω c typ q) x z +
          ENNReal.ofReal (A * l) := by
    intro x z hx hz
    refine drop_tube_bypass (fun _ hn => K.dropConfig_eq_of_not_mem S ε ω c typ q hn)
      (fun a b ha hb hax hbx => ?_) hx
    have hf := drop_box_norm hax
    have hs' := drop_box_norm hbx
    have hfR : ‖point a - point p‖ ≤ R := hf.trans (by dsimp [R]; linarith)
    have hsR : ‖point b - point p‖ ≤ R := hs'.trans (by dsimp [R]; linarith)
    apply (contactDist_le_iff hN ω ha hb (show 0 ≤ A * l by positivity)).mp
    have hh := ((hg a b hfR hsR).2.2.2 ha hb).1
    have hn := norm_sub_le_norm_sub_add_norm_sub (point b) (point p) (point a)
    rw [norm_sub_rev (point p) (point a)] at hn
    have hpow : R ^ aS ≤ R := by
      exact (Real.rpow_le_rpow_of_exponent_le hR₁ (show aS ≤ 1 by linarith)).trans_eq
        (Real.rpow_one R)
    have hh' := mul_le_mul_of_nonneg_left (show ‖point b - point a‖ + R ^ aS ≤ 24 * l by
      dsimp [R] at hpow
      linarith only [hf, hs', hn, hpow, hlpos]) (show 0 ≤ Aᵣ by linarith)
    exact hh.trans (hh'.trans_eq (by dsimp [A]; ring))
  obtain ⟨x₁, x₂, σ, hσ, hσγ, hσs, hσlo, hσup⟩ := drop_walk_annulus γ hγ hl₄ (by linarith only [hy₀, hlpos])
  have hsub : walkEdgeFinset σ ⊆ walkEdgeFinset γ := by
    intro f hf
    obtain ⟨d, hd, rfl⟩ := List.mem_map.mp (List.mem_toFinset.mp hf)
    exact List.mem_toFinset.mpr (List.mem_map_of_mem (hσγ d hd))
  have hσS : walkEdgeFinset σ ⊆ S := by
    intro f hf
    obtain ⟨d, hd, rfl⟩ := List.mem_map.mp (List.mem_toFinset.mp hf)
    apply mem_apertureDropTube.mpr
    intro z hz
    change z ∈ s(d.fst, d.snd) at hz
    have hzs : z ∈ σ.support := (Sym2.mem_iff.mp hz).elim
      (fun h => h ▸ σ.dart_fst_mem_support_of_mem_darts hd)
      (fun h => h ▸ σ.dart_snd_mem_support_of_mem_darts hd)
    obtain ⟨hzg, hzlo, hzhi⟩ := hσs z hzs
    have hnearz := hnear z hzg hzlo (hzhi.trans (by linarith))
    have hzpos := drop_ray_fst_pos ht₀ hnearz (by linarith only [herr₁, hzlo, hlpos])
    refine ⟨contact_support_inStrip γ hγs hp hzg, ?_, by linarith, hzhi, ?_⟩
    · change 0 < (z.1 : ℝ) - p.1 at hzpos
      exact_mod_cast (sub_pos.mp hzpos).le
    · exact (drop_ray_residual ht₀ hnearz).trans (by
        dsimp [L]
        nlinarith only [Real.rpow_nonneg hlpos.le (1 - η)])
  have hσR z (hz : z ∈ σ.support) : ‖point z - point p‖ ≤ R := (hσs z hz).2.2.trans (by dsimp [R]; linarith)
  have hhvy := (hg x₁ x₂ (hσR _ σ.start_mem_support) (hσR _ σ.end_mem_support)).2.2.1 σ hσ
    (by rw [show R = 8 * l from rfl, Real.mul_rpow (by norm_num : (0 : ℝ) ≤ 8) hlpos.le]
        exact (le_of_eq_of_le (by ring) herr₅).trans (by linarith only [hσlo]))
    (hσup.trans (hR.trans (le_mul_of_one_le_left (by positivity) hAᵣ)))
  have hheavy : θ * l / 2 ≤ heavyCount v ω σ := by
    linarith only [mul_le_mul_of_nonneg_left hσlo hθ.le, hhvy]
  have hsimp : (θ * l / 2 / 2) * ((eps : ℝ) * ρ) = θ * ρ * h ^ 2 / 4 := by
    change (θ * l / 2 / 2) * (h ^ 2 / l * ρ) = _
    field_simp
    ring
  have hprob : 8 ≤ (θ * l / 2 / 2) * ((eps : ℝ) * ρ) := by
    rw [hsimp]
    have hh' : 32 / (θ * ρ) ≤ h := (le_max_left _ _).trans ((le_max_right _ _).trans
      ((le_max_right _ _).trans hh))
    have h' := (div_le_iff₀ (mul_pos hθ hρ)).mp hh'
    nlinarith only [mul_le_mul_of_nonneg_right h' (show 0 ≤ h by positivity), hh₁]
  have hsave : 21 * h ≤ s * ((θ * l / 2 / 2) * ((eps : ℝ) * ρ) / 2) := by
    rw [hsimp]
    have hh' : 168 / (s * θ * ρ) ≤ h := (le_max_right _ _).trans ((le_max_right _ _).trans
      ((le_max_right _ _).trans hh))
    have h' := (div_le_iff₀ (by positivity : 0 < s * θ * ρ)).mp hh'
    nlinarith only [mul_le_mul_of_nonneg_right h' (show 0 ≤ h by positivity)]
  obtain ⟨hS, typ, hgain⟩ := drop_gain_savings K F ω S c eps hv₀v γ hγ σ hσ hsub hσS
    (θ * l / 2) (21 * h) hheavy hprob hsave
  refine ⟨hS, ?_, typ, ?_⟩
  · intro typ q
    obtain ⟨hD, hW⟩ := hkept typ q
    obtain ⟨hU₁, hU₂⟩ := drop_gain_min_bounds K hN (by positivity : 0 ≤ A * l)
      (K.dropConfig_le S ε ω c typ q) (hb typ q) c
    exact ⟨hD, hW, hU₁, hU₂, hb typ q⟩
  · rw [div_eq_mul_inv, one_mul]
    refine hgain.trans (measure_mono ?_)
    intro q hq
    let ω' := K.dropConfig S ε ω c typ q
    change (walkCost ω' γ : ℝ) + 21 * h ≤ (walkCost ω γ : ℝ) at hq
    change K.D ω' c p + K.V ω' p ≤ _
    rw [(hkept typ q).1]
    have htest := crude_termCost_le_walkCost K.N ω' K.F γ hγs
    apply (EReal.le_sub_iff_add_le (Or.inl (EReal.coe_ne_bot _)) (Or.inl (EReal.coe_ne_top _))).mpr
    have hroute : K.D ω c p + K.V ω' p + ((20 * h : ℝ) : EReal) ≤
        K.D ω c p + K.V ω p - (h : EReal) := by
      apply (EReal.le_sub_iff_add_le (Or.inl (EReal.coe_ne_bot _)) (Or.inl (EReal.coe_ne_top _))).mpr
      refine (add_le_add_left (add_le_add_left (add_le_add_right htest _) _) _).trans ?_
      rw [← K.contactD_coe hN h₁ ω c hp, hV, ← EReal.coe_add, ← EReal.coe_add,
        ← EReal.coe_add, ← EReal.coe_add, EReal.coe_le_coe_iff]
      linarith only [hq]
    exact hroute.trans ((EReal.sub_le_iff_le_add (Or.inl (EReal.coe_ne_bot _))
      (Or.inl (EReal.coe_ne_top _))).mpr hc.1)

end FPPLattice
