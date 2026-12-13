module

public import FPPFluctuations.Curvature.Marks.Defs.Boxes
public import FPPFluctuations.Curvature.Found.Useful.Defs
import FPPFluctuations.Curvature.Marks.VMain.Deterministic
import FPPFluctuations.Curvature.Marks.VMain.Probability
import FPPFluctuations.Curvature.Marks.VMain.Locality
import FPPFluctuations.Curvature.Marks.VMain.ChangeList
import FPPFluctuations.Curvature.Marks.VMain.Parameters
import FPPFluctuations.Curvature.Marks.Tubes.Finw08
import FPPFluctuations.Curvature.Marks.Price.Finw09
import FPPFluctuations.Curvature.Marks.Units.Finw08
import FPPFluctuations.Curvature.Marks.Tubes.Scale
import FPPFluctuations.Curvature.Marks.Tubes.Geometry
import FPPFluctuations.Curvature.Marks.Defs.Api
import FPPFluctuations.Curvature.Marks.Defs.ApiRadii
import FPPFluctuations.Curvature.Marks.Defs.ApiMeasure
import FPPFluctuations.Curvature.Natural.Coupling.Conditioning
import FPPFluctuations.Curvature.Natural.Swap.Finw08
import FPPFluctuations.Curvature.Found.Change.Basic
import CurvatureVariance.Infra.FPP.Model
import FPPFluctuations.Lattice.Scale
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! The measurable passing test and list of changes for Proposition v:main (pl:4444–4449). -/

public section

namespace FPPCurvature

open CurvatureVariance FPPLattice MeasureTheory Filter Set
open scoped NNReal ENNReal BigOperators

