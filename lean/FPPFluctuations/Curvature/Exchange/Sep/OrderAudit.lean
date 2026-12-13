module

public import FPPFluctuations.Curvature.Exchange.YDefs.Frame

/-! Class relabeling preserves the deterministic hypotheses of the proposed separation statement. -/

public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology

namespace FPPCurvature

open CurvatureVariance FPPLattice

private def flipCls : Cls → Cls
  | .A => .B
  | .B => .A

private abbrev flipProblem (pr : LayerProblem) : LayerProblem :=
  { pr with grp := pr.grp ∘ flipCls, price := pr.price ∘ flipCls }

private def flipIndex : Fin 2 ≃ Fin 2 := Equiv.swap 0 1

private theorem flipIndex_zero : flipIndex 0 = 1 := Equiv.swap_apply_left _ _
private theorem flipIndex_one : flipIndex 1 = 0 := Equiv.swap_apply_right _ _

private theorem flip_problemCls (j : Fin 2) : flipCls (problemCls j) = problemCls (flipIndex j) := by
  fin_cases j
  · exact (congrArg problemCls flipIndex_zero).symm
  · exact (congrArg problemCls flipIndex_one).symm

section

variable (μ : PtNorm 1) (t : ℝ) (L : ℕ) (pr : LayerProblem) (ω : Config 1)

private theorem flip_arrival (J : Cls) (i : ℕ) (y : ℤ) :
    arrival μ t L (flipProblem pr) J ω i y =
      arrival μ t L pr (flipCls J) ω i y := by
  induction i generalizing y with
  | zero => rfl
  | succ i ih => simp only [arrival, ih]

private theorem flip_contFromEnd (i : ℕ) (y : ℤ) :
    contFromEnd μ t L (flipProblem pr) ω i y =
      contFromEnd μ t L pr ω i y := by
  induction i generalizing y with
  | zero => rfl
  | succ i ih => simp only [contFromEnd, ih]

private theorem flip_continuation (i : ℕ) (y : ℤ) :
    continuation μ t L (flipProblem pr) ω i y =
      continuation μ t L pr ω i y :=
  flip_contFromEnd μ t L pr ω _ y

private theorem flip_levelMin (J : Cls) :
    levelMin μ t L (flipProblem pr) J ω =
      levelMin μ t L pr (flipCls J) ω := by
  simp only [levelMin, flip_arrival, flip_continuation]

private theorem flip_fullValue (J : Cls) (W : FullWalk L (flipProblem pr).m) :
    fullValue μ t L (flipProblem pr) J ω W =
      fullValue μ t L pr (flipCls J) ω W := rfl

private theorem flip_optionMin (d : ℕ) (J : Cls) (aux : Config 1) (i : ℕ) (κ : OptionKind) (y w : ℤ) :
    optionMin μ t L d (flipProblem pr) J ω aux i κ y w =
      optionMin μ t L d pr (flipCls J) ω aux i κ y w := by
  simp only [optionMin, flip_arrival, flip_continuation]

private theorem flip_initPrice :
    problemInitPrice μ t (flipProblem pr) = problemInitPrice μ t pr ∘ flipIndex := by
  funext J y
  simp only [problemInitPrice, Function.comp_apply, flip_problemCls]

private theorem flip_finalPrice :
    problemFinalPrice μ t (flipProblem pr) = problemFinalPrice μ t pr ∘ flipIndex := rfl

end

private theorem flip_encounter (μ : PtNorm 1) (t : ℝ) (L : ℕ) (i₀ i₁ : ℤ)
    (f g : Fin 2 → ℤ → EReal) (Pstar Rstar : ℝ) (i h : ℤ) (ω : Config 1)
    (he : IsEncounter μ t L i₀ i₁ f g Pstar Rstar i h ω) :
    IsEncounter μ t L i₀ i₁ (f ∘ flipIndex) (g ∘ flipIndex) Pstar Rstar i h ω := by
  obtain ⟨a, b, y, p, q, hw, hd⟩ := he
  refine ⟨a ∘ flipIndex, b ∘ flipIndex, y ∘ flipIndex, (fun J => p (flipIndex J)), (fun J => q (flipIndex J)),
    fun j => hw (flipIndex j), ?_⟩
  change Disjoint (walkEdgeSet (p (flipIndex 0))) (walkEdgeSet (p (flipIndex 1)))
  rw [flipIndex_zero, flipIndex_one]
  exact hd.symm

