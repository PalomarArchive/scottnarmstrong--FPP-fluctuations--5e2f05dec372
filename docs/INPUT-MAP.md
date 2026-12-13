<!-- Survey of 2026-12-13 (read-only, no build): inputs of source/growth.tex vs the IsotropicVariance library of FPP-variance @95ee324. -->

# Input map: `growth.tex` against FPP-variance

Nothing was built or compiled. FPP-variance has no `.lake`, so for Mathlib I read the checkout at `/home/scott/A-free-measures/.lake/packages/mathlib`. It has the same pinned rev (`065356127b…`) as `/home/scott/FPP-variance/lake-manifest.json`.

All paths below are under `/home/scott/FPP-variance/IsotropicVariance/` unless noted. "Free" means unrestricted passage time.

## 0. Main structural mismatch

AB's Lean proves everything by induction on the length N, with the fixed scale `Q_s = A s^{1/2-1/K}` (`K ≥ 10`, so the exponent lies in [2/5, 1/2)). The standing hypotheses are `Paper.Premise` and `Standing` (`Paper/Defs/Scales.lean`), and every estimate is stated for that `Q K A s`.

The draft instead uses an unknown scale `q(s)` with a running-maximum envelope `R(t)` (ρ = 1/100) and records. So AB's contracts are not reusable as stated. Only some proof engines are generic, and the real work is re-parametrizing the scale.

AB's dimension is general (`d = m+1`, and the plane is `m = 1`). Its noise model is abstract: σ-algebras `info S`, with no restriction maps.

## 1. Lean core

**Definitions**
- `Pt m := WithLp 2 (ℝ × EuclideanSpace ℝ (Fin m))`, in `Statements/Space/Pt.lean`.
- `passageTime σ u v = (⨅ γ : RectifiableCurve (Pt m), γ.toFun 0 = u, γ.toFun 1 = v, γ.cost (ofReal∘σ)).toReal`, in `Statements/Curves/PassageTime.lean`.
- `RectifiableCurve` is a continuous bounded-variation curve on [0,1]. `cost = ∫⁻ ρ(γ t) d arcLengthMeasure`.
- `WhiteNoiseConfig E := 𝓓'(⊤, ℝ)`.
- `IsWhiteNoise W P := Measurable W ∧ ∀ φ, HasLaw (W · φ) (gaussianReal 0 (∫φ²).toNNReal) P`.
- `IsPoissonProcess lam η P` is in `Statements/Noise/`.
- `IsLocalDensity agree moved ρ` is in `Statements/Assumption/IsLocalDensity.lean`. Its fields are:
  - `measurable`: joint Borel measurability.
  - `determined`: `agree (closedBall x 1) ν ν' → ρ ν x = ρ ν' x`.
  - `bounds`: `∃ a b, 0 < a ∧ ∀ ν x, a ≤ ρ ν x ≤ b`.
  - `covariant`: for proper rigid motions `g`, `moved g ν ν' → ρ ν' (g x) = ρ ν x`.

**Main theorem, white noise.** This is `IsotropicVariance.lintegral_exp_passageTime_le_of_isWhiteNoise`, in `Statements/Main/LintegralExpPassageTimeLeOfIsWhiteNoise.lean`.
```lean
theorem lintegral_exp_passageTime_le_of_isWhiteNoise {m : ℕ} (hm : 1 ≤ m) {Ω : Type*}
    [MeasurableSpace Ω] [StandardBorelSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {W : Ω → WhiteNoiseConfig (Pt m)} (hW : IsWhiteNoise W P)
    {ρ : WhiteNoiseConfig (Pt m) → Pt m → ℝ}
    (hρ : IsLocalDensity WhiteNoiseConfig.AgreeOn WhiteNoiseConfig.IsMovedBy ρ) :
    ∃ μ : ℝ, Tendsto (fun t : ℝ => t⁻¹ * ∫ ω, passageTime (ρ (W ω)) 0 (t • e₁) ∂P) atTop (𝓝 μ) ∧
      ∃ ε : ℝ, 0 < ε ∧ ∃ C : ℝ, 0 < C ∧ ∀ x : Pt m, 1 ≤ ‖x‖ →
        AEMeasurable (fun ω => passageTime (ρ (W ω)) 0 x) P ∧
          ∫⁻ ω, ENNReal.ofReal (Real.exp
              (|passageTime (ρ (W ω)) 0 x - μ * ‖x‖| / (C * ‖x‖ ^ ((1 - ε) / 2)))) ∂P ≤ 2
```

