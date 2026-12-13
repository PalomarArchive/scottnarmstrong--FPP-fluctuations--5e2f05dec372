module

public import FPPFluctuations.Lattice.PowTransfer
public import FPPFluctuations.Lattice.PowPinCore
public import FPPFluctuations.Frozen.Lattice.Defs.IsC1HolderOnCircle
public import FPPFluctuations.Frozen.Lattice.Defs.MinWeight
public import CurvatureVariance.Statements.Weights.IsIIDWeights
public import CurvatureVariance.Statements.TimeConstant.IsTimeConstant
import FPPFluctuations.Lattice.Strip.Geometry
import FPPFluctuations.Lattice.PowSave.Detour
import FPPFluctuations.Lattice.PowSave.Staircase
import FPPFluctuations.Lattice.PowSave.Exceptional
import FPPFluctuations.Lattice.PowSave.Local
import FPPFluctuations.Lattice.PowSave.Measurable
import FPPFluctuations.Lattice.PowSave.Ray
import FPPFluctuations.Lattice.PowSave.Switch
import FPPFluctuations.Lattice.PowSave.Winner
import FPPFluctuations.Lattice.PowPatch
import FPPFluctuations.Lattice.PowPatch.Arrival
import FPPFluctuations.Lattice.PowTransfer.Cutoffs
import FPPFluctuations.Lattice.PowTransfer.Exceptional
import FPPFluctuations.Lattice.PowDirect.Constant
import FPPFluctuations.Lattice.PowRare.ContactBound
import FPPFluctuations.Lattice.Exploration.Offers
import FPPFluctuations.Lattice.StrictCmp
import FPPFluctuations.Lattice.StrictCmp.HighEdges
import FPPFluctuations.Lattice.RegPredictable.Heavy
import FPPFluctuations.Lattice.Contact.PlanarCosts
import FPPFluctuations.Lattice.Crude.Radius
import FPPFluctuations.Lattice.Strip.Geodesic
import FPPFluctuations.Lattice.StripCompare.Crossing
import FPPFluctuations.Lattice.ThmD
import CurvatureVariance.Infra.FPP.Lattice
import CurvatureVariance.Infra.FPP.TimeConstantNorm
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics

/-! Moving the strict first population and saving at a regular switch, from
power.tex, lines 419–481 and intrinsic.tex, lines 273–292. -/

public section

open MeasureTheory ProbabilityTheory Set Filter SimpleGraph
open scoped NNReal ENNReal Topology BigOperators Classical

namespace FPPLattice

open CurvatureVariance CurvatureVariance.Infra.FPP

private theorem powSave_exists_least_code {D : Type*} [Encodable D] {ok : D → Prop}
    (h : ∃ d, ok d) : ∃ d, ok d ∧ ∀ x, ok x → Encodable.encode d ≤ Encodable.encode x := by
  classical
  have hcode : ∃ n : ℕ, ∃ d, ok d ∧ Encodable.encode d = n := by
    obtain ⟨d, hd⟩ := h
    exact ⟨Encodable.encode d, d, hd, rfl⟩
  obtain ⟨d, hd, he⟩ := Nat.find_spec hcode
  refine ⟨d, hd, fun x hx => ?_⟩
  rw [he]
  exact Nat.find_min' hcode ⟨x, hx, rfl⟩

