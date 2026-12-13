module

public import FPPFluctuations.Curvature.Exchange.YDefs.Basic
import FPPFluctuations.Curvature.Exchange.YDefs.Measurable
import FPPFluctuations.Curvature.Identity.Defs.Problem

/-! # Measurability of admissible completions. -/

public section

namespace FPPCurvature

open MeasureTheory ProbabilityTheory Filter Set CurvatureVariance FPPLattice
open scoped NNReal ENNReal Topology

/-- The completion predicate is measurable (P6): y:Z on the hole shells of the four assignments
(`intervalZ` measurable, hypothesis `hZ` as delivered by G1a X7, composed with the measurable
assignments and, on the central layer, the measurable modified fields `OptionKind.field`, finitely many
admissible kinds), attainment (countably many full walks) and finiteness (`measurable_levelMin`). -/
theorem measurableSet_admissibleCompletion (μ : PtNorm 1) (t : ℝ) (k : ℕ) (h₀ : ℝ)
    (pr : LayerProblem) (c₁ uStar ε Cε lam Z D h : ℝ)
    (hZ : ∀ a b : ℤ, a < b → ((b - a) * (k ^ 19) : ℝ) ≤ 2 * (4 * ((k : ℝ) ^ 20) ^ (101 / 100 : ℝ)) →
      ∀ h : ℝ, Measurable (intervalZ μ t h ((k ^ 19)) a b c₁ uStar ε Cε))
    (r : ℕ) (o ō : Site) :
    MeasurableSet
      {y : PairSample | AdmissibleCompletion μ t k h₀ pr c₁ uStar ε Cε lam Z D h r o ō y} := by
  exact measurableSet_admissibleCompletion_of_inputs measurable_arrival measurable_levelMin
    μ t k h₀ pr c₁ uStar ε Cε lam Z D h hZ r o ō

end FPPCurvature
