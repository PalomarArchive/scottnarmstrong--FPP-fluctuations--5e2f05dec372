# Reading guide for the planar FPP drafts

The [catalogue](README.md) links to the full papers and source files. These are working manuscripts with proposed proofs. This guide distinguishes the models and the most important dependencies for proof checking. No assertion here certifies an independent review or a completed Lean proof.

## The current lattice claim

[Planar v6](archive/20261214T084953Z/planar.pdf) is the 133-page [literature revision](SOURCES.md). The [source file](archive/20261214T084953Z/planar.tex) retains the numbering of Planar v3. Under the useful-law condition below and a finite exponential moment it proposes uniform variance of order $|z|^{2/3}$, mean excess of order $|z|^{1/3}$ and positive Hölder continuous curvature. Page 1 gives the precise assumptions and conclusions. Section 22 states the response formula, Section 23 uses it to deduce the main theorem, and Sections 24–31 give the proposed proof of the formula. The [source map](PLANAR.md) locates the revisions to those sections for checking. The earlier [self-review](AUDIT.md) covers the predecessor papers through Exchange. Independent mathematical scrutiny is still needed.

The scope of the law assumption is significant. For example, take weights 1 and 2, with mass at 1 strictly between the oriented threshold and one. The diagonal is inside a flat edge. The known upper estimate [recalled by Zhang, (1.11)](https://arxiv.org/pdf/math/0512537#page=5) and an elementary lower bound in Exchange Section 7.1 give order-one variance there. The proposed argument leaves out equality at the oriented threshold.

### Corrections to the archived lattice drafts

The archive preserves the originally stamped files. The following corrections concern the proof text.

* In [Planar v2](archive/20261213T142141Z/planar.tex#L4956-L4959) delete the four lines after the first conclusion of (P2) on page 113. They repeat part of the argument immediately above them. This is the only change in [Planar v3](archive/20261213T145302Z/planar.tex#L4943-L4958).
* In [Planar v1, (23.14)](archive/20261213T124127Z/planar.tex#L3300), [Extended v1](archive/20261213T115242Z/extended.tex#L3769) and [Response v1](archive/20261213T055914Z/response.tex#L410), the left side should read $(n/Q^3) A(p,r\lambda)$. The rescaled function has prefactor $n/Q$, and the second difference at step $rw$ contributes $(r\lambda)^2/(rw)^2=1/Q^2$ since $w=Q\lambda$. At fixed $n$, the same factor cancels between $r$ and $1$ in the following logarithmic ratio.
* In [Planar v1, proof of Proposition 13.5](archive/20261213T124127Z/planar.tex#L1787), distinguish the target logarithmic exponent $K$ from the exponent $K'$ available in (13.17). Fix $K$, then take $J>K+2$, $M>2J$ and $K'>M+2$. Use $K'$ in the angular estimate and $K$ in the conclusion on the rate function.
* In [Portal v1, Lemma 2.2](archive/20261213T062625Z/portal.tex#L150), the stopping argument first gives $|P(z)|\le j(D_1+1)W_s$ for the **displacement** $z$ of the path. A single piece can visit both sides of its starting height. First use the cost inequality with displacement for simple paths and extend it to walks by loop erasure. Split a walk at the two visits realizing its transverse extremes, in traversal order. Apply the displacement estimate to the middle piece and the uniform lower bound to the two outer pieces. This gives the stated range estimate on the same event, with $3C$ in place of $C$.
* In [Ties v1, Section 2, passage-time estimates, item 3](archive/20261213T052836Z/ties.tex#L141), take integer strip lengths $s\ge 2$. At length one, deleting the vertical edges on both faces leaves only horizontal bonds. The applications use large strips.

## The scaling limit

[From planar first-passage percolation to the directed landscape](archive/20261214T084954Z/landscape.pdf) is a separate 30-page manuscript. [Theorem A](archive/20261214T084954Z/landscape.tex#L125-L131) is conditional on the estimates enumerated in Section 7.1 from Planar v6. In particular it uses the comparison of a long tilted strip with Brownian boundary data at multiple starting sites. The [proof map](LANDSCAPE.md) separates these dependencies from the continuum criterion of Theorem B and the determinant martingales for the KPZ fixed point. The scaling is at fixed weight law.

## Planar isotropic scalar metric

The starting point is [Armstrong and Bou-Rabee, Assumption A](https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/papers/IsotropicVariance.pdf) in dimension two. The density is bounded above and bounded away from zero. It is local in Gaussian white noise or Poisson noise and equivariant under translations and rotations.

1. [Growth v5](archive/20261214T084948Z/growth.pdf) is the 29-page version of the proposed upper bound. The [source](archive/20261214T084948Z/growth.tex) retains the nine sections of the pinned version and includes four figures. Theorem A bounds deviations from $\mu s$ on the scale $s^{1/3}$ with a stretched exponential tail of exponent $3/2$. This includes the error in the mean.
2. [Separating v2](archive/20261213T021053Z/separating.tex) uses the estimates in Growth and additionally assumes a favorable fixed crossing, denoted by (S). It proposes the matching lower variance bound. The upper bound allows a constant density.
3. [Overlap v1](archive/20261213T021053Z/overlap.tex) uses the two preceding papers. It treats two copies with the first $i$ slabs shared and subsequent slabs independent. The claim concerns a **mean over slab indices**, at each fixed $K$ and then sufficiently large slab length depending on $K$. It applies to both entrances and exits at the specified cell scale.

### Reading Growth v2 for formalization

The [pinned source](../paper/growth.tex) and [input map](../docs/INPUT-MAP.md) continue to use [Growth v2](archive/20261213T021053Z/growth.tex). The [comparison table](GROWTH.md) links to the corresponding passages in Growth v5. The following order separates lemmas using a hypothetical sequence of bad scales from unconditional statements.

| Sections | Role | Point to check |
|---|---|---|
| 1–2 | Define contacts and move one source | The square label must be determined before reading its noise. For white noise the restrictions are distributions. The cost of a path is distinct from the integral along a selected distance geodesic. |
| 3 | Introduce record lengths and finite arrays | Use independence for disjoint determining regions first, then pass to adjacent intervals by approximation. Check the order of the finite-array and time-constant limits. |
| 4 | Recover finite-length estimates | A favorable event in a fixed region is used for a covariance bound. Check when the assumed bad scales supply it. |
| 5–6 | Change the environment near a contact | The choice of side precedes the redraw. The tests at different radii have explicit regions of dependence. |
| 7 | Count contacts | The estimate is integrated over the source lag. Check the order of the supremum, the finite-length remainder and the bootstrap. |
| 8–9 | Close the upper bound and deduce consequences | Apply the finite-scale estimates again after the contradiction. The conclusion of the main theorem contains no record-scale hypothesis. |

## Square lattice

Write $m$ for the infimum of the support of the edge law. The quantitative papers assume independent, identically distributed nonnegative weights on the unoriented edges of the square lattice, with a finite exponential moment. The useful-law condition asks for mass at zero strictly below the ordinary bond threshold when $m=0$, and mass at $m$ strictly below the oriented bond threshold when $m>0$.

Several drafts also list strict convexity as (S). This symbol has a **different meaning** from (S) in the scalar model. The proposed extension in [Useful](archive/20261213T034728Z/useful.tex) supplies strict convexity and differentiability for useful laws under the weaker first-moment condition on the minimum of four independent weights. Check that extension against [Armstrong and Bou-Rabee on geodesics and the limit shape](https://github.com/nitromannitol/FPP-Geodesics/blob/9e730be7ed4d18f8fbc5b5d78447c65f77e258cd/papers/simplified/Combined/paper.pdf) and [Jacquet on patterns along geodesics](https://arxiv.org/abs/2310.04091). The quantitative estimates still use exponential moments.

The principal line of argument runs through [Corridors](archive/20261213T021053Z/corridors.tex), [Scales](archive/20261213T021053Z/scales.tex), [Power](archive/20261213T023235Z/power.tex), [Intrinsic](archive/20261213T030608Z/intrinsic.tex) and [Regularity](archive/20261213T032255Z/regularity.tex). In this order one obtains the proposed contact estimates, a shape-dependent upper bound, a power estimate for flatness, the two-sided intrinsic scale, and a doubling estimate for the curvature measure. Earlier lattice papers develop the underlying couplings and arguments with stronger curvature assumptions.

Let $g(t)=\mu(1,t)$ and let $d_t(u)$ be half the central second difference $g(t+u)+g(t-u)-2g(t)$. The positive solution $Q=R(n,t)$ is specified by

$$n d_t(Q^2/n)=Q.$$

Intrinsic proposes standard deviation comparable to $Q$ uniformly on the slope chart. If $d_t(u)$ is comparable to $u^a$ for small $u$ then $Q$ is comparable to $n^{(a-1)/(2a-1)}$. In particular the exponent $1/3$ corresponds to $a=2$. A lower quadratic bound controls fluctuations from above. A two-sided quadratic bound controls them in both directions. The proposed doubling property alone does not determine $a$.

Two later drafts describe separate ways to continue.

- [Microscopic](archive/20261213T040629Z/microscopic.tex) uses first hits and conditions on the entire edge past through the column. For a fixed bulk fraction of the columns, the sum of the probabilities of an exact height match is proposed to be comparable to $Q^2$. A mean collision bound of order $1/Q$ would give the desired upper bound.
- [Profiles](archive/20261213T042020Z/profiles.tex) gives a proposed square-root increment estimate for tilted strips and a sufficient Brownian approximation criterion. A common diffusion parameter on the local tilt window is essential in that argument. The later drafts pursue a related estimate for an expected minimum.

Other files concern Poisson point models and a directed Gaussian action. Their assumptions on motion, independence or rotation differ from those of the square lattice. Check the model before transferring any theorem.

## Directions with the one-third scale

[Directions v1](archive/20261213T044444Z/directions.tex) is a deterministic application of the intrinsic scale estimates and adjacent mass comparability. Its set of rays inside each arc is fixed before the choice of length. The pointwise conclusion is a two-sided estimate on that set. The averaged conclusion uses curvature measure for the third moment and ordinary slope measure for the reciprocal third moment. The example at the end is a deterministic norm and makes no assertion about whether an edge law realizes it.

## Disjoint crossings, midpoints and coalescence

[Crowding v1](archive/20261213T050134Z/crowding.tex) uses the intrinsic estimates, the positive mean for a tilted crossing from a small interval, and location estimates from Profiles. Theorem A bounds the probability of many disjoint paths of small total cost. Theorem B treats selected full-plane geodesics. Its lower bound is for the most probable height. Theorem C treats coalescence in strips and includes a conclusion about limits in the half-plane. The selection rule uses common independent continuous secondary edge weights. The Brownian comparison is not used.

## Near ties

[Ties v1](archive/20261213T052836Z/ties.tex) builds on Crowding. Theorem A proposes an upper bound $C(\epsilon + n^{-1})^c$ on the probability of hitting any interval of length $\epsilon Q_n$ for passage times, including laws with atoms. Theorem B treats all paths within $\epsilon Q_n$ of a common minimum, with deterministic endpoint prices. It gives a diameter bound and a common edge for each pair in any prescribed slab of positive fractional length. The new comparison in Section 3 conditions sparse boxes on cheap crossings. Theorem C separates the two sets of path edges into independent environments. The last corollary gives a lower bound for the difference between competing arrival values ahead of a slab in which the paths are disjoint.

## Changing the gap

[Response v1](archive/20261213T055914Z/response.tex) introduces condition (R) on the expected minimum over two groups of starts with arbitrary initial costs. Proposition 2.1 gives a sum over layers with an explicit terminal error. Assuming (R), Proposition 4.2 replaces individual gaps by independent Gaussian increments. This suffices for the variational formula of Profiles and leads to $C^{2,\gamma}$ shape regularity with positive curvature and two-sided $n^{1/3}$ bounds. Theorem A is conditional. Exchange v1 addresses (R).

## Counting possible approaches

[Portal v1](archive/20261213T062625Z/portal.tex) proposes a comparison at a fixed scale in a layered strip. Theorem A bounds moments of the number of boxes with the approach conditions **and** a local test $G_z$. The test has high probability for a given box in the product law. Its inclusion matters when considering many locations. The proof constructs a cheap segment that forces every competing pair to have a shared edge. It allows arbitrary separate prices at the two ends. Section 6 explains how to use the second moment for tests across nested scales.

## Estimates across layers

[Layers v1](archive/20261213T063442Z/layers.tex) supplies geometric estimates for the strip with directed transitions between successive layers. Theorem A bounds changes of the minimum cost when the endpoints move. Theorem B treats most radii around every possible cut site simultaneously. Proposition 5.1 gives the large-scale input for a tilted terminal. These proofs use the geometry of the intrinsic scales and do not assume the response estimate (R).

## Encounters at many scales

[Encounters v1](archive/20261213T064350Z/encounters.tex) combines the preceding two estimates and the arguments of Ties. An encounter has two near minimizers with disjoint prefixes and specified motion bounds. The expected number of fine locations admitting such an encounter grows more slowly than any fixed positive power. Theorem A bounds the expected number of locations where near minimizers of the same problem fail to intersect or to stay close at many scales. The test only uses paths satisfying the compactness condition of Section 1. Section 5 also treats a rare event that persists when a smaller cylinder is refreshed.

## The response and the first common cut

[Marks v1](archive/20261213T065129Z/marks.tex) compares two quantities associated to a layer and a transverse interval. One records the contribution to the change in expected minimum. The other records the first common cut of two selected paths. Theorem A gives the representation and total mass bounds, and Theorem B isolates the near minimizers that must be considered. Proposition 7.1 gives exact equality under stated matching conditions on the arrival and continuation values. Estimate (7.2) is the target of Exchange v1.

## Prescribed crossing costs

[Channels v1](archive/20261213T065822Z/channels.tex) describes a random local change of weights with bounded density relative to the original law. It prescribes the crossing costs up to a small error along one or two separated curves. A walk that visits the changed boxes and competes with the prescribed cost has to follow a single curve. The targets may depend on the input. The test on the input and the conditional probability of success are part of Theorem A.

## Matching the arrival values

[Gates v1](archive/20261213T071420Z/gates.tex) gives a way to make the two assignments of a central region agree in the sense required by Marks. The hypotheses include the original intersection and diameter tests at this radius. The change has bounded density and the conclusion persists under completions of the smaller region satisfying explicit bounds. Equation (6.4) compares a competitor to a walk in the original sample providing the inside region. The proof of exact agreement uses shared edges in two unchanged bands. This addresses one radius.

## Selecting the radius and exchanging the two samples

[Exchange v1](archive/20261213T072200Z/exchange.tex) proposes a proof of (7.2) of Marks. The law-preserving swap is selected by the first success test in Section 4. The randomized changes in Gates are used only to estimate the weight of an unsuccessful search. Proposition 5.3 checks that these changes preserve both the local quantities and all earlier decisions. Lemma 6.1 counts opportunities before the first success. Section 7 then uses the sign change under the swap. These steps and their dependencies are discussed in the [self-review](AUDIT.md).

## Extended lattice working copy

[Extended v1](archive/20261213T115242Z/extended.pdf) and its [source](archive/20261213T115242Z/extended.tex) preserve the 201-page working version for discussion. Sections 2–31 contain the argument for the fluctuation and curvature theorem. Sections 32–43 discuss deviations, geodesics, coalescence, collisions at a prescribed column, and local Brownian limits. These are proposed results. The review through Exchange does not cover the additional claims.

The intermediate typesetting job used a temporary output name subsequently reused for a partial build. This copy recompiles the saved source with the same section selection. The component digests match the earlier build record apart from the final Brownian section, edited after the first rendering. The source starts with the theorem statements, without a title page or a contents page. The timestamp identifies the archived files linked here.

## Fluctuations and curvature in planar first-passage percolation

[Planar v3](archive/20261213T145302Z/planar.pdf) and its [TeX source](archive/20261213T145302Z/planar.tex) give the corrected second draft. The editorial read of v1 by Fable and the notation read by Opus led to changes throughout, including the corrections above. The second draft keeps both two-sided bounds in (1.1), uses variance notation throughout, and gives the geometric conclusion directly. It includes 15 figures. The [guide to Sections 24–31](PLANAR.md) pairs each of the 47 passages in the first draft with the revised proof and its page numbers. These reviews were for exposition and notation.

[Planar v1](archive/20261213T124127Z/planar.pdf) and its [TeX source](archive/20261213T124127Z/planar.tex) give the 117-page first draft. Page 1 states the hypothesis on the edge law and the main theorem. The introduction explains how a second difference of the time constant measures the cost of a transverse displacement and how two groups of sources enter the proof. The final sections develop the exchange argument for the Brownian comparison. All 12 figures are in the TeX source.

For revisions to the argument as printed, see the [corrections to the archived lattice drafts](#corrections-to-the-archived-lattice-drafts). The earlier [self-review](AUDIT.md) covers the predecessor papers through Exchange. The formalization uses its own pinned sources.
