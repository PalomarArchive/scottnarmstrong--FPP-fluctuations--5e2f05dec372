# Literature and attribution notes

These editions credit the sources of the arguments where they enter the text. The main correction concerns [Corollary 6.3 in Landscape](archive/20261213T211230Z/landscape.tex#L750-L761). The exponential moment in (6.10) is an identity of Rains. The paper now explains how that identity follows both from the earlier literature and from the determinant martingales.

| Paper | Previous edition | Revised edition | Bibliography entries |
|---|---|---|---:|
| Planar | [v3](archive/20261213T145302Z/planar.pdf) | [v4, 131 pages](archive/20261213T211228Z/planar.pdf) · [TeX](archive/20261213T211228Z/planar.tex) | 16 → 50 |
| Growth | [v3](archive/20261213T144830Z/growth.pdf) | [v4, 29 pages](archive/20261213T211224Z/growth.pdf) · [TeX](archive/20261213T211224Z/growth.tex) | 2 → 15 |
| Landscape | [v1](archive/20261213T175129Z/landscape.pdf) | [v2, 29 pages](archive/20261213T211230Z/landscape.pdf) · [TeX](archive/20261213T211230Z/landscape.tex) | 5 → 21 |

## Planar and Growth

* **Two starting points.** The introductions to [Growth](archive/20261213T211224Z/growth.tex#L111-L115) and [Planar](archive/20261213T211228Z/planar.tex#L205-L213) explain what suggested the comparison. The covariance identities for the O’Connell–Yor polymer and the directed landscape relate a derivative to a meeting probability. The passage-time arguments use finite differences. [Planar](archive/20261213T211228Z/planar.tex#L363) explains how it adapts the two-source argument of Growth to allow ties, zero weights and a displacement credit.
* **Estimates on the lattice.** [The opening definitions](archive/20261213T211228Z/planar.tex#L111-L126) and [Section 2](archive/20261213T211228Z/planar.tex#L280-L339) give sources for usefulness, passage-time estimates, strict comparison and disjoint occurrence. The chord in the argument for the mean is the planar case of Burago’s partition lemma. For polygonal curves the paper also explains the connection to Hobby–Rice. The [change of law](archive/20261213T211228Z/planar.tex#L592) credits Bates and Chatterjee for lowering weights by taking minima with fresh samples.
* **Choice of scales.** The weighted maximum and record lengths in [Growth](archive/20261213T211224Z/growth.tex#L288-L304) and [Planar](archive/20261213T211228Z/planar.tex#L821) follow [Basu, Sidoravicius and Sly, Sections 2 and 7](https://arxiv.org/abs/2312.14143v1). The independent strips and the estimates for cells of endpoints draw on Armstrong and Bou-Rabee. Both papers now identify the use of Newman and Piza’s argument for the Wehr–Aizenman inequality at the point of application in [Growth](archive/20261213T211224Z/growth.tex#L662) and [Planar](archive/20261213T211228Z/planar.tex#L1293).

## Landscape

* **Determinants.** The [introduction](archive/20261213T211230Z/landscape.tex#L162-L170) and [Brownian grid calculation](archive/20261213T211230Z/landscape.tex#L432) describe the role of the rank-one change in a hitting kernel. [Matetski, Quastel and Remenik, Section 2.4 and Lemma 4.10](https://arxiv.org/abs/2209.02643v2) use this factorization in polynuclear growth. [Corwin, Hammond, Hegde and Matetski, Lemma 4.5](https://arxiv.org/abs/2101.04205v3) give Brownian derivatives at special barriers.
* **The moment formula.** [Corwin, Liu and Wang, Corollary 2.12(c)](https://arxiv.org/abs/1412.5087v2) identify the Airy–Brownian supremum in (6.10) with the distribution $H$ of [Baik and Rains, (3.22)](https://arxiv.org/abs/math/0003130v1). With $w_+=\lambda/2$ and $w_-=\mu/2$, [Rains, Lemma 5.3](https://arxiv.org/abs/math/0004082v2) gives the exponential moment in precisely the units of [Corollary 6.3](archive/20261213T211230Z/landscape.tex#L750-L761). This identifies the single-wedge specialization. The corollary also treats determinants for arbitrary lists of parameters.
* **Scaling and identification.** [Section 6](archive/20261213T211230Z/landscape.tex#L672-L747) identifies the results used for the fixed point and for the joint law of the landscape. The [discussion of units](archive/20261213T211230Z/landscape.tex#L879) relates the amplitude to the Brownian variance and the curvature. [Theorem A](archive/20261213T211230Z/landscape.tex#L125-L132) remains conditional on the estimates from Planar collected in Section 7.1.

## Scope of the check

The review covered the citations in all three earlier editions and looked for methods that needed explicit credit. It used the papers cited, the earlier research notes and, for some classical results, later mathematical accounts. The reference counts above are per paper. A source used in two papers counts once in each.

The comparisons found no change to the 168 theorem, proposition, lemma, corollary and definition blocks, the 776 displayed formulas checked, or the numbering of the 841 labels. The earlier editions and the formalization inputs remain available. The [archive](README.md) records the digests and timestamp receipts. This check concerns attribution. It cannot settle priority, rule out every missing reference or certify the proposed proofs.
