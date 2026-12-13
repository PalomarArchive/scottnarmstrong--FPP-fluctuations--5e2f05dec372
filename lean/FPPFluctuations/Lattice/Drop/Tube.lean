module

public import FPPFluctuations.Lattice.Strip.Defs
public import FPPFluctuations.Lattice.StripCompare.Boxes
public import FPPFluctuations.Lattice.Planar.Defs
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Data.Finset.Sym
import CurvatureVariance.Infra.Percolation.Lattice
import FPPFluctuations.Lattice.StripCompare.Crossing
import Mathlib.Algebra.Order.Floor.Ring

/-! The forward annulus tube and its uniform cardinality bound. -/

public section

namespace FPPLattice

open CurvatureVariance CurvatureVariance.Infra.Percolation Set

/-- The finite forward annulus tube, including exactly the strip edges with both endpoints there. -/
@[expose] noncomputable def apertureDropTube (N : ℤ) (p : Vertex 1) (t₀ η L l : ℝ) :
    Finset (Edge 1) := by
  classical
  let vertices := (stripCompare_box p ⌈3 * l⌉₊).filter fun x =>
    p.1 ≤ x.1 ∧ l / 2 ≤ ‖point x - point p‖ ∧ ‖point x - point p‖ ≤ 3 * l ∧
      |((vtxY x : ℝ) - vtxY p) - t₀ * ((x.1 : ℝ) - p.1)| ≤ L * l ^ (1 - η)
  let edges := vertices.sym2.filter fun e => e ∈ (latticeGraph 1).edgeSet ∧
    ∀ z ∈ e, InStrip 0 N z
  exact edges.attach.image fun e => ⟨e.1, (Finset.mem_filter.mp e.2).2.1⟩

theorem mem_apertureDropTube {N : ℤ} {p : Vertex 1} {t₀ η L l : ℝ} {e : Edge 1} :
    e ∈ apertureDropTube N p t₀ η L l ↔
      ∀ x ∈ (e : Sym2 (Vertex 1)),
        InStrip 0 N x ∧ p.1 ≤ x.1 ∧ l / 2 ≤ ‖point x - point p‖ ∧
          ‖point x - point p‖ ≤ 3 * l ∧
          |((vtxY x : ℝ) - vtxY p) - t₀ * ((x.1 : ℝ) - p.1)| ≤ L * l ^ (1 - η) := by
  classical
  unfold apertureDropTube
  constructor
  · intro he
    obtain ⟨d, _, hd⟩ := Finset.mem_image.mp he
    have hval : d.1 = e.1 := congrArg Subtype.val hd
    have ⟨hverts, _, hstrip⟩ := Finset.mem_filter.mp d.2
    intro x hx
    rw [← hval] at hx
    have hv := (Finset.mem_sym2_iff.mp hverts) x hx
    exact ⟨hstrip x hx, (Finset.mem_filter.mp hv).2⟩
  · intro h
    have hd : (e : Sym2 (Vertex 1)) ∈
        (((stripCompare_box p ⌈3 * l⌉₊).filter fun x =>
          p.1 ≤ x.1 ∧ l / 2 ≤ ‖point x - point p‖ ∧ ‖point x - point p‖ ≤ 3 * l ∧
            |((vtxY x : ℝ) - vtxY p) - t₀ * ((x.1 : ℝ) - p.1)| ≤ L * l ^ (1 - η)).sym2.filter
          fun d => d ∈ (latticeGraph 1).edgeSet ∧ ∀ x ∈ d, InStrip 0 N x) := by
      refine Finset.mem_filter.mpr ⟨Finset.mem_sym2_iff.mpr ?_, e.2, fun x hx => (h x hx).1⟩
      intro x hx
      exact Finset.mem_filter.mpr
        ⟨stripCompare_mem_box ((h x hx).2.2.2.1.trans (Nat.le_ceil _)), (h x hx).2⟩
    exact Finset.mem_image.mpr ⟨⟨e.1, hd⟩, Finset.mem_attach _ _, Subtype.ext rfl⟩

