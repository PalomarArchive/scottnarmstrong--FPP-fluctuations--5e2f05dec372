# Two sources and the fluctuation scale

The [29-page paper](archive/20261214T084948Z/growth.pdf) and [TeX source](archive/20261214T084948Z/growth.tex) are Growth v5. The [formalization source](../paper/growth.tex) remains [Growth v2](archive/20261213T021053Z/growth.tex). All 94 labels from Growth v2 and all 103 labels from Growth v3 remain in v5. The 21 numbered results occur in the same order. The [literature revision](SOURCES.md) preserves the statements and numbering of [Growth v3](archive/20261213T144830Z/growth.pdf).

[Theorem A](archive/20261214T084948Z/growth.tex#L85-L107) concerns the planar isotropic scalar metric. The estimate is centered at $\mu s$. Its variance consequence is $\operatorname{Var}[T_s]\le 4C^2s^{2/3}$. The assumptions allow a constant density. [Condition (S)](archive/20261214T084948Z/growth.tex#L654-L663) asks for a saving with positive probability in a fixed rectangle. Corollary 9.1 assumes (S) for its lower bound $\operatorname{Var}[T_n]\ge c n^{1/3}$. The proposed matching lower bound is in the separate [Separating paper](archive/20261213T021053Z/separating.pdf).

## Where to find each argument

The page is the first page of the statement in v5. The [proof of Theorem A in v2](archive/20261213T021053Z/growth.tex#L788-L813) corresponds to [Section 8 in v5](archive/20261214T084948Z/growth.tex#L1147-L1203). In particular, [the tube comparison](archive/20261214T084948Z/growth.tex#L1163-L1184) takes the length to infinity with the width multiplier fixed, and only then lets that multiplier grow.

| Result | TeX label | v2 lines | v5 lines | Page | Point to check |
|---|---|---|---|---:|---|
| Theorem A | `main` | [61–68](archive/20261213T021053Z/growth.tex#L61-L68) | [99–105](archive/20261214T084948Z/growth.tex#L99-L105) | 1 | The variance bound and the error in the mean follow from the same exponential moment. |
| Proposition 2.1 | `shift` | [122–150](archive/20261213T021053Z/growth.tex#L122-L150) | [183–222](archive/20261214T084948Z/growth.tex#L183-L222) | 4 | Select the square and source from revealed noise, then sample the contents. |
| Lemma 2.2 | `top` | [152–172](archive/20261213T021053Z/growth.tex#L152-L172) | [228–278](archive/20261214T084948Z/growth.tex#L228-L278) | 5 | Convert separated contacts into a finite planar graph. See Figure 1. |
| Lemma 3.1 | `cells` | [195–230](archive/20261213T021053Z/growth.tex#L195-L230) | [306–384](archive/20261214T084948Z/growth.tex#L306-L384) | 7 | The trial bound applies at fixed length ratios. Figure 2 illustrates the short connections. |
| Lemma 3.2 | `tube` | [234–250](archive/20261213T021053Z/growth.tex#L234-L250) | [387–403](archive/20261214T084948Z/growth.tex#L387-L403) | 9 | The Euclidean cost of an excursion pays for the sum over possible heights. |
| Lemma 3.3 | `arr` | [261–294](archive/20261213T021053Z/growth.tex#L261-L294) | [414–474](archive/20261214T084948Z/growth.tex#L414-L474) | 10 | Separate intervals first and pass to adjacent intervals by approximation. Take the number of steps to infinity before taking the record length to infinity. |
| Lemma 3.4 | `negative` | [296–312](archive/20261213T021053Z/growth.tex#L296-L312) | [478–498](archive/20261214T084948Z/growth.tex#L478-L498) | 12 | An interval with strictly positive cost rules out a stationary path of zero cost. |
| Proposition 3.5 | `ratio` | [316–354](archive/20261213T021053Z/growth.tex#L316-L354) | [502–550](archive/20261214T084948Z/growth.tex#L502-L550) | 12 | The quadratic energy forces attainment. Only the list of closed cells is selected measurably. |
| Lemma 4.1 | `exp` | [360–379](archive/20261213T021053Z/growth.tex#L360-L379) | [556–577](archive/20261214T084948Z/growth.tex#L556-L577) | 13 | Subdivide the crossing at a fixed step length, uniformly in the number of steps. |
| Lemma 4.2 | `shape` | [385–391](archive/20261213T021053Z/growth.tex#L385-L391) | [583–589](archive/20261214T084948Z/growth.tex#L583-L589) | 14 | A unit net and a comparison away from the boundary give control of strip costs. |
| Lemma 4.3 | `direction` | [393–409](archive/20261213T021053Z/growth.tex#L393-L409) | [591–611](archive/20261214T084948Z/growth.tex#L591-L611) | 14 | Sum changes of direction at successive dyadic distances. |
| Corollary 4.4 | `slab` | [411–421](archive/20261213T021053Z/growth.tex#L411-L421) | [613–623](archive/20261214T084948Z/growth.tex#L613-L623) | 15 | Cut off the two ends of the crossing and account for the boundary layer. |
| Lemma 4.5 | `flat` | [423–437](archive/20261213T021053Z/growth.tex#L423-L437) | [625–652](archive/20261214T084948Z/growth.tex#L625-L652) | 15 | Use the exponential upper tail when bounding the transverse location of the terminal point. |
| Lemma 4.6 | `fast` | [447–459](archive/20261213T021053Z/growth.tex#L447-L459) | [664–675](archive/20261214T084948Z/growth.tex#L664-L675) | 16 | Repeat the local saving on a finite family of line segments inside a fixed ball. |
| Proposition 4.7 | `polylower` | [461–487](archive/20261213T021053Z/growth.tex#L461-L487) | [677–715](archive/20261214T084948Z/growth.tex#L677-L715) | 17 | Sum conditional changes on the same original path and apply Cauchy–Schwarz to the covariance. |
| Corollary 4.8 | `many` | [489–499](archive/20261213T021053Z/growth.tex#L489-L499) | [717–727](archive/20261214T084948Z/growth.tex#L717-L727) | 18 | Compare growth of the envelope across the indicated dyadic intervals. |
| Proposition 5.1 | `gate` | [535–662](archive/20261213T021053Z/growth.tex#L535-L662) | [765–935](archive/20261214T084948Z/growth.tex#L765-L935) | 19 | A parity argument chooses which of two rectangles to change. Figure 3 shows the entrance segments. |
| Lemma 6.1 | `fresh` | [670–687](archive/20261213T021053Z/growth.tex#L670-L687) | [951–970](archive/20261214T084948Z/growth.tex#L951-L970) | 23 | Integrate over the fresh noise with the exterior held fixed. |
| Lemma 6.2 | `usable` | [691–728](archive/20261213T021053Z/growth.tex#L691-L728) | [976–1069](archive/20261214T084948Z/growth.tex#L976-L1069) | 24 | Count how many lengths an annulus can exclude. See Figure 4. |
| Proposition 7.1 | `boundJ` | [732–786](archive/20261213T021053Z/growth.tex#L732-L786) | [1075–1145](archive/20261214T084948Z/growth.tex#L1075-L1145) | 25 | Sum over all possible rectangles before taking expectations. Stopping before entry preserves both strict types. |
| Corollary 9.1 | `extracor` | [819–831](archive/20261213T021053Z/growth.tex#L819-L831) | [1209–1225](archive/20261214T084948Z/growth.tex#L1209-L1225) | 28 | Under (S) count centers in a thinner tube. Without (S) vary the exponent of the envelope. |

See the [archive](README.md) for digests and timestamp receipts. This table is a guide to the proposed proofs. It makes no claim of formal verification.
