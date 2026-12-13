module

public import FPPFluctuations.Curvature.Exchange.YDefs.Frame
public import FPPFluctuations.Curvature.Found.Useful.Defs
import FPPFluctuations.Curvature.Exchange.Hit.Core
import FPPFluctuations.Curvature.Identity.Short.Finw08

/-! Compactness for an option's central piece in the field with the completed hole. -/

public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

namespace FPPCurvature

open CurvatureVariance FPPLattice

/-- Apply the split-walk compactness estimate across the option's sole displacement. The height
bound is uniform in the full option, the endpoint indices, and the field supplying the tests. -/
theorem hit_core_compact_of_useful (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hU : UsefulLaw F) (P : Measure (Config 1)) [IsProbabilityMeasure P]
    (hP : IsIIDWeights P F) (μ : PtNorm 1) (hμ : IsTimeConstant P μ) :
    ∀ c₁ uStar : ℝ, 0 < c₁ → 0 < uStar → uStar ≤ 1 / 4 → ∃ ε₀ : ℝ, 0 < ε₀ ∧
    ∀ ε : ℝ, 0 < ε → ε < ε₀ → ∀ Cε : ℝ, 0 < Cε → ∃ lam₀ : ℝ, 0 < lam₀ ∧
    ∀ lam : ℝ, 0 < lam → lam ≤ lam₀ → ∀ B Z : ℝ, 2 ≤ B → 0 ≤ Z →
    ∃ C₂ : ℝ, 0 < C₂ ∧ ∃ k₀ : ℕ, ∀ k ≥ k₀, ∀ t : ℝ, |t| ≤ 5 / 4 → ∀ r : ℝ,
      (k : ℝ) ^ 19 ≤ r → r ≤ (4 * ((k : ℝ) ^ 20) ^ (101 / 100 : ℝ)) / (2 * B) →
    ∀ (o : Site) (ω : Config 1),
      let L := k ^ 19
      let d := respShift μ k t
      let O := siteVertex L d o
      let Q := scaleR μ r t
      shellZ μ t (((o.2 * d : ℤ) : ℝ) - t * (o.1 * (k ^ 19 : ℕ))) L
        (4 * ((k : ℝ) ^ 20) ^ (101 / 100 : ℝ)) c₁ uStar ε Cε lam o.1 r ω ≤ ENNReal.ofReal Z →
      ∀ (m : ℕ), o.1 < m → ∀ (κ : OptionKind), κ.IsAdmissible (siteCell d o.2) →
      ∀ (W : OptionWalk L d m o.1 κ) (b a : ℕ),
      |scaledU O r (W.pre.getVert b)| ≤ B → |scaledY μ t O r (W.pre.getVert b)| ≤ B →
      |scaledU O r (W.post.getVert a)| ≤ B → |scaledY μ t O r (W.post.getVert a)| ≤ B →
      reducedCost μ t (deriv (slopeCost μ) t) ω (W.pre.drop b) +
          reducedCost μ t (deriv (slopeCost μ) t) ω W.mid +
          reducedCost μ t (deriv (slopeCost μ) t) ω (W.post.take a) ≤ B * Q →
        (∀ n, b ≤ n → n ≤ W.pre.length → |scaledY μ t O r (W.pre.getVert n)| ≤ C₂) ∧
        (∀ v ∈ W.mid.support, |scaledY μ t O r v| ≤ C₂) ∧
        (∀ n, n ≤ a → |scaledY μ t O r (W.post.getVert n)| ≤ C₂) := by
  intro c₁ uStar hc₁ huStar hu
  obtain ⟨ε₀, hε₀, hcompact⟩ :=
    compact_split_of_shellZ_le F hU P hP μ hμ c₁ uStar hc₁ huStar hu
  refine ⟨ε₀, hε₀, ?_⟩
  intro ε hε hε' Cε hCε
  obtain ⟨lam₀, hlam₀, hcompact⟩ := hcompact ε hε hε' Cε hCε
  refine ⟨lam₀, hlam₀, ?_⟩
  intro lam hlam hlam' B Z hB hZ
  obtain ⟨CB, hCB, k₀, hcompact⟩ := hcompact lam hlam hlam' B hB
  have hC₂ : 0 < CB * (1 + Z) ^ CB := by positivity
  refine ⟨CB * (1 + Z) ^ CB, hC₂, k₀, ?_⟩
  intro k hk t ht r hr hr' o ω L d O Q hshell m hi κ hκ W b a hb₁ hb₂ ha₁ ha₂ hcost
  have hshell' :
      shellZ μ t (((o.2 * d : ℤ) : ℝ) - t * ((o.1 : ℤ) * (k ^ 19))) (k ^ 19)
        (4 * ((k : ℝ) ^ 20) ^ (101 / 100 : ℝ)) c₁ uStar ε Cε lam o.1 r ω ≤ ENNReal.ofReal Z := by
    push_cast
    simpa only [L, Nat.cast_pow, Int.cast_mul, Int.cast_natCast] using hshell
  apply hit_core_height_of_split_bound μ t L d m o.1 κ (siteCell d o.2) hκ hi W ω b a O r
    (B * Q) (CB * (1 + Z) ^ CB) hcost
  intro c y e p q he₀ he₁ hp hq hpq
  have hs := hcompact k hk t ht r hr hr' o.1 (o.2 * d) ω ω Z hZ hshell' hshell'
    0 c m _ _ y e he₀ he₁ p q hp hq ⟨hb₁, hb₂⟩ ⟨ha₁, ha₂⟩
  exact ⟨(hs.2 hpq).1, (hs.2 hpq).2.1⟩

end FPPCurvature