/-- The channel proposition, with the gain fixed before the initial cut and transverse offset. -/
theorem channel_main_of_inputs
    (h_channelOldTests_fail_le : ∀ (F : Measure ℝ≥0) [IsProbabilityMeasure F] (_hU : UsefulLaw F)
    (P : Measure (Config 1)) [IsProbabilityMeasure P] (_hP : IsIIDWeights P F)
    (μ : PtNorm 1) (_hμ : IsTimeConstant P μ) (h₀ : ℝ) (_hh₀ : 0 < h₀) (_hh₀' : h₀ < 1 / 10000),
    ∃ c₁ A : ℝ, 0 < c₁ ∧ 1 ≤ A ∧ ∀ D D₁ η : ℝ, 2 ≤ D → 1 ≤ D₁ → 0 < η →
      ∃ K₀ : ℕ, ∀ K : ℕ, K₀ ≤ K → ∃ k₀ : ℕ, ∀ k : ℕ, k₀ ≤ k → ∀ t : ℝ, |t| ≤ 1 →
      ∀ r ∈ markRadii h₀ k, ∀ α : ℝ, (α = 1 ∨ α = 1 / 2) →
      ∀ (i₀ : ℤ) (ℓ : ℕ), ((ℓ : ℝ) * (k ^ 19 : ℕ) = α * r) → K ∣ ℓ → ∀ y₀ : ℤ,
        P {ω | ¬ ChannelOldTests μ t (k ^ 19) i₀ ℓ y₀ K D c₁ (Real.log K ^ A)
          (scaleW μ (shortLen (k ^ 19) ℓ K) t) (D₁ * scaleW μ (shortLen (k ^ 19) ℓ K) t)
          (scaleR μ (shortLen (k ^ 19) ℓ K) t)
          (fun m => scaleR μ (m * shortLen (k ^ 19) ℓ K) t) (scaleW μ r t) ω} ≤
          ENNReal.ofReal η)
    (h_channelChoice_forces : ∀ (F : Measure ℝ≥0) [IsProbabilityMeasure F] (_hU : UsefulLaw F)
    (P : Measure (Config 1)) [IsProbabilityMeasure P] (_hP : IsIIDWeights P F)
    (μ : PtNorm 1) (_hμ : IsTimeConstant P μ) (h₀ : ℝ) (_hh₀ : 0 < h₀) (_hh₀' : h₀ < 1 / 10000)
    (D δ₀ H ε : ℝ) (_hD : 2 ≤ D) (_hδ₀ : 0 < δ₀) (_hδ₀' : δ₀ < 1) (_hH : D + 1 ≤ H)
    (_hε : 0 < ε) (_hε' : ε < δ₀ / 20)
    (c₁ A A₂ D₁ : ℝ) (_hc₁ : 0 < c₁) (_hA : 1 ≤ A) (_hA₂ : 1 ≤ A₂) (_hD₁ : 1 ≤ D₁),
    ∃ Cs : ℝ, 1 ≤ Cs ∧ ∃ K₀ : ℕ, ∀ K : ℕ, K₀ ≤ K → (∃ b : ℕ, K = 2 ^ b) →
      ∀ H₁ B₁ B₂ : ℝ, Cs * Real.log K ^ A ≤ H₁ → H₁ ≤ B₁ → 20 * B₁ ≤ B₂ →
      B₂ ≤ Real.log K ^ A₂ →
      ∃ k₀ : ℕ, ∀ k : ℕ, k₀ ≤ k → ∀ t : ℝ, |t| ≤ 1 → ∀ r ∈ markRadii h₀ k,
      ∀ α : ℝ, (α = 1 ∨ α = 1 / 2) → ∀ (i₀ : ℤ) (ℓ : ℕ), ((ℓ : ℝ) * (k ^ 19 : ℕ) = α * r) →
      2 ^ 8 * K ∣ ℓ → ∀ y₀ : ℤ, ∀ (ω : Config 1) (ω' : ℕ × ℤ × Fin 2 → Config 1),
      ChannelSuccess μ t (k ^ 19) i₀ ℓ y₀ K D c₁ (Real.log K ^ A)
        (scaleW μ (shortLen (k ^ 19) ℓ K) t) (D₁ * scaleW μ (shortLen (k ^ 19) ℓ K) t)
        (scaleR μ (shortLen (k ^ 19) ℓ K) t) (scaleW μ r t) H₁ B₁ B₂
        (fun m => scaleR μ (m * shortLen (k ^ 19) ℓ K) t) ω ω' →
      ∀ (c : ℕ) (f : Fin c → ℝ → ℝ) (b : Fin c → ℝ), IsChannelData D δ₀ α f b →
        let w := scaleW μ (shortLen (k ^ 19) ℓ K) t
        let R := D₁ * scaleW μ (shortLen (k ^ 19) ℓ K) t
        let S := 4 * B₁ * K * scaleR μ (shortLen (k ^ 19) ℓ K) t / scaleR μ r t
        let Ach := channelChoice μ t r α δ₀ (k ^ 19) i₀ ℓ y₀ K w R (scaleW μ r t) S f b ω ω'
        let ω₁ := gluedField t (k ^ 19) i₀ y₀ ℓ K w R ω ω' Ach
        IsChannelChoice t (k ^ 19) i₀ y₀ ℓ K w R (scaleW μ r t) D Ach ∧
        ∀ (u v : Vertex 1) (p : (latticeGraph 1).Walk u v),
          IsLayeredWalk (k ^ 19) i₀ (i₀ + ℓ) p →
          VisitsBox (k ^ 19) (⋃ a ∈ Ach, candidateBox t (k ^ 19) i₀ y₀ ℓ K a.1 a.2.1 w R) p →
          reducedCost μ t (deriv (slopeCost μ) t) ω₁ p / scaleR μ r t ≤ -S + H →
          channelTime (k ^ 19) r i₀ u ≤ ε ∧ α - ε ≤ channelTime (k ^ 19) r i₀ v ∧
          ∃ l, (∀ z ∈ p.support,
              |channelHeight μ t r (k ^ 19) i₀ y₀ z - f l (channelTime (k ^ 19) r i₀ z)| ≤ ε) ∧
            -S + b l - ε ≤ reducedCost μ t (deriv (slopeCost μ) t) ω₁ p / scaleR μ r t)
    (F : Measure ℝ≥0) [IsProbabilityMeasure F] (hU : UsefulLaw F)
    (P : Measure (Config 1)) [IsProbabilityMeasure P] (hP : IsIIDWeights P F)
    (μ : PtNorm 1) (hμ : IsTimeConstant P μ)
    (h₀ : ℝ) (hh₀ : 0 < h₀) (hh₀' : h₀ < 1 / 10000)
    (m : ℕ) (D δ₀ H ε η₀ : ℝ) (hD : 2 ≤ D) (hδ₀ : 0 < δ₀) (hδ₀' : δ₀ < 1) (hH : D + 1 ≤ H)
    (hε : 0 < ε) (hε' : ε < δ₀ / 20) (hη₀ : 0 < η₀) :
    ∃ C : ℝ, 0 < C ∧ ∃ k₀ : ℕ, ∀ k : ℕ, k₀ ≤ k → ∀ t : ℝ, |t| ≤ 1 →
      ∀ r ∈ markRadii h₀ k, ∀ α : ℝ, (α = 1 ∨ α = 1 / 2) →
      ∀ ℓ : ℕ, ((ℓ : ℝ) * (k ^ 19 : ℕ) = α * r) →
      ∃ S : ℝ, 10 * H ≤ S ∧ S ≤ C ∧
      ∀ (i₀ y₀ : ℤ), ∃ (N : ℕ) (V : Fin N → Set (Vertex 1))
        (T : ∀ j : Fin N, LocalChange (fun _ : Edge 1 => F) (edgesWithin (k ^ 19) (V j))
          (ENNReal.ofReal C)),
        (N : ℝ) ≤ C ∧
        (∀ j, edgesWithin (k ^ 19) (V j) ⊆ channelRegion μ t r (k ^ 19) i₀ ℓ y₀ D) ∧
        (∀ j, (T j).IsDecreasing) ∧
        (∀ j, (T j).ReadsOutside (edgesWithin (k ^ 19) (V j))ᶜ) ∧
      ∃ (Pass : Set (Fin m → Config 1)) (E : Set ((Fin m → Config 1) × Fresh)),
        MeasurableSet Pass ∧ MeasurableSet E ∧
        (∀ Pm : Measure (Fin m → Config 1), IsProbabilityMeasure Pm →
          (∀ κ, Pm.map (fun ω => ω κ) = P) → Pm Passᶜ ≤ ENNReal.ofReal η₀) ∧
        (∀ ω ω' : Fin m → Config 1,
          (∀ κ, ∀ e ∈ layerBand (k ^ 19) i₀ (i₀ + ℓ), ω κ e = ω' κ e) →
          (ω ∈ Pass ↔ ω' ∈ Pass)) ∧
        (∀ ω ω' : Fin m → Config 1, ∀ u : Fresh,
          (∀ κ, ∀ e ∈ layerBand (k ^ 19) i₀ (i₀ + ℓ), ω κ e = ω' κ e) →
          ((ω, u) ∈ E ↔ (ω', u) ∈ E)) ∧
        ∀ ω ∈ Pass, (∀ κ κ', ∀ e ∈ channelRegion μ t r (k ^ 19) i₀ ℓ y₀ D, ω κ e = ω κ' e) →
          1 / 2 ≤ freshLaw {u | (ω, u) ∈ E} ∧
          ∀ u, (ω, u) ∈ E → ∀ (c : ℕ) (f : Fin c → ℝ → ℝ) (b : Fin c → ℝ),
            IsChannelData D δ₀ α f b → ∃ j : Fin N, ∀ κ,
              ChannelPrescribes μ t r α S H ε (k ^ 19) i₀ ℓ y₀ f b (V j)
                ((T j).toFun (ω κ, u)) := by
  classical
  obtain ⟨C₂, D₁, hC₂, hD₁, hstrength⟩ :=
    strengthEvent_prob_ge F hU P hP μ hμ h₀ hh₀ hh₀'
  obtain ⟨Cprice, c₃, hCp, hc₃, kp, hprice⟩ :=
    boxLow_fail_le F hU P hP μ hμ h₀ hh₀ hh₀' D₁ hD₁
  let τ : ℝ := η₀ / (2 * ((m : ℝ) + 1))
  have hτ : 0 < τ := by dsimp only [τ]; positivity
  obtain ⟨c₁, A, hc₁, hA, hOld⟩ := h_channelOldTests_fail_le F hU P hP μ hμ h₀ hh₀ hh₀'
  obtain ⟨Ko, ho⟩ := hOld D D₁ τ hD hD₁ hτ
  let A₂ := 4 * A + 2
  have hA₂ : 1 ≤ A₂ := by dsimp only [A₂]; linarith only [hA]
  obtain ⟨Cs, hCs, Kd, hd⟩ :=
    channel_deterministic_of_inputs tubeMin_target h_channelChoice_forces
      F hU P hP μ hμ h₀ hh₀ hh₀' m D δ₀ H ε hD hδ₀ hδ₀' hH hε hε'
      c₁ A A₂ D₁ hc₁ hA hA₂ hD₁
  obtain ⟨Cr, ρ, hCr, hρ, hunits⟩ := channel_units F hU P hP μ hμ h₀ hh₀ hh₀'
  obtain ⟨cR, hcR, hgrow⟩ := scaleR_growth F hU P hP μ hμ 1 le_rfl
  have hD₀ : 0 ≤ D := by linarith only [hD]
  obtain ⟨Kg, hg⟩ := tubes_scale_threshold (D := D) (A := A) (δ := 1) hCr hρ hD₀
    (zero_le_one.trans hD₁) zero_lt_one hA
  obtain ⟨Kb, hb⟩ := vmain_charge_threshold (C := Cprice) hC₂ hc₃ hCs hA
  let J := ⌈4 * (D + 1)⌉₊
  obtain ⟨Ku, hu⟩ := vmain_budget_threshold (m := m) (J := J) hη₀
  let N₀ := max (max Ko Kd) (max Kg (max Kb Ku))
  obtain ⟨a, ha⟩ := pow_unbounded_of_one_lt N₀ (show (1 : ℕ) < 2 by decide)
  let K := 2 ^ a
  change N₀ < K at ha
  have hKo : Ko ≤ K := (le_max_left _ _).trans ((le_max_left _ _).trans ha.le)
  have hKd : Kd ≤ K := (le_max_right _ _).trans ((le_max_left _ _).trans ha.le)
  have hKg : Kg ≤ K := (le_max_left _ _).trans ((le_max_right _ _).trans ha.le)
  have hKb : Kb ≤ K := (le_max_left _ _).trans ((le_max_right _ _).trans ((le_max_right _ _).trans ha.le))
  have hKu : Ku ≤ K := (le_max_right _ _).trans ((le_max_right _ _).trans ((le_max_right _ _).trans ha.le))
  have hK : 1 ≤ K := by omega
  have hKr : 0 < (K : ℝ) := by exact_mod_cast hK
  have hKr1 : (1 : ℝ) ≤ K := by exact_mod_cast hK
  have hdy : ∃ a : ℕ, K = 2 ^ a := ⟨a, rfl⟩
  let z := Real.log K
  let H₁ := Cs * z ^ A
  let B₁ := vmainCharge C₂ c₃ Cprice z H₁
  let H₂ := 20 * B₁
  let B₂ := vmainCharge C₂ c₃ Cprice z H₂
  let β := ((K : ℝ) ^ (20 : ℕ))⁻¹
  let M := 2 * K * (2 * J * K + 1)
  let C := max (max ((2 ^ M : ℕ) : ℝ) (4 * B₁ * K)) (Real.exp ((2 * K : ℕ) * C₂ * H₂ ^ 2))
  have hC : 0 < C := (Real.exp_pos _).trans_le (le_max_right _ _)
  obtain ⟨hz, hH₁, hB₁, hB₂, hBcap⟩ := hb K hKb
  have hB₁one : 1 ≤ B₁ := hH₁.trans hB₁
  have hH₂ : 1 ≤ H₂ := by change 1 ≤ 20 * B₁; linarith only [hB₁one]
  have hH₁₂ : H₁ ≤ H₂ := hB₁.trans (le_mul_of_one_le_left
    (zero_le_one.trans hB₁one) (by norm_num))
  obtain ⟨kOld, hOldK⟩ := ho K hKo
  obtain ⟨kd, hdK⟩ := hd K hKd hdy H₁ B₁ B₂ le_rfl hB₁ hB₂ hBcap
  obtain ⟨J₁, _, ⟨a₁, ha₁⟩, k₁, h₁⟩ := hstrength D₁ H₁ le_rfl hH₁
  obtain ⟨J₂, _, ⟨a₂, ha₂⟩, k₂, h₂⟩ := hstrength D₁ H₂ le_rfl hH₂
  let n := max 8 (max a₁ a₂ + 2)
  obtain ⟨kr, hkr⟩ := hunits K hdy n
  have hkGrow : Tendsto (fun k : ℕ => (k : ℝ) ^ (1 / 4 : ℝ)) atTop atTop :=
    (tendsto_rpow_atTop (by norm_num)).comp tendsto_natCast_atTop_atTop
  obtain ⟨kw, hkw⟩ := eventually_atTop.mp (hkGrow.eventually_ge_atTop (1 / cR))
  let k₀ := max (max (max kOld kd) (max k₁ k₂)) (max (max kp kr) (max kw 8))
  refine ⟨C, hC, k₀, ?_⟩
  intro k hk t ht r hr α hα ℓ hℓ
  have hOld' : kOld ≤ k := by dsimp only [k₀] at hk; omega
  have hkd' : kd ≤ k := by dsimp only [k₀] at hk; omega
  have hk₁ : k₁ ≤ k := by dsimp only [k₀] at hk; omega
  have hk₂ : k₂ ≤ k := by dsimp only [k₀] at hk; omega
  have hkp : kp ≤ k := by dsimp only [k₀] at hk; omega
  have hkr' : kr ≤ k := by dsimp only [k₀] at hk; omega
  have hkw' : kw ≤ k := by dsimp only [k₀] at hk; omega
  have hk8 : 8 ≤ k := by dsimp only [k₀] at hk; omega
  obtain ⟨hdiv, hsK, hrat, hrat'⟩ := hkr k hkr' t ht r hr α hα ℓ hℓ
  have hdiv8 : 2 ^ 8 * K ∣ ℓ :=
    (Nat.mul_dvd_mul_right (Nat.pow_dvd_pow 2 (le_max_left _ _)) K).trans hdiv
  have hdivK : K ∣ ℓ := (dvd_mul_left K (2 ^ 8)).trans hdiv8
  have hdvd (q a : ℕ) (hq : q = 2 ^ a) (ha : a ≤ max a₁ a₂) : 4 * q * K ∣ ℓ := by
    rw [hq, show (4 : ℕ) = 2 ^ 2 by decide, ← pow_add]
    exact (Nat.mul_dvd_mul_right (Nat.pow_dvd_pow 2 (by dsimp only [n]; omega)) K).trans hdiv
  have hdiv₁ := hdvd J₁ a₁ ha₁ (le_max_left _ _)
  have hdiv₂ := hdvd J₂ a₂ ha₂ (le_max_right _ _)
  let L := k ^ 19
  let s := shortLen L ℓ K
  let Q := scaleR μ r t
  let Qs := scaleR μ s t
  let w := scaleW μ s t
  let W := scaleW μ r t
  let R := D₁ * w
  let S := 4 * B₁ * K * Qs / Q
  obtain ⟨hSlo, hShi, _⟩ := hdK k hkd' t ht r hr α hα 0 ℓ hℓ hdiv8 0
  refine ⟨S, hSlo, hShi.trans ((le_max_right _ _).trans (le_max_left _ _)), ?_⟩
  intro i₀ y₀
  have hkL : k ≤ L := by
    calc
      k = k ^ (1 : ℕ) := (pow_one k).symm
      _ ≤ L := pow_le_pow_right₀ (by omega) (by decide)
  have hL : 1 ≤ L := (by omega : 1 ≤ k).trans hkL
  obtain ⟨aR, _, hRr, _, _⟩ := (mem_markRadii_iff h₀ k r).mp hr
  have hrp : (0 : ℝ) < r := by
    have hrn : 0 < r := by rw [hRr]; exact Nat.mul_pos (by positivity) (by omega)
    exact_mod_cast hrn
  have hαhalf : (1 / 2 : ℝ) ≤ α := by rcases hα with rfl | rfl <;> norm_num
  have hαmax : α ≤ 1 := by rcases hα with rfl | rfl <;> norm_num
  have hαpos : 0 < α := (by norm_num : (0 : ℝ) < 1 / 2).trans_le hαhalf
  have hℓr : (ℓ : ℝ) * (L : ℝ) ≤ r := hℓ.trans_le (mul_le_of_le_one_left hrp.le hαmax)
  change (s : ℝ) * K = α * r at hsK
  have hlo : (r : ℝ) / (2 * K) ≤ (s : ℝ) := by
    apply (div_le_iff₀ (by positivity)).mpr
    have hh := mul_le_mul_of_nonneg_right hαhalf hrp.le
    linarith only [hh, hsK]
  have hsn : 0 < s := by
    have hh : (0 : ℝ) < (s : ℝ) * K := hsK ▸ mul_pos hαpos hrp
    exact Nat.cast_pos.mp (pos_of_mul_pos_left hh hKr.le)
  have hks : k ≤ s := hkL.trans (by
    change L ≤ (ℓ / K) * L
    have hz' : 1 ≤ ℓ / K := by
      by_contra! h
      exact hsn.ne' (by simp only [s, shortLen, Nat.lt_one_iff.mp h, zero_mul])
    simpa only [one_mul] using Nat.mul_le_mul_right L hz')
  have hspos : (0 : ℝ) < s := by exact_mod_cast hsn
  have hs1 : (1 : ℝ) ≤ s := by exact_mod_cast hsn
  have hsr : (s : ℝ) ≤ r := calc
    (s : ℝ) ≤ s * K := le_mul_of_one_le_right hspos.le hKr1
    _ = α * r := hsK
    _ ≤ r := mul_le_of_le_one_left hrp.le hαmax
  have hQs1 : 1 ≤ Qs := calc
    _ ≤ cR * (k : ℝ) ^ (1 / 4 : ℝ) := by
      rw [mul_comm cR]
      exact (div_le_iff₀ hcR).mp (hkw k hkw')
    _ ≤ cR * (s : ℝ) ^ (1 / 4 : ℝ) :=
      mul_le_mul_of_nonneg_left (Real.rpow_le_rpow (Nat.cast_nonneg _) (by exact_mod_cast hks) (by norm_num)) hcR.le
    _ ≤ _ := (hgrow t ht s s hs1 le_rfl).2.2
  have hQsp : 0 < Qs := zero_lt_one.trans_le hQs1
  have hQ : 0 < Q := hQsp.trans_le (scaleR_mono μ hspos hsr t)
  have hw1 : 1 ≤ w := by change 1 ≤ Qs ^ 2; nlinarith only [hQs1]
  have hW : 0 < W := by change 0 < Q ^ 2; positivity
  obtain ⟨_, hPK, _, hsmall⟩ := hg K hKg
  obtain ⟨hwidth, _, hbox, _⟩ := tubes_width_bounds hKr hαpos hQ hQsp hrat hrat' hD₀
    le_rfl hPK hsmall
  have hwW : W ≤ K * 2 * w := by
    change α * W / K ≤ w at hwidth
    have hh := (div_le_iff₀ hKr).mp hwidth
    nlinarith only [hh, mul_nonneg (sub_nonneg.mpr hαhalf) hW.le]
  have hR : R ≤ W / 2 := by
    change (D₁ + D + 1 / 2) * w ≤ 1 / 10 * W at hbox
    dsimp only [R]
    nlinarith only [hbox, hW.le, mul_nonneg (show 0 ≤ D + 1 / 2 by linarith only [hD₀])
      (zero_le_one.trans hw1)]
  let Cand := channelCands K w W D
  have hCand : Cand.card ≤ M := vmain_channelCands_card_le hw1 hwW hD₀ (Nat.le_ceil _)
  let box (a : ℕ × ℤ × Fin 2) := candidateBox t L i₀ y₀ ℓ K a.1 a.2.1 w R
  let support (a : ℕ × ℤ × Fin 2) := edgesWithin L (box a)
  let benefit (a : ℕ × ℤ × Fin 2) := if a.2.2 = 0 then H₁ else H₂
  let charge (a : ℕ × ℤ × Fin 2) := if a.2.2 = 0 then B₁ else B₂
  let Strength (a : ℕ × ℤ × Fin 2) :=
    strengthEvent μ t L i₀ y₀ ℓ K a.1 a.2.1 w R (benefit a * Qs)
  let Low (a : ℕ × ℤ × Fin 2) : Set (Config 1) :=
    {ω | BoxLow μ t L i₀ y₀ ℓ K a.1 a.2.1 w R (charge a * Qs) ω}
  let Old : Set (Config 1) := {ω |
    ChannelOldTests μ t L i₀ ℓ y₀ K D c₁ (z ^ A) w R Qs
      (fun j => scaleR μ (j * (s : ℝ)) t) W ω}
  let Region := channelRegion μ t r L i₀ ℓ y₀ D
  let Band := layerBand L i₀ (i₀ + ℓ)
  have hboxRegion {A : Finset (ℕ × ℤ × Fin 2)} (hA : A ⊆ Cand) :
      edgesWithin L (⋃ a ∈ A, box a) ⊆ Region :=
    vmain_union_edges_subset hL (hk8.trans hks) hdivK hA hW hR
  have hsupport (a : ℕ × ℤ × Fin 2) (ha : a ∈ Cand) : support a ⊆ Region := by
    intro e he
    exact hboxRegion (Finset.singleton_subset_iff.mpr ha)
      ⟨he.1, fun x hx => mem_iUnion₂.mpr ⟨a, Finset.mem_singleton_self _, he.2 x hx⟩⟩
  have hsub (a : ℕ × ℤ × Fin 2) (ha : a ∈ Cand) :
      layerBand L (shortCut i₀ ℓ K a.1) (shortCut i₀ ℓ K (a.1 + 1)) ⊆ Band := by
    have hj := Finset.mem_range.mp (Finset.mem_product.mp ha).1
    have hm := tubes_shortCut_mono i₀ ℓ K
    have hl := hm (Nat.zero_le a.1)
    have hh := hm (Nat.succ_le_of_lt hj)
    rw [show shortCut i₀ ℓ K 0 = i₀ by simp only [shortCut, zero_mul, Nat.cast_zero, add_zero]] at hl
    have hcut : shortCut i₀ ℓ K K = i₀ + ℓ := by unfold shortCut; rw [Nat.mul_div_cancel' hdivK]
    exact fun e he => ⟨he.1, hl.trans he.2.1, he.2.2.trans_le (hh.trans_eq hcut)⟩
  have mStrength (a) : MeasurableSet (Strength a) := measurableSet_strengthEvent ..
  have mLow (a) : MeasurableSet (Low a) := measurableSet_boxLow ..
  have mOld : MeasurableSet Old := measurableSet_channelOldTests ..
  have pStrength (a) (ha : a ∈ Cand) :
      ENNReal.ofReal (Real.exp (-(C₂ * benefit a ^ 2))) ≤ P (Strength a) := by
    have hj := Finset.mem_range.mp (Finset.mem_product.mp ha).1
    by_cases h : a.2.2 = 0
    · simpa only [Strength, benefit, ite_eq_left h] using
        h₁ k hk₁ t ht r hr i₀ ℓ K a.1 y₀ a.2.1 hK hdiv₁ hℓr hj hlo
    · simpa only [Strength, benefit, ite_eq_right h] using
        h₂ k hk₂ t ht r hr i₀ ℓ K a.1 y₀ a.2.1 hK hdiv₂ hℓr hj hlo
  have pLow (a) (ha : a ∈ Cand) : P (Low a)ᶜ ≤
      ENNReal.ofReal (Cprice * Real.exp (-(c₃ * charge a))) := by
    have hj := Finset.mem_range.mp (Finset.mem_product.mp ha).1
    have hb : 1 ≤ charge a := by
      unfold charge
      split
      · exact hB₁one
      · exact hH₂.trans hB₂
    exact hprice k hkp t ht r hr i₀ ℓ K a.1 y₀ a.2.1 hdiv8 hℓr hj hlo _ hb
  have pOld : P Oldᶜ ≤ ENNReal.ofReal τ :=
    hOldK k hOld' t ht r hr α hα i₀ ℓ hℓ hdivK y₀
  have hprodlaw : P = Measure.infinitePi (fun _ : Edge 1 => F) :=
    CurvatureVariance.Infra.FPP.IsIIDWeights.eq_infinitePi hP
  let density (a : ℕ × ℤ × Fin 2) := if a ∈ Cand then (P (Strength a))⁻¹ else 1
  have hex (a) : ∃ U : LocalChange (fun _ : Edge 1 => F) (support a) (density a), a ∈ Cand →
      U.IsDecreasing ∧ U.ReadsOutside (support a)ᶜ ∧
        (P.prod freshLaw).map U.toFun = (P (Strength a))⁻¹ • P.restrict (Strength a) := by
    by_cases ha : a ∈ Cand
    · let I := (finite_edgesWithin_candidateBox t L hL i₀ y₀ ℓ K a.1 a.2.1 w R).toFinset
      have hI : (I : Set (Edge 1)) = support a := Set.Finite.coe_toFinset _
      have hdeterm : IsDeterminedOutside (↑I : Set (Edge 1))ᶜ (Strength a) := by
        intro ω ω' hw
        apply strengthEvent_congr
        exact fun e he => hw e (not_not_intro (hI ▸ he))
      have hpos : 0 < ((Measure.infinitePi fun _ : Edge 1 => F) (Strength a)) := by
        rw [← hprodlaw]
        exact ((ENNReal.ofReal_pos).mpr (Real.exp_pos _)).trans_le (pStrength a ha)
      have hh := exists_decreasing_localChange_cond F I (Strength a) (mStrength a) hdeterm
        (strengthEvent_isLowerSet ..) hpos
      rw [← hprodlaw, hI] at hh
      rw [show density a = (P (Strength a))⁻¹ from ite_eq_left ha]
      obtain ⟨T, hd, hr, hl⟩ := hh
      exact ⟨T, fun _ => ⟨hd, hr, hl⟩⟩
    · refine ⟨?_, fun hc => (ha hc).elim⟩
      rw [show density a = 1 from ite_eq_right ha]
      exact LocalChange.id (support a)
  choose U hUprop using hex
  let Z (a : ℕ × ℤ × Fin 2) (q : Config 1 × Fresh) :=
    (U a).toFun (q.1, freshSlice (Encodable.encode a) q.2)
  have hslice (a : ℕ × ℤ × Fin 2) : MeasurePreserving
      (fun q : Config 1 × Fresh => (q.1, freshSlice (Encodable.encode a) q.2))
      (P.prod freshLaw) (P.prod freshLaw) :=
    (MeasurePreserving.id P).prod (vmain_freshSlice_preserving a)
  have hZ (a) : Measurable (Z a) := (U a).measurable_toFun.comp (hslice a).measurable
  have hZlaw (a) : (P.prod freshLaw).map (Z a) = (P.prod freshLaw).map (U a).toFun := by
    calc
      _ = ((P.prod freshLaw).map (fun q : Config 1 × Fresh =>
          (q.1, freshSlice (Encodable.encode a) q.2))).map (U a).toFun :=
        (Measure.map_map (U a).measurable_toFun (hslice a).measurable).symm
      _ = _ := by rw [(hslice a).map_eq]
  have hDensity (a) (ha : a ∈ Cand) :
      (P (Strength a))⁻¹ ≤ ENNReal.ofReal (Real.exp (C₂ * benefit a ^ 2)) := by
    have hh := ENNReal.inv_le_inv.mpr (pStrength a ha)
    rwa [← ENNReal.ofReal_inv_of_pos (Real.exp_pos _), ← Real.exp_neg, neg_neg] at hh
  have singleFail (a) (ha : a ∈ Cand) :
      P.prod freshLaw ((Z a) ⁻¹' (Strength a ∩ Low a))ᶜ ≤ ENNReal.ofReal β := by
    have hbound := (U a).map_le
    rw [← hprodlaw, ← hZlaw, show density a = (P (Strength a))⁻¹ from ite_eq_left ha] at hbound
    have hbase := vmain_candidate_failure P (hZ a) (mStrength a) (mLow a)
      ((hZlaw a).trans (hUprop a ha).2.2) hbound
    refine hbase.trans ((mul_le_mul' (hDensity a ha) (pLow a ha)).trans ?_)
    rw [← ENNReal.ofReal_mul (Real.exp_nonneg _)]
    refine ENNReal.ofReal_le_ofReal ?_
    have hcharge : charge a = vmainCharge C₂ c₃ Cprice z (benefit a) := by
      unfold benefit charge
      split <;> rfl
    have hben : 0 ≤ benefit a := by
      unfold benefit
      split
      · exact zero_le_one.trans hH₁
      · exact zero_le_one.trans hH₂
    rw [hcharge]
    exact vmain_charge_price hc₃ hCp hben hKr
  let Good : Set (Config 1 × Fresh) := {q | ∀ a ∈ Cand, Z a q ∈ Strength a ∩ Low a}
  have mGood : MeasurableSet Good := by
    rw [show Good = ⋂ a : Cand, (Z a) ⁻¹' (Strength a ∩ Low a) by
      ext q
      simp only [Good, mem_ofPred_eq, mem_iInter, mem_preimage, Subtype.forall]]
    exact MeasurableSet.iInter fun a => hZ a ((mStrength a).inter (mLow a))
  have pGood : P.prod freshLaw Goodᶜ ≤ (M : ℝ≥0∞) * ENNReal.ofReal β :=
    (vmain_measure_forall_compl_le (P.prod freshLaw) Cand
      (fun a => (Z a) ⁻¹' (Strength a ∩ Low a)) (ENNReal.ofReal β) singleFail).trans
      (mul_le_mul' (by exact_mod_cast hCand) le_rfl)
  let E : Set ((Fin m → Config 1) × Fresh) := {q | ∀ κ, (q.1 κ, q.2) ∈ Good}
  let Pass : Set (Fin m → Config 1) :=
    {ω | (∀ κ, ω κ ∈ Old) ∧ (1 / 2 : ℝ≥0∞) ≤ freshLaw {u | (ω, u) ∈ E}}
  have mE : MeasurableSet E := by
    rw [show E = ⋂ κ : Fin m, (fun q : (Fin m → Config 1) × Fresh => (q.1 κ, q.2)) ⁻¹' Good by
      ext q; simp only [E, mem_ofPred_eq, mem_iInter, mem_preimage]]
    exact MeasurableSet.iInter fun κ =>
      (((measurable_pi_apply κ).comp measurable_fst).prodMk measurable_snd) mGood
  have mPass : MeasurableSet Pass := by
    have hAll : MeasurableSet (⋂ κ : Fin m, (fun ω : Fin m → Config 1 => ω κ) ⁻¹' Old) :=
      MeasurableSet.iInter fun κ => measurable_pi_apply κ mOld
    have hProb : MeasurableSet {ω | (1 / 2 : ℝ≥0∞) ≤ freshLaw (Prod.mk ω ⁻¹' E)} :=
      measurableSet_le measurable_const (measurable_measure_prodMk_left mE)
    convert hAll.inter hProb using 1
    ext ω
    simp only [Pass, mem_ofPred_eq, mem_inter_iff, mem_iInter, mem_preimage]
    rfl
  have pPass (Pm : Measure (Fin m → Config 1)) (hPm : IsProbabilityMeasure Pm)
      (hmarg : ∀ κ, Pm.map (fun x => x κ) = P) : Pm Passᶜ ≤ ENNReal.ofReal η₀ := by
    let _ := hPm
    have hh := (vmain_pass_failure P Pm hmarg mOld mGood pOld pGood).2.2
    refine hh.trans ?_
    have hτb : (m : ℝ) * τ ≤ η₀ / 2 := by
      dsimp only [τ]
      rw [← mul_div_assoc]
      apply (div_le_iff₀ (by positivity)).2
      nlinarith only [hη₀]
    have h₂b : 2 * (m : ℝ) * M * β ≤ η₀ / 2 := by
      simpa only [M, β, Nat.cast_mul, Nat.cast_add, Nat.cast_one, Nat.cast_ofNat] using hu K hKu hK
    rw [← ENNReal.ofReal_natCast m, ← ENNReal.ofReal_natCast M,
      ← ENNReal.ofReal_ofNat (n := 2), ← ENNReal.ofReal_mul (Nat.cast_nonneg m),
      ← ENNReal.ofReal_mul (Nat.cast_nonneg M), ← ENNReal.ofReal_mul (Nat.cast_nonneg m),
      ← ENNReal.ofReal_mul (by norm_num : (0 : ℝ) ≤ 2), ← ENNReal.ofReal_add (by positivity) (by positivity)]
    exact ENNReal.ofReal_le_ofReal (by linarith only [hτb, h₂b])
  have agreeZ (a) (ha : a ∈ Cand) (ω ω' : Config 1) (u : Fresh) (G : Set (Edge 1))
      (hG : support a ⊆ G) (hag : ∀ e ∈ G, ω e = ω' e) :
      ∀ e ∈ G, Z a (ω, u) e = Z a (ω', u) e := by
    intro e he
    by_cases ha' : e ∈ support a
    · exact (hUprop a ha).2.1 (ω, freshSlice (Encodable.encode a) u)
        (ω', freshSlice (Encodable.encode a) u) rfl (fun i hi => hag i (hG (not_not.mp hi))) e ha'
    · unfold Z
      rw [(U a).apply_of_notMem _ e ha', (U a).apply_of_notMem _ e ha']
      exact hag e he
  have agreeE (ω ω' : Fin m → Config 1) (u : Fresh)
      (hag : ∀ κ, ∀ e ∈ Band, ω κ e = ω' κ e) :
      (ω, u) ∈ E ↔ (ω', u) ∈ E := by
    have equiv (κ : Fin m) (a) (ha : a ∈ Cand) :
        Z a (ω κ, u) ∈ Strength a ∩ Low a ↔ Z a (ω' κ, u) ∈ Strength a ∩ Low a := by
      have hf := agreeZ a ha (ω κ) (ω' κ) u Band
        (fun e he => (hsupport a ha he).1) (hag κ)
      refine and_congr ?_ ?_
      · exact strengthEvent_congr μ t L i₀ y₀ ℓ K a.1 a.2.1 w R (benefit a * Qs)
          (fun e he => hf e (hsupport a ha he).1)
      · exact vmain_boxLow_congr (fun e he => hf e (hsub a ha he))
    exact ⟨fun h κ a ha => (equiv κ a ha).mp (h κ a ha),
      fun h κ a ha => (equiv κ a ha).mpr (h κ a ha)⟩
  obtain ⟨N, enum, hN⟩ := vmain_choice_enumeration
    (t := t) (w := w) (R := R) (W := W) (D := D) (L := L) (ℓ := ℓ) (K := K) (i₀ := i₀) (y₀ := y₀)
  let V (j : Fin N) : Set (Vertex 1) := ⋃ a ∈ (enum j).1, box a
  let bnd := ENNReal.ofReal (Real.exp (C₂ * H₂ ^ 2))
  have hbnd : 1 ≤ bnd := by
    rw [← ENNReal.ofReal_one]
    exact ENNReal.ofReal_le_ofReal (Real.one_le_exp (by positivity))
  have hbndC : bnd ^ (2 * K) ≤ ENNReal.ofReal C := by
    dsimp only [bnd]
    rw [← ENNReal.ofReal_pow (Real.exp_nonneg _), ← Real.exp_nat_mul, ← mul_assoc]
    exact ENNReal.ofReal_le_ofReal (le_max_right _ _)
  have hdensity (a) (ha : a ∈ Cand) : density a ≤ bnd := by
    rw [show density a = (P (Strength a))⁻¹ from ite_eq_left ha]
    refine (hDensity a ha).trans (ENNReal.ofReal_le_ofReal (Real.exp_le_exp.mpr ?_))
    have hb : benefit a ≤ H₂ := by unfold benefit; split; exact hH₁₂; exact le_rfl
    have hb0 : 0 ≤ benefit a := by unfold benefit; split; exact zero_le_one.trans hH₁; exact zero_le_one.trans hH₂
    exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hb0 hb 2) hC₂.le
  have hmember (j : Fin N) : ∃ T : LocalChange (fun _ : Edge 1 => F) (edgesWithin L (V j))
        (ENNReal.ofReal C),
      T.IsDecreasing ∧ T.ReadsOutside (edgesWithin L (V j))ᶜ ∧
      ∀ ω u, T.toFun (ω, u) = gluedField t L i₀ y₀ ℓ K w R ω (fun a => Z a (ω, u)) (enum j).1 :=
    vmain_glue_member F (enum j).2 density U
      (fun a ha => (hUprop a ((enum j).2.1 ha)).2.1)
      (fun a ha => (hUprop a ((enum j).2.1 ha)).1)
      hbnd (fun a ha => hdensity a ((enum j).2.1 ha)) hbndC
  choose T hT using hmember
  have hcard : (N : ℝ) ≤ C := by
    have hn' := hN.trans (pow_le_pow_right' (by decide : 1 ≤ (2 : ℕ)) hCand)
    exact (by exact_mod_cast hn' : (N : ℝ) ≤ (2 ^ M : ℕ)).trans
      ((le_max_left _ _).trans (le_max_left _ _))
  refine ⟨N, V, T, hcard, fun j => hboxRegion (enum j).2.1, fun j => (hT j).1,
    fun j => (hT j).2.1, Pass, E, mPass, mE, pPass, ?_, agreeE, ?_⟩
  · intro ω ω' hag
    have ho : (∀ κ, ω κ ∈ Old) ↔ ∀ κ, ω' κ ∈ Old :=
      forall_congr' fun κ => vmain_oldTests_congr hdivK (hag κ)
    have hu : {u | (ω, u) ∈ E} = {u | (ω', u) ∈ E} := by
      ext u
      exact agreeE ω ω' u hag
    change (_ ∧ _ ≤ freshLaw {u | (ω, u) ∈ E}) ↔ (_ ∧ _ ≤ freshLaw {u | (ω', u) ∈ E})
    rw [hu]
    exact and_congr_left' ho
  · intro ω hpass hag
    refine ⟨hpass.2, ?_⟩
    intro u hu c f b hdata
    let ω' (κ : Fin m) (a : ℕ × ℤ × Fin 2) := Z a (ω κ, u)
    have hs (κ) : ChannelSuccess μ t L i₀ ℓ y₀ K D c₁ (z ^ A) w R Qs W H₁ B₁ B₂
        (fun m => scaleR μ (m * (s : ℝ)) t) (ω κ) (ω' κ) := by
      refine ⟨hpass.1 κ, ?_⟩
      intro a ha
      have hl := hu κ a ha
      exact ⟨(hUprop a ha).1 _, (U a).apply_of_notMem _, hl.1, hl.2⟩
    have hnew (κ κ') (a) (ha : a ∈ Cand) (e) (he : e ∈ support a) :
        ω' κ a e = ω' κ' a e :=
      agreeZ a ha _ _ u Region (hsupport a ha) (hag κ κ') e (hsupport a ha he)
    obtain ⟨A, hA, hpres⟩ := (hdK k hkd' t ht r hr α hα i₀ ℓ hℓ hdiv8 y₀).2.2
      ω ω' hs hag hnew c f b hdata
    let j := enum.symm ⟨A, hA⟩
    have hj : (enum j).1 = A := congrArg Subtype.val (enum.apply_symm_apply ⟨A, hA⟩)
    refine ⟨j, fun κ => ?_⟩
    rw [(hT j).2.2 (ω κ) u]
    change ChannelPrescribes μ t r α S H ε L i₀ ℓ y₀ f b
      (⋃ a ∈ (enum j).1, box a) (gluedField t L i₀ y₀ ℓ K w R (ω κ) (ω' κ) (enum j).1)
    rw [hj]
    exact hpres κ

end FPPCurvature