**Main theorem, Poisson.** This is `lintegral_exp_passageTime_le_of_isPoissonProcess`, in the neighbouring file. Only the hypotheses change:
- `{lam : ℝ≥0} (hlam : 0 < lam)`.
- `{η : Ω → Measure (Pt m)} (hη : IsPoissonProcess lam η P)`.
- `{ρ : Measure (Pt m) → Pt m → ℝ}` with `IsLocalDensity PoissonConfig.AgreeOn PoissonConfig.IsMovedBy ρ`.
- The conclusion is identical, with `η ω` in place of `W ω`.

There are also `variance_passageTime_le[_norm][_of_is…]`. The versions on arbitrary probability spaces are `Providers.*_on_measureSpace`.

**Gap to Theorem A.** The conclusion is `E exp(|T−μ|x||/(C|x|^{(1−ε)/2})) ≤ 2` with an unspecified ε. This is the ψ₁ scale with a non-explicit exponent. The draft's `E exp[(|T_s−μs|/(Cs^{1/3}))^{3/2}] ≤ 2` is strictly stronger.

`Cited.IsOs P s θ X` (`Statements/Cited/IsOs.lean`) is one-sided: `E exp((X₊/θ)^s) ≤ 2`. It allows any s, so the 3/2 form is expressible.

**Setting used by all proofs** (`Paper/Defs/Model.lean`)
- `Realization` is the data of the main theorem.
- `NoiseModel` consists of:
  - `info : Set (Pt m) → MeasurableSpace Ω`.
  - `iIndep_info`, for sets with null frontier and disjoint interiors.
  - `union_ae`.
  - the action `act` of rigid motions.
- `Setting` is a `NoiseModel` plus the density `ρ`, with `determined`, `determined_joint`, `bounds` and `covariant`.
- The bridge `Proofs.Bridge.settingOfRealizationStatement_holds` turns any white-noise or Poisson realization into a `Setting` with the same passage-time laws.
- `Setting.passTime`, `TRV`, `mean`, `IsNormalized` and `IsUpperBound` are defined here.

## 2. Input map

**A. Model and normalization (tex 53–59, 87–91)**
- **Assumption A, noises, T, μ.** These are `IsLocalDensity`, `IsWhiteNoise`, `IsPoissonProcess` and `passageTime`.
  - Matches: unit closed ball, Borel, positive bounds, proper rigid motions. Taking `m = 1` gives d = 2.
  - Gap: none, apart from translating the draft's `T_s = T(0, s e₁)` into the Lean forms.
- **Rescale by 1/μ; E T_s ≥ s; (ell) bounds.** The matching declarations are:
  - `Infra.TimeConstant.exists_timeConstant` and `timeConstant_mul_le_mean`.
  - `Setting.IsNormalized`, `rescale_passTime`, and `Infra.TimeConstant.passage_bounds`.
  - Matches.
- **ψ₁ norm and union bound for the maximum of k variables (91).** The matching declarations are `Infra.Os.isOs_finset_sup'_log`, `isOs_sum_of_one_le`, and `Cited.IsOs.measure_ge_le`. Matches. The draft's `q(s)` is the infimum norm, and `IsOs` is the "≤ θ" form.
- **Isotropy and stationarity** (140, 149, 282). The matching declarations are `Setting.act` with `measurePreserving_act`, and `Paper.Proofs.Profiles.Setting.map_passTime_eq_map_TRV` (`Paper/Proofs/Profiles/Basic.lean`). Matches.

**B. Strip distance and point-to-line cost (93, 105, 116, 424)**
- **Strip metric `d`** (Σₙ = [0,n]×ℝ, density M within distance 1 of either face).
  - `Slab.density b σ`, `Slab.passTime`, `restrictedPassageTime` (`Paper/Defs/Geometry.lean`).
  - `setDensity` and `Setting.setTime` (`Paper/Defs/SetTime.lean`).
  - Matches the definition, with b any upper bound.
  - Measurable version determined by the slab's noise: `Infra.Slab.exists_slabTime_version` and `exists_setTime_version`.
  - Upper bound `≤ M|x−y|`: `slabTime_le_mul_dist`.
  - Transverse covariance: `Gain.slabTime_act_shiftBy` (`Paper/Proofs/Gain/Translation.lean`).
