module

public import FPPFluctuations.Lattice.IntChainDiscrete.Costs
import FPPFluctuations.Lattice.IntChainDiscrete.Assembly
import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic

/-! Measurability of bounded signed-cost chains with prescribed lattice endpoints. -/

public section

namespace FPPLattice

open CurvatureVariance MeasureTheory Set
open scoped NNReal ENNReal BigOperators

theorem int_chain_measurableSet_exists
    (μ : PtNorm 1) (t b q w γ B D S : ℝ) (hq : 0 < q) (hw : 0 < w)
    (k n : ℕ) (hn : 2 ≤ n) (u₀ uₖ : ℤ) :
    MeasurableSet {ω : Config 1 |
      ∃ (u : Fin (k + 1) → ℤ) (z : Fin k → ℝ) (a : Fin (k + 1) → ℤ),
        let x := fun i : Fin (k + 1) => intSpace t w hw ((i : ℕ) * n) (u i)
        u 0 = u₀ ∧ u (Fin.last k) = uₖ ∧
        a 0 = 0 ∧ intEpiChainInCells a x ∧ intVariation a ≤ D ∧
        (∀ i, |z i| ≤ B ∧ intEpiReach
          (intGridEpi μ t b q w hq hw ((i : ℕ) * n) (((i : ℕ) + 1) * n) ω)
          (x i.castSucc) (x i.succ) (z i + γ * (x i.succ - x i.castSucc))) ∧
        ∑ i, z i ≤ S} := by
  let L (i : ℕ) := intChainColumn n i
  let X (u : Fin (k + 1) → ℤ) (i : Fin (k + 1)) := intSpace t w hw (L i.val) (u i)
  let r (u : Fin (k + 1) → ℤ) (i : Fin k) (ω : Config 1) :=
    intChainStripCost μ t b q (L i.val) (L (i.val + 1)) (u i.castSucc) (u i.succ) ω -
      γ * (X u i.succ - X u i.castSucc)
  let zmin (u : Fin (k + 1) → ℤ) (i : Fin k) (ω : Config 1) := max (-B) (r u i ω)
  let E (u a : Fin (k + 1) → ℤ) : Set (Config 1) :=
    {ω | u 0 = u₀ ∧ u (Fin.last k) = uₖ ∧ a 0 = 0 ∧ intEpiChainInCells a (X u) ∧
      intVariation a ≤ D ∧ (∀ i, zmin u i ω ≤ B) ∧ ∑ i, zmin u i ω ≤ S}
  have hreach (u : Fin (k + 1) → ℤ) (ω : Config 1) (i : Fin k) (v : ℝ) :
      intEpiReach (intGridEpi μ t b q w hq hw (L i.val) (L (i.val + 1)) ω)
        (X u i.castSucc) (X u i.succ) (v + γ * (X u i.succ - X u i.castSucc)) ↔ r u i ω ≤ v := by
    have h := int_chain_gridEpi_reach_iff μ t b q w hq hw (int_chain_gap hn i.val)
      (u i.castSucc) (u i.succ) ω (v + γ * (X u i.succ - X u i.castSucc))
    exact h.trans (sub_le_iff_le_add).symm
  have hrepl :
      {ω : Config 1 |
        ∃ (u : Fin (k + 1) → ℤ) (z : Fin k → ℝ) (a : Fin (k + 1) → ℤ),
          u 0 = u₀ ∧ u (Fin.last k) = uₖ ∧ a 0 = 0 ∧ intEpiChainInCells a (X u) ∧
          intVariation a ≤ D ∧
          (∀ i, |z i| ≤ B ∧ intEpiReach
            (intGridEpi μ t b q w hq hw (L i.val) (L (i.val + 1)) ω)
            (X u i.castSucc) (X u i.succ) (z i + γ * (X u i.succ - X u i.castSucc))) ∧
          ∑ i, z i ≤ S} = ⋃ u, ⋃ a, E u a := by
    ext ω
    simp only [mem_ofPred_eq, mem_iUnion]
    constructor
    · rintro ⟨u, z, a, hu, hk, ha, hc, hD, hz, hS⟩
      have hmin (i : Fin k) : zmin u i ω ≤ z i :=
        max_le (abs_le.mp (hz i).1).1 ((hreach u ω i (z i)).mp (hz i).2)
      exact ⟨u, a, hu, hk, ha, hc, hD, fun i => (hmin i).trans (abs_le.mp (hz i).1).2,
        (Finset.sum_le_sum fun i _ => hmin i).trans hS⟩
    · rintro ⟨u, a, hu, hk, ha, hc, hD, hz, hS⟩
      exact ⟨u, fun i => zmin u i ω, a, hu, hk, ha, hc, hD, fun i =>
        ⟨abs_le.mpr ⟨le_max_left _ _, hz i⟩, (hreach u ω i _).mpr (le_max_right _ _)⟩, hS⟩
  have he (u a : Fin (k + 1) → ℤ) : MeasurableSet (E u a) := by
    let Q := u 0 = u₀ ∧ u (Fin.last k) = uₖ ∧ a 0 = 0 ∧
      intEpiChainInCells a (X u) ∧ intVariation a ≤ D
    have hQ : MeasurableSet { _ω : Config 1 | Q } := by
      by_cases h : Q <;> simp [h]
    have hm (i : Fin k) : Measurable (zmin u i) :=
      measurable_const.max ((int_chain_measurable_stripCost μ t b q _ _ _ _).sub measurable_const)
    have hlevels : MeasurableSet (⋂ i, {ω | zmin u i ω ≤ B}) :=
      MeasurableSet.iInter fun i => measurableSet_le (hm i) measurable_const
    have hs : MeasurableSet {ω | ∑ i, zmin u i ω ≤ S} :=
      measurableSet_le (Finset.measurable_sum _ fun i _ => hm i) measurable_const
    have hEq : E u a = { _ω : Config 1 | Q } ∩
        ((⋂ i, {ω | zmin u i ω ≤ B}) ∩ {ω | ∑ i, zmin u i ω ≤ S}) := by
      ext ω
      simp only [E, Q, mem_ofPred_eq, mem_inter_iff, mem_iInter, and_assoc]
    rw [hEq]
    exact hQ.inter (hlevels.inter hs)
  have hmeas : MeasurableSet (⋃ u, ⋃ a, E u a) :=
    MeasurableSet.iUnion fun u => MeasurableSet.iUnion (he u)
  rw [← hrepl] at hmeas
  simpa only [X, L, intChainColumn, Nat.cast_mul, Nat.cast_add, Nat.cast_one] using hmeas

end FPPLattice
