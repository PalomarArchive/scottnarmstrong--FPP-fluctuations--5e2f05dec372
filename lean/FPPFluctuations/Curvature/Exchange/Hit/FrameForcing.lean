module

public import FPPFluctuations.Curvature.Exchange.Hit.ChooseRows
import FPPFluctuations.Curvature.Exchange.Hit.RowForcing
import FPPFluctuations.Curvature.Exchange.Hit.Incoming
import Mathlib.Tactic.Linarith

/-! The four forced curves yield the row decomposition of a competitive option. -/

public section

namespace FPPCurvature

open CurvatureVariance FPPLattice SimpleGraph Set

/-- Apply the four channel prescriptions to nonempty capped intervals. The motion bound across
the incoming gap makes the two incoming prescriptions agree on their curve index. -/
theorem hit_row_decomposition_of_caps (μ : PtNorm 1) (t r ε H M : ℝ) (L d : ℕ) (o : Site)
    (hr : 0 < r) (hL : 1 ≤ L) (hQ : 0 < scaleR μ r t)
    (hspan₀ : (rowLayers L r 0 : ℝ) * L = r)
    (hspan₁ : (rowLayers L r 1 : ℝ) * L = (1 / 2) * r)
    (S : Fin 4 → ℝ) (box : Fin 4 → Set (Vertex 1))
    (y₁ x₁ y₂ x₂ : Cls → ℝ) (y₃ z₃ y₄ z₄ : ℝ) (ω : Config 1)
    (hrows : RowsPrescribed μ t r L d o S H ε box y₁ x₁ y₂ x₂ y₃ z₃ y₄ z₄ ω)
    {m i : ℕ} {κ : OptionKind} (W : OptionWalk L d m i κ) {a₀ b₀ a₁ b₁ a₂ b₂ a₃ b₃ : ℕ}
    (ho₀ : b₀ ≤ a₁) (ho₁ : b₂ ≤ a₃)
    (hi₀ : HitVisitInterval L (box 0) (rowCut L r o 0) (rowCut L r o 0 + rowLayers L r 0) W.pre a₀ b₀)
    (hi₁ : HitVisitInterval L (box 1) (rowCut L r o 1) (rowCut L r o 1 + rowLayers L r 1) W.pre a₁ b₁)
    (hi₂ : HitVisitInterval L (box 2) (rowCut L r o 2) (rowCut L r o 2 + rowLayers L r 2) W.post a₂ b₂)
    (hi₃ : HitVisitInterval L (box 3) (rowCut L r o 3) (rowCut L r o 3 + rowLayers L r 3) W.post a₃ b₃)
    (hn₀ : a₀ < b₀) (hn₁ : a₁ < b₁) (hn₂ : a₂ < b₂) (hn₃ : a₃ < b₃)
    (hc₀ : segmentReduced μ t ω W.pre a₀ b₀ ≤ (-S 0 + H) * scaleR μ r t)
    (hc₁ : segmentReduced μ t ω W.pre a₁ b₁ ≤ (-S 1 + H) * scaleR μ r t)
    (hc₂ : segmentReduced μ t ω W.post a₂ b₂ ≤ (-S 2 + H) * scaleR μ r t)
    (hc₃ : segmentReduced μ t ω W.post a₃ b₃ ≤ (-S 3 + H) * scaleR μ r t)
    (hy₁ : ∀ J, |y₁ J - sideHeight J| ≤ M) (hy₂ : ∀ J, |y₂ J - sideHeight J| ≤ M)
    (herr : (ε + ε * M) + (ε + 2 * ε * M) ≤ 1)
    (hgap : |scaledY μ t (siteVertex L d o) r (W.pre.getVert a₁) -
        scaledY μ t (siteVertex L d o) r (W.pre.getVert b₀)| < 1) :
    ∃ l, IsRowDecomposition μ t r L d o S H ε box y₁ x₁ y₂ x₂ y₃ z₃ y₄ z₄ ω W
      l a₀ b₀ a₁ b₁ a₂ b₂ a₃ b₃ := by
  obtain ⟨hp₀, hp₁, hp₂, hp₃⟩ := hrows
  obtain ⟨l₀, h₀⟩ := HitVisitInterval.follows_curve μ t r 1 (S 0) H ε L _ _ _ _ _ _ ω
    hp₀ hQ W.pre hi₀ hn₀ hc₀
  obtain ⟨l₁, h₁⟩ := HitVisitInterval.follows_curve μ t r (1 / 2) (S 1) H ε L _ _ _ _ _ _ ω
    hp₁ hQ W.pre hi₁ hn₁ hc₁
  obtain ⟨_, h₂⟩ := HitVisitInterval.follows_curve μ t r (1 / 2) (S 2) H ε L _ _ _ _ _ _ ω
    hp₂ hQ W.post hi₂ hn₂ hc₂
  obtain ⟨_, h₃⟩ := HitVisitInterval.follows_curve μ t r 1 (S 3) H ε L _ _ _ _ _ _ ω
    hp₃ hQ W.post hi₃ hn₃ hc₃
  have heq := hit_incoming_segments_same_curve μ t r ε M o hr hL hspan₀ hspan₁ box y₁ y₂
    _ _ H _ _ ω W.pre l₀ l₁ h₀ h₁ (hy₁ _) (hy₂ _) herr hgap
  subst l₁
  exact ⟨l₀, ho₀, ho₁, h₀, h₁, h₂, h₃⟩

end FPPCurvature