- **`V(x)` = distance to the terminal line, and `F(a) = V((0,a))`.** None found.
  - There are no point-to-line, slab-to-line or face-cost definitions.
  - The nearest object is `slabMinimum`/`Setting.F b M s τ` (`Paper/Defs/Minimum.lean`). It is a chain minimum with a *fixed* endpoint window `|x_M − x_0 − s e₁| ≤ s/4`.
  - Gap: define `V`, prove it Lipschitz, measurable and translation-covariant, with the bounds `m·dist ≤ V ≤ M·dist`.

**C. Deterministic path tools (95–97, 120, 475, 766)**
- **Bypass: changing noise in radius R changes costs by ≤ CR.**
  - `Paper.Proofs.Classical.passage_change_le` and `abs_passage_change_le` (`UniformReplacement.lean`) give the constant `(b/a)(bD+1)`.
  - `passage_change_le_of_visit` (`ReplacementBound.lean`) and `cost_perturb_le_interval`/`cost_eq_of_avoids` (`CostPerturbation.lean`) are the first/last-visit versions.
  - They cover free point-to-point costs only. Gap: strip `d`, line costs, and the line version.
- **Locality and raising the density outside an influence ball.** `Classical.passage_eq_of_local_upper_extension` (`LocalExtension.lean`). Partial.
- **Near-optimal curves.** `SlabComparison.exists_oneOptimal` and `exists_oneOptimal_lipschitz`, `Classical.exists_nearoptimal_curve`, `IsOneOptimal`. Matches the draft's use of near-minimizers.
- **Existence of distance geodesics (95), parametrization by distance length, Euclidean length ≤ distance length/m.** None found. AB deliberately avoids geodesics (`Responses/Locality.lean` header).
  - Related material: `Infra/Curves/LipschitzReparam.lean`, `Natural.lean`, `Reparam.lean`.
  - Mathlib has Arzelà–Ascoli (`Topology/UniformSpace/Ascoli.lean`), so a length-space compactness proof is feasible.
- **Measurability and completed σ-fields (95, 132).** `Infra.Measurability.nullMeasurable_passageTime` (`Infra/Measurability/Passage.lean`, via analytic-set projection over bounded-variation curves) and `passageTime_eq_lipschitz`. Covers the fixed-endpoint, free case.
- **Measurable selection (132, 158, 428).** `Infra.Selection.exists_measurable_lexMinimizer` and `measurable_lexMinimizer`, in `Infra/Selection/{Subtype,Lexicographic,MeasurableMin,Stages}.lean`, for compact lexicographic minimizers. Gap: selecting first-hit points, sources and squares in the draft's exploration.

**D. AB estimates reused by the draft (190, 195–250, 360–437)**
- **Record envelope `env`, the `Q_s` normalization (181–189).** None. The nearest are `Paper.Q`, `W` and `Premise` (`Paper/Defs/Scales.lean`).
- **Eq. `connect` (tex 205) ↔ AB Lemma 4.1.**
  - `Contracts.TreeStatement` (`Paper/Contracts/Profiles.lean`).
  - The generic engine is `Proofs.Profiles.dyadicTree_bound` (`DyadicTree.lean`), which takes an abstract scale κ and a `hstep` hypothesis.
  - The decay ratio is hard-coded to `treeRatio = 2^{-2/5}`; the draft needs 2^{-ρ} with a (j+1) log factor.
- **Lemma `cells` (195) ↔ AB Prop 4.2.**
  - `Contracts.ProfilesStatement`, with the proofs in `Proofs/Profiles/Profiles*.lean`. It covers both free T and slab `T_S`, with `sup|T−|v−u|| ≤ O₁(CQ_s)`, cube sides ≤ 4W and slope ≤ 1.
  - Mismatch: AB gives a fixed λ (the O₁ norm), whereas the draft needs every λ > 0, uniformly over s/L ≤ 1.