private def dropTubeCodePair (c : Vertex 1 × (Option (Fin 1) × Bool)) : Sym2 (Vertex 1) :=
  s(c.1, c.1 + unitStep c.2.1 c.2.2)

private theorem dropTube_edge_card_le (V : Finset (Vertex 1)) (E : Finset (Edge 1))
    (hE : ∀ e ∈ E, ∀ x ∈ (e : Sym2 (Vertex 1)), x ∈ V) :
    E.card ≤ V.card * 4 := by
  classical
  let codes := V ×ˢ (Finset.univ : Finset (Option (Fin 1) × Bool))
  have hs : E.image (Subtype.val : Edge 1 → Sym2 (Vertex 1)) ⊆ codes.image dropTubeCodePair := by
    intro d hd
    obtain ⟨e, he, rfl⟩ := Finset.mem_image.mp hd
    rcases e with ⟨⟨x, y⟩, hadj⟩
    change (latticeGraph 1).Adj x y at hadj
    obtain ⟨k, b, hy⟩ := CurvatureVariance.Infra.Percolation.latticeGraph_adj_iff.mp hadj
    exact Finset.mem_image.mpr ⟨(x, k, b),
      Finset.mem_product.mpr ⟨hE _ he x (Sym2.mem_mk_left _ _), Finset.mem_univ _⟩,
      by simp only [dropTubeCodePair, ← hy]⟩
  have hc := (Finset.card_le_card hs).trans Finset.card_image_le
  simpa only [Finset.card_image_of_injective _ Subtype.val_injective, codes, Finset.card_product,
    Finset.card_univ, show Fintype.card (Option (Fin 1) × Bool) = 4 by simp] using hc

private theorem dropTube_vertex_card_le {p : Vertex 1} {t₀ η L l : ℝ}
    (hη₁ : η < 1) (hL : 0 < L) (hl : 1 ≤ l) (V : Finset (Vertex 1))
    (hV : ∀ x ∈ V, p.1 ≤ x.1 ∧ ‖point x - point p‖ ≤ 3 * l ∧
      |((vtxY x : ℝ) - vtxY p) - t₀ * ((x.1 : ℝ) - p.1)| ≤ L * l ^ (1 - η)) :
    (V.card : ℝ) ≤ (5 * (2 * L + 5)) * (l * l ^ (1 - η)) := by
  classical
  let w := l ^ (1 - η)
  have hw : 1 ≤ w := Real.one_le_rpow hl (by linarith)
  let r := ⌈3 * l⌉₊
  let b := ⌈L * w + 1⌉₊
  let center (i : ℤ) := (vtxY p : ℝ) + t₀ * ((i : ℝ) - p.1)
  let code (x : Vertex 1) := (x.1 - p.1, vtxY x - ⌊center x.1⌋)
  let codes := Finset.Icc (0 : ℤ) (r : ℤ) ×ˢ Finset.Icc (-(b : ℤ)) b
  have hc : V.card ≤ codes.card := by
    apply Finset.card_le_card_of_injOn code
    · intro x hx
      obtain ⟨hf, hn, ht⟩ := hV x hx
      have hh := (stripCompare_abs_fst_le_norm (point x - point p)).trans hn
      change |(x.1 : ℝ) - p.1| ≤ 3 * l at hh
      have hi : x.1 - p.1 ≤ (r : ℤ) := by
        exact_mod_cast ((le_abs_self _).trans hh).trans (Nat.le_ceil (3 * l))
      have ht' : |(vtxY x : ℝ) - center x.1| ≤ L * w := by
        convert ht using 1
        congr 1
        dsimp [center]
        ring
      have hb := Nat.le_ceil (L * w + 1)
      have hd : -(b : ℝ) ≤ (vtxY x : ℝ) - (⌊center x.1⌋ : ℝ) ∧
          (vtxY x : ℝ) - (⌊center x.1⌋ : ℝ) ≤ b := by
        constructor <;> linarith [Int.floor_le (center x.1), Int.lt_floor_add_one (center x.1),
          (abs_le.mp ht').1, (abs_le.mp ht').2]
      exact Finset.mem_product.mpr
        ⟨Finset.mem_Icc.mpr ⟨sub_nonneg.mpr hf, hi⟩,
          Finset.mem_Icc.mpr ⟨by exact_mod_cast hd.1, by exact_mod_cast hd.2⟩⟩
    · intro x _ y _ hxy
      have hfst : x.1 = y.1 := by
        have h : x.1 - p.1 = y.1 - p.1 := congrArg Prod.fst hxy
        omega
      have hsnd : vtxY x = vtxY y := by
        have h := congrArg Prod.snd hxy
        change vtxY x - ⌊center x.1⌋ = vtxY y - ⌊center y.1⌋ at h
        rw [hfst] at h
        omega
      exact Prod.ext hfst (funext fun j => by simpa only [Subsingleton.elim j 0, vtxY] using hsnd)
  have hcard : codes.card = (r + 1) * (2 * b + 1) := by
    dsimp [codes]
    rw [Finset.card_product, Int.card_Icc, Int.card_Icc]
    congr 1
    all_goals omega
  have hr : (r : ℝ) + 1 ≤ 5 * l := by
    have h := Nat.ceil_lt_add_one (show 0 ≤ 3 * l by positivity)
    dsimp [r]
    linarith
  have hb : 2 * (b : ℝ) + 1 ≤ (2 * L + 5) * w := by
    have h := Nat.ceil_lt_add_one (show 0 ≤ L * w + 1 by positivity)
    dsimp [b]
    linarith
  have hc' : (V.card : ℝ) ≤ ((r + 1 : ℕ) * (2 * b + 1) : ℕ) := by
    exact_mod_cast hc.trans_eq hcard
  push_cast at hc'
  exact hc'.trans ((mul_le_mul hr hb (by positivity) (by positivity)).trans_eq (by ring))

