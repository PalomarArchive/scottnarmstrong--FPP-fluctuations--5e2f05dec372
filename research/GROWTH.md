# Two sources and the fluctuation scale

The [28-page paper](archive/20261213T144830Z/growth.pdf) and [TeX source](archive/20261213T144830Z/growth.tex) are Growth v3. The [formalization source](../paper/growth.tex) remains [Growth v2](archive/20261213T021053Z/growth.tex). All 94 previous TeX labels are present in v3. The 21 numbered results occur in the same order. Equation numbers and line numbers have changed.

[Theorem A](archive/20261213T144830Z/growth.tex#L85-L107) concerns the planar isotropic scalar metric. The estimate is centered at $\mu s$. Its variance consequence is $\operatorname{Var}[T_s]\le 4C^2s^{2/3}$. The assumptions allow a constant density. [Condition (S)](archive/20261213T144830Z/growth.tex#L648-L655) asks for a saving with positive probability in a fixed rectangle. Corollary 9.1 assumes (S) for its lower bound $\operatorname{Var}[T_n]\ge c n^{1/3}$. The proposed matching lower bound is in the separate [Separating paper](archive/20261213T021053Z/separating.pdf).

## Where to find each argument

The page is the first page of the statement in v3. The [proof of Theorem A in v2](archive/20261213T021053Z/growth.tex#L788-L813) corresponds to [Section 8 in v3](archive/20261213T144830Z/growth.tex#L1139-L1195). In particular, [the tube comparison](archive/20261213T144830Z/growth.tex#L1155-L1176) takes the length to infinity with the width multiplier fixed, and only then lets that multiplier grow.

| Result | TeX label | v2 lines | v3 lines | Page | Point to check |
|---|---|---|---|---:|---|
| Theorem A | `main` | [61–68](archive/20261213T021053Z/growth.tex#L61-L68) | [99–105](archive/20261213T144830Z/growth.tex#L99-L105) | 1 | The variance bound and the error in the mean follow from the same exponential moment. |
| Proposition 2.1 | `shift` | [122–150](archive/20261213T021053Z/growth.tex#L122-L150) | [179–218](archive/20261213T144830Z/growth.tex#L179-L218) | 4 | Select the square and source from revealed noise, then sample the contents. |
| Lemma 2.2 | `top` | [152–172](archive/20261213T021053Z/growth.tex#L152-L172) | [224–274](archive/20261213T144830Z/growth.tex#L224-L274) | 5 | Convert separated contacts into a finite planar graph. See Figure 1. |
| Lemma 3.1 | `cells` | [195–230](archive/20261213T021053Z/growth.tex#L195-L230) | [302–380](archive/20261213T144830Z/growth.tex#L302-L380) | 7 | The trial bound applies at fixed length ratios. Figure 2 illustrates the short connections. |
| Lemma 3.2 | `tube` | [234–250](archive/20261213T021053Z/growth.tex#L234-L250) | [383–399](archive/20261213T144830Z/growth.tex#L383-L399) | 9 | The Euclidean cost of an excursion pays for the sum over possible heights. |
| Lemma 3.3 | `arr` | [261–294](archive/20261213T021053Z/growth.tex#L261-L294) | [410–470](archive/20261213T144830Z/growth.tex#L410-L470) | 9 | Separate intervals first and pass to adjacent intervals by approximation. Take the number of steps to infinity before taking the record length to infinity. |
| Lemma 3.4 | `negative` | [296–312](archive/20261213T021053Z/growth.tex#L296-L312) | [472–492](archive/20261213T144830Z/growth.tex#L472-L492) | 11 | An interval with strictly positive cost rules out a stationary path of zero cost. |
| Proposition 3.5 | `ratio` | [316–354](archive/20261213T021053Z/growth.tex#L316-L354) | [496–544](archive/20261213T144830Z/growth.tex#L496-L544) | 12 | The quadratic energy forces attainment. Only the list of closed cells is selected measurably. |
| Lemma 4.1 | `exp` | [360–379](archive/20261213T021053Z/growth.tex#L360-L379) | [550–571](archive/20261213T144830Z/growth.tex#L550-L571) | 13 | Subdivide the crossing at a fixed step length, uniformly in the number of steps. |
| Lemma 4.2 | `shape` | [385–391](archive/20261213T021053Z/growth.tex#L385-L391) | [577–583](archive/20261213T144830Z/growth.tex#L577-L583) | 13 | A unit net and a comparison away from the boundary give control of strip costs. |
| Lemma 4.3 | `direction` | [393–409](archive/20261213T021053Z/growth.tex#L393-L409) | [585–605](archive/20261213T144830Z/growth.tex#L585-L605) | 14 | Sum changes of direction at successive dyadic distances. |
| Corollary 4.4 | `slab` | [411–421](archive/20261213T021053Z/growth.tex#L411-L421) | [607–617](archive/20261213T144830Z/growth.tex#L607-L617) | 14 | Cut off the two ends of the crossing and account for the boundary layer. |
| Lemma 4.5 | `flat` | [423–437](archive/20261213T021053Z/growth.tex#L423-L437) | [619–646](archive/20261213T144830Z/growth.tex#L619-L646) | 15 | Use the exponential upper tail when bounding the transverse location of the terminal point. |
| Lemma 4.6 | `fast` | [447–459](archive/20261213T021053Z/growth.tex#L447-L459) | [656–667](archive/20261213T144830Z/growth.tex#L656-L667) | 16 | Repeat the local saving on a finite family of line segments inside a fixed ball. |
| Proposition 4.7 | `polylower` | [461–487](archive/20261213T021053Z/growth.tex#L461-L487) | [669–707](archive/20261213T144830Z/growth.tex#L669-L707) | 16 | Sum conditional changes on the same original path and apply Cauchy–Schwarz to the covariance. |
| Corollary 4.8 | `many` | [489–499](archive/20261213T021053Z/growth.tex#L489-L499) | [709–719](archive/20261213T144830Z/growth.tex#L709-L719) | 17 | Compare growth of the envelope across the indicated dyadic intervals. |
| Proposition 5.1 | `gate` | [535–662](archive/20261213T021053Z/growth.tex#L535-L662) | [757–927](archive/20261213T144830Z/growth.tex#L757-L927) | 18 | A parity argument chooses which of two rectangles to change. Figure 3 shows the entrance segments. |
| Lemma 6.1 | `fresh` | [670–687](archive/20261213T021053Z/growth.tex#L670-L687) | [943–962](archive/20261213T144830Z/growth.tex#L943-L962) | 23 | Integrate over the fresh noise with the exterior held fixed. |
| Lemma 6.2 | `usable` | [691–728](archive/20261213T021053Z/growth.tex#L691-L728) | [968–1061](archive/20261213T144830Z/growth.tex#L968-L1061) | 23 | Count how many lengths an annulus can exclude. See Figure 4. |
| Proposition 7.1 | `boundJ` | [732–786](archive/20261213T021053Z/growth.tex#L732-L786) | [1067–1137](archive/20261213T144830Z/growth.tex#L1067-L1137) | 25 | Sum over all possible rectangles before taking expectations. Stopping before entry preserves both strict types. |
| Corollary 9.1 | `extracor` | [819–831](archive/20261213T021053Z/growth.tex#L819-L831) | [1201–1217](archive/20261213T144830Z/growth.tex#L1201-L1217) | 28 | Under (S) count centers in a thinner tube. Without (S) vary the exponent of the envelope. |

See the [archive](README.md) for digests and timestamp receipts. This table is a guide to the proposed proofs. It makes no claim of formal verification.