- **Eqs. `slow`, `holder`, `amp` (213–227).** None for the residue-class and Hölder amplification. AB only has independence over slabs (`PenalizedExp.isOs_sup_penalized`) and `Contracts.PenalizedArraysStatement`.
- **Lemma `tube` (234) ↔ AB Lemma 5.1.**
  - `Contracts.LocalizationStatement`, proved by `Proofs.Localization.localization_at_slope` (generic in the slope κ ≤ 1).
  - It is stated for slab density, `maxSegmentDeviation`, O₂(C), cubes and `Q K A`.
  - The free-space, distance-to-line version for the envelope is not stated.
- **Modulus in the endpoints (282).** `Contracts.ModulusStatement` (AB Lemma 5.2), slab-based and `Q K A`-scaled.
- **Lemma `shape` and Lemma `direction` (385–409).**
  - `Contracts.StraightStatement` (AB Lemma 2.2) gives angle ≤ 1/10 for free near-geodesics between points of a ball, with a random scale W. It covers item 2 of `direction`.
  - Item 1 (strip route to the terminal line) is not covered.
- **Classical bounds and q(s)=o(s) (178).** `Contracts.ClassicalBoundsStatement`: `|T_t−E T_t| ≤ O₂(C√t)` and `0 ≤ E T_t − t ≤ C√(t log(2+t))`. This subsumes the draft's argument. `Infra.EfronStein.evariance_le_half_tsum_resampleEnergy`, `Cited.blm_proposition1` and `Classical.sum_changes_sq_le` are the pieces.
- **Lemma `flat` (423) and Corollary `slab` (411).**
  - `Contracts.SlabStatement` (AB Lemma 2.3) gives `0 ≤ F_τ − T ≤ O₁(C M log²)` for a point-to-point chain with fixed window.
  - Gap: the full terminal line, and the L⁴ and confinement statements.

**E. Probabilistic tools**
- **Efron–Stein (178, 338).** `Cited.blm_proposition1` (finite) and the countable `evariance_le_half_tsum_resampleEnergy` (`Infra/EfronStein/Countable.lean`). There are also conditional versions (`Conditional.lean`, `AllLabels.lean`) and a noise-level version (`Infra/Noise/EfronStein.lean`). Matches. Gap: the draft's use on limit fields.
- **BK / disjoint occurrence.** The draft does not use it. None in the repo either.
- **Residue-class independence (217, 484, 723).** None. It would come from `NoiseModel.iIndep_info` plus Hölder (not abstracted).
- **Resampling a region with a fresh independent copy (465, 680, 766, 777).**
  - `Infra.Noise.resampleLaw N S` (`Infra/Noise/Resampling.lean`) is a coupling (old, new). Both have law P, and anything `info Sᶜ`-measurable agrees almost surely (`resampleLaw_ae_variable_eq`).
  - `Classical.resampleLaw_ae_density_eq_on_open` (`Classical/RegionalDensity.lean`) says that almost surely the old and new densities agree simultaneously at all x with `closedBall x 1 ⊆ U`, for any open `U ⊆ Kᶜ`.
  - `Paper.NoiseModel.resampleKernel G σ` and `resamplingLaw` (`Paper/Defs/Resampling.lean`) resample conditionally on the outside information plus a label σ-algebra σ.
  - Missing:
    - Resampling from a law conditioned on an event `G_z`. This is not the label-retaining resample, though it could be built with `cond`.
    - A packaged statement that the replaced field is independent of an event determined by the erased region (the pieces `IndependentRefresh.lean`, `RefreshLaw.lean` exist).
    - Pathwise "for every replacement" arguments. The Lean version holds almost surely.
- **Decomposition of white noise into independent unit squares (138).**
  - Partial: `iIndep_info` (null-frontier pieces, disjoint interiors) and `iIndepFun_regionCoordinates`.
  - `Infra/WhiteNoise/{Construction,Partition}.lean` build white noise from independent Gaussians in local Fourier bases on unit cubes, using smooth squares `cubeBump` with `Σ cubeBump² = 1`. The pieces overlap, so there is no exact-support restriction.
  - `Infra/Poisson/{Cubes,Cloud,Construction}.lean` build Poisson noise from independent unit-cube clouds.
  - Missing: an actual array `(ω_Q)_Q` of per-square noises with exact support, a recomposition map, a per-square translation by e₂, and locality of ρ in terms of the array. AB's `NoiseModel` has no restriction or gluing map (stated in `Paper/Defs/Resampling.lean`).