/-- Thin-tube cardinality independent of strip width and center. -/
theorem exists_card_apertureDropTube_le (η L : ℝ) (_hη : 0 < η) (hη₁ : η < 1) (hL : 0 < L) :
    ∃ C : ℝ, 0 < C ∧ ∀ (N : ℤ) (p : Vertex 1) (t₀ l : ℝ), |t₀| ≤ 1 → 1 ≤ l →
      ((apertureDropTube N p t₀ η L l).card : ℝ) ≤ C * l ^ (2 - η) := by
  classical
  refine ⟨4 * (5 * (2 * L + 5)), by positivity, ?_⟩
  intro N p t₀ l _ hl
  let V := (stripCompare_box p ⌈3 * l⌉₊).filter fun x =>
    p.1 ≤ x.1 ∧ ‖point x - point p‖ ≤ 3 * l ∧
      |((vtxY x : ℝ) - vtxY p) - t₀ * ((x.1 : ℝ) - p.1)| ≤ L * l ^ (1 - η)
  have hc := dropTube_edge_card_le V (apertureDropTube N p t₀ η L l) (fun e he x hx => by
    obtain ⟨_, hx₁, _, hx₂, hx₃⟩ := mem_apertureDropTube.mp he x hx
    exact Finset.mem_filter.mpr ⟨stripCompare_mem_box (hx₂.trans (Nat.le_ceil _)), hx₁, hx₂, hx₃⟩)
  have hv := dropTube_vertex_card_le hη₁ hL hl V (fun x hx => (Finset.mem_filter.mp hx).2)
  have hc' : ((apertureDropTube N p t₀ η L l).card : ℝ) ≤ (V.card : ℝ) * 4 := by
    exact_mod_cast hc
  refine hc'.trans ((mul_le_mul_of_nonneg_right hv (by norm_num)).trans_eq ?_)
  rw [show l * l ^ (1 - η) = l ^ (2 - η) by
    nth_rw 1 [← Real.rpow_one l]
    rw [← Real.rpow_add (by linarith : 0 < l)]
    congr 1
    ring]
  ring

end FPPLattice
