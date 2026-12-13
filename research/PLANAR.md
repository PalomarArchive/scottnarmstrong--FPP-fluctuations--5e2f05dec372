# Checking the response formula in Planar v3

The [129-page manuscript](archive/20261213T145302Z/planar.pdf) and [source](archive/20261213T145302Z/planar.tex) use the same section numbers as [Planar v1](archive/20261213T124127Z/planar.pdf). Planar v3 is the corrected second draft. Its only source change from [Planar v2](archive/20261213T142141Z/planar.pdf) is the deletion of [four repeated lines](archive/20261213T142141Z/planar.tex#L4956-L4959) after the proof of (P2) on page 113. All numbered results and equations retain their numbers. The tables follow the two sets of reading notes on Sections 24–31, in their original order. They locate the revisions for proof checking. The [archive](README.md) records the digests and timestamp receipts. The formalization pins are separate.

Start with [the two estimates](archive/20261213T145302Z/planar.tex#L3765-L3793) for the response. The first is a statement about one sample. The second uses a pair of samples and an exchange. In checking the latter, keep the following operations separate.

* The auxiliary change $\Xi_r$ has bounded density. It is used to count available radii.
* The swap $\sigma_r$ preserves the product law. [Lemma 31.3](archive/20261213T145302Z/planar.tex#L5385-L5413) shows that the swap chosen at the first successful radius still preserves this law.

The key comparison is [Definition 24.4 through Proposition 24.6](archive/20261213T145302Z/planar.tex#L3664-L3763) on pages 84–85. The TeX labels are `i:conditions`, `i:transfer` and `i:equal`. The propositions defining the measurable events, [Proposition 29.1](archive/20261213T145302Z/planar.tex#L4759-L4767) and [Proposition 30.1](archive/20261213T145302Z/planar.tex#L5040-L5047), have labels `v:main` and `y:main`. See [the exterior integral](archive/20261213T145302Z/planar.tex#L5464-L5468) for how almost every filling enters the proof. The first-success lemma has label `x:first`. In Section 30 primary costs are divided by $Q_r$. Section 31 returns to physical units.

## Sections 24–27

| Item | Lines in Planar v2 | Point to check |
|---:|---|---|
| 1 | [3478–3494](archive/20261213T145302Z/planar.tex#L3478-L3494) | Attainment and moments for arrivals and continuations, including the unbounded terminal price. See also the [fixed changes](archive/20261213T145302Z/planar.tex#L3526-L3535). |
| 2 | [3512–3516](archive/20261213T145302Z/planar.tex#L3512-L3516) | Ordered initial sets and the Monge inequality imply monotone labels at every positive cut. |
| 3 | [3595](archive/20261213T145302Z/planar.tex#L3595) | Clipping the cutoff preserves the conditional expectation exactly. The [pathwise comparison](archive/20261213T145302Z/planar.tex#L4609) treats clipped cutoffs separately. |
| 4 | [3597–3599](archive/20261213T145302Z/planar.tex#L3597-L3599) | Uniform moment estimates and joint measurability in the lag justify Fubini. |
| 5 | [3496–3502](archive/20261213T145302Z/planar.tex#L3496-L3502) | Cycle erasure, distinct edge sets and a countable union give uniqueness and common continuations. |
| 6 | [3629–3638](archive/20261213T145302Z/planar.tex#L3629-L3638) | The final sites count as a cut. Disagreement at one cut followed by agreement at the next determines the first meeting. |
| 7 | [3619–3624](archive/20261213T145302Z/planar.tex#L3619-L3624) | For each sample the exceptional lags form a countable set, even for atomic laws. |
| 8 | [3664–3763](archive/20261213T145302Z/planar.tex#L3664-L3763) | Definition 24.4 fixes the windows, costs and exterior shifts. Lemma 24.5 transfers constrained minima both ways. Proposition 24.6 applies this to the cutoff and to rival prefixes. |
| 9 | [3783–3791](archive/20261213T145302Z/planar.tex#L3783-L3791) | The reference sample satisfies the spacing hypothesis. The proof uses the first meeting estimate there with the constant test. |
| 10 | [3799–3829](archive/20261213T145302Z/planar.tex#L3799-L3829) | The reference line in the interval tests is explicit. The tail bound is uniform in the line. |
| 11 | [3166–3181](archive/20261213T145302Z/planar.tex#L3166-L3181) | The layer comparison covers lengths up to $16N_*$, as used in Section 25. |
| 12 | [3925–3932](archive/20261213T145302Z/planar.tex#L3925-L3932) | An integral against the curvature measure gives the equal-length second difference directly. |
| 13 | [4529–4536](archive/20261213T145302Z/planar.tex#L4529-L4536) | Order of choices in the nested tests. See also the [repair exponent](archive/20261213T145302Z/planar.tex#L4618) and the [time margins](archive/20261213T145302Z/planar.tex#L4642). |
| 14 | [4004–4026](archive/20261213T145302Z/planar.tex#L4004-L4026) | Uniformity for fixed tilts and simultaneous use on polynomial lists of fields and tilts. |
| 15 | [4132–4141](archive/20261213T145302Z/planar.tex#L4132-L4141) | The test sees the full outer band. The [probability of success](archive/20261213T145302Z/planar.tex#L4176) integrates the new uniforms with that input fixed. |
| 16 | [4433–4437](archive/20261213T145302Z/planar.tex#L4433-L4437) | Conditioning uses the section integral at the given exterior. The [application](archive/20261213T145302Z/planar.tex#L4478) can use a witness from the old interior. |
| 17 | [4509–4536](archive/20261213T145302Z/planar.tex#L4509-L4536) | Sum the conditional expected counts over nested cylinders. Convert existence of a failed sequence into the required expected count. |
| 18 | [4257–4268](archive/20261213T145302Z/planar.tex#L4257-L4268) | The packing bound controls the number of local tests a change can disturb. The other witnesses transfer under the enlarged tolerance. |

## Sections 28–31

| Item | Lines in Planar v2 | Point to check |
|---:|---|---|
| 1 | [4576](archive/20261213T145302Z/planar.tex#L4576) | The estimates for all lags follow on a single measurable event. Only finitely many label comparisons remain after the height bound. |
| 2 | [3526–3535](archive/20261213T145302Z/planar.tex#L3526-L3535) | The modified layer reads distinct input edges. [Translating the future](archive/20261213T145302Z/planar.tex#L4563-L4566) gives the product law for each fixed option. |
| 3 | [4593–4597](archive/20261213T145302Z/planar.tex#L4593-L4597) | Strict comparisons are used outside the sample-dependent null set of lags in (24.15). |
| 4 | [4599–4611](archive/20261213T145302Z/planar.tex#L4599-L4611) | The two strict inequalities are treated separately, including infinite and clipped cutoffs. |
| 5 | [4615](archive/20261213T145302Z/planar.tex#L4615) | Exchanging two prefix portions retains both initial prices and exactly one lag charge. |
| 6 | [4618](archive/20261213T145302Z/planar.tex#L4618) | Choose the tolerance exponent after obtaining the first repair and localization bounds. |
| 7 | [4662](archive/20261213T145302Z/planar.tex#L4662) | A shared edge gives a common continuation and a unique preceding cell for the first common cut. |
| 8 | [4664–4678](archive/20261213T145302Z/planar.tex#L4664-L4678) | The exponents for the late layers have primes. Equation (28.9) specifies the radii used thereafter. |
| 9 | [4759–4767](archive/20261213T145302Z/planar.tex#L4759-L4767) | Proposition 29.1 puts the probability on a measurable event. Its deterministic conclusion holds for all admissible data. |
| 10 | [4102–4120](archive/20261213T145302Z/planar.tex#L4102-L4120) | Lemma 26.2 constructs the conditional sampling map, including the treatment of atoms. The [single-box test](archive/20261213T145302Z/planar.tex#L4807-L4815) is applied in every environment. |
| 11 | [4817–4820](archive/20261213T145302Z/planar.tex#L4817-L4820) | Overlapping candidates use the original input separately. Only disjoint changes are combined. |
| 12 | [4847–4855](archive/20261213T145302Z/planar.tex#L4847-L4855) | The target decrement lies between the two available strengths. The proof bounds the error at each change of sign. |
| 13 | [4897–4905](archive/20261213T145302Z/planar.tex#L4897-L4905) | Directed transitions order the runs. A shared interval contributes a correction of minus one. |
| 14 | [4943–4955](archive/20261213T145302Z/planar.tex#L4943-L4955) | Splitting at an arbitrary visit controls the motion along the entire intervening piece. |
| 15 | [4964–4989](archive/20261213T145302Z/planar.tex#L4964-L4989) | Translation identifies the layer copies and each branch of the modified-weight rule, also for the reference sample. |
| 16 | [5244–5253](archive/20261213T145302Z/planar.tex#L5244-L5253) | Reversing the splice yields equality in lexicographic order, hence a constant shift in each coordinate. |
| 17 | [5013–5016](archive/20261213T145302Z/planar.tex#L5013-L5016) | Finite replacements preserve attainment. Uniqueness transfers through product permutations and changes of bounded density. |
| 18 | [5066–5071](archive/20261213T145302Z/planar.tex#L5066-L5071) | A first loss of strict order forces a meeting in the same layer copy. |
| 19 | [5124–5131](archive/20261213T145302Z/planar.tex#L5124-L5131) | The two inner and two outer rows use disjoint sets of changed coordinates. The [joint event](archive/20261213T145302Z/planar.tex#L5291-L5301) works for every admissible completion. |
| 20 | [5169–5186](archive/20261213T145302Z/planar.tex#L5169-L5186) | The first and last marks belong to the outer rows. The exterior comparison states exactly which displacements and modified edges to retain. |
| 21 | [5200–5204](archive/20261213T145302Z/planar.tex#L5200-L5204) | The wrong incoming index produces two nearly optimal walks for one class, contradicting the common-edge test. |
| 22 | [5332–5336](archive/20261213T145302Z/planar.tex#L5332-L5336) | The test uses every fixed modification in the cell and all heights in the indicated layers. The swap group permutes the tested subsets. |
| 23 | [5343–5351](archive/20261213T145302Z/planar.tex#L5343-L5351) | Counting the dyadic swaps that reach an interval bounds the number of arrangements, including at the first layer. |
| 24 | [5355–5373](archive/20261213T145302Z/planar.tex#L5355-L5373) | Confinement and agreement are measurable. Equation (31.8) integrates the failure indicator over both holes. |
| 25 | [5385–5413](archive/20261213T145302Z/planar.tex#L5385-L5413) | Lemma 31.3 proves invariance of the first successful index, involutivity and preservation of product measure. |
| 26 | [5419–5434](archive/20261213T145302Z/planar.tex#L5419-L5434) | Choose the first error before fixing the list sizes, success probability and density bound. Then choose the second error and the spacing. |
| 27 | [5458–5462](archive/20261213T145302Z/planar.tex#L5458-L5462) | Within each parity the tested rows share at most a cut and have disjoint ordinary edges. |
| 28 | [5531–5541](archive/20261213T145302Z/planar.tex#L5531-L5541) | Apply the [density inequality](archive/20261213T145302Z/planar.tex#L5319-L5322) for a nonnegative function at each fixed pair of sites before summing. |
| 29 | [5569–5576](archive/20261213T145302Z/planar.tex#L5569-L5576) | The product of the two masses dominates the antisymmetric summand. The sign reversal gives cancellation. |
