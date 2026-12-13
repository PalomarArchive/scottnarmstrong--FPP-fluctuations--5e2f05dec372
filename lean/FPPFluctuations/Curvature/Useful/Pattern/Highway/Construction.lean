module

public import CurvatureVariance.Infra.FPP.Walks
import Mathlib.Combinatorics.SimpleGraph.Walk.Decomp
import Mathlib.Tactic.Module

/-!
# An oriented lattice highway

Reserve the straight run in a coordinate with the larger displacement. Distribute the
remaining steps by rounding the transverse step count down along a shortened staircase.
Insert the reserved steps at the middle index of that staircase.
-/

namespace FPPCurvature

open CurvatureVariance CurvatureVariance.Infra.FPP

private def HighwayUnit (j : Vertex 1) : Prop :=
  j = (1, fun _ => 0) ∨ j = (-1, fun _ => 0) ∨
    j = (0, fun _ => 1) ∨ j = (0, fun _ => -1)

private theorem highway_single_one : (Pi.single (0 : Fin 1) (1 : ℤ) : Fin 1 → ℤ) = fun _ => 1 := by
  funext i
  rw [Subsingleton.elim i 0, Pi.single_eq_same]

private theorem highway_unit_adj {j : Vertex 1} (hj : HighwayUnit j) (x : Vertex 1) :
    (latticeGraph 1).Adj x (x + j) := by
  apply latticeGraph_adj_iff_sub.mpr
  rw [add_sub_cancel_left]
  rcases hj with rfl | rfl | rfl | rfl
  · exact Or.inl rfl
  · exact Or.inr (Or.inl rfl)
  · exact Or.inr (Or.inr ⟨0, Or.inl (by rw [highway_single_one])⟩)
  · exact Or.inr (Or.inr ⟨0, Or.inr (by rw [highway_single_one]; rfl)⟩)

private theorem highway_norm_unit {j : Vertex 1} (hj : HighwayUnit j) : ‖point j‖ = 1 := by
  simpa only [zero_add, point_zero, sub_zero, zero_sub, norm_neg] using
    norm_point_sub_point_of_adj (highway_unit_adj hj 0)

private def highwaySigned (a : ℤ) (e : Vertex 1) : Vertex 1 :=
  if 0 ≤ a then e else -e

private theorem highway_nsmul_signed (a : ℤ) (e : Vertex 1) :
    a.natAbs • highwaySigned a e = a • e := by
  by_cases ha : 0 ≤ a
  · rw [highwaySigned, ite_eq_left ha, ← Nat.cast_smul_eq_nsmul ℤ]
    congr 1
    omega
  · rw [highwaySigned, ite_eq_right ha, smul_neg, ← Nat.cast_smul_eq_nsmul ℤ, ← neg_smul]
    congr 1
    omega

private theorem highway_displacement (u v : Vertex 1) :
    ∃ (a b : ℕ) (j e : Vertex 1), b ≤ a ∧ a + b = l1Dist u v ∧
      HighwayUnit j ∧ HighwayUnit e ∧ u + a • j + b • e = v := by
  let x := v.1 - u.1
  let y := v.2 0 - u.2 0
  let j := highwaySigned x (1, 0)
  let e := highwaySigned y (0, fun _ => 1)
  have hj : HighwayUnit j := by
    unfold j highwaySigned
    split
    · exact Or.inl rfl
    · exact Or.inr (Or.inl rfl)
  have he : HighwayUnit e := by
    unfold e highwaySigned
    split
    · exact Or.inr (Or.inr (Or.inl rfl))
    · exact Or.inr (Or.inr (Or.inr rfl))
  have hd : x.natAbs + y.natAbs = l1Dist u v := by
    rw [l1Dist_comm, l1Dist, Fin.sum_univ_one]
  have hv : u + x.natAbs • j + y.natAbs • e = v := by
    dsimp only [j, e]
    rw [highway_nsmul_signed, highway_nsmul_signed]
    apply Prod.ext
    · simp [x]
    · funext i
      rw [Subsingleton.elim i 0]
      simp [y]
  by_cases h : y.natAbs ≤ x.natAbs
  · exact ⟨_, _, j, e, h, hd, hj, he, hv⟩
  · exact ⟨_, _, e, j, by omega, (Nat.add_comm ..).trans hd, he, hj,
      by rw [add_right_comm]; exact hv⟩

private theorem highway_point_nsmul (n : ℕ) (j : Vertex 1) :
    point (n • j) = (n : ℝ) • point j := by
  rw [Nat.cast_smul_eq_nsmul]
  induction n with
  | zero => simp
  | succ n ih => simp only [succ_nsmul, point_add, ih]

