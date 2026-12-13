# Self-review of the lattice argument through Exchange v1

**Verdict as of 13 December 2026.** The argument is a proposed proof. I found two incorrect assertions in intermediate estimates, described below. I found repairs that preserve the conclusions of those estimates. In the rest of the chain I did not identify a further obstruction in this pass. A mistake in any one of the interdependent estimates could change the main conclusion.

I wrote the drafts and did these checks myself, at the user's request. This is a limited author review. There has been no independent refutation pass and I did not check a formal proof. It therefore falls short of a full independent manuscript audit. The corrections below are proposed changes to the mathematics in the next edition. The archived bytes stay fixed.

## Scope and evidence

The target was Theorem A of [Exchange v1](archive/20261213T072200Z/exchange.tex) through Theorem B of the same draft. The [frozen index at b9fa79e](https://github.com/scottnarmstrong/FPP-fluctuations/blob/b9fa79e80192219e9461c0a78385fe59813afd2e/research/index.json) identifies the TeX and PDF inputs by SHA-256. The [guide](GUIDE.md) gives individual links. References below to a named paper mean its latest version at that snapshot.

The edge law is iid on square-lattice bonds, nonnegative, with a finite exponential moment. At minimum zero the atom must be smaller than the ordinary bond threshold. At a positive minimum the atom must be smaller than the oriented bond threshold. The precise target is a positive, bounded, Hölder continuous second derivative of $g(t)=\mu(1,t)$ on $[-1,1]$ and two-sided bounds of order $|z|^{1/3}$ for standard deviation in every direction.

I inventoried the TeX labels, cross-references and cited inputs, followed the implications backward from the final estimate, and then checked the most fragile interfaces again. I tested claims involving counting measures against the tagged weight, kept the two samples and the four assignments separate, and checked where a statement uses ordinary product probability, disjoint occurrence or a conditional law. For the limiting arguments I checked the order of the scale, window and tolerance limits. The reference checks were textual. In Gates, the apparent return from the proof to the statement uses the definition of the four intervals in (2.3).

## Corrections

1. **Range versus displacement.** [Portal, Lemma 2.2, line 150](archive/20261213T062625Z/portal.tex#L150) asserts $\operatorname{span}_P(\pi)\le j(D_1+1)W_s$. A piece can first go nearly to one transverse boundary and then reach the other. The stopping rule controls the displacement of its endpoints. Write $z$ for the displacement of the whole path and use $|P(z)|\le j(D_1+1)W_s$. The cost and counting estimates are unchanged. Apply the result first to simple paths and then to walks by loop erasure. On that same simultaneous event split any walk at visits to its two transverse extremes in path order. Apply the displacement estimate to the middle portion and retain the lower cost bounds for the outer portions. This gives the claimed span estimate with three times the additive constant. The change concerns the proof. The event used later still works.
2. **Degenerate strip.** [Ties, Section 2, line 141](archive/20261213T052836Z/ties.tex#L141) says “opposite strip faces at distance $s$” and allows arbitrary bounded lengths. Deleting the vertical edges on both faces makes every unequal-height pair disconnected when $s=1$. Require integer $s\ge2$ in this assertion. The deterministic paths used for the bounded lengths can then change height at an interior column. The applications take large lengths.

## Checks of the implications

| Text checked | Main point tested | What the argument needs |
|---|---|---|
| Useful, Corridors | Comparison after raising the weights on a positive part of their support. Separation of the two populations in the contact count. | Useful invokes the arguments of Armstrong and Bou-Rabee as well as Jacquet. The contact estimate integrates over the lag and includes finite intervals of offers. |
| Scales, Power | Choice of the bad length and tilt. The direction at a switch. Costs along a changed path. | The limiting profile argument is used on the selected sequences. The separation estimate charges failures of the local tests. |
| Intrinsic | Independence of hitting two separated intervals in the projection of the set of zeros. Existence of a negative value at the specified length. | Soft penalties localize the endpoints. A meeting of two optimizers has a cost in the lag integral. Finite lists of rational durations and concatenation remove the change of length. |
| Regularity, Profiles | Passage from a symmetric second difference to adjacent mass comparison, bounds on strip costs, and the pressure comparison. | The intrinsic estimates precede these steps. The Gaussian approximation is a hypothesis in Profiles and has to be produced later. |
| Crowding, Ties | Entropy for ordered arrays, disjointness of certificates, and comparison of near minimizers with independent copies. | A polynomial bound on the chance of an interval hit is needed uniformly over deterministic endpoint prices. Random outside prices are fixed before the middle is sampled. |
| Portal, Layers, Encounters | A box can be selected by the paths. The favorable comparison test must stay in the count. | The conditional second moment and the estimates on a refreshed region are needed together. A high probability at one deterministic center would be insufficient. |
| Marks | The signed contribution, its total variation, and the indicator of the first shared cut. | One needs control of *all* competing options. Equality of arrivals and continuations up to additive constants includes the secondary coordinate for selection. |
| Channels, Gates | Interchanges of pieces in unchanged bands and the cost of the wrong incoming curve. | The bounded density change must work at once for both assignments of the region and all admissible smaller completions. The variant for visits to a window cut used in Gates, Lemma 3.2, is given later in Section 7. |
| Exchange, Sections 3–7 | Preservation of earlier test results and of the weight $\Lambda_o\bar\Lambda_{\bar o}$ in the count. | The auxiliary changes prove a bound on missed opportunities. The final cancellation uses a different, law-preserving involution. |
| Response, Profiles | Common coefficient in the tilt window. Summation over the gaps and recovery of strict curvature. | The comparison of expected minima needs one coefficient for all prices and lengths. It does not assert convergence of the entire metric to a particular random object. |

The most consequential remaining review targets are the passage from the conditional counts to the geometry at a tagged encounter, exact matching after a change with four assignments, and the uniformity of the resulting response over prices. These deserve independent scrutiny. The proof of the earlier shape input in Useful also draws on substantial external arguments. I checked the cited steps as used, without repeating a full audit of those papers.

## Limits of this report

The review covers the chain through Exchange. I also checked the related estimates for midpoints, collisions and coalescence. The earlier conditional approaches, the isotropic and Poisson models, and the separate Lean campaign are outside the verdict. The review does not certify any subsequent changes to the hypotheses or proofs. A sharper tail bound or a different proof of the initial shape properties would require its own checks.

The original files, link checks and hashes remain available in the [research catalogue](README.md). The timestamps establish provenance only.
