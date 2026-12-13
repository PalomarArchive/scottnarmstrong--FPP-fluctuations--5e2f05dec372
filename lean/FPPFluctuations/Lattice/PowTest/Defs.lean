module

public import FPPFluctuations.Lattice.LocTest.Defs
public import FPPFluctuations.Lattice.StripCompare.Boxes

/-! The local square certificate and dyadic regularity from power.tex, lines 223–238. -/

public section

open scoped NNReal ENNReal

namespace FPPLattice

open CurvatureVariance

@[expose] def powDyadic (r : ℕ) : Prop := ∃ j : ℕ, r = 2 ^ j

@[expose] def PowLocalTest (μ : PtNorm 1) (n : ℕ) (x : Vertex 1) (r K : ℕ)
    (A δ : ℝ) (ω : Config 1) : Prop :=
  (∀ u ∈ stripCompare_box x r, ∀ v ∈ stripCompare_box x r,
    let d := squareTime 1 x (K * r + 1) n false ω u v
    d < ⊤ ∧ d ≤ ENNReal.ofReal (A * r) ∧ |d.toReal - μ.1 (point v - point u)| ≤ A * δ * r) ∧
  (∀ u ∈ stripCompare_box x r, ∀ v ∈ stripCompare_box x (K * r + 1),
    v ∉ stripCompare_box x (K * r) →
      ENNReal.ofReal (A * r) ≤ squareTime 1 x (K * r + 1) n false ω u v) ∧
  (∀ u ∈ stripCompare_box x r, ∀ v ∈ stripCompare_box x r,
    InStrip 0 n u → InStrip 0 n v →
      (∃ p : (latticeGraph 1).Walk u v,
        IsStripWalk 0 n p ∧ (∀ w ∈ p.support, w ∈ stripCompare_box x (K * r + 1)) ∧
        (p.length : ℝ) ≤ A * (‖point v - point u‖ + 1) ∧
        (walkCost ω p : ℝ) ≤ A * (‖point v - point u‖ + δ * r)) ∧
      (10 * δ * r ≤ n →
        squareTime 1 x (K * r + 1) n true ω u v ≤
          ENNReal.ofReal (μ.1 (point v - point u) + A * δ * r)))

@[expose] noncomputable def powDelta (a : ℝ) (r : ℕ) : ℝ :=
  (Real.log r) ^ (-a / 10)

@[expose] def PowRegularFrom (μ : PtNorm 1) (n : ℕ) (x : Vertex 1) (K : ℕ)
    (A a l : ℝ) (ω : Config 1) : Prop :=
  ∀ r : ℕ, powDyadic r → l ≤ r → PowLocalTest μ n x r K A (powDelta a r) ω

end FPPLattice