- **Sequential, adaptive exploration of squares (132, 136).** None. Resampling in AB and `Infra/Entropy/Splice.lean` (`splice`, `measurePreserving_splice`) is for a fixed coordinate set. No stopping-set or strong-Markov lemma.
- **Tail-to-moment conversions.** `Infra.Os.isOs_of_tail` and the `IsOs` moment lemmas. Matches.
- **Subadditivity, Fekete.** `Infra/TimeConstant/Fekete.lean`. Matches.

**F. Topology (80, 161–171, 584–599)**
- K₃,₃ nonplanarity, Jordan-curve parity, winding number mod 2, polygonal approximation, finite planar graph minors: none in the repo (grep for Jordan, planar, Kuratowski, winding, crossing returned nothing relevant).
- Mathlib at the pinned rev: no Jordan curve theorem, no planarity, and no K₃,₃ nonplanarity. Only `SimpleGraph.completeBipartiteGraph` and general `SimpleGraph` and `Topology.Homotopy` material.

**G. Limit-field machinery (254–354)**
- Tightness and weak convergence of passage fields, composition, independence in the limit, E exp|D_{0,1}| = 2, and the pressure inequality (`pressure`): none. AB never takes limits.
- Mathlib has Prokhorov (`MeasureTheory/Measure/Prokhorov.lean`: `isCompact_closure_of_isTightMeasureSet`), Portmanteau, Lévy–Prokhorov, and Arzelà–Ascoli.

**H. Draft-only items with no AB counterpart**
- Contacts and `J(h)`; the coupling for `Proposition shift`.
- `Proposition gate`: the deterministic geometry plus the parity argument.
- Lemmas `fresh` and `usable`; `boundJ`.
- Lemma `fast` and Proposition `polylower`, which need the lattice-animal count `exp(C'n/r)` by spanning trees.
- Corollary `many`; the final contradiction and tail.

## 3. Short answers to the specific questions
- **Strip or slab passage time.** Yes, but point-to-point only. `Slab.passTime` and `Setting.slabTime` use the density b within distance 1 of the faces, plus the chain minimum `F`. There is no point-to-line cost.
- **Resampling with an independent copy and information σ-algebras.** Yes. `Setting.info S`, `iIndep_info`, `Infra.Noise.resampleLaw`, `resampleKernel` and `resamplingLaw`, `Classical.resampleLaw_ae_density_eq_on_open`, and `Bridge*.lean` for blocks and labels. This is almost-sure and non-adaptive.
- **Planarity and Jordan curves.** None in the repo or Mathlib.

## 4. Biggest new infrastructure needed (ranked)
1. **Planar topology.** K₃,₃ or Jordan parity for finite polygonal curves, used in `top` (161–171) and the side choice (597–599), plus the polygonal approximation of compact connected sets. Absent from the repo and Mathlib.
2. **Adaptive exploration coupling and square-array noise** for `Proposition shift` (130–149). This needs:
   - an exact-support array of independent per-square noises for both noises;
   - a recomposition map and per-square translation;
   - sequential (stopping-set) sampling;
   - measurable first-hit selections.
3. **Re-parametrizing the whole exponential and cell theory** (`cells`, `connect`, `tube`, `amp`, `exp`, `shape`, `direction`) for an abstract envelope scale with arbitrary λ and uniform s/L ≤ 1, in the free and strip metrics. This includes residue-class Hölder amplification. AB has Premise-tied `Q K A` versions.
4. **Limit-field and record argument** (`arr`, `negative`, `ratio`, 254–354). Prokhorov-based tightness, composition and independence in the limit, the pressure inequality, then Efron–Stein on limit fields.
5. **Strip-to-line costs plus true distance geodesics.** Define `V` and `F`, prove measurability and stationarity, and prove geodesic existence in the length space of `d`. The bypass lemmas for strip and line costs, the one-sided `(S)` geometry (`fast`, `polylower` with lattice-animal counting) and the deterministic gate geometry (`gate`, 535–662) all sit on top of this.
