module

public import CurvatureVariance.Statements.Lattice.PassageTime
public import CurvatureVariance.Statements.Weights.IsIIDWeights
import FPPFluctuations.Lattice.BK
import CurvatureVariance.Infra.FPP.Model
import CurvatureVariance.Infra.FPP.Walks
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.MeasureTheory.Measure.Continuity
import Mathlib.Topology.Instances.ENNReal.Lemmas

/-! Weak thresholds in the planar lattice van den Berg–Kesten inequality. -/

public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

namespace FPPCurvature

open CurvatureVariance FPPLattice

/-- `b:product` (pl:285–289), weak inequalities: the van den Berg–Kesten bound for walks with
disjoint edge sets realizing weak upper bounds on their costs. -/
theorem measure_exists_disjoint_walks_le_le {F : Measure ℝ≥0} [IsProbabilityMeasure F]
    {P : Measure (Config 1)} (hP : IsIIDWeights P F) {q : ℕ} (x y : Fin q → Vertex 1)
    (s : Fin q → ℝ) :
    P {ω | ∃ p : ∀ k, (latticeGraph 1).Walk (x k) (y k),
        Pairwise (fun k l => List.Disjoint (p k).edges (p l).edges) ∧
        ∀ k, (walkCost ω (p k) : ℝ) ≤ s k} ≤
      ∏ k, P {ω | (passageTime ω (x k) (y k) : ℝ) ≤ s k} := by
  have : IsProbabilityMeasure P := CurvatureVariance.Infra.FPP.IsIIDWeights.isProbabilityMeasure hP
  let ε (m : ℕ) : ℝ := 1 / ((m : ℝ) + 1)
  have hε_pos (m : ℕ) : 0 < ε m := by dsimp [ε]; positivity
  have hε_anti : Antitone ε := by
    intro m n hmn
    exact one_div_le_one_div_of_le (by positivity)
      (add_le_add_left (Nat.cast_le.mpr hmn) 1)
  have hε_lim : Tendsto ε atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  let A (k : Fin q) (m : ℕ) : Set (Config 1) :=
    {ω | (passageTime ω (x k) (y k) : ℝ) < s k + ε m}
  have hlim (k : Fin q) :
      Tendsto (fun m => P (A k m)) atTop
        (𝓝 (P {ω | (passageTime ω (x k) (y k) : ℝ) ≤ s k})) := by
    have hinter : (⋂ m, A k m) = {ω | (passageTime ω (x k) (y k) : ℝ) ≤ s k} := by
      ext ω
      rw [mem_iInter]
      change (∀ m, (passageTime ω (x k) (y k) : ℝ) < s k + ε m) ↔
        (passageTime ω (x k) (y k) : ℝ) ≤ s k
      constructor
      · intro h
        have hthreshold : Tendsto (fun m => s k + ε m) atTop (𝓝 (s k)) := by
          simpa only [add_zero] using tendsto_const_nhds.add hε_lim
        exact ge_of_tendsto' hthreshold fun m => (h m).le
      · exact fun h m => h.trans_lt (lt_add_of_pos_right _ (hε_pos m))
    rw [← hinter]
    exact tendsto_measure_iInter_atTop
      (fun m => (measurableSet_lt
        (CurvatureVariance.Infra.FPP.measurable_passageTime_real (x k) (y k))
        measurable_const).nullMeasurableSet)
      (by
        intro m n hmn ω hω
        change (passageTime ω (x k) (y k) : ℝ) < s k + ε n at hω
        change (passageTime ω (x k) (y k) : ℝ) < s k + ε m
        exact hω.trans_le (add_le_add_right (hε_anti hmn) _))
      ⟨0, measure_ne_top _ _⟩
  have hprod := ENNReal.tendsto_finsetProd_of_ne_top Finset.univ
    (fun k _ => hlim k) (fun _ _ => measure_ne_top _ _)
  apply ge_of_tendsto' hprod
  intro m
  refine le_trans (measure_mono ?_) (measure_exists_disjoint_walks_lt_le hP x y
    (fun k => s k + ε m))
  rintro ω ⟨p, hd, hs⟩
  exact ⟨p, hd, fun k => (hs k).trans_lt (lt_add_of_pos_right _ (hε_pos m))⟩

end FPPCurvature
