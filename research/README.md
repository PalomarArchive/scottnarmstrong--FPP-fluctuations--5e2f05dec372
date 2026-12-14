# Planar first-passage percolation research

**47 drafts and 20 earlier versions.** Last receipt check 2026-12-14 at 10:09:59 UTC. Individual Bitcoin proofs have been checked for 67 of 67 PDFs.

These are proposed proofs and working notes. Paper hashes establish version identity. A timestamp gives evidence of prior existence. Mathematical review and Lean verification are separate questions.

- The [literature and attribution notes](SOURCES.md) describe the revisions in **Planar v6, Growth v5 and Landscape v4**. All three retain the statements, proofs and numbering of the preceding editions.
- For the planar scalar upper bound begin with [growth.pdf](archive/20261214T084948Z/growth.pdf) or its [growth.tex](archive/20261214T084948Z/growth.tex) source. The [source map](GROWTH.md) compares all 21 numbered results with the earlier text. The [formalization input](../paper/growth.tex) is pinned separately in [paper/SHA256SUMS](../paper/SHA256SUMS). Its copy in this archive is [growth v2](archive/20261213T021053Z/growth.tex).
- For the square lattice begin with [planar.pdf](archive/20261214T084953Z/planar.pdf) or its [planar.tex](archive/20261214T084953Z/planar.tex) source. This paper presents the proposed proof of one-third fluctuations and positive curvature under the useful-law and exponential moment hypotheses. The [source map for Sections 24–31](PLANAR.md) lists all 47 revisions requested for proof checking. A [note on proof simplifications](SIMPLIFICATIONS.md) gives shorter arguments for Planar v2 and v3. The [separate lattice pins](../paper/lattice/SHA256SUMS) identify the inputs to the formalization.
- For the scaling limit see [landscape.pdf](archive/20261214T084954Z/landscape.pdf) and its [landscape.tex](archive/20261214T084954Z/landscape.tex) source. Theorem A is conditional on the estimates from Planar v6 listed in Section 7.1. Theorem B gives a continuum criterion. Corollary 6.3 gives determinant martingales and recovers a moment identity of Rains. The [proof map and self-review](LANDSCAPE.md) identify the exact inputs and checks.
- The supplement [boundary.pdf](archive/20261213T182331Z/boundary.pdf) and its [boundary.tex](archive/20261213T182331Z/boundary.tex) source give an alternative route to the scaling limit. Under a pointwise tail bound and two quadratic bounds at one tangent, the full limit is equivalent to a Brownian limit of passage-time differences to one distant destination. See [the precise comparison with Landscape](LANDSCAPE.md#one-boundary-profile).
- The [single-increment criterion](LANDSCAPE.md#one-conditional-mean) in [mean.pdf](archive/20261213T190401Z/mean.pdf) and its [mean.tex](archive/20261213T190401Z/mean.tex) source starts with the estimates through Section 19 of Planar. A covariance test gives the landscape limit in intrinsic units. A power bound fixes the units and gives the second derivative at the chosen direction. Section 8 identifies the part of Planar Theorem 22.1 that suffices.
- The [boundary at infinity](LANDSCAPE.md#the-boundary-at-infinity) in [martin.pdf](archive/20261213T194449Z/martin.pdf) and its [martin.tex](archive/20261213T194449Z/martin.tex) source assumes the bulk scaling limit, a local curvature bound and pointwise tails. Theorem A includes all destinations in the chosen directions on one distant column. Theorem B concerns the order of the profiles.
- **[Corrections to archived versions](GUIDE.md#corrections-to-the-archived-lattice-drafts)** include four repeated lines in Planar v2, the factor in (23.14) of Planar v1, the corresponding displays in Extended v1 and Response v1, and the parameter choices in Proposition 13.5 of Planar v1.
- See the [self-review of Exchange and its inputs](AUDIT.md) and the [reading guide](GUIDE.md) for hypotheses, dependencies, and cautions. The [machine-readable index](index.json) contains both TeX and PDF digests, receipt batches and Bitcoin headers.
- See [Bitcoin timestamps](#bitcoin-timestamps) and [verification](#verification) below. Each row links to one archived PDF, its matching TeX file, and its individual receipt. Batch IDs give the UTC submission times in the timestamp table.

## Planar isotropic scalar metric

- [growth](archive/20261214T084948Z/growth.pdf) — Two sources and the fluctuation scale. The 29-page version of the upper bound under Assumption A in dimension two. The version pinned for Lean is v2.
- [separating](archive/20261213T021053Z/separating.pdf) — Matching lower bound under the additional favorable crossing condition (S).
- [overlap](archive/20261213T021053Z/overlap.pdf) — Conditional entrance and exit collisions, averaged over the slabs.

| Draft | Source | SHA-256 of PDF | Receipt | Bitcoin block heights |
|---|---|---|---|---|
| [growth v5](archive/20261214T084948Z/growth.pdf) | [TeX](archive/20261214T084948Z/growth.tex) | `acd2280d67d15ca938f56c5b957f669808d32d355d33f54483c61d7255ca1dcf` | [B34 .ots](archive/20261214T084948Z/growth.pdf.ots) | [980110](https://mempool.space/block/00000000000000000000f0fa75254333efdfe053d40b13e6ebfd148c1b942180) |
| [separating v2](archive/20261213T021053Z/separating.pdf) | [TeX](archive/20261213T021053Z/separating.tex) | `904538b5a0294b9bec22960141c2112aedc51615defc1fd3655e11c99be8491e` | [B01 .ots](archive/20261213T021053Z/separating.pdf.ots) | [979904](https://mempool.space/block/000000000000000000014af543ddc0334b0db1891255ded3790f8fa51d972092) · [979907](https://mempool.space/block/000000000000000000003948ca32d19a0493ec310247f00ba8597335b99e750f) |
| [overlap v1](archive/20261213T021053Z/overlap.pdf) | [TeX](archive/20261213T021053Z/overlap.tex) | `0fa7d088f2de5f12a842a7c05649e4ff6eff148fac22b8fac046f846f757950e` | [B01 .ots](archive/20261213T021053Z/overlap.pdf.ots) | [979904](https://mempool.space/block/000000000000000000014af543ddc0334b0db1891255ded3790f8fa51d972092) · [979907](https://mempool.space/block/000000000000000000003948ca32d19a0493ec310247f00ba8597335b99e750f) |

## The KPZ scaling limit

- [landscape](archive/20261214T084954Z/landscape.pdf) — From planar first-passage percolation to the directed landscape. A proposed Brownian criterion, a conditional limit of the four-variable passage field, and consequences for profiles, paths and directions.
- [boundary](archive/20261213T182331Z/boundary.pdf) — One boundary profile determines the directed landscape. A criterion at a single tangent, using the continuum identification in Landscape v1. The proof allows the quadratic coefficient to vary with scale.
- [mean](archive/20261213T190401Z/mean.pdf) — A conditional mean test for the directed landscape. A criterion before the scale is known, followed by a fixed-unit theorem using a single displacement at each scale.
- [martin](archive/20261213T194449Z/martin.pdf) — The boundary at infinity of planar first-passage percolation. Conditional joint scaling of the passage field, vertex horofunctions and the directional Busemann process.

| Draft | Source | SHA-256 of PDF | Receipt | Bitcoin block heights |
|---|---|---|---|---|
| [landscape v4](archive/20261214T084954Z/landscape.pdf) | [TeX](archive/20261214T084954Z/landscape.tex) | `b701064ef8638251b63ac8d3778e529445c3c5b087486cc71a40b01110a23d32` | [B36 .ots](archive/20261214T084954Z/landscape.pdf.ots) | [980110](https://mempool.space/block/00000000000000000000f0fa75254333efdfe053d40b13e6ebfd148c1b942180) |
| [boundary v1](archive/20261213T182331Z/boundary.pdf) | [TeX](archive/20261213T182331Z/boundary.tex) | `0b2ec5b70d759f3c0852a91183dd76d145c2ea7187c43bc20bc3e1deae703931` | [B26 .ots](archive/20261213T182331Z/boundary.pdf.ots) | [980011](https://mempool.space/block/00000000000000000000afddff2dfb2c86f1a8ee80146bdbbabadb4dc8df75a5) · [980012](https://mempool.space/block/000000000000000000015f6a7d81808b843507bdb623c040af2caa16876be5c7) |
| [mean v1](archive/20261213T190401Z/mean.pdf) | [TeX](archive/20261213T190401Z/mean.tex) | `470a4c01c58fc47f6cf267399ac55352179ae7c140f02091fb26137ec13c9e5b` | [B27 .ots](archive/20261213T190401Z/mean.pdf.ots) | [980018](https://mempool.space/block/000000000000000000017ff5ba10892a515ad971189f16f80729fcf7be6f0633) |
| [martin v1](archive/20261213T194449Z/martin.pdf) | [TeX](archive/20261213T194449Z/martin.tex) | `22eef2818b58d79380f505709c80914c99156e3224a79af12e279e8321456f83` | [B28 .ots](archive/20261213T194449Z/martin.pdf.ots) | [980024](https://mempool.space/block/00000000000000000000b86a24760e0f129eb78f6412eec09896ef648f4e797d) |

## Square lattice

- [planar](archive/20261214T084953Z/planar.pdf) — Fluctuations and curvature in planar first-passage percolation. The 133-page version includes the expanded matching and exchange proofs in Sections 24–31 and revised literature credits.
- [useful](archive/20261213T034728Z/useful.pdf) — Qualitative shape regularity for useful laws. Extension of the arguments of Armstrong and Bou-Rabee.
- [corridors](archive/20261213T021053Z/corridors.pdf) — Contact counts and shifts without a curvature hypothesis.
- [scales](archive/20261213T021053Z/scales.pdf) — Shape-dependent upper estimate and quantitative shape regularity.
- [power](archive/20261213T023235Z/power.pdf) — Power bound on the flatness of the shape.
- [intrinsic](archive/20261213T030608Z/intrinsic.pdf) — Two-sided fluctuation scale from a single second difference.
- [regularity](archive/20261213T032255Z/regularity.pdf) — Doubling of the curvature measure and a further improvement in differentiability.
- [microscopic](archive/20261213T040629Z/microscopic.pdf) — Conditional collisions at individual lattice sites.
- [profiles](archive/20261213T042020Z/profiles.pdf) — Tilted strip profiles. The Brownian comparison in Theorem B remains an additional hypothesis.
- [directions](archive/20261213T044444Z/directions.pdf) — Uniform one-third fluctuations on a fixed positive-dimensional set in each arc and cubic averages over supporting normals.
- [crowding](archive/20261213T050134Z/crowding.pdf) — Cost of disjoint paths, a midpoint bound and two-sided coalescence estimates in strips.
- [ties](archive/20261213T052836Z/ties.pdf) — Small intervals for point costs and uniform overlap of near optimizers. The competition application gives a margin for the two different arrival prices.
- [response](archive/20261213T055914Z/response.pdf) — A sufficient two-group estimate for positive Hölder continuous curvature and the one-third scale.
- [portal](archive/20261213T062625Z/portal.pdf) — Conditional moment bounds for locations where two nearly optimal paths approach with disjoint prefixes.
- [layers](archive/20261213T063442Z/layers.pdf) — Uniform motion and endpoint estimates at most scales around every cut site.
- [encounters](archive/20261213T064350Z/encounters.pdf) — A count of close approaches and a near-minimizer estimate at most scales around them.
- [marks](archive/20261213T065129Z/marks.pdf) — Localize the two-group response and reduce it to comparison with the first common cut.
- [channels](archive/20261213T065822Z/channels.pdf) — Prescribing crossing costs along separated curves by local changes of weights.
- [gates](archive/20261213T071420Z/gates.pdf) — Exact matching of arrival and continuation values near two encounters.
- [exchange](archive/20261213T072200Z/exchange.pdf) — Proposed proof of positive curvature and all-direction one-third fluctuations for useful laws with a finite exponential moment.
- [extended](archive/20261213T115242Z/extended.pdf) — 201-page working copy of the lattice manuscript, including the additional results in Sections 32–43. Saved for discussion.
- [peano](archive/20261213T021053Z/peano.pdf) — Two-sided bounds at a point of positive quadratic expansion.
- [support](archive/20261213T021053Z/support.pdf) — Upper bound under a quadratic lower bound on symmetric second differences.
- [aperture](archive/20261213T021053Z/aperture.pdf) — Endpoint penalties and an upper bound under two different one-sided power estimates.
- [lattice](archive/20261213T021053Z/lattice.pdf) — Two-source competition under the earlier curvature hypotheses.
- [outward](archive/20261213T021053Z/outward.pdf) — Lower bound by separation under the earlier curvature hypotheses.

| Draft | Source | SHA-256 of PDF | Receipt | Bitcoin block heights |
|---|---|---|---|---|
| [planar v6](archive/20261214T084953Z/planar.pdf) | [TeX](archive/20261214T084953Z/planar.tex) | `4f4b53107b1dcc95c240fc504569105956f3127543d0c299e4526e73991665d6` | [B35 .ots](archive/20261214T084953Z/planar.pdf.ots) | [980110](https://mempool.space/block/00000000000000000000f0fa75254333efdfe053d40b13e6ebfd148c1b942180) |
| [useful v1](archive/20261213T034728Z/useful.pdf) | [TeX](archive/20261213T034728Z/useful.tex) | `1ec853e1124e3f9b59e85567cfc85ae66ed2971bd4475d9071cafba4165a3b0b` | [B05 .ots](archive/20261213T034728Z/useful.pdf.ots) | [979917](https://mempool.space/block/00000000000000000000a3cd7f11a49ea5a138b9a8bb6b4ae1bac49d83b3e94b) |
| [corridors v2](archive/20261213T021053Z/corridors.pdf) | [TeX](archive/20261213T021053Z/corridors.tex) | `99c148aad649ee2993d181f5a1b80f2932998cab9144711b5837599260008a64` | [B01 .ots](archive/20261213T021053Z/corridors.pdf.ots) | [979904](https://mempool.space/block/000000000000000000014af543ddc0334b0db1891255ded3790f8fa51d972092) · [979907](https://mempool.space/block/000000000000000000003948ca32d19a0493ec310247f00ba8597335b99e750f) |
| [scales v2](archive/20261213T021053Z/scales.pdf) | [TeX](archive/20261213T021053Z/scales.tex) | `9e84be2967f6b045894f350db2ac3ff20fe7124b905569a3a5252231f67d940b` | [B01 .ots](archive/20261213T021053Z/scales.pdf.ots) | [979904](https://mempool.space/block/000000000000000000014af543ddc0334b0db1891255ded3790f8fa51d972092) · [979907](https://mempool.space/block/000000000000000000003948ca32d19a0493ec310247f00ba8597335b99e750f) |
| [power v1](archive/20261213T023235Z/power.pdf) | [TeX](archive/20261213T023235Z/power.tex) | `0ad62ae891799af98ffe72c446ccd2b8a984b93ee998ef20321e76b18117aaa9` | [B02 .ots](archive/20261213T023235Z/power.pdf.ots) | [979910](https://mempool.space/block/000000000000000000012ed933d918e050f2c4af4636f45f72d6555c581bc406) |
| [intrinsic v1](archive/20261213T030608Z/intrinsic.pdf) | [TeX](archive/20261213T030608Z/intrinsic.tex) | `6055bf11ab5de997e344c28a74f59b64c9c0e9e041b030e1d801f04e8d82f00d` | [B03 .ots](archive/20261213T030608Z/intrinsic.pdf.ots) | [979914](https://mempool.space/block/00000000000000000000a8ca0056930bcc8a380ff3190341040504787be881f0) |
| [regularity v1](archive/20261213T032255Z/regularity.pdf) | [TeX](archive/20261213T032255Z/regularity.tex) | `5f12da6b5eb54140320f2cc8e04ce721ac6d7a1b927beed93c989aedfc635194` | [B04 .ots](archive/20261213T032255Z/regularity.pdf.ots) | [979917](https://mempool.space/block/00000000000000000000a3cd7f11a49ea5a138b9a8bb6b4ae1bac49d83b3e94b) |
| [microscopic v1](archive/20261213T040629Z/microscopic.pdf) | [TeX](archive/20261213T040629Z/microscopic.tex) | `a6b41751038f1b893dda96743dae6b142f35f3e323f4117e2f1d5083f86a753f` | [B06 .ots](archive/20261213T040629Z/microscopic.pdf.ots) | [979920](https://mempool.space/block/000000000000000000000838d719aab0da527bc4618d4b63d683e8d7cac99b32) |
| [profiles v1](archive/20261213T042020Z/profiles.pdf) | [TeX](archive/20261213T042020Z/profiles.tex) | `334b4693851a7dc3cad50883bc5cd68224ffd632d7cc3b7a65e2ce82b220520c` | [B07 .ots](archive/20261213T042020Z/profiles.pdf.ots) | [979920](https://mempool.space/block/000000000000000000000838d719aab0da527bc4618d4b63d683e8d7cac99b32) |
| [directions v1](archive/20261213T044444Z/directions.pdf) | [TeX](archive/20261213T044444Z/directions.tex) | `0f4a89e25d8a516a0ac706c47b204ab4cd8b7d896434b1dae9cf50affe99a6f3` | [B09 .ots](archive/20261213T044444Z/directions.pdf.ots) | [979920](https://mempool.space/block/000000000000000000000838d719aab0da527bc4618d4b63d683e8d7cac99b32) |
| [crowding v1](archive/20261213T050134Z/crowding.pdf) | [TeX](archive/20261213T050134Z/crowding.tex) | `179bab3f4e53c17930dab84c1db2c94bedc67953828b1c33b5c842da4b6987da` | [B10 .ots](archive/20261213T050134Z/crowding.pdf.ots) | [979920](https://mempool.space/block/000000000000000000000838d719aab0da527bc4618d4b63d683e8d7cac99b32) |
| [ties v1](archive/20261213T052836Z/ties.pdf) | [TeX](archive/20261213T052836Z/ties.tex) | `cac3bd3afbb95c1a8dbbed35d34e85e6bc28fcd8904be28cdfe2747308915da3` | [B11 .ots](archive/20261213T052836Z/ties.pdf.ots) | [979924](https://mempool.space/block/000000000000000000010a2d43f48b391c67023d129b4ed7b028effa71e24ba1) |
| [response v1](archive/20261213T055914Z/response.pdf) | [TeX](archive/20261213T055914Z/response.tex) | `d8c0be1aafe17633edfe75dd8b7e767eff22e52e8cfbd1d6e7fc89063ac2707c` | [B12 .ots](archive/20261213T055914Z/response.pdf.ots) | [979930](https://mempool.space/block/000000000000000000019bd907a1c61ee8e38a8cdc28bee48bc420d9f4d37003) |
| [portal v1](archive/20261213T062625Z/portal.pdf) | [TeX](archive/20261213T062625Z/portal.tex) | `82ba9580ce576341d840d172f5b2568c4ba46beced273599f5261cd2aa5abf0f` | [B13 .ots](archive/20261213T062625Z/portal.pdf.ots) | [979939](https://mempool.space/block/00000000000000000000ec0b7967197f2ae9aa2165f6e8949e5f3c9808832aa9) |
| [layers v1](archive/20261213T063442Z/layers.pdf) | [TeX](archive/20261213T063442Z/layers.tex) | `2f3994192a1a8288b37a6c47d238f25dcad4d8171992bf2009ddb88ded41b647` | [B14 .ots](archive/20261213T063442Z/layers.pdf.ots) | [979939](https://mempool.space/block/00000000000000000000ec0b7967197f2ae9aa2165f6e8949e5f3c9808832aa9) |
| [encounters v1](archive/20261213T064350Z/encounters.pdf) | [TeX](archive/20261213T064350Z/encounters.tex) | `17863ab6a5bcaad26df56615a2226023ca39aaf2b50b6bde1f0b86149ae9b32a` | [B15 .ots](archive/20261213T064350Z/encounters.pdf.ots) | [979939](https://mempool.space/block/00000000000000000000ec0b7967197f2ae9aa2165f6e8949e5f3c9808832aa9) |
| [marks v1](archive/20261213T065129Z/marks.pdf) | [TeX](archive/20261213T065129Z/marks.tex) | `de9cb1506a5e6c65eef14e7bfc5c9d7ae12f29b2e78a40fa188c2a8686fc9240` | [B16 .ots](archive/20261213T065129Z/marks.pdf.ots) | [979942](https://mempool.space/block/000000000000000000015304a11e150706f32b6f390b3d80be7e5149ecb335b6) |
| [channels v1](archive/20261213T065822Z/channels.pdf) | [TeX](archive/20261213T065822Z/channels.tex) | `34d5c8f643afdf3686ae0c5759b799290d976475ff2bcd6e7b8dbf3740f0d500` | [B17 .ots](archive/20261213T065822Z/channels.pdf.ots) | [979942](https://mempool.space/block/000000000000000000015304a11e150706f32b6f390b3d80be7e5149ecb335b6) |
| [gates v1](archive/20261213T071420Z/gates.pdf) | [TeX](archive/20261213T071420Z/gates.tex) | `d9fa0ffeeb2042f116716c4e9600167bdc14ebf0311bbc123a3473b3db8d59e5` | [B18 .ots](archive/20261213T071420Z/gates.pdf.ots) | [979946](https://mempool.space/block/0000000000000000000173ff1425d1e74fded53e3351b1465b36b9101ee05ecd) |
| [exchange v1](archive/20261213T072200Z/exchange.pdf) | [TeX](archive/20261213T072200Z/exchange.tex) | `e41fab8624ef88dabd881a3e91de467c4bcd0b0d0091e9326f73d3fa4e09ab16` | [B19 .ots](archive/20261213T072200Z/exchange.pdf.ots) | [979946](https://mempool.space/block/0000000000000000000173ff1425d1e74fded53e3351b1465b36b9101ee05ecd) |
| [extended v1](archive/20261213T115242Z/extended.pdf) | [TeX](archive/20261213T115242Z/extended.tex) | `97cbd3b4f4b44bf4b07e9b7ab157aedc95a6cc711e359d7138be6b7ef19654c5` | [B20 .ots](archive/20261213T115242Z/extended.pdf.ots) | [979973](https://mempool.space/block/0000000000000000000154676a720e61560aaeeed6f3fa87bf714940a80625c3) |
| [peano v1](archive/20261213T021053Z/peano.pdf) | [TeX](archive/20261213T021053Z/peano.tex) | `081064efe473b7acd7857daf47eb2ee9cb923fd0e5baebeb9e160f0b48ea555b` | [B01 .ots](archive/20261213T021053Z/peano.pdf.ots) | [979904](https://mempool.space/block/000000000000000000014af543ddc0334b0db1891255ded3790f8fa51d972092) · [979907](https://mempool.space/block/000000000000000000003948ca32d19a0493ec310247f00ba8597335b99e750f) |
| [support v1](archive/20261213T021053Z/support.pdf) | [TeX](archive/20261213T021053Z/support.tex) | `c805b2d2e81dead613e8d9c3a7d36f1d6e3efb14b638279824bf081ca476525a` | [B01 .ots](archive/20261213T021053Z/support.pdf.ots) | [979904](https://mempool.space/block/000000000000000000014af543ddc0334b0db1891255ded3790f8fa51d972092) · [979907](https://mempool.space/block/000000000000000000003948ca32d19a0493ec310247f00ba8597335b99e750f) |
| [aperture v2](archive/20261213T021053Z/aperture.pdf) | [TeX](archive/20261213T021053Z/aperture.tex) | `cc8101507032873ee118c23028e86325e478a3caf4b5950e030c978d5a86095d` | [B01 .ots](archive/20261213T021053Z/aperture.pdf.ots) | [979904](https://mempool.space/block/000000000000000000014af543ddc0334b0db1891255ded3790f8fa51d972092) · [979907](https://mempool.space/block/000000000000000000003948ca32d19a0493ec310247f00ba8597335b99e750f) |
| [lattice v2](archive/20261213T021053Z/lattice.pdf) | [TeX](archive/20261213T021053Z/lattice.tex) | `42cebf8f7f6de4f1284a4bcda4e2a6926eeee693ea059e6494da529ae9627b9e` | [B01 .ots](archive/20261213T021053Z/lattice.pdf.ots) | [979904](https://mempool.space/block/000000000000000000014af543ddc0334b0db1891255ded3790f8fa51d972092) · [979907](https://mempool.space/block/000000000000000000003948ca32d19a0493ec310247f00ba8597335b99e750f) |
| [outward v2](archive/20261213T021053Z/outward.pdf) | [TeX](archive/20261213T021053Z/outward.tex) | `9392fe46ba295347df64c07f01b292d28446f6765099a3f447fdd1a4be576a69` | [B01 .ots](archive/20261213T021053Z/outward.pdf.ots) | [979904](https://mempool.space/block/000000000000000000014af543ddc0334b0db1891255ded3790f8fa51d972092) · [979907](https://mempool.space/block/000000000000000000003948ca32d19a0493ec310247f00ba8597335b99e750f) |

## Earlier approaches to fluctuations and collisions

- [fluctuations](archive/20261213T021053Z/fluctuations.pdf) — Angular errors in the comparison with the two source papers.
- [separation](archive/20261213T021053Z/separation.pdf) — Power decay after resampling. A precursor to the sharper claim in overlap.
- [collision](archive/20261213T021053Z/collision.pdf) — A cut in the directed landscape and an earlier reduction for isotropic FPP.
- [variation](archive/20261213T021053Z/variation.pdf) — Quadratic variation of profile differences. Includes an open correlation estimate.
- [predictions](archive/20261213T021053Z/predictions.pdf) — Two predictions of one crossing. Includes an open comparison.
- [shears](archive/20261213T021053Z/shears.pdf) — Shears and the exponent with an arbitrarily small power loss.

| Draft | Source | SHA-256 of PDF | Receipt | Bitcoin block heights |
|---|---|---|---|---|
| [fluctuations v1](archive/20261213T021053Z/fluctuations.pdf) | [TeX](archive/20261213T021053Z/fluctuations.tex) | `2e6e6ca4d847ec802ff8277e801fc54380930d580bcb39536500aeb6520bf3b6` | [B01 .ots](archive/20261213T021053Z/fluctuations.pdf.ots) | [979904](https://mempool.space/block/000000000000000000014af543ddc0334b0db1891255ded3790f8fa51d972092) · [979907](https://mempool.space/block/000000000000000000003948ca32d19a0493ec310247f00ba8597335b99e750f) |
| [separation v1](archive/20261213T021053Z/separation.pdf) | [TeX](archive/20261213T021053Z/separation.tex) | `02687f6dbe7d2696118e73336a5bcc7a5dc0597029953377181978de36a4239c` | [B01 .ots](archive/20261213T021053Z/separation.pdf.ots) | [979904](https://mempool.space/block/000000000000000000014af543ddc0334b0db1891255ded3790f8fa51d972092) · [979907](https://mempool.space/block/000000000000000000003948ca32d19a0493ec310247f00ba8597335b99e750f) |
| [collision v1](archive/20261213T021053Z/collision.pdf) | [TeX](archive/20261213T021053Z/collision.tex) | `91bdd194a65f990989fa56cec5bc7d0fac1c460f00c58110879bda41c73f6ed6` | [B01 .ots](archive/20261213T021053Z/collision.pdf.ots) | [979904](https://mempool.space/block/000000000000000000014af543ddc0334b0db1891255ded3790f8fa51d972092) · [979907](https://mempool.space/block/000000000000000000003948ca32d19a0493ec310247f00ba8597335b99e750f) |
| [variation v1](archive/20261213T021053Z/variation.pdf) | [TeX](archive/20261213T021053Z/variation.tex) | `7d6452b74d2a30cff8c58e35560ed1054b395bb9cc9f40f1d860a55734e24a57` | [B01 .ots](archive/20261213T021053Z/variation.pdf.ots) | [979904](https://mempool.space/block/000000000000000000014af543ddc0334b0db1891255ded3790f8fa51d972092) · [979907](https://mempool.space/block/000000000000000000003948ca32d19a0493ec310247f00ba8597335b99e750f) |
| [predictions v1](archive/20261213T021053Z/predictions.pdf) | [TeX](archive/20261213T021053Z/predictions.tex) | `758e46cb5cb41d9dcf490e0b11e7c96e9c05c24ae70ada505be616603e18264b` | [B01 .ots](archive/20261213T021053Z/predictions.pdf.ots) | [979904](https://mempool.space/block/000000000000000000014af543ddc0334b0db1891255ded3790f8fa51d972092) · [979907](https://mempool.space/block/000000000000000000003948ca32d19a0493ec310247f00ba8597335b99e750f) |
| [shears v2](archive/20261213T021053Z/shears.pdf) | [TeX](archive/20261213T021053Z/shears.tex) | `ec05bcb33974896b2ab334380cf08dd9ed5d9e9918e8a1c7349d3e7d805ef466` | [B01 .ots](archive/20261213T021053Z/shears.pdf.ots) | [979904](https://mempool.space/block/000000000000000000014af543ddc0334b0db1891255ded3790f8fa51d972092) · [979907](https://mempool.space/block/000000000000000000003948ca32d19a0493ec310247f00ba8597335b99e750f) |

## Poisson points, discounted links and directed Gaussian potentials

- [links](archive/20261213T021053Z/links.pdf) — Flat passage times and short discounted links.
- [euclidean](archive/20261213T021053Z/euclidean.pdf) — Fluctuation bound for the Howard–Newman model with a logarithmic loss.
- [linear](archive/20261213T021053Z/linear.pdf) — Asymptotically linear Euclidean cost.
- [rotations](archive/20261213T021053Z/rotations.pdf) — Rotations and the first common vertex.
- [powers](archive/20261213T021053Z/powers.pdf) — Short steps for Euclidean costs with powers strictly between 3/2 and 2.
- [kicks](archive/20261213T021053Z/kicks.pdf) — Spatial increments for ordered paths in a Gaussian potential.
- [lower](archive/20261213T021053Z/lower.pdf) — Fluctuation lower bound in the directed Gaussian model with a logarithmic loss.
- [contact](archive/20261213T021053Z/contact.pdf) — Curvature at a first encounter in the directed Gaussian model.

| Draft | Source | SHA-256 of PDF | Receipt | Bitcoin block heights |
|---|---|---|---|---|
| [links v1](archive/20261213T021053Z/links.pdf) | [TeX](archive/20261213T021053Z/links.tex) | `e451590ae2929d42c33fc4f253a1911de35feebb8853755456a53007f9f5f981` | [B01 .ots](archive/20261213T021053Z/links.pdf.ots) | [979904](https://mempool.space/block/000000000000000000014af543ddc0334b0db1891255ded3790f8fa51d972092) · [979907](https://mempool.space/block/000000000000000000003948ca32d19a0493ec310247f00ba8597335b99e750f) |
| [euclidean v1](archive/20261213T021053Z/euclidean.pdf) | [TeX](archive/20261213T021053Z/euclidean.tex) | `092ebaf264fbba280dde5a9b9d59d3df677b531f9b9ffedafe48b2d92254603b` | [B01 .ots](archive/20261213T021053Z/euclidean.pdf.ots) | [979904](https://mempool.space/block/000000000000000000014af543ddc0334b0db1891255ded3790f8fa51d972092) · [979907](https://mempool.space/block/000000000000000000003948ca32d19a0493ec310247f00ba8597335b99e750f) |
| [linear v1](archive/20261213T021053Z/linear.pdf) | [TeX](archive/20261213T021053Z/linear.tex) | `94bebe64052475511c36e80669b45e0c7a257c8653d2937c7ac3880519964008` | [B01 .ots](archive/20261213T021053Z/linear.pdf.ots) | [979904](https://mempool.space/block/000000000000000000014af543ddc0334b0db1891255ded3790f8fa51d972092) · [979907](https://mempool.space/block/000000000000000000003948ca32d19a0493ec310247f00ba8597335b99e750f) |
| [rotations v2](archive/20261213T021053Z/rotations.pdf) | [TeX](archive/20261213T021053Z/rotations.tex) | `f930bc9ce6eb984483b7d141d0af25e715f745d82d995a92126be6529429de85` | [B01 .ots](archive/20261213T021053Z/rotations.pdf.ots) | [979904](https://mempool.space/block/000000000000000000014af543ddc0334b0db1891255ded3790f8fa51d972092) · [979907](https://mempool.space/block/000000000000000000003948ca32d19a0493ec310247f00ba8597335b99e750f) |
| [powers v1](archive/20261213T021053Z/powers.pdf) | [TeX](archive/20261213T021053Z/powers.tex) | `ec804a6b7b89511e1cfbc9701f47db4bad9a587e4d8460f02d5db0c831a7eb85` | [B01 .ots](archive/20261213T021053Z/powers.pdf.ots) | [979904](https://mempool.space/block/000000000000000000014af543ddc0334b0db1891255ded3790f8fa51d972092) · [979907](https://mempool.space/block/000000000000000000003948ca32d19a0493ec310247f00ba8597335b99e750f) |
| [kicks v1](archive/20261213T021053Z/kicks.pdf) | [TeX](archive/20261213T021053Z/kicks.tex) | `75919fa19dace54522f0df9bf5b3b041dbedb0f8c31186384b7683de399f5bb5` | [B01 .ots](archive/20261213T021053Z/kicks.pdf.ots) | [979904](https://mempool.space/block/000000000000000000014af543ddc0334b0db1891255ded3790f8fa51d972092) · [979907](https://mempool.space/block/000000000000000000003948ca32d19a0493ec310247f00ba8597335b99e750f) |
| [lower v1](archive/20261213T021053Z/lower.pdf) | [TeX](archive/20261213T021053Z/lower.tex) | `644cb1efe0ee99dc67506237c397323e800dcd5e6857a188c09dcda377d81c75` | [B01 .ots](archive/20261213T021053Z/lower.pdf.ots) | [979904](https://mempool.space/block/000000000000000000014af543ddc0334b0db1891255ded3790f8fa51d972092) · [979907](https://mempool.space/block/000000000000000000003948ca32d19a0493ec310247f00ba8597335b99e750f) |
| [contact v1](archive/20261213T021053Z/contact.pdf) | [TeX](archive/20261213T021053Z/contact.tex) | `faa9e4b0aeb3887e7d977dc6dde4679780f9b296954f6f784de1e3bcd14f76a7` | [B01 .ots](archive/20261213T021053Z/contact.pdf.ots) | [979904](https://mempool.space/block/000000000000000000014af543ddc0334b0db1891255ded3790f8fa51d972092) · [979907](https://mempool.space/block/000000000000000000003948ca32d19a0493ec310247f00ba8597335b99e750f) |

## Earlier versions

The first submission included earlier TeX sources and their original SHA-256 lists in [the prior directory](archive/20261213T021053Z/prior/). Nine original PDF files had been replaced before that submission. They were reproduced from the frozen sources and retained only after exact comparison with those lists. Their original digests are authenticated by the B01 manifest. B08 contains the matching PDF bytes, sources and additional individual receipts. The PDF metadata date is separate from the Bitcoin timestamp.

| Draft | Source | SHA-256 of PDF | Receipt | Bitcoin block heights |
|---|---|---|---|---|
| [aperture v1](archive/20261213T042706Z/aperture-v1.pdf) | [TeX](archive/20261213T042706Z/aperture-v1.tex) | `78603a2ea05773819ae7e3b1cb7543fc403ac42373f057baf86d91d28e50a838` | [B08 .ots](archive/20261213T042706Z/aperture-v1.pdf.ots) | [979920](https://mempool.space/block/000000000000000000000838d719aab0da527bc4618d4b63d683e8d7cac99b32)<br>Digest via [B01](#bitcoin-timestamps) |
| [corridors v1](archive/20261213T042706Z/corridors-v1.pdf) | [TeX](archive/20261213T042706Z/corridors-v1.tex) | `6788d000f0cf26456e3ad6b94258659894bfe43fbc5d35980d65ef5e54e29986` | [B08 .ots](archive/20261213T042706Z/corridors-v1.pdf.ots) | [979920](https://mempool.space/block/000000000000000000000838d719aab0da527bc4618d4b63d683e8d7cac99b32)<br>Digest via [B01](#bitcoin-timestamps) |
| [growth v4](archive/20261213T211224Z/growth.pdf) | [TeX](archive/20261213T211224Z/growth.tex) | `1ebadc03ca8f4b9588c23f7e2ca43936b6387400d09ccf44e5077360585ef1a9` | [B29 .ots](archive/20261213T211224Z/growth.pdf.ots) | [980035](https://mempool.space/block/00000000000000000001bb3c282d29aa7cce91db8200df76287514154516d24c) |
| [growth v3](archive/20261213T144830Z/growth.pdf) | [TeX](archive/20261213T144830Z/growth.tex) | `47906c764ba66af0183f3a880b169a4eedfdc8712cc0ff97dc5f3e9f7e8920ad` | [B23 .ots](archive/20261213T144830Z/growth.pdf.ots) | [979994](https://mempool.space/block/000000000000000000001318a8f0cb1a6f47151f0331bd5a650010067ef80947) |
| [growth v2](archive/20261213T021053Z/growth.pdf) | [TeX](archive/20261213T021053Z/growth.tex) | `b96e56fa481194883635d6ccfb312cf36720edfe58764af897d345d5f09c9131` | [B01 .ots](archive/20261213T021053Z/growth.pdf.ots) | [979904](https://mempool.space/block/000000000000000000014af543ddc0334b0db1891255ded3790f8fa51d972092) · [979907](https://mempool.space/block/000000000000000000003948ca32d19a0493ec310247f00ba8597335b99e750f) |
| [growth v1](archive/20261213T042706Z/growth-v1.pdf) | [TeX](archive/20261213T042706Z/growth-v1.tex) | `f0683a1dd61f205393467e0469ef64e6dd4bd02aeaf5771ce43381b1966b8968` | [B08 .ots](archive/20261213T042706Z/growth-v1.pdf.ots) | [979920](https://mempool.space/block/000000000000000000000838d719aab0da527bc4618d4b63d683e8d7cac99b32)<br>Digest via [B01](#bitcoin-timestamps) |
| [landscape v3](archive/20261213T213243Z/landscape.pdf) | [TeX](archive/20261213T213243Z/landscape.tex) | `65afdd37ce625b0e112302d891b3a807e93bb3b1783c940cf124863f21f76727` | [B33 .ots](archive/20261213T213243Z/landscape.pdf.ots) | [980039](https://mempool.space/block/000000000000000000018027c3bbdca1ace2430c5cdb2f7d893c5648a399c139) |
| [landscape v2](archive/20261213T211230Z/landscape.pdf) | [TeX](archive/20261213T211230Z/landscape.tex) | `7536d8d9cf52c6f0ffe8eace9c77431daa4362ead2e77faf43309e6c2c37260a` | [B31 .ots](archive/20261213T211230Z/landscape.pdf.ots) | [980035](https://mempool.space/block/00000000000000000001bb3c282d29aa7cce91db8200df76287514154516d24c) |
| [landscape v1](archive/20261213T175129Z/landscape.pdf) | [TeX](archive/20261213T175129Z/landscape.tex) | `fa9eeb49ff2c9f8474657f5115cb0d294459c130bd689f3d9f2952956855961c` | [B25 .ots](archive/20261213T175129Z/landscape.pdf.ots) | [980006](https://mempool.space/block/00000000000000000000ce6b319a841b0c6c6708173f5115312f760eb935d737) · [980007](https://mempool.space/block/000000000000000000003f8306455c1754f089236ea1edf202e02a73475245fc) |
| [lattice v1](archive/20261213T042706Z/lattice-v1.pdf) | [TeX](archive/20261213T042706Z/lattice-v1.tex) | `736fc10dfb8d0e2650eafb1b5bfa70c814caff9d8bda4269e8732d7d9bddc440` | [B08 .ots](archive/20261213T042706Z/lattice-v1.pdf.ots) | [979920](https://mempool.space/block/000000000000000000000838d719aab0da527bc4618d4b63d683e8d7cac99b32)<br>Digest via [B01](#bitcoin-timestamps) |
| [outward v1](archive/20261213T042706Z/outward-v1.pdf) | [TeX](archive/20261213T042706Z/outward-v1.tex) | `561a7f39dc8d416645dfeb74afca662caf8c0965a6ece7a4c819974be19458ab` | [B08 .ots](archive/20261213T042706Z/outward-v1.pdf.ots) | [979920](https://mempool.space/block/000000000000000000000838d719aab0da527bc4618d4b63d683e8d7cac99b32)<br>Digest via [B01](#bitcoin-timestamps) |
| [planar v5](archive/20261213T213238Z/planar.pdf) | [TeX](archive/20261213T213238Z/planar.tex) | `4881738485b1a45ef327ecb5519b23b5acea4247dc41014d52af00c85b715a09` | [B32 .ots](archive/20261213T213238Z/planar.pdf.ots) | [980039](https://mempool.space/block/000000000000000000018027c3bbdca1ace2430c5cdb2f7d893c5648a399c139) |
| [planar v4](archive/20261213T211228Z/planar.pdf) | [TeX](archive/20261213T211228Z/planar.tex) | `89ed46f1e298b00bc44d802d030ee3865c5a71d3e1604c462ef07d4ed08f099d` | [B30 .ots](archive/20261213T211228Z/planar.pdf.ots) | [980035](https://mempool.space/block/00000000000000000001bb3c282d29aa7cce91db8200df76287514154516d24c) |
| [planar v3](archive/20261213T145302Z/planar.pdf) | [TeX](archive/20261213T145302Z/planar.tex) | `6d5fd0f120996524cd9002a6b80b86eb32b7694d6264949584b9e3b9dc49da5d` | [B24 .ots](archive/20261213T145302Z/planar.pdf.ots) | [979994](https://mempool.space/block/000000000000000000001318a8f0cb1a6f47151f0331bd5a650010067ef80947) |
| [planar v2](archive/20261213T142141Z/planar.pdf) | [TeX](archive/20261213T142141Z/planar.tex) | `f259c6e6ec1e7d62f0666f1b29657b210fb78235dddf3f97162d77808c0bf4e0` | [B22 .ots](archive/20261213T142141Z/planar.pdf.ots) | [979989](https://mempool.space/block/000000000000000000007bca3f111826ec8079506c1e31561d3469f6fac2e795) |
| [planar v1](archive/20261213T124127Z/planar.pdf) | [TeX](archive/20261213T124127Z/planar.tex) | `19b5d74eb0510ce447a8ffaa31ab1bf6dd58c2aaf6c1787b6e3dfe5dca9938ca` | [B21 .ots](archive/20261213T124127Z/planar.pdf.ots) | [979977](https://mempool.space/block/0000000000000000000129978fe48e6153d1829b2468258b65ad4739bf15ac43) |
| [rotations v1](archive/20261213T042706Z/rotations-v1.pdf) | [TeX](archive/20261213T042706Z/rotations-v1.tex) | `40080c6e37c2a1ac7e6dddd0d4e6b4c70395fa2afee1d878361a5f3aebbda465` | [B08 .ots](archive/20261213T042706Z/rotations-v1.pdf.ots) | [979920](https://mempool.space/block/000000000000000000000838d719aab0da527bc4618d4b63d683e8d7cac99b32)<br>Digest via [B01](#bitcoin-timestamps) |
| [scales v1](archive/20261213T042706Z/scales-v1.pdf) | [TeX](archive/20261213T042706Z/scales-v1.tex) | `33ae7a962d959f1625dccf859e70ad19f786b084f62516c2bda6b6d56b660b93` | [B08 .ots](archive/20261213T042706Z/scales-v1.pdf.ots) | [979920](https://mempool.space/block/000000000000000000000838d719aab0da527bc4618d4b63d683e8d7cac99b32)<br>Digest via [B01](#bitcoin-timestamps) |
| [separating v1](archive/20261213T042706Z/separating-v1.pdf) | [TeX](archive/20261213T042706Z/separating-v1.tex) | `4f7dfb7f3fc8be4f982b177c7b5384abda8ac4954493a72cba8005fc8a2e66df` | [B08 .ots](archive/20261213T042706Z/separating-v1.pdf.ots) | [979920](https://mempool.space/block/000000000000000000000838d719aab0da527bc4618d4b63d683e8d7cac99b32)<br>Digest via [B01](#bitcoin-timestamps) |
| [shears v1](archive/20261213T042706Z/shears-v1.pdf) | [TeX](archive/20261213T042706Z/shears-v1.tex) | `739a4d55d852e0fea85e20c457e8e28a563bb10f27d6c2dcbceccf248ecc7d93` | [B08 .ots](archive/20261213T042706Z/shears-v1.pdf.ots) | [979920](https://mempool.space/block/000000000000000000000838d719aab0da527bc4618d4b63d683e8d7cac99b32)<br>Digest via [B01](#bitcoin-timestamps) |

## Bitcoin timestamps

Submissions used [OpenTimestamps](https://opentimestamps.org/). Only blinded commitments went to the calendars. The first column identifies the receipt batch. Local submission times are recorded in UTC. The block times below come from the Bitcoin headers. A pending receipt does not yet supply a confirmed Bitcoin timestamp.

| Batch | Submitted in UTC | PDF, TeX and manifest proofs checked against Bitcoin | SHA-256 list and receipt | Block heights for manifest |
|---|---|---|---|---|
| [B01](archive/20261213T021053Z/) | 2026-12-13 02:10:53 | [49 / 49](archive/20261213T021053Z/report.json) | [List](archive/20261213T021053Z/SHA256SUMS) · [.ots](archive/20261213T021053Z/SHA256SUMS.ots) | [979904](https://mempool.space/block/000000000000000000014af543ddc0334b0db1891255ded3790f8fa51d972092) · [979907](https://mempool.space/block/000000000000000000003948ca32d19a0493ec310247f00ba8597335b99e750f) |
| [B02](archive/20261213T023235Z/) | 2026-12-13 02:32:35 | [3 / 3](archive/20261213T023235Z/report.json) | [List](archive/20261213T023235Z/SHA256SUMS) · [.ots](archive/20261213T023235Z/SHA256SUMS.ots) | [979910](https://mempool.space/block/000000000000000000012ed933d918e050f2c4af4636f45f72d6555c581bc406) |
| [B03](archive/20261213T030608Z/) | 2026-12-13 03:06:08 | [3 / 3](archive/20261213T030608Z/report.json) | [List](archive/20261213T030608Z/SHA256SUMS) · [.ots](archive/20261213T030608Z/SHA256SUMS.ots) | [979914](https://mempool.space/block/00000000000000000000a8ca0056930bcc8a380ff3190341040504787be881f0) |
| [B04](archive/20261213T032255Z/) | 2026-12-13 03:22:55 | [3 / 3](archive/20261213T032255Z/report.json) | [List](archive/20261213T032255Z/SHA256SUMS) · [.ots](archive/20261213T032255Z/SHA256SUMS.ots) | [979917](https://mempool.space/block/00000000000000000000a3cd7f11a49ea5a138b9a8bb6b4ae1bac49d83b3e94b) |
| [B05](archive/20261213T034728Z/) | 2026-12-13 03:47:28 | [3 / 3](archive/20261213T034728Z/report.json) | [List](archive/20261213T034728Z/SHA256SUMS) · [.ots](archive/20261213T034728Z/SHA256SUMS.ots) | [979917](https://mempool.space/block/00000000000000000000a3cd7f11a49ea5a138b9a8bb6b4ae1bac49d83b3e94b) |
| [B06](archive/20261213T040629Z/) | 2026-12-13 04:06:29 | [3 / 3](archive/20261213T040629Z/report.json) | [List](archive/20261213T040629Z/SHA256SUMS) · [.ots](archive/20261213T040629Z/SHA256SUMS.ots) | [979920](https://mempool.space/block/000000000000000000000838d719aab0da527bc4618d4b63d683e8d7cac99b32) |
| [B07](archive/20261213T042020Z/) | 2026-12-13 04:20:20 | [3 / 3](archive/20261213T042020Z/report.json) | [List](archive/20261213T042020Z/SHA256SUMS) · [.ots](archive/20261213T042020Z/SHA256SUMS.ots) | [979920](https://mempool.space/block/000000000000000000000838d719aab0da527bc4618d4b63d683e8d7cac99b32) |
| [B08](archive/20261213T042706Z/) | 2026-12-13 04:27:06 | [19 / 19](archive/20261213T042706Z/report.json) | [List](archive/20261213T042706Z/SHA256SUMS) · [.ots](archive/20261213T042706Z/SHA256SUMS.ots) | [979920](https://mempool.space/block/000000000000000000000838d719aab0da527bc4618d4b63d683e8d7cac99b32) |
| [B09](archive/20261213T044444Z/) | 2026-12-13 04:44:44 | [3 / 3](archive/20261213T044444Z/report.json) | [List](archive/20261213T044444Z/SHA256SUMS) · [.ots](archive/20261213T044444Z/SHA256SUMS.ots) | [979920](https://mempool.space/block/000000000000000000000838d719aab0da527bc4618d4b63d683e8d7cac99b32) |
| [B10](archive/20261213T050134Z/) | 2026-12-13 05:01:34 | [3 / 3](archive/20261213T050134Z/report.json) | [List](archive/20261213T050134Z/SHA256SUMS) · [.ots](archive/20261213T050134Z/SHA256SUMS.ots) | [979920](https://mempool.space/block/000000000000000000000838d719aab0da527bc4618d4b63d683e8d7cac99b32) |
| [B11](archive/20261213T052836Z/) | 2026-12-13 05:28:36 | [3 / 3](archive/20261213T052836Z/report.json) | [List](archive/20261213T052836Z/SHA256SUMS) · [.ots](archive/20261213T052836Z/SHA256SUMS.ots) | [979924](https://mempool.space/block/000000000000000000010a2d43f48b391c67023d129b4ed7b028effa71e24ba1) |
| [B12](archive/20261213T055914Z/) | 2026-12-13 05:59:14 | [3 / 3](archive/20261213T055914Z/report.json) | [List](archive/20261213T055914Z/SHA256SUMS) · [.ots](archive/20261213T055914Z/SHA256SUMS.ots) | [979930](https://mempool.space/block/000000000000000000019bd907a1c61ee8e38a8cdc28bee48bc420d9f4d37003) |
| [B13](archive/20261213T062625Z/) | 2026-12-13 06:26:25 | [3 / 3](archive/20261213T062625Z/report.json) | [List](archive/20261213T062625Z/SHA256SUMS) · [.ots](archive/20261213T062625Z/SHA256SUMS.ots) | [979939](https://mempool.space/block/00000000000000000000ec0b7967197f2ae9aa2165f6e8949e5f3c9808832aa9) |
| [B14](archive/20261213T063442Z/) | 2026-12-13 06:34:42 | [3 / 3](archive/20261213T063442Z/report.json) | [List](archive/20261213T063442Z/SHA256SUMS) · [.ots](archive/20261213T063442Z/SHA256SUMS.ots) | [979939](https://mempool.space/block/00000000000000000000ec0b7967197f2ae9aa2165f6e8949e5f3c9808832aa9) |
| [B15](archive/20261213T064350Z/) | 2026-12-13 06:43:50 | [3 / 3](archive/20261213T064350Z/report.json) | [List](archive/20261213T064350Z/SHA256SUMS) · [.ots](archive/20261213T064350Z/SHA256SUMS.ots) | [979939](https://mempool.space/block/00000000000000000000ec0b7967197f2ae9aa2165f6e8949e5f3c9808832aa9) |
| [B16](archive/20261213T065129Z/) | 2026-12-13 06:51:29 | [3 / 3](archive/20261213T065129Z/report.json) | [List](archive/20261213T065129Z/SHA256SUMS) · [.ots](archive/20261213T065129Z/SHA256SUMS.ots) | [979942](https://mempool.space/block/000000000000000000015304a11e150706f32b6f390b3d80be7e5149ecb335b6) |
| [B17](archive/20261213T065822Z/) | 2026-12-13 06:58:22 | [3 / 3](archive/20261213T065822Z/report.json) | [List](archive/20261213T065822Z/SHA256SUMS) · [.ots](archive/20261213T065822Z/SHA256SUMS.ots) | [979942](https://mempool.space/block/000000000000000000015304a11e150706f32b6f390b3d80be7e5149ecb335b6) |
| [B18](archive/20261213T071420Z/) | 2026-12-13 07:14:20 | [3 / 3](archive/20261213T071420Z/report.json) | [List](archive/20261213T071420Z/SHA256SUMS) · [.ots](archive/20261213T071420Z/SHA256SUMS.ots) | [979946](https://mempool.space/block/0000000000000000000173ff1425d1e74fded53e3351b1465b36b9101ee05ecd) |
| [B19](archive/20261213T072200Z/) | 2026-12-13 07:22:00 | [3 / 3](archive/20261213T072200Z/report.json) | [List](archive/20261213T072200Z/SHA256SUMS) · [.ots](archive/20261213T072200Z/SHA256SUMS.ots) | [979946](https://mempool.space/block/0000000000000000000173ff1425d1e74fded53e3351b1465b36b9101ee05ecd) |
| [B20](archive/20261213T115242Z/) | 2026-12-13 11:52:42 | [3 / 3](archive/20261213T115242Z/report.json) | [List](archive/20261213T115242Z/SHA256SUMS) · [.ots](archive/20261213T115242Z/SHA256SUMS.ots) | [979973](https://mempool.space/block/0000000000000000000154676a720e61560aaeeed6f3fa87bf714940a80625c3) |
| [B21](archive/20261213T124127Z/) | 2026-12-13 12:41:27 | [3 / 3](archive/20261213T124127Z/report.json) | [List](archive/20261213T124127Z/SHA256SUMS) · [.ots](archive/20261213T124127Z/SHA256SUMS.ots) | [979977](https://mempool.space/block/0000000000000000000129978fe48e6153d1829b2468258b65ad4739bf15ac43) |
| [B22](archive/20261213T142141Z/) | 2026-12-13 14:21:41 | [3 / 3](archive/20261213T142141Z/report.json) | [List](archive/20261213T142141Z/SHA256SUMS) · [.ots](archive/20261213T142141Z/SHA256SUMS.ots) | [979989](https://mempool.space/block/000000000000000000007bca3f111826ec8079506c1e31561d3469f6fac2e795) |
| [B23](archive/20261213T144830Z/) | 2026-12-13 14:48:30 | [3 / 3](archive/20261213T144830Z/report.json) | [List](archive/20261213T144830Z/SHA256SUMS) · [.ots](archive/20261213T144830Z/SHA256SUMS.ots) | [979994](https://mempool.space/block/000000000000000000001318a8f0cb1a6f47151f0331bd5a650010067ef80947) |
| [B24](archive/20261213T145302Z/) | 2026-12-13 14:53:02 | [3 / 3](archive/20261213T145302Z/report.json) | [List](archive/20261213T145302Z/SHA256SUMS) · [.ots](archive/20261213T145302Z/SHA256SUMS.ots) | [979994](https://mempool.space/block/000000000000000000001318a8f0cb1a6f47151f0331bd5a650010067ef80947) |
| [B25](archive/20261213T175129Z/) | 2026-12-13 17:51:29 | [3 / 3](archive/20261213T175129Z/report.json) | [List](archive/20261213T175129Z/SHA256SUMS) · [.ots](archive/20261213T175129Z/SHA256SUMS.ots) | [980006](https://mempool.space/block/00000000000000000000ce6b319a841b0c6c6708173f5115312f760eb935d737) · [980007](https://mempool.space/block/000000000000000000003f8306455c1754f089236ea1edf202e02a73475245fc) |
| [B26](archive/20261213T182331Z/) | 2026-12-13 18:23:31 | [3 / 3](archive/20261213T182331Z/report.json) | [List](archive/20261213T182331Z/SHA256SUMS) · [.ots](archive/20261213T182331Z/SHA256SUMS.ots) | [980011](https://mempool.space/block/00000000000000000000afddff2dfb2c86f1a8ee80146bdbbabadb4dc8df75a5) · [980012](https://mempool.space/block/000000000000000000015f6a7d81808b843507bdb623c040af2caa16876be5c7) |
| [B27](archive/20261213T190401Z/) | 2026-12-13 19:04:01 | [3 / 3](archive/20261213T190401Z/report.json) | [List](archive/20261213T190401Z/SHA256SUMS) · [.ots](archive/20261213T190401Z/SHA256SUMS.ots) | [980018](https://mempool.space/block/000000000000000000017ff5ba10892a515ad971189f16f80729fcf7be6f0633) |
| [B28](archive/20261213T194449Z/) | 2026-12-13 19:44:49 | [3 / 3](archive/20261213T194449Z/report.json) | [List](archive/20261213T194449Z/SHA256SUMS) · [.ots](archive/20261213T194449Z/SHA256SUMS.ots) | [980024](https://mempool.space/block/00000000000000000000b86a24760e0f129eb78f6412eec09896ef648f4e797d) |
| [B29](archive/20261213T211224Z/) | 2026-12-13 21:12:24 | [3 / 3](archive/20261213T211224Z/report.json) | [List](archive/20261213T211224Z/SHA256SUMS) · [.ots](archive/20261213T211224Z/SHA256SUMS.ots) | [980035](https://mempool.space/block/00000000000000000001bb3c282d29aa7cce91db8200df76287514154516d24c) |
| [B30](archive/20261213T211228Z/) | 2026-12-13 21:12:28 | [3 / 3](archive/20261213T211228Z/report.json) | [List](archive/20261213T211228Z/SHA256SUMS) · [.ots](archive/20261213T211228Z/SHA256SUMS.ots) | [980035](https://mempool.space/block/00000000000000000001bb3c282d29aa7cce91db8200df76287514154516d24c) |
| [B31](archive/20261213T211230Z/) | 2026-12-13 21:12:30 | [3 / 3](archive/20261213T211230Z/report.json) | [List](archive/20261213T211230Z/SHA256SUMS) · [.ots](archive/20261213T211230Z/SHA256SUMS.ots) | [980035](https://mempool.space/block/00000000000000000001bb3c282d29aa7cce91db8200df76287514154516d24c) |
| [B32](archive/20261213T213238Z/) | 2026-12-13 21:32:38 | [3 / 3](archive/20261213T213238Z/report.json) | [List](archive/20261213T213238Z/SHA256SUMS) · [.ots](archive/20261213T213238Z/SHA256SUMS.ots) | [980039](https://mempool.space/block/000000000000000000018027c3bbdca1ace2430c5cdb2f7d893c5648a399c139) |
| [B33](archive/20261213T213243Z/) | 2026-12-13 21:32:43 | [3 / 3](archive/20261213T213243Z/report.json) | [List](archive/20261213T213243Z/SHA256SUMS) · [.ots](archive/20261213T213243Z/SHA256SUMS.ots) | [980039](https://mempool.space/block/000000000000000000018027c3bbdca1ace2430c5cdb2f7d893c5648a399c139) |
| [B34](archive/20261214T084948Z/) | 2026-12-14 08:49:48 | [3 / 3](archive/20261214T084948Z/report.json) | [List](archive/20261214T084948Z/SHA256SUMS) · [.ots](archive/20261214T084948Z/SHA256SUMS.ots) | [980110](https://mempool.space/block/00000000000000000000f0fa75254333efdfe053d40b13e6ebfd148c1b942180) |
| [B35](archive/20261214T084953Z/) | 2026-12-14 08:49:53 | [3 / 3](archive/20261214T084953Z/report.json) | [List](archive/20261214T084953Z/SHA256SUMS) · [.ots](archive/20261214T084953Z/SHA256SUMS.ots) | [980110](https://mempool.space/block/00000000000000000000f0fa75254333efdfe053d40b13e6ebfd148c1b942180) |
| [B36](archive/20261214T084954Z/) | 2026-12-14 08:49:54 | [3 / 3](archive/20261214T084954Z/report.json) | [List](archive/20261214T084954Z/SHA256SUMS) · [.ots](archive/20261214T084954Z/SHA256SUMS.ots) | [980110](https://mempool.space/block/00000000000000000000f0fa75254333efdfe053d40b13e6ebfd148c1b942180) |

| Height | Block header time in UTC | Bitcoin block hash |
|---|---|---|
| [979904](https://mempool.space/block/000000000000000000014af543ddc0334b0db1891255ded3790f8fa51d972092) | 2026-12-13 02:19:23 | `000000000000000000014af543ddc0334b0db1891255ded3790f8fa51d972092` |
| [979907](https://mempool.space/block/000000000000000000003948ca32d19a0493ec310247f00ba8597335b99e750f) | 2026-12-13 02:28:59 | `000000000000000000003948ca32d19a0493ec310247f00ba8597335b99e750f` |
| [979910](https://mempool.space/block/000000000000000000012ed933d918e050f2c4af4636f45f72d6555c581bc406) | 2026-12-13 02:37:45 | `000000000000000000012ed933d918e050f2c4af4636f45f72d6555c581bc406` |
| [979914](https://mempool.space/block/00000000000000000000a8ca0056930bcc8a380ff3190341040504787be881f0) | 2026-12-13 03:11:24 | `00000000000000000000a8ca0056930bcc8a380ff3190341040504787be881f0` |
| [979917](https://mempool.space/block/00000000000000000000a3cd7f11a49ea5a138b9a8bb6b4ae1bac49d83b3e94b) | 2026-12-13 04:06:30 | `00000000000000000000a3cd7f11a49ea5a138b9a8bb6b4ae1bac49d83b3e94b` |
| [979920](https://mempool.space/block/000000000000000000000838d719aab0da527bc4618d4b63d683e8d7cac99b32) | 2026-12-13 05:08:39 | `000000000000000000000838d719aab0da527bc4618d4b63d683e8d7cac99b32` |
| [979924](https://mempool.space/block/000000000000000000010a2d43f48b391c67023d129b4ed7b028effa71e24ba1) | 2026-12-13 05:35:20 | `000000000000000000010a2d43f48b391c67023d129b4ed7b028effa71e24ba1` |
| [979930](https://mempool.space/block/000000000000000000019bd907a1c61ee8e38a8cdc28bee48bc420d9f4d37003) | 2026-12-13 06:02:27 | `000000000000000000019bd907a1c61ee8e38a8cdc28bee48bc420d9f4d37003` |
| [979939](https://mempool.space/block/00000000000000000000ec0b7967197f2ae9aa2165f6e8949e5f3c9808832aa9) | 2026-12-13 06:52:55 | `00000000000000000000ec0b7967197f2ae9aa2165f6e8949e5f3c9808832aa9` |
| [979942](https://mempool.space/block/000000000000000000015304a11e150706f32b6f390b3d80be7e5149ecb335b6) | 2026-12-13 07:26:00 | `000000000000000000015304a11e150706f32b6f390b3d80be7e5149ecb335b6` |
| [979946](https://mempool.space/block/0000000000000000000173ff1425d1e74fded53e3351b1465b36b9101ee05ecd) | 2026-12-13 07:43:19 | `0000000000000000000173ff1425d1e74fded53e3351b1465b36b9101ee05ecd` |
| [979973](https://mempool.space/block/0000000000000000000154676a720e61560aaeeed6f3fa87bf714940a80625c3) | 2026-12-13 12:04:07 | `0000000000000000000154676a720e61560aaeeed6f3fa87bf714940a80625c3` |
| [979977](https://mempool.space/block/0000000000000000000129978fe48e6153d1829b2468258b65ad4739bf15ac43) | 2026-12-13 12:48:04 | `0000000000000000000129978fe48e6153d1829b2468258b65ad4739bf15ac43` |
| [979989](https://mempool.space/block/000000000000000000007bca3f111826ec8079506c1e31561d3469f6fac2e795) | 2026-12-13 14:39:29 | `000000000000000000007bca3f111826ec8079506c1e31561d3469f6fac2e795` |
| [979994](https://mempool.space/block/000000000000000000001318a8f0cb1a6f47151f0331bd5a650010067ef80947) | 2026-12-13 15:09:07 | `000000000000000000001318a8f0cb1a6f47151f0331bd5a650010067ef80947` |
| [980006](https://mempool.space/block/00000000000000000000ce6b319a841b0c6c6708173f5115312f760eb935d737) | 2026-12-13 17:58:02 | `00000000000000000000ce6b319a841b0c6c6708173f5115312f760eb935d737` |
| [980007](https://mempool.space/block/000000000000000000003f8306455c1754f089236ea1edf202e02a73475245fc) | 2026-12-13 18:02:57 | `000000000000000000003f8306455c1754f089236ea1edf202e02a73475245fc` |
| [980011](https://mempool.space/block/00000000000000000000afddff2dfb2c86f1a8ee80146bdbbabadb4dc8df75a5) | 2026-12-13 18:40:10 | `00000000000000000000afddff2dfb2c86f1a8ee80146bdbbabadb4dc8df75a5` |
| [980012](https://mempool.space/block/000000000000000000015f6a7d81808b843507bdb623c040af2caa16876be5c7) | 2026-12-13 18:44:29 | `000000000000000000015f6a7d81808b843507bdb623c040af2caa16876be5c7` |
| [980018](https://mempool.space/block/000000000000000000017ff5ba10892a515ad971189f16f80729fcf7be6f0633) | 2026-12-13 19:23:55 | `000000000000000000017ff5ba10892a515ad971189f16f80729fcf7be6f0633` |
| [980024](https://mempool.space/block/00000000000000000000b86a24760e0f129eb78f6412eec09896ef648f4e797d) | 2026-12-13 20:05:32 | `00000000000000000000b86a24760e0f129eb78f6412eec09896ef648f4e797d` |
| [980035](https://mempool.space/block/00000000000000000001bb3c282d29aa7cce91db8200df76287514154516d24c) | 2026-12-13 21:24:07 | `00000000000000000001bb3c282d29aa7cce91db8200df76287514154516d24c` |
| [980039](https://mempool.space/block/000000000000000000018027c3bbdca1ace2430c5cdb2f7d893c5648a399c139) | 2026-12-13 21:54:36 | `000000000000000000018027c3bbdca1ace2430c5cdb2f7d893c5648a399c139` |
| [980110](https://mempool.space/block/00000000000000000000f0fa75254333efdfe053d40b13e6ebfd148c1b942180) | 2026-12-14 09:07:40 | `00000000000000000000f0fa75254333efdfe053d40b13e6ebfd148c1b942180` |

For each confirmed receipt the local check recomputed SHA-256, replayed the OpenTimestamps operations, and checked the Merkle root, header hash and proof of work. The height and header were compared with [Blockstream](https://blockstream.info/) and [mempool.space](https://mempool.space/). This check relies on the services for chain membership. No local full node was used.

## Verification

From this directory, check the frozen files with standard utilities. The root list includes the archived documents, their receipt files, the batch manifests, the reports and the index.

```sh
sha256sum --check SHA256SUMS
python3 verify.py
```

The second command checks the index, covers all archived PDFs and TeX sources, and validates header hashes and proof of work offline. To replay the receipts as well, run `python3 verify.py --receipts` in a Python environment containing [opentimestamps-client](https://github.com/opentimestamps/opentimestamps-client). To validate a confirmed receipt against the Bitcoin chain independently, use `ots verify` with your own synchronized Bitcoin Core node. For example,

```sh
ots verify archive/20261213T021053Z/growth.pdf.ots
```

Keep the original bytes for verification. A fresh LaTeX build can have a different hash due to embedded metadata. A paper revision receives its own archive entry. The root index and receipt files can be updated as calendar proofs mature.

### Rebuilding Growth v5, Planar v6 and Landscape v4

Copy the TeX files from [Growth v5](archive/20261214T084948Z/growth.tex), [Planar v6](archive/20261214T084953Z/planar.tex) and [Landscape v4](archive/20261214T084954Z/landscape.tex) into a clean directory, keeping the filenames. All three builds use the same PDF creation time.

```sh
export TZ=UTC SOURCE_DATE_EPOCH=1797238160
latexmk -pdf growth.tex
latexmk -pdf planar.tex
latexmk -pdf landscape.tex
sha256sum growth.pdf planar.pdf landscape.pdf
```

The PDFs matched byte for byte in two clean builds with latexmk 4.76 and pdfTeX 1.40.22 (TeX Live 2022/dev/Debian). The Planar bibliography records the Growth PDF digest. Landscape records the Planar PDF digest.

### Rebuilding Planar v5 and Landscape v3

In a clean directory, copy in the TeX files from [B32](archive/20261213T213238Z/) and [B33](archive/20261213T213243Z/). Both PDFs were built twice with identical digests, using latexmk 4.76 and pdfTeX 1.40.22 (TeX Live 2022/dev/Debian).

```sh
export TZ=UTC SOURCE_DATE_EPOCH=1797197536
latexmk -pdf planar.tex
latexmk -pdf landscape.tex
sha256sum planar.pdf landscape.pdf
```

The Growth v4 build uses the earlier epoch below. Planar v5 records the same Growth digest as v4. The only change in Landscape v3 is the bibliographic entry for Planar.

### Rebuilding Planar v4, Growth v4 and Landscape v2

In a clean directory, copy the three TeX files from [B30](archive/20261213T211228Z/), [B29](archive/20261213T211224Z/) and [B31](archive/20261213T211230Z/). Keep their filenames. The commands below reproduce the PDF creation times.

```sh
export TZ=UTC SOURCE_DATE_EPOCH=1797196304
latexmk -pdf growth.tex
latexmk -pdf planar.tex
latexmk -pdf landscape.tex
sha256sum growth.pdf planar.pdf landscape.pdf
```

All three PDFs matched byte for byte in two clean builds with latexmk 4.76 and pdfTeX 1.40.22 (TeX Live 2022/dev/Debian). The Planar bibliography records the Growth PDF digest. Landscape records the Planar PDF digest.

### Rebuilding Planar v3, Growth v3, Landscape v1, Boundary v1, Mean v1 and Martin v1

Each TeX file contains all figures and references. In a clean directory, copy in the six TeX files from [B24](archive/20261213T145302Z/), [B23](archive/20261213T144830Z/), [B25](archive/20261213T175129Z/), [B26](archive/20261213T182331Z/), [B27](archive/20261213T190401Z/) and [B28](archive/20261213T194449Z/). These settings reproduce the original PDF creation times.

```sh
SOURCE_DATE_EPOCH=1797173549 latexmk -pdf planar.tex
SOURCE_DATE_EPOCH=1797173302 latexmk -pdf growth.tex
SOURCE_DATE_EPOCH=1797184258 latexmk -pdf landscape.tex
SOURCE_DATE_EPOCH=1797186187 latexmk -pdf boundary.tex
SOURCE_DATE_EPOCH=1797188599 latexmk -pdf mean.tex
SOURCE_DATE_EPOCH=1797190900 latexmk -pdf martin.tex
sha256sum planar.pdf growth.pdf landscape.pdf boundary.pdf mean.pdf martin.pdf
```

All six PDFs rebuilt byte for byte with latexmk 4.76 and pdfTeX 1.40.22 (TeX Live 2022/dev/Debian). Other TeX packages or fonts may change the output. The timestamps above apply to the archived bytes.