private theorem flip_sampleInput (μ : PtNorm 1) (t : ℝ) (k : ℕ) (pr : LayerProblem)
    (c₁ uStar ε Cε lam Z Cpl Bpl D₁ D₀ ξ ξ' b : ℝ) (r : ℕ) (o : Site) (ω : RSample)
    (hs : SampleInput μ t k pr c₁ uStar ε Cε lam Z Cpl Bpl D₁ D₀ ξ ξ' b r o ω) :
    SampleInput μ t k (flipProblem pr) c₁ uStar ε Cε lam Z Cpl Bpl D₁ D₀ ξ ξ' b r o ω := by
  obtain ⟨hsh, hatt, hopt, hends, hmod, hcent, henc, j, hr, hshares, hdiam⟩ := hs
  refine ⟨hsh, ?_, ?_, hends, hmod, ?_, ?_, j, hr, ?_, ?_⟩
  · intro J
    have he (W : FullWalk (k ^ 19) pr.m) :
        IsLexOptimal μ t (k ^ 19) (flipProblem pr) J ω W ↔
          IsLexOptimal μ t (k ^ 19) pr (flipCls J) ω W := by
      unfold IsLexOptimal
      simp only [flip_fullValue, flip_levelMin]
    obtain ⟨⟨W, hW, hu⟩, hbot, htop⟩ := hatt (flipCls J)
    refine ⟨⟨W, (he W).mpr hW, fun W' hW' => hu W' ((he W').mp hW')⟩, ?_, ?_⟩
    · rwa [flip_levelMin]
    · rwa [flip_levelMin]
  · intro J κ hκ y w
    simpa only [flip_levelMin, flip_optionMin] using hopt (flipCls J) κ hκ y w
  · intro J W hW hvisit
    exact hcent (flipCls J) W (by simpa only [flip_fullValue, flip_levelMin] using hW) hvisit
  · rw [flip_initPrice, flip_finalPrice]
    exact flip_encounter _ _ _ _ _ _ _ _ _ _ _ _ henc
  · rw [flip_initPrice, flip_finalPrice]
    intro J
    exact hshares (flipIndex J)
  · rw [flip_initPrice, flip_finalPrice]
    intro J
    exact hdiam (flipIndex J)

private theorem flip_approach (μ : PtNorm 1) (t : ℝ) (L d : ℕ) (pr : LayerProblem)
    (o : Site) (ρQ ρW : ℝ) (ω : RSample) (π : Cls → FullWalk L pr.m)
    (hπ : IsApproachWitness μ t L d pr o ρQ ρW ω π) :
    IsApproachWitness μ t L d (flipProblem pr) o ρQ ρW ω (π ∘ flipCls) := by
  refine ⟨fun J => ?_, fun x hx y hy he => ?_⟩
  · refine ⟨?_, (hπ.1 (flipCls J)).2⟩
    rw [flip_fullValue, flip_levelMin]
    exact (hπ.1 (flipCls J)).1
  · have hl := hπ.2 y hy x hx he.symm
    exact (Subtype.ext he : (⟨x.edge, x.edge_mem⟩ : Edge 1) = ⟨y.edge, y.edge_mem⟩) ▸ hl

/-- An eligible labeled sample and its relabeling have opposite signed separations at every cut. -/
theorem sep_relabeling_reverses_gap (μ : PtNorm 1) (t : ℝ) (k : ℕ) (pr : LayerProblem)
    (c₁ uStar ε Cε lam Z Cpl Bpl D₁ D₀ ξ ξ' b : ℝ) (r : ℕ) (o : Site) (ω : RSample)
    (π : Cls → FullWalk (k ^ 19) pr.m) (ρQ ρW : ℝ)
    (hs : SampleInput μ t k pr c₁ uStar ε Cε lam Z Cpl Bpl D₁ D₀ ξ ξ' b r o ω)
    (hπ : IsApproachWitness μ t (k ^ 19) (respShift μ k t) pr o ρQ ρW ω π) :
    ∃ (pr' : LayerProblem) (_hm : pr'.m = pr.m) (π' : Cls → FullWalk (k ^ 19) pr'.m),
      SampleInput μ t k pr' c₁ uStar ε Cε lam Z Cpl Bpl D₁ D₀ ξ ξ' b r o ω ∧
      IsApproachWitness μ t (k ^ 19) (respShift μ k t) pr' o ρQ ρW ω π' ∧
      ∀ c : ℤ, ∀ δ : ℝ, 0 < δ →
        ¬ (δ ≤ witY μ t (k ^ 19) (respShift μ k t) pr o r π .B c -
          witY μ t (k ^ 19) (respShift μ k t) pr o r π .A c ∧
        δ ≤ witY μ t (k ^ 19) (respShift μ k t) pr' o r π' .B c -
          witY μ t (k ^ 19) (respShift μ k t) pr' o r π' .A c) := by
  refine ⟨flipProblem pr, rfl, π ∘ flipCls,
    flip_sampleInput μ t k pr c₁ uStar ε Cε lam Z Cpl Bpl D₁ D₀ ξ ξ' b r o ω hs,
    flip_approach μ t (k ^ 19) (respShift μ k t) pr o ρQ ρW ω π hπ, ?_⟩
  intro c δ hδ h
  change δ ≤ witY μ t (k ^ 19) (respShift μ k t) pr o r π .B c -
    witY μ t (k ^ 19) (respShift μ k t) pr o r π .A c ∧
    δ ≤ witY μ t (k ^ 19) (respShift μ k t) pr o r π .A c -
    witY μ t (k ^ 19) (respShift μ k t) pr o r π .B c at h
  linarith only [h.1, h.2, hδ]


end FPPCurvature