/-- A finite sequence with adjacent successive vertices specifies a walk with those vertices. -/
private theorem highway_walk_of_sequence {V : Type*} {G : SimpleGraph V} (f : ℕ → V) (n : ℕ)
    (hf : ∀ i < n, G.Adj (f i) (f (i + 1))) :
    ∃ p : G.Walk (f 0) (f n), p.length = n ∧ ∀ i ≤ n, p.getVert i = f i := by
  induction n with
  | zero =>
    exact ⟨.nil, rfl, fun i hi => by rw [Nat.eq_zero_of_le_zero hi]; rfl⟩
  | succ n ih =>
    obtain ⟨p, hp, hv⟩ := ih fun i hi => hf i (by omega)
    let q := p.concat (hf n (by omega))
    have hq : q.length = n + 1 := by
      dsimp only [q]
      rw [SimpleGraph.Walk.length_concat, hp]
    refine ⟨q, hq, fun i hi => ?_⟩
    by_cases h : i ≤ n
    · dsimp only [q]
      rw [SimpleGraph.Walk.concat_eq_append, SimpleGraph.Walk.getVert_append', ite_eq_left]
      · exact hv i h
      · simpa only [hp] using h
    · have hi' : i = n + 1 := by omega
      subst i
      exact (congrArg q.getVert hq.symm).trans q.getVert_length

/-- Number of staircase steps taken after pausing at index `k` for `r` steps. -/
private def highwayClock (k r i : ℕ) : ℕ :=
  i - min r (i - k)

private theorem highway_clock_step (k r i : ℕ) :
    highwayClock k r (i + 1) = highwayClock k r i ∨
      highwayClock k r (i + 1) = highwayClock k r i + 1 := by
  unfold highwayClock
  omega

private theorem highway_quotient_step {b m : ℕ} (hm : 0 < m) (hb : b ≤ m) (s : ℕ) :
    (s + 1) * b / m = s * b / m ∨ (s + 1) * b / m = s * b / m + 1 := by
  have hlo : s * b / m ≤ (s + 1) * b / m :=
    Nat.div_le_div_right (Nat.mul_le_mul_right b (Nat.le_succ s))
  have hhi : (s + 1) * b / m < s * b / m + 2 := by
    apply (Nat.div_lt_iff_lt_mul hm).2
    have hrem := Nat.mod_lt (s * b) hm
    have hdiv := Nat.mod_add_div (s * b) m
    rw [Nat.add_mul, Nat.one_mul, Nat.add_mul, Nat.mul_comm (s * b / m) m]
    omega
  omega

private theorem highway_floor_bounds {m : ℕ} (hm : 0 < m) (n : ℕ) :
    (n / m : ℕ) ≤ (n : ℝ) / m ∧ (n : ℝ) / m < (n / m : ℕ) + 1 := by
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  constructor
  · apply (le_div_iff₀ hm').2
    exact_mod_cast Nat.div_mul_le_self n m
  · apply (div_lt_iff₀ hm').2
    exact_mod_cast (Nat.div_lt_iff_lt_mul hm).1 (Nat.lt_succ_self (n / m))

private theorem highway_move (u j e : Vertex 1) {x y x' y' : ℕ}
    (hx : x' = x + 1) (hy : y' = y) :
    u + x' • j + y' • e = u + x • j + y • e + j := by
  rw [hx, hy, succ_nsmul]
  abel

private theorem highway_move_other (u j e : Vertex 1) {x y x' y' : ℕ}
    (hx : x' = x) (hy : y' = y + 1) :
    u + x' • j + y' • e = u + x • j + y • e + e := by
  rw [hx, hy, succ_nsmul]
  abel

private theorem highway_segment_bound (u j e : Vertex 1) (hj : HighwayUnit j) (he : HighwayUnit e)
    {a b r h s q : ℕ} {t : ℝ} (hq : q ≤ s) (hab : (s : ℝ) = t * (a + b - r))
    (hlo : (q : ℝ) ≤ t * b) (hhi : t * b < (q : ℝ) + 1)
    (ht₀ : 0 ≤ t) (ht₁ : t ≤ 1) (hh : h ≤ r) :
    ‖point (u + (s + h - q) • j + q • e) -
      ((1 - t) • point u + t • point (u + a • j + b • e))‖ ≤ (r : ℝ) + 2 := by
  -- The floor error moves one coordinate count to the other. The insertion changes only `j`.
  let d : ℝ := t * b - q
  let c : ℝ := h - t * r
  have hq' : q ≤ s + h := by omega
  have hvec : point (u + (s + h - q) • j + q • e) -
      ((1 - t) • point u + t • point (u + a • j + b • e)) =
      (d + c) • point j + (-d) • point e := by
    simp only [point_add, highway_point_nsmul, Nat.cast_sub hq', Nat.cast_add, d, c, hab]
    module
  have hd : |d| ≤ 1 := abs_le.mpr ⟨by dsimp [d]; linarith, by dsimp [d]; linarith⟩
  have hr : (0 : ℝ) ≤ r := Nat.cast_nonneg _
  have hh' : (h : ℝ) ≤ r := by exact_mod_cast hh
  have hc : |c| ≤ r := by
    apply abs_le.mpr
    dsimp [c]
    constructor
    · linarith only [mul_le_mul_of_nonneg_right ht₁ hr, Nat.cast_nonneg (α := ℝ) h]
    · linarith only [mul_nonneg ht₀ hr, hh']
  rw [hvec]
  calc
    _ ≤ ‖(d + c) • point j‖ + ‖(-d) • point e‖ := norm_add_le _ _
    _ = |d + c| + |d| := by
      simp only [norm_smul, highway_norm_unit hj, highway_norm_unit he, mul_one, Real.norm_eq_abs,
        abs_neg]
    _ ≤ (r : ℝ) + 2 := by linarith only [abs_add_le d c, hd, hc]

public section

/-- Planar variant of Jacquet (arXiv:2204.02021v3), Lemma 3.11: a shortest lattice path from `u`
to `v` within `L₁` of the segment `[u, v]`, with a straight run of `2 l` consecutive steps in one
coordinate direction whose start is within `L₁` steps of the middle of the path. -/
theorem exists_orientedHighway (l : ℕ) :
    ∃ L₁ : ℕ, ∀ u v : Vertex 1, 2 * l + 2 * L₁ ≤ l1Dist u v →
      ∃ π : (latticeGraph 1).Walk u v, π.length = l1Dist u v ∧
        (∀ w ∈ π.support, ∃ t : ℝ, 0 ≤ t ∧ t ≤ 1 ∧
          ‖point w - ((1 - t) • point u + t • point v)‖ ≤ L₁) ∧
        ∃ k : ℕ, k + 2 * l ≤ π.length ∧ |(k : ℝ) - π.length / 2| ≤ L₁ ∧
          ∃ j : Vertex 1, (j = (1, fun _ => 0) ∨ j = (-1, fun _ => 0) ∨
              j = (0, fun _ => 1) ∨ j = (0, fun _ => -1)) ∧
            ∀ i < 2 * l, π.getVert (k + i + 1) = π.getVert (k + i) + j := by
  refine ⟨2 * l + 2, fun u v hlen => ?_⟩
  obtain ⟨a, b, j, e, hba, hn, hj, he, hv⟩ := highway_displacement u v
  let n := a + b
  let r := 2 * l
  let m := n - r
  let k := m / 2
  have hnlarge : r + 2 * (r + 2) ≤ n := by simpa only [r, n, hn] using hlen
  have hm : 0 < m := by dsimp [m]; omega
  have hbm : b ≤ m := by dsimp [m, n] at *; omega
  have hkm : k ≤ m := Nat.div_le_self _ _
  have hkr : k + r ≤ n := by dsimp [m] at hkm; omega
  -- The second step count stays constant during the inserted run.
  let s := highwayClock k r
  let q (i : ℕ) := s i * b / m
  let f (i : ℕ) := u + (i - q i) • j + q i • e
  have hsle (i : ℕ) : s i ≤ i := Nat.sub_le ..
  have hqle (i : ℕ) : q i ≤ s i := by
    apply Nat.div_le_of_le_mul
    exact (Nat.mul_le_mul_left _ hbm).trans_eq (Nat.mul_comm ..)
  have hsrun (i : ℕ) (hi : i ≤ r) : s (k + i) = k := by
    simp only [s, highwayClock, Nat.add_sub_cancel_left, min_eq_right hi, Nat.add_sub_cancel]
  have hqrun (i : ℕ) (hi : i < r) : q (k + i + 1) = q (k + i) := by
    dsimp only [q]
    rw [Nat.add_assoc, hsrun (i + 1) (by omega), hsrun i hi.le]
  have hstraight (i : ℕ) (hi : i < r) : f (k + i + 1) = f (k + i) + j := by
    apply highway_move
    · have hqk := (hqle (k + i)).trans (hsle (k + i))
      rw [hqrun i hi]
      omega
    · exact hqrun i hi
  have hf (i : ℕ) (_hi : i < n) : (latticeGraph 1).Adj (f i) (f (i + 1)) := by
    have hq' : q (i + 1) = q i ∨ q (i + 1) = q i + 1 := by
      rcases highway_clock_step k r i with hs | hs
      · exact Or.inl (by dsimp only [q, s]; rw [hs])
      · simpa only [q, s, hs] using highway_quotient_step hm hbm (s i)
    rcases hq' with hq' | hq'
    · have hx : i + 1 - q (i + 1) = i - q i + 1 := by
        have hle := (hqle i).trans (hsle i)
        omega
      change (latticeGraph 1).Adj (f i) (u + (i + 1 - q (i + 1)) • j + q (i + 1) • e)
      rw [highway_move u j e hx hq']
      exact highway_unit_adj hj (f i)
    · have hx : i + 1 - q (i + 1) = i - q i := by omega
      change (latticeGraph 1).Adj (f i) (u + (i + 1 - q (i + 1)) • j + q (i + 1) • e)
      rw [highway_move_other u j e hx hq']
      exact highway_unit_adj he (f i)
  have hf0 : f 0 = u := by simp [f, q, s, highwayClock]
  have hsn : s n = m := by
    dsimp only [s, highwayClock, m]
    rw [min_eq_left (by omega)]
  have hqn : q n = b := by
    dsimp only [q]
    rw [hsn, Nat.mul_div_cancel_left _ hm]
  have hfn : f n = v := by
    dsimp only [f]
    rw [hqn, show n - b = a by dsimp [n]; omega]
    exact hv
  obtain ⟨p, hp, hget⟩ := highway_walk_of_sequence f n hf
  let π := p.copy hf0 hfn
  have hπ : π.length = n := by simpa only [π, SimpleGraph.Walk.length_copy] using hp
  have hvert (i : ℕ) (hi : i ≤ n) : π.getVert i = f i := by
    simpa only [π, SimpleGraph.Walk.getVert_copy] using hget i hi
  refine ⟨π, hπ.trans hn, ?_, k, by omega, ?_, j, hj, ?_⟩
  · intro w hw
    obtain ⟨i, hwi, hi⟩ := SimpleGraph.Walk.mem_support_iff_exists_getVert.mp hw
    rw [hπ] at hi
    rw [← hwi, hvert i hi]
    let h := min r (i - k)
    have hhi : h ≤ i := (min_le_right ..).trans (Nat.sub_le ..)
    have hhr : h ≤ r := min_le_left ..
    have hsi : s i ≤ m := by
      dsimp only [s, highwayClock, m] at *
      omega
    let t : ℝ := (s i : ℝ) / m
    have hm' : (0 : ℝ) < m := by exact_mod_cast hm
    have ht₀ : 0 ≤ t := div_nonneg (Nat.cast_nonneg _) hm'.le
    have ht₁ : t ≤ 1 := (div_le_one hm').2 (by exact_mod_cast hsi)
    have hst : t * (m : ℝ) = (s i : ℝ) := div_mul_cancel₀ _ hm'.ne'
    have hmr : m + r = a + b := by dsimp [m, n]; omega
    have hmr' : (m : ℝ) + r = (a : ℝ) + b := by exact_mod_cast hmr
    have hab : (s i : ℝ) = t * (a + b - r) := by rw [← hst, ← hmr', add_sub_cancel_right]
    obtain ⟨hlo, hhi'⟩ := highway_floor_bounds hm (s i * b)
    have hreal : ((s i * b : ℕ) : ℝ) / m = t * b := by
      rw [Nat.cast_mul]
      exact (div_mul_eq_mul_div ..).symm
    rw [hreal] at hlo hhi'
    have hsplit : s i + h = i := Nat.sub_add_cancel hhi
    have hfi : f i = u + (s i + h - q i) • j + q i • e := by
      change u + (i - q i) • j + q i • e = _
      rw [hsplit]
    refine ⟨t, ht₀, ht₁, ?_⟩
    rw [← hv, hfi]
    have hbound := highway_segment_bound u j e hj he (hqle i) hab hlo hhi' ht₀ ht₁ hhr
    simpa only [r, Nat.cast_add, Nat.cast_mul, Nat.cast_ofNat] using hbound
  · rw [hπ]
    have hk : 2 * k ≤ m ∧ m ≤ 2 * k + 1 := by dsimp [k]; omega
    have hmr : m + r = n := by dsimp [m]; omega
    have hk' : (2 : ℝ) * k ≤ m ∧ (m : ℝ) ≤ 2 * k + 1 :=
      ⟨by exact_mod_cast hk.1, by exact_mod_cast hk.2⟩
    have hmr' : (m : ℝ) + r = n := by exact_mod_cast hmr
    have hr : (0 : ℝ) ≤ r := Nat.cast_nonneg _
    have hmid : |(k : ℝ) - (n : ℝ) / 2| ≤ (r : ℝ) + 2 :=
      abs_le.mpr ⟨by linarith only [hk'.2, hmr', hr], by linarith only [hk'.1, hmr', hr]⟩
    simpa only [r, Nat.cast_add, Nat.cast_mul, Nat.cast_ofNat] using hmid
  · intro i hi
    change i < r at hi
    rw [hvert (k + i + 1) (by omega), hvert (k + i) (by omega)]
    exact hstraight i hi

end

end FPPCurvature