theorem pow_move_save_of_regularContact_of_predictableCopy_of_inputs
    (h_pow_transfer_of_regularContact_of_predictableCopy : ∀    (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (_hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (_hatom : F {minWeight F} < 1 / 2)
    (P : Measure (Config 1)) [IsProbabilityMeasure P] (_hP : IsIIDWeights P F)
    (μ : PtNorm 1) (_hμ : IsTimeConstant P μ)
    (κ a : ℝ) (_hκ : 0 < κ) (_ha : (0 < a ∧ a < 1) ∨ a = 200)
    (_hcontact : ∃ C : ℝ, 0 < C ∧ ∀ n : ℕ, 2 ≤ n →
      ∀ (I₁ I₂ : Finset ℤ) (g₁ g₂ f : ℤ → ℝ),
        PowOrderedOffers μ κ I₁ I₂ g₁ g₂ f →
        ∀ h : ℝ, 1 ≤ h →
          (powCompetition n I₁ I₂ g₁ g₂ f).contactMass P h ≤
            ENNReal.ofReal (C * Real.exp (C * h / (Real.log (2 + h)) ^ (a))))
    (_hcopy : ∀ n : ℕ, 2 ≤ n → ∀ m : ℕ, 1 ≤ m → ∀ (I₁ I₂ : Finset ℤ), I₁.Nonempty → I₂.Nonempty →
      ∀ (g₁ g₂ : ℤ → ℝ), ∀ᵐ lag : ℝ ∂volume,
        ∃ copy : Config 1 → Edge 1 → Option (Edge 1),
          (∀ᵐ ω ∂P, PowCopyTrace n m I₁ I₂ g₁ g₂ lag ω (copy ω)) ∧
          Measurable (fun z : Config 1 × Config 1 => powFill (copy z.1) z.1 z.2) ∧
          (P.prod P).map (fun z => powFill (copy z.1) z.1 z.2) = P),
    ∃ η : ℝ, 0 < η ∧ ∀ ε : ℝ, 0 < ε →
      ∃ m₀ : ℕ, 1 ≤ m₀ ∧ ∀ constant : Option ℕ,
      (match constant with | none => 0 < a ∧ a < 1 | some m => a = 200 ∧ m₀ ≤ m) →
      ∃ n₀ : ℕ, 2 ≤ n₀ ∧ ∀ n : ℕ, n₀ ≤ n →
      let m := powMovement a constant n
      ∀ (I₁ I₂ : Finset ℤ) (g₁ g₂ : ℤ → ℝ) (t p : ℝ) (ψ : ℤ → ℝ),
      (constant = none → ∀ k ∈ I₁ ∪ I₂, |(k : ℝ)| ≤ n) →
      |t| ≤ 3 / 2 → |p - deriv (slopeCost μ) t| ≤ η →
      (∀ a b : ℤ, |ψ a - ψ b| ≤ η * |(a : ℝ) - b|) →
      let f := fun y : ℤ => -p * y + ψ y
      PowOrderedOffers μ κ I₁ I₂ g₁ g₂ f →
      ∃ (K₀ : ℕ) (A : ℝ) (G : Set (Config 1)), 2 ≤ K₀ ∧ 0 < A ∧ MeasurableSet G ∧
        (constant.isSome = true → G = Set.univ) ∧
      ∃ L : ℝ × Config 1 → ℝ≥0∞,
        L = (fun z => powLossCharge μ n m K₀ A a I₁ I₂ g₁ g₂ f G z.1 z.2) ∧ Measurable L ∧
        (∫⁻ lag : ℝ, ∫⁻ ω, L (lag, ω) ∂P) ≤ ENNReal.ofReal ε ∧
        (∀ᵐ lag : ℝ ∂volume,
          ∃ copy : Config 1 → Edge 1 → Option (Edge 1),
            (∀ᵐ ω ∂P, PowCopyTrace n m I₁ I₂ g₁ g₂ lag ω (copy ω)) ∧
            Measurable (fun z : Config 1 × Config 1 => powFill (copy z.1) z.1 z.2) ∧
            (P.prod P).map (fun z => powFill (copy z.1) z.1 z.2) = P ∧
            (∀ᵐ ω ∂P, ∀ ξ : Config 1,
              ∀ (move : Bool) (i y : ℤ) (γ : (latticeGraph 1).Walk (vtx 0 i) (vtx n y)),
                i ∈ (if move then I₁ else I₂) → IsStripWalk 0 n γ →
                (∀ x : Vertex 1, γ.support.count x ≤ 2) →
                (∀ x ∈ γ.support, if move then PowStrictFirst n I₁ I₂ g₁ g₂ lag ω x
                  else PowStrictSecond n I₁ I₂ g₁ g₂ lag ω x) →
                (((if move then g₁ i else g₂ i + lag) + (walkCost ω γ : ℝ) + f y : ℝ) : EReal) ≤
                  (powCompetition n I₁ I₂ g₁ g₂ f).U ω lag + 3 →
                (∑ j ∈ Finset.range γ.length, powEdgeExcess move m ω (powFill (copy ω) ω ξ)
                  (γ.getVert j) (γ.getVert (j + 1))) ≤ L (lag, ω))))
    (h_isC1HolderOnCircle_of_atom_lt_half : ∀ (F : Measure ℝ≥0) [IsProbabilityMeasure F]
      (_hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
      (_hatom : F {minWeight F} < 1 / 2) (P : Measure (Config 1)) [IsProbabilityMeasure P]
      (_hP : IsIIDWeights P F) (μ : PtNorm 1) (_hμ : IsTimeConstant P μ) (ε : ℝ) (_hε : 0 < ε)
      (_hε' : ε < 1 / 2), IsC1HolderOnCircle μ (1 / 2 - ε))
    (h_pow_exists_forwardAt_goodEvent : ∀    (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (_hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (_hatom : F {minWeight F} < 1 / 2)
    (P : Measure (Config 1)) [IsProbabilityMeasure P] (_hP : IsIIDWeights P F)
    (μ : PtNorm 1) (_hμ : IsTimeConstant P μ)
    (K : ℕ) (A : ℝ) (_hA : 0 < A) (a : ℝ) (_ha : 0 < a) (_ha₁ : a < 1),
    ∃ η : ℝ, 0 < η ∧ ∀ q : ℝ, 0 < q → ∃ n₀ : ℕ, 2 ≤ n₀ ∧
      ∀ n : ℕ, n₀ ≤ n →
      ∃ G : Set (Config 1), MeasurableSet G ∧ P Gᶜ ≤ ENNReal.ofReal ((n : ℝ) ^ (-q)) ∧
      ∀ (t p : ℝ), |t| ≤ 3 / 2 → |p - deriv (slopeCost μ) t| ≤ η →
      ∀ ψ : ℤ → ℝ, (∀ a b : ℤ, |ψ a - ψ b| ≤ η * |(a : ℝ) - b|) →
      ∀ (ω : Config 1), ω ∈ G → ∀ (k y : ℤ), |(k : ℝ)| ≤ n →
      ∀ (γ : (latticeGraph 1).Walk (vtx 0 k) (vtx n y)),
        PowNearTerminal n ω (fun a => -p * a + ψ a) k y γ 3 →
        ∀ j : ℕ, j ≤ γ.length →
          PowRegularFrom μ n (γ.getVert j) K A a ((powFirstMove a n : ℝ) / 100) ω →
          PowForwardAt γ j (powFirstMove a n))
    (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hexp : ∃ b : ℝ, 0 < b ∧ Integrable (fun x : ℝ≥0 => Real.exp (b * x)) F)
    (hatom : F {minWeight F} < 1 / 2)
    (P : Measure (Config 1)) [IsProbabilityMeasure P] (hP : IsIIDWeights P F)
    (μ : PtNorm 1) (hμ : IsTimeConstant P μ)
    (κ a : ℝ) (hκ : 0 < κ) (ha : (0 < a ∧ a < 1) ∨ a = 200)
    (hcontact : ∃ C : ℝ, 0 < C ∧ ∀ n : ℕ, 2 ≤ n →
      ∀ (I₁ I₂ : Finset ℤ) (g₁ g₂ f : ℤ → ℝ),
        PowOrderedOffers μ κ I₁ I₂ g₁ g₂ f →
        ∀ h : ℝ, 1 ≤ h →
          (powCompetition n I₁ I₂ g₁ g₂ f).contactMass P h ≤
            ENNReal.ofReal (C * Real.exp (C * h / (Real.log (2 + h)) ^ (a))))
    (hcopy : ∀ n : ℕ, 2 ≤ n → ∀ m : ℕ, 1 ≤ m → ∀ (I₁ I₂ : Finset ℤ), I₁.Nonempty → I₂.Nonempty →
      ∀ (g₁ g₂ : ℤ → ℝ), ∀ᵐ lag : ℝ ∂volume,
        ∃ copy : Config 1 → Edge 1 → Option (Edge 1),
          (∀ᵐ ω ∂P, PowCopyTrace n m I₁ I₂ g₁ g₂ lag ω (copy ω)) ∧
          Measurable (fun z : Config 1 × Config 1 => powFill (copy z.1) z.1 z.2) ∧
          (P.prod P).map (fun z => powFill (copy z.1) z.1 z.2) = P) :
    ∃ η : ℝ, 0 < η ∧ ∀ ε : ℝ, 0 < ε →
      ∃ p₀ : ℝ, 0 < p₀ ∧ ∀ δ : ℝ, 0 < δ →
      ∃ m₀ : ℕ, 1 ≤ m₀ ∧ ∀ constant : Option ℕ,
      (match constant with | none => 0 < a ∧ a < 1 | some m => a = 200 ∧ m₀ ≤ m) →
      ∃ n₀ : ℕ, 2 ≤ n₀ ∧ ∀ n : ℕ, n₀ ≤ n →
      let m := powMovement a constant n
      ∀ (I₁ I₂ : Finset ℤ) (g₁ g₂ : ℤ → ℝ) (t p : ℝ) (ψ : ℤ → ℝ),
      (constant = none → ∀ k ∈ I₁ ∪ I₂, |(k : ℝ)| ≤ n) →
      |t| ≤ 3 / 2 → |p - deriv (slopeCost μ) t| ≤ η →
      (∀ a b : ℤ, |ψ a - ψ b| ≤ η * |(a : ℝ) - b|) →
      let f := fun y : ℤ => -p * y + ψ y
      PowOrderedOffers μ κ I₁ I₂ g₁ g₂ f →
      ∃ L : ℝ × Config 1 → ℝ≥0∞, Measurable L ∧
        (∫⁻ lag : ℝ, ∫⁻ ω, L (lag, ω) ∂P) ≤ ENNReal.ofReal δ ∧
      ∃ B : Set (ℝ × Config 1), MeasurableSet B ∧
        (volume.prod P) B ≤ ENNReal.ofReal ε ∧
        (∀ᵐ lag : ℝ ∂volume,
          ∃ copy : Config 1 → Edge 1 → Option (Edge 1),
            (∀ᵐ ω ∂P, PowCopyTrace n m I₁ I₂ g₁ g₂ lag ω (copy ω)) ∧
            Measurable (fun z : Config 1 × Config 1 => powFill (copy z.1) z.1 z.2) ∧
            (P.prod P).map (fun z => powFill (copy z.1) z.1 z.2) = P ∧
            (∀ᵐ ω ∂P, (∀ ξ : Config 1,
              powShiftedTwoMin n m (powFill (copy ω) ω ξ) I₁ I₂ g₁ g₂ f lag ≤
                (powCompetition n I₁ I₂ g₁ g₂ f).U ω lag + (L (lag, ω) : EReal)) ∧
              ((lag, ω) ∉ B → PowSwitch n (4 * m : ℝ) ω I₁ I₂ g₁ g₂ f lag →
                ENNReal.ofReal p₀ ≤ P {ξ |
                  powShiftedTwoMin n m (powFill (copy ω) ω ξ) I₁ I₂ g₁ g₂ f lag + 2 ≤
                    (powCompetition n I₁ I₂ g₁ g₂ f).U ω lag + (L (lag, ω) : EReal)}))) := by
  classical
  have ha₀ : 0 < a := ha.elim And.left (fun h => h ▸ (by norm_num))
  have hC1 : IsC1HolderOnCircle μ (1 / 4) := by
    simpa only [show (1 : ℝ) / 2 - 1 / 4 = 1 / 4 by norm_num] using
      h_isC1HolderOnCircle_of_atom_lt_half F hexp hatom P hP μ hμ (1 / 4) (by norm_num) (by norm_num)
  have hstrict := strictConvex_timeConstant_of_atom_lt_half F hexp hatom P hP μ hμ
  obtain ⟨K, A, hK, hA, hrare⟩ := pow_rare_contact_of_contactBound F hexp (zero_atom_lt_bondCriticalProb_of_minWeight hatom) P hP μ hμ κ a hκ ha₀ hcontact
  obtain ⟨l₁, c₁, C₁, hl₁, hc₁, hC₁, hr₁⟩ := hrare 1 zero_lt_one
  let E := max 1 C₁
  have hE : 1 ≤ E := le_max_left _ _
  obtain ⟨l₂, c₂, C₂, _, hc₂, hC₂, hr₂⟩ := hrare E (zero_lt_one.trans_le hE)
  obtain ⟨D, hD, hglobal⟩ := powTransfer_exists_exceptional_bound F hexp (zero_atom_lt_bondCriticalProb_of_minWeight hatom) P hP μ hμ κ E hκ
    (zero_lt_one.trans_le hE)
  obtain ⟨c, hc, hgap⟩ := exists_gap_of_atom_lt_half F hatom
  obtain ⟨_, Λ, _, hΛ, hμbound⟩ := PtNorm.exists_bounds μ
  obtain ⟨α₀, hα₀, hpatch₀⟩ := pow_switch_patch_of_regularFrom μ hstrict hC1 K A a hA ha₀
  let Q : ℝ := 4 * Λ + 13 * A + 2
  have hQ : 0 < Q := by dsimp [Q]; positivity
  let α := min α₀ (min (1 / 8) (min (1 / (4 * A)) (c / (2 * Q))))
  have hα : 0 < α := lt_min hα₀ (lt_min (by norm_num) (lt_min (by positivity) (by positivity)))
  have hα₁ : α ≤ 1 / 8 := (min_le_right _ _).trans (min_le_left _ _)
  have hAα : 4 * A * α ≤ 1 := by
    have hb : α ≤ 1 / (4 * A) := (min_le_right _ _).trans ((min_le_right _ _).trans (min_le_left _ _))
    rw [le_div_iff₀ (by positivity)] at hb
    simpa only [mul_comm α] using hb
  have hQα : Q * α ≤ c / 2 := by
    have hb : α ≤ c / (2 * Q) := (min_le_right _ _).trans ((min_le_right _ _).trans (min_le_right _ _))
    rw [le_div_iff₀ (by positivity)] at hb
    nlinarith only [hb]
  obtain ⟨ηp, Sp, hηp, _, hpatch⟩ := hpatch₀ α hα (min_le_left _ _)
  obtain ⟨Sl, _, hlocal⟩ := powSave_local_detour μ K A a α Λ hK hA ha₀ hα hα₁ hAα hΛ.le
    (fun v => (hμbound v).2)
  obtain ⟨ηt, hηt, htransfer⟩ := h_pow_transfer_of_regularContact_of_predictableCopy
    F hexp hatom P hP μ hμ κ a hκ ha hcontact hcopy
  obtain ⟨ηf, hηf, Mfix, _, hf⟩ := pow_forwardAt_of_regularFrom μ hstrict hC1 K A hA
  have first : ∃ ηd : ℝ, 0 < ηd ∧ ((0 < a ∧ a < 1) →
      ∃ N : ℕ, 2 ≤ N ∧ ∀ n : ℕ, N ≤ n →
      ∃ G : Set (Config 1), MeasurableSet G ∧ P Gᶜ ≤ ENNReal.ofReal ((n : ℝ) ^ (-20 : ℝ)) ∧
      ∀ (t p : ℝ), |t| ≤ 3 / 2 → |p - deriv (slopeCost μ) t| ≤ ηd →
      ∀ ψ : ℤ → ℝ, (∀ a b : ℤ, |ψ a - ψ b| ≤ ηd * |(a : ℝ) - b|) →
      ∀ (ω : Config 1), ω ∈ G → ∀ (k y : ℤ), |(k : ℝ)| ≤ n →
      ∀ (γ : (latticeGraph 1).Walk (vtx 0 k) (vtx n y)),
        PowNearTerminal n ω (fun a => -p * a + ψ a) k y γ 3 →
        ∀ j ≤ γ.length, PowRegularFrom μ n (γ.getVert j) K A a ((powFirstMove a n : ℝ) / 100) ω →
          PowForwardAt γ j (powFirstMove a n)) := by
    by_cases h : 0 < a ∧ a < 1
    · obtain ⟨η, hη, hd⟩ := h_pow_exists_forwardAt_goodEvent F hexp hatom P hP μ hμ K A hA a h.1 h.2
      exact ⟨η, hη, fun _ => hd 20 (by norm_num)⟩
    · exact ⟨1, zero_lt_one, fun h' => (h h').elim⟩
  obtain ⟨ηd, hηd, hd⟩ := first
  let η := min ηt (min ηp (min ηf ηd))
  have hη : 0 < η := lt_min hηt (lt_min hηp (lt_min hηf hηd))
  have hηt' : η ≤ ηt := min_le_left _ _
  have hηp' : η ≤ ηp := (min_le_right _ _).trans (min_le_left _ _)
  have hηf' : η ≤ ηf := (min_le_right _ _).trans ((min_le_right _ _).trans (min_le_left _ _))
  have hηd' : η ≤ ηd := (min_le_right _ _).trans ((min_le_right _ _).trans (min_le_right _ _))
  refine ⟨η, hη, ?_⟩
  intro ε hε
  obtain ⟨R, hR⟩ := eventually_atTop.mp
    (powTransfer_eventually_rare_charge a c₁ c₂ C₁ C₂ E (ε / 2) hc₁ hc₂ hC₁ hC₂
      (zero_lt_one.trans_le hE) (by positivity))
  let l := max 2 (max l₁ (max l₂ R))
  have hl : 2 ≤ l := le_max_left _ _
  have hla : l₁ ≤ l := (le_max_left _ _).trans (le_max_right _ _)
  have hlb : l₂ ≤ l := (le_max_left _ _).trans ((le_max_right _ _).trans (le_max_right _ _))
  have hlR : R ≤ l := (le_max_right _ _).trans ((le_max_right _ _).trans (le_max_right _ _))
  let H := E * l
  have hH : 1 ≤ H := by nlinarith only [mul_le_mul_of_nonneg_right hE (show 0 ≤ l by linarith), hl]
  let b : ℝ≥0 := minWeight F + Real.toNNReal α
  have hb : (b : ℝ) = (minWeight F : ℝ) + α := by simp only [b, NNReal.coe_add, Real.coe_toNNReal _ hα.le]
  let S := max (max Sp Sl) (max (l ^ 2) (2 * (4 * Λ + 2 * b + 5) / c))
  have hSp : Sp ≤ S := (le_max_left _ _).trans (le_max_left _ _)
  have hSl : Sl ≤ S := (le_max_right _ _).trans (le_max_left _ _)
  have hlSq : l ^ 2 ≤ S := (le_max_left _ _).trans (le_max_right _ _)
  have hlS : l ≤ S := by
    nlinarith only [hlSq, hl, mul_le_mul_of_nonneg_right hl (show 0 ≤ l by linarith only [hl])]
  have hS : 2 ≤ S := hl.trans hlS
  have hls : l ≤ Real.sqrt S := (Real.le_sqrt (by linarith only [hl]) (by linarith only [hS])).mpr
    hlSq
  have hlarge : 4 * Λ + 2 * (b : ℝ) + 5 ≤ c / 2 * S := by
    have hh : 2 * (4 * Λ + 2 * (b : ℝ) + 5) / c ≤ S := (le_max_right _ _).trans (le_max_right _ _)
    rw [div_le_iff₀ hc] at hh
    nlinarith only [hh]
  let N := ⌈5 * S⌉₊
  let p₀ := (F (Iic b) ^ N).toReal
  have hbpos := reg_measure_Iic_pos_of_minWeight_lt F (show minWeight F < b from lt_add_of_pos_right _ (Real.toNNReal_pos.mpr hα))
  have hp₀ : 0 < p₀ := by
    apply ENNReal.toReal_pos
    · apply pow_ne_zero
      intro hz
      exact hbpos.ne' (by simp only [Measure.real, hz, ENNReal.toReal_zero])
    · exact ne_top_of_le_ne_top ENNReal.one_ne_top (by simpa only [one_pow] using pow_le_pow_left' (prob_le_one : F (Iic b) ≤ 1) N)
  have hp₀eq : ENNReal.ofReal p₀ = F (Iic b) ^ N :=
    ENNReal.ofReal_toReal (ne_top_of_le_ne_top ENNReal.one_ne_top
      (by simpa only [one_pow] using pow_le_pow_left' (prob_le_one : F (Iic b) ≤ 1) N))
  refine ⟨p₀, hp₀, ?_⟩
  intro δ hδ
  obtain ⟨Mt, hMt, ht⟩ := htransfer δ hδ
  let M := max Mt (max Mfix ⌈100 * S⌉₊)
  refine ⟨M, hMt.trans (le_max_left _ _), ?_⟩
  intro constant hcst
  have lower_const : ∀ opt : Option ℕ,
      (match opt with | none => 0 < a ∧ a < 1 | some m => a = 200 ∧ M ≤ m) →
      (match opt with | none => 0 < a ∧ a < 1 | some m => a = 200 ∧ Mt ≤ m) := by
    intro opt hopt
    cases opt with
    | none => exact hopt
    | some m => exact ⟨hopt.1, (le_max_left _ _).trans hopt.2⟩
  obtain ⟨Nt, hNt, ht'⟩ := ht constant (lower_const constant hcst)
  have geom : ∃ Ng : ℕ, ∀ n : ℕ, Ng ≤ n →
      let m := powMovement a constant n
      100 * S ≤ (m : ℝ) ∧ ∃ G : Set (Config 1), MeasurableSet G ∧
      (match constant with | none => P Gᶜ ≤ ENNReal.ofReal ((n : ℝ) ^ (-20 : ℝ)) | some _ => G = univ) ∧
      ∀ (I J : Finset ℤ) (t p : ℝ) (ψ : ℤ → ℝ),
      (constant = none → ∀ k ∈ I ∪ J, |(k : ℝ)| ≤ n) →
      |t| ≤ 3 / 2 → |p - deriv (slopeCost μ) t| ≤ η →
      (∀ a b : ℤ, |ψ a - ψ b| ≤ η * |(a : ℝ) - b|) →
      ∀ ω ∈ G, ∀ k ∈ I ∪ J, ∀ y : ℤ, ∀ q : (latticeGraph 1).Walk (vtx 0 k) (vtx n y),
        PowNearTerminal n ω (fun y => -p * y + ψ y) k y q 3 → ∀ j ≤ q.length,
        PowRegularFrom μ n (q.getVert j) K A a ((m : ℝ) / 100) ω → PowForwardAt q j m := by
    cases constant with
    | none =>
      obtain ⟨Nd, _, hdir⟩ := hd hcst
      obtain ⟨Nm, hm⟩ := eventually_atTop.mp (powTransfer_eventually_firstMove hcst.1 hcst.2 S)
      refine ⟨max Nd Nm, fun n hn => ?_⟩
      obtain ⟨_, hlarge, _⟩ := hm n ((le_max_right _ _).trans hn)
      obtain ⟨G, hG, hGprob, hGdir⟩ := hdir n ((le_max_left _ _).trans hn)
      refine ⟨by change 100 * S ≤ (powFirstMove a n : ℝ); linarith only [hlarge], G, hG, hGprob, ?_⟩
      intro I J t p ψ hstart ht hp hψ ω hω k hk y q hq j hj hreg
      exact hGdir t p ht (hp.trans hηd') ψ (fun x y => (hψ x y).trans
        (mul_le_mul_of_nonneg_right hηd' (abs_nonneg _))) ω hω k y (hstart rfl k hk) q hq j hj hreg
    | some m =>
      have hmfix : Mfix ≤ m := (le_max_left _ _).trans ((le_max_right _ _).trans hcst.2)
      have hmceil : ⌈100 * S⌉₊ ≤ m := (le_max_right _ _).trans ((le_max_right _ _).trans hcst.2)
      obtain ⟨Nf, _, hfix⟩ := hf m hmfix
      refine ⟨Nf, fun n hn => ⟨(Nat.le_ceil _).trans (by exact_mod_cast hmceil), univ, MeasurableSet.univ, rfl, ?_⟩⟩
      intro I J t p ψ _ ht hp hψ ω _ k _ y q hq j hj hreg
      exact hfix n hn t p ht (hp.trans hηf') ψ (fun x y => (hψ x y).trans
        (mul_le_mul_of_nonneg_right hηf' (abs_nonneg _))) ω k y q hq j hj (hcst.1 ▸ hreg)
  obtain ⟨Ng, hg⟩ := geom
  have hdec : Tendsto (fun n : ℕ => D * (n : ℝ) ^ (-4 : ℝ)) atTop (𝓝 0) := by
    simpa only [mul_zero, Function.comp_apply] using ((tendsto_rpow_neg_atTop (by norm_num : (0 : ℝ) < 4)).comp
      tendsto_natCast_atTop_atTop).const_mul D
  obtain ⟨Nr, hNr⟩ := eventually_atTop.mp (hdec.eventually (eventually_le_nhds (by positivity : 0 < ε / 2)))
  let n₀ := max Nt (max Ng (max Nr ⌈l⌉₊))
  refine ⟨n₀, hNt.trans (le_max_left _ _), ?_⟩
  intro n hn m I J g₁ g₂ t p ψ hstarts ht'' hp hψ f hord
  have hntn : Nt ≤ n := (le_max_left _ _).trans hn
  have hng : Ng ≤ n := (le_max_left _ _).trans ((le_max_right _ _).trans hn)
  have hnr : Nr ≤ n := (le_max_left _ _).trans ((le_max_right _ _).trans ((le_max_right _ _).trans hn))
  have hln' : ⌈l⌉₊ ≤ n := (le_max_right _ _).trans ((le_max_right _ _).trans ((le_max_right _ _).trans hn))
  have hln : l ≤ n := (Nat.le_ceil _).trans (by exact_mod_cast hln')
  have hn₂ : 2 ≤ n := hNt.trans hntn
  obtain ⟨hmS, G, hG, hGtail, hdir⟩ := hg n hng
  have hp' (e : ℝ) (he : η ≤ e) : |p - deriv (slopeCost μ) t| ≤ e := hp.trans he
  have hψ' (e : ℝ) (he : η ≤ e) (u v : ℤ) : |ψ u - ψ v| ≤ e * |(u : ℝ) - v| :=
    (hψ u v).trans (mul_le_mul_of_nonneg_right he (abs_nonneg _))
  obtain ⟨_, _, _, _, _, _, _, L, _, hL, hLint, hcopyL⟩ := ht' n hntn I J g₁ g₂ t p ψ hstarts
    ht'' (hp' _ hηt') (hψ' _ hηt') hord
  let C := powCompetition n I J g₁ g₂ f
  obtain ⟨hB₀, hBd⟩ := powSave_exceptional_bound P μ n K A a l H hH C G hG
  let B₀ := powSaveExceptional μ n K A a l H C G
  have hGmass : powTransferRestrictedMass P C H (fun _ => Gᶜ) ≤ ENNReal.ofReal (ε / 2) := by
    cases constant with
    | some m =>
      rw [hGtail]
      simp only [powTransferRestrictedMass, compl_univ, mem_empty_iff_false, and_false, ofPred_false,
        measure_empty, tsum_zero, lintegral_zero, zero_le]
    | none =>
      exact (hglobal n hn₂ I J g₁ g₂ f hord (fun i hi => hstarts rfl i (Finset.mem_union_left _ hi)) H hH
        (mul_le_mul_of_nonneg_left hln (zero_le_one.trans hE)) Gᶜ hG.compl hGtail).trans
        (ENNReal.ofReal_le_ofReal (hNr n hnr))
  have hBmass : (volume.prod P) B₀ ≤ ENNReal.ofReal ε := by
    let u := C₁ * Real.exp (-(c₁ * l / (Real.log l) ^ (4 * a / 10)))
    let v := C₂ * Real.exp (-(c₂ * l / (Real.log l) ^ (4 * a / 10)))
    have hlargeC := (hr₁ n hn₂ I J g₁ g₂ f hord l hla).2 1 le_rfl (by push_cast; simpa only [one_mul] using (show 1 ≤ l by linarith))
    have hlargeC' : (∫⁻ lag : ℝ, ∫⁻ ω, ∑' x : Vertex 1,
        if H < powMoveCharge n 1 x ω ∧ C.IsContact ω lag (powMoveCharge n 1 x ω) x then
          ENNReal.ofReal (powMoveCharge n 1 x ω) else 0 ∂P) ≤ ENNReal.ofReal u := by
      refine le_trans (lintegral_mono fun lag => lintegral_mono fun ω =>
        ENNReal.tsum_le_tsum fun x => ?_) hlargeC
      split
      · rename_i h
        rw [ite_eq_left ⟨lt_of_le_of_lt (mul_le_mul_of_nonneg_right (le_max_right _ _) (by linarith only [hl])) h.1, h.2⟩]
      · exact bot_le
    have hsmallC := (hr₂ n hn₂ I J g₁ g₂ f hord l hlb).1
    refine hBd.trans ((add_le_add (add_le_add hlargeC' hsmallC) hGmass).trans ?_)
    rw [← ENNReal.ofReal_add (by positivity : 0 ≤ u) (by positivity : 0 ≤ v),
      ← ENNReal.ofReal_add (by positivity : 0 ≤ u + v) (by positivity : 0 ≤ ε / 2)]
    apply ENNReal.ofReal_le_ofReal
    have hh : 4 * u + 2 * H * v ≤ ε / 2 := hR l hlR
    nlinarith only [hh, show 0 ≤ u by positivity, show 0 ≤ v by positivity,
      mul_le_mul_of_nonneg_right hH (show 0 ≤ v by positivity)]
  let W := {z : ℝ × Config 1 | PowSwitch n (4 * m : ℝ) z.2 I J g₁ g₂ f z.1}
  have hW : MeasurableSet W := powSave_measurableSet_switch n (4 * m : ℝ) I J g₁ g₂ f
  refine ⟨L, hL, hLint, B₀ ∩ W, hB₀.inter hW, (measure_mono inter_subset_left).trans hBmass, ?_⟩
  have hIJ : I.Nonempty ∧ J.Nonempty := by
    rcases hord.2 with ⟨i, j, _, rfl, rfl⟩ | ⟨i, j, hij, rfl, rfl, _, _, _⟩
    · exact ⟨Finset.singleton_nonempty _, Finset.singleton_nonempty _⟩
    · exact ⟨⟨i, Finset.mem_Icc.mpr ⟨le_rfl, hij⟩⟩, ⟨i, Finset.mem_Icc.mpr ⟨le_rfl, hij⟩⟩⟩
  have hnZ : (0 : ℤ) + 2 ≤ n := by exact_mod_cast hn₂
  have hsrc (D : Finset ℤ) : ∀ x ∈ D.image (vtx 0), InStrip 0 n x := by
    intro x hx
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hx
    exact ⟨le_rfl, Int.natCast_nonneg n⟩
  have hnt := ae_ae_offerNoTies P hnZ (I.image (vtx 0)) (J.image (vtx 0))
    (hIJ.1.image _) (hIJ.2.image _) (hsrc I) (hsrc J) (fun x => g₁ (x.2 0)) (fun x => g₂ (x.2 0))
  have hgeo := ae_exists_isStripWalk_isPath_walkCost_eq_stripTime F
    (assumptionW_of_atom_lt_half F hexp hatom).2 P hP
  have hmin := ae_exists_famMin_eq_of_vertical_gap F hexp (zero_atom_lt_bondCriticalProb_of_minWeight hatom) P hP μ hμ κ hκ
  filter_upwards [hcopyL, hnt] with lag hcl hntl
  obtain ⟨copy, htrace, hmeas, hlaw, hcost⟩ := hcl
  refine ⟨copy, htrace, hmeas, hlaw, ?_⟩
  filter_upwards [htrace, hcost, hntl, hgeo, hmin, ae_minWeight_le_config hP] with ω htr hexc hntω hgω hminω hwω
  refine ⟨fun ξ => powSave_nonincrease hn₂ lag ω (powFill (copy ω) ω ξ) (L (lag, ω)) hIJ.1 hIJ.2 hntω
    (hminω n (by omega) I hIJ.1 g₁ f hord.1)
    (hminω n (by omega) J hIJ.2 (fun i => g₂ i + lag) f hord.1) (hexc ξ), ?_⟩
  intro hBω hswitch
  have hBω₀ : (lag, ω) ∉ B₀ := fun h => hBω ⟨h, hswitch⟩
  obtain ⟨hu₁, hu₂, i, j, y, q, r, hi, hj, hsep, hr, hq, hqp, hqc, hqnear, hfam, hbefore, hafter, hip⟩ := hswitch
  let z := q.getVert r
  let z' := q.getVert (r + 1)
  have hs₀ (k : ℤ) : InStrip 0 n (vtx 0 k) := ⟨le_rfl, Int.natCast_nonneg n⟩
  have hz : InStrip 0 n z := contact_support_inStrip q hq (hs₀ j) (q.getVert_mem_support r)
  have hz' : InStrip 0 n z' := contact_support_inStrip q hq (hs₀ j) (q.getVert_mem_support (r + 1))
  obtain ⟨γ, hγ, hγp, hγc⟩ := hgω 0 n hnZ (vtx 0 i) z' (hs₀ i) hz'
  let γ' := q.drop (r + 1)
  let route := γ.append γ'
  have hqNear := powSave_second_near q hu₁ hu₂ hqnear
  obtain ⟨hroute, hcount, htyp, hactive, hrouteNear⟩ := powSave_splice q hr hj hq hqp hqc hafter γ hi hγ hγp hγc hip hqNear
  have hcon := powSave_switch_contact hn₂ q hr hj hq (hbefore _ le_rfl) (hafter _ (by omega) (by omega)) hqNear
  obtain ⟨hωG, hreg⟩ := powSave_regular_of_notMem_exceptional hBω₀ hcon
  have hel (x : Vertex 1) (hx : x ∈ stripCompare_box z 1) (R : ℝ) (hR : l ≤ R) :
      PowRegularFrom μ n x K A a R ω := fun r hr hRr => hreg x hx r hr (hR.trans hRr)
  have hstep : ‖point z' - point z‖ ≤ 1 := (norm_point_sub_point_of_adj (q.adj_getVert_succ hr).symm).le
  have hzbox : z ∈ stripCompare_box z 1 := stripCompare_mem_box (by simp : ‖point z - point z‖ ≤ (1 : ℕ))
  have hz'box : z' ∈ stripCompare_box z 1 := stripCompare_mem_box (by simpa only [Nat.cast_one] using hstep)
  have hml : l ≤ (m : ℝ) / 100 := by linarith only [hlS, hmS]
  have hnearq := powTransfer_nearTerminal (I := I) (g₁ := g₁) false q hj hq hqNear
  have hnearp := powTransfer_nearTerminal (J := J) (g₂ := g₂) true route hi hroute hrouteNear
  have hsRoute : γ.length ≤ route.length := by dsimp only [route]; rw [Walk.length_append]; omega
  have hsVert : route.getVert γ.length = z' := by
    rw [show route = γ.append γ' from rfl, Walk.getVert_append, ite_eq_right (Nat.lt_irrefl _),
      Nat.sub_self, Walk.getVert_zero]
  have hfq := hdir I J t p ψ hstarts ht'' hp hψ ω hωG j (Finset.mem_union_right _ hj) y q hnearq r hr.le
    (hel z hzbox _ hml)
  have hfp := hdir I J t p ψ hstarts ht'' hp hψ ω hωG i (Finset.mem_union_left _ hi) y route hnearp γ.length hsRoute
    (by rw [hsVert]; exact hel z' hz'box _ hml)
  have hzleft := powSave_switch_left q route hr hsVert hfq hfp hsep (by linarith only [hS]) hmS
  obtain ⟨v, hv, _, hline, hband⟩ := hpatch S hSp n I J g₁ g₂ κ t p lag ψ hn₂ hκ ht'' (hp' _ hηp')
    (hψ' _ hηp') hord ω i j y q r hr hntω hzleft (fun x hx => hel x hx _ hls)
    hi hj hqp hq hqc hqNear hfam hbefore hafter γ γ' hγp hγ hγc hip
    (fun x hx => htyp x (Walk.support_subset_support_append_left _ _ hx))
    (fun k _ => Walk.drop_getVert q (r + 1) k) (Walk.drop_length _ _) hrouteNear
  have hcut : ‖point (route.getVert γ.length) - point z‖ ≤ 1 := by rw [hsVert]; exact hstep
  let D := Σ k : ℕ, Σ l : ℕ, Σ u : Vertex 1, Σ w : Vertex 1,
    (latticeGraph 1).Walk (route.getVert k) u × (latticeGraph 1).Walk u w ×
      (latticeGraph 1).Walk w (route.getVert l)
  let code : Encodable D := Encodable.ofCountable D
  let admissible : D → Prop := fun ⟨k, l, _, _, p₁, p₂, p₃⟩ =>
    k ≤ l ∧ l ≤ γ.length ∧ IsStripWalk 0 n p₁ ∧ IsStripWalk 0 n p₂ ∧ IsStripWalk 0 n p₃ ∧
      (∀ w ∈ p₂.support, PowPatchBand z v S α w) ∧
      (∀ w ∈ (p₁.append (p₂.append p₃)).support, ‖point w - point z‖ ≤ 5 * S) ∧
      (p₁.length : ℝ) + p₃.length ≤ 6 * A * α * S ∧
      (walkCost ω p₁ : ℝ) + walkCost ω p₃ ≤ 6 * A * α * S ∧
      (p₂.length : ℝ) ≤ S * (|v.fst| + |v.snd 0|) + 2 ∧
      S * μ.1 v - (4 * Λ * α ^ 2 * S + 4 * Λ + A * α * S) ≤
        (passageTime ω (route.getVert k) (route.getVert l) : ℝ)
  have hdetour : ∃ d, admissible d := by
    obtain ⟨k, l', hkl, hl', u, w, p₁, p₂, p₃, hp₁, hp₂, hp₃, hmid, hnearD, hlen, hconn, hmidLen, hold⟩ :=
      hlocal S hSl route hroute hsRoute hv hzleft hcut hline (hel z hzbox _ hls) (fun x hx => (hband x hx).1)
    exact ⟨⟨k, l', u, w, p₁, p₂, p₃⟩, hkl, hl', hp₁, hp₂, hp₃, hmid, hnearD, hlen, hconn, hmidLen, hold⟩
  obtain ⟨⟨k, l', u, w, p₁, p₂, p₃⟩, hd, _⟩ := @powSave_exists_least_code D code admissible hdetour
  obtain ⟨hkl, _, hp₁, hp₂, hp₃, hmid, hnearD, hlen, hconn, hmidLen, hold⟩ := hd
  let detour := p₁.append (p₂.append p₃)
  have hds : IsStripWalk 0 n detour := hp₁.append (hp₂.append hp₃)
  have hshift (x : Vertex 1) (hx : x ∈ detour.support) :
      PowStrictFirst n I J g₁ g₂ lag ω (x + vtx 0 (-(m : ℤ))) := by
    have hxs : InStrip 0 n x := contact_support_inStrip detour hds
      (contact_support_inStrip route hroute (hs₀ i) (route.getVert_mem_support k)) hx
    have hn' := norm_sub_le_norm_sub_add_norm_sub (point x) (point z) (point (route.getVert γ.length))
    rw [norm_sub_rev (point z)] at hn'
    exact powSave_shift_strictFirst hn₂ (R := 5 * S + 1) (by linarith only [hS])
      (by linarith only [hmS, hS]) hord hIJ.2 hi route hroute hfp hactive htyp hxs
      (hn'.trans (add_le_add (hnearD x hx) hcut)) hntω (fun u w hu hw => by
        obtain ⟨γ, hg, _, hc⟩ := hgω 0 n hnZ u w hu hw
        exact ⟨γ, hg, hc⟩)
  have hvb : |v.fst| + |v.snd 0| ≤ 2 := by
    have h₁ := stripCompare_abs_fst_le_norm v
    have h₂ := stripCompare_abs_snd_le_norm v
    linarith only [hv, h₁, h₂]
  have hlen' : p₁.length + p₂.length + p₃.length ≤ N := by
    have hceil : 5 * S ≤ (N : ℝ) := Nat.le_ceil (5 * S)
    have hh : (p₁.length : ℝ) + p₂.length + p₃.length ≤ (N : ℝ) := by
      nlinarith only [hlen, hmidLen, hS, hceil,
        mul_le_mul_of_nonneg_right hAα (show 0 ≤ S by linarith only [hS]),
        mul_le_mul_of_nonneg_left hvb (show 0 ≤ S by linarith only [hS])]
    exact_mod_cast hh
  have hbω (d : Edge 1) : (b : ℝ) ≤ ω d + α := by
    rw [hb]
    exact add_le_add_left (NNReal.coe_le_coe.mpr (hwω d)) _
  have hprob := powSave_fresh_detour_probability F P hP htr p₁ p₂ p₃ hlen'
    (fun x hx => (hband x (hmid x hx)).2) hshift b α hα.le hbω
  rw [hp₀eq]
  refine hprob.trans (measure_mono ?_)
  intro ξ hcheap
  have hvpt : pt2 v.fst (v.snd 0) = v := by
    apply WithLp.ofLp_injective
    apply Prod.ext
    · rfl
    · apply PiLp.ext
      intro k
      fin_cases k
      rfl
  have hgapv := hgap P hP μ hμ v.fst (v.snd 0)
  rw [hvpt] at hgapv
  have hα₂ : α ^ 2 ≤ α := by nlinarith only [hα, hα₁, mul_nonneg hα.le (show 0 ≤ 1 - α by linarith only [hα₁])]
  have herr : 4 * Λ * α ^ 2 + 7 * A * α + 6 * A * α ^ 2 + 2 * α ≤ c / 2 := by
    dsimp only [Q] at hQα
    nlinarith only [hQα, mul_le_mul_of_nonneg_left hα₂ hΛ.le, mul_le_mul_of_nonneg_left hα₂ hA.le]
  have hsave : (walkCost (translate (vtx 0 (-(m : ℤ))) (powFill (copy ω) ω ξ)) detour : ℝ) + 5 ≤
      (passageTime ω (route.getVert k) (route.getVert l') : ℝ) := by
    have hx : (walkCost (translate (vtx 0 (-(m : ℤ))) (powFill (copy ω) ω ξ)) detour : ℝ) ≤
        (walkCost ω p₁ : ℝ) + walkCost ω p₃ + α * (p₁.length + p₃.length) + (b : ℝ) * p₂.length := hcheap
    have hS₀ : 0 ≤ S := by linarith only [hS]
    have hgapS := mul_le_mul_of_nonneg_left hgapv hS₀
    have hαS := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hvb hα.le) hS₀
    have hnorm1 : 1 ≤ |v.fst| + |v.snd 0| := hv ▸ powSave_norm_le_abs_coords v
    have hcS := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hnorm1 hc.le) hS₀
    have hmidCost := mul_le_mul_of_nonneg_left hmidLen (NNReal.coe_nonneg b)
    have hbSub : (b : ℝ) * (S * (|v.fst| + |v.snd 0|) + 2) =
        (minWeight F + α) * (S * (|v.fst| + |v.snd 0|)) + 2 * b := by rw [mul_add, ← hb]; ring
    rw [hbSub] at hmidCost
    nlinarith only [hx, hold, hconn, mul_le_mul_of_nonneg_left hlen hα.le, hmidCost, hgapS, hαS, hcS,
      mul_le_mul_of_nonneg_right herr hS₀, hlarge]
  exact powSave_replacement_le lag ω (powFill (copy ω) ω ξ) route hroute hi hkl detour hds hsave hrouteNear
    (hexc ξ true i y route hi hroute hcount htyp hrouteNear)

end FPPLattice
