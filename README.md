# Fluctuations and curvature in planar first-passage percolation: a Lean formalization

This repository holds Lean 4 / Mathlib proofs of fluctuation and curvature estimates for planar first-passage
percolation, together with the research papers they formalize. It builds on the
[FPP-variance](https://github.com/nitromannitol/FPP-variance) library of Armstrong and Bou-Rabee.

> **Session transcript.** All mathematical results here were obtained by Astra 6.3 in one AI research session on
> December 12–13, 2026. The complete transcript of that session (every message, reasoning summary and tool call) is
> published in [`transcript/`](transcript/README.md).

## Main results

**1. Rotation-invariant continuum model: proved in Lean.** A planar random metric is defined by integrating a density that is bounded
above and away from zero and is a local function of Gaussian white noise or Poisson noise, equivariant under
translations and rotations (Assumption A of Armstrong and Bou-Rabee). The passage time $T_s$ over distance $s$
satisfies

$$\mathbb{E}\exp\Big[\Big(\frac{|T_s-\mu s|}{C\,s^{1/3}}\Big)^{3/2}\Big]\le 2 \quad (s\ge 1), \qquad\text{in particular}\qquad \mathrm{Var}\,T_s\le C\,s^{2/3}.$$

The bound includes the error in the mean. All four root theorems (tail and variance bounds, for white noise and for
Poisson noise) are proved in Lean, on `main`.

**2. The square lattice: proved in Lean.** This is first-passage percolation on $\mathbb{Z}^2$ with i.i.d. edge weights. The weights have a
finite exponential moment, and their law is *useful*: the mass at the minimum weight is below the bond percolation
threshold $1/2$ if the minimum is $0$, and below the oriented percolation threshold $\vec p_c$ otherwise. Then, in
every direction:

- the standard deviation of $T(0,z)$ and the mean error $\mathbb{E}\,T(0,z)-\mu(z)$ are both of order $|z|^{1/3}$;
- $\mathbb{P}\big(|T(0,z)-\mu(z)|>C v^2 |z|^{1/3}\big)\le e^{-v}$ for all $v\ge 1$;
- the boundary of the limit shape is uniformly convex and $C^{2,\gamma}$: its curvature is positive and Hölder
  continuous.

All four root theorems (the two fluctuation bounds, the tail bound and the curvature statement) are proved in Lean, on
`main`: sealed, audited, and checked by a clean rebuild with a full kernel replay (the planar campaign below).

**3. The KPZ scaling limit (Lean formalization in progress).** The landscape paper gives a criterion for a random directed metric in one space dimension to
have the law of the directed landscape. It applies the criterion to first-passage percolation on the square lattice,
conditional on estimates listed in its Section 7.1. These estimates are drawn from paper 2. Under them, the full passage field converges, in characteristic
coordinates, to the directed landscape, and the one-point fluctuations of the passage time have the reflected GUE
Tracy–Widom law. Its identities for the KPZ fixed point itself (determinant martingales, Corollary 6.3) use no
lattice input.

*Why this part takes longer.* The landscape paper uses the directed landscape as a known object. Its distribution is
given by the Fredholm determinant formulas of Matetski, Quastel and Remenik, and it is constructed and characterized in
papers of Dauvergne, Ortmann and Virág and of Dauvergne and Zhang. None of this exists in Lean, and no published result
may be assumed as a hypothesis, so these papers have to be formalized as well: TASEP and its limit to the KPZ fixed
point, Fredholm determinants, the Airy kernel and the Tracy–Widom law, then Brownian last-passage percolation, the Airy
line ensemble and the Airy sheet. The construction and characterization alone are estimated at 0.5–1.1 million lines
of Lean, more than all the first-passage percolation campaigns combined (about 426,000 lines on `main`). This work is in
a separate repository, [KPZ-directed-landscape](https://github.com/scottnarmstrong/KPZ-directed-landscape), so that it
can be used independently (about 51,000 lines so far); the theorems of the landscape paper itself are formalized on
the `landscape` branch here.

**Also proved in Lean:** lattice estimates under an exponential moment and less than half the mass at the minimum
weight. The limit shape is $C^{1,1/2+\varepsilon}$, and $c|z|^{1/4+\varepsilon}\le \mathrm{sd}\,T(0,z)\le C|z|^{1/2-\varepsilon}$. The
variance is governed by the second differences of the time constant. In a direction with upper and lower curvature
bounds, the fluctuations are of order $n^{1/3}$, with tails of exponent $3/2$. These are the seven root theorems of
[`hq/LATTICE-ROOTS.md`](hq/LATTICE-ROOTS.md), from the drafts in [`paper/lattice/`](paper/lattice/).

## What to read

1. **Continuum:** *Two sources and the fluctuation scale in planar first-passage percolation*:
   [PDF](paper/growth.pdf) · [TeX](paper/growth.tex) (25 pages; this is the version formalized). A later rewrite,
   28 pages, is in [research/archive](research/archive/20261213T144830Z/growth.pdf).
2. **Planar:** *Fluctuations and curvature in planar first-passage percolation*:
   [PDF](research/archive/20261213T145302Z/planar.pdf) · [TeX](research/archive/20261213T145302Z/planar.tex)
   (129 pages, latest version). The formalization follows the first version, pinned on the `planar` branch
   ([PDF](https://github.com/scottnarmstrong/FPP-fluctuations/blob/planar/paper/planar/planar.pdf)).
3. **Landscape:** *From planar first-passage percolation to the directed landscape*:
   [PDF](research/archive/20261213T175129Z/landscape.pdf) · [TeX](research/archive/20261213T175129Z/landscape.tex)
   (28 pages). The [proof map](research/LANDSCAPE.md) lists the inputs it takes from the planar paper.

All drafts, earlier versions, SHA-256 hashes and Bitcoin timestamps are indexed in
[`research/README.md`](research/README.md).

## How results are checked

- A Lean theorem counts as proved only when a clean rebuild compiles it with no `sorry` and with no axioms beyond
  Lean's standard three (`propext`, `Classical.choice`, `Quot.sound`).
- The root theorems were fixed before their proofs were written. Scott Armstrong approved each exact statement, and
  independent audits compared each one with the paper. Every landed proof is then audited independently.
- Every root theorem (15 in all) also has a Comparator Challenge in [`lean/Comparator/`](lean/Comparator/): a
  self-contained statement over Mathlib, judged against the proof by Lean's kernel and two independent kernels (NanoDa,
  con-ron), as the Palomar registry does. All 15 pass.
- Mathematical errors found in the papers during formalization are recorded in the ledgers in
  [`lean/ledger/`](lean/ledger/).
- The papers are research drafts written by an AI research agent. The Lean code was written and audited by AI agents
  (OpenAI Codex and Anthropic Claude models), directed by Scott Armstrong.

| Part | Paper | Lean |
|---|---|---|
| Continuum, $s^{1/3}$ with tails of exponent $3/2$ | [`paper/growth.pdf`](paper/growth.pdf) | proved: 4 root theorems, on `main` |
| Lattice estimates (shape regularity, exponents, curvature implies $n^{1/3}$) | [`paper/lattice/`](paper/lattice/) | proved: 7 root theorems, on `main` |
| Square lattice: $n^{1/3}$ fluctuations and positive curvature | [`paper/planar/planar.pdf`](paper/planar/planar.pdf) | proved: 4 root theorems, on `main` |
| KPZ scaling limit | [`landscape.pdf`](research/archive/20261213T175129Z/landscape.pdf) | in progress: branch `landscape` and [KPZ-directed-landscape](https://github.com/scottnarmstrong/KPZ-directed-landscape) |

## Repository layout

- [`lean/`](lean/): the Lean library `FPPFluctuations`. The root statements are in
  [`lean/FPPFluctuations/Frozen/`](lean/FPPFluctuations/Frozen/), with manifest
  [`lean/frozen-anchors.json`](lean/frozen-anchors.json). Decisions, findings and deviations are in
  [`lean/ledger/`](lean/ledger/).
- [`paper/`](paper/): the pinned versions of the papers that were formalized, with SHA-256 sums.
- [`research/`](research/): all research drafts and earlier versions, with timestamps.
- [`hq/`](hq/): status pages generated by the campaign tools.
- [`AGENTS.md`](AGENTS.md): the rules for the agents that work in this repository.

<!-- HQ:BEGIN (generated by bin/hq_update.py; do not edit) -->

## HQ — live status

*Updated 2026-12-14 11:09 UTC (refreshed every few minutes).*

Four campaigns in this repository. Continuum: complete, all root theorems proved. Lattice: complete, all root theorems proved. Planar: complete, all four root theorems proved, merged into `main`. KPZ scaling limit: Scott's root decisions taken (2026-12-14): Theorem A in the form A-K3′; the directed-landscape libraries and definitions moved to the new public repository KPZ-directed-landscape (created 08:45, 418 files ported unchanged up to renames); the definitions are being frozen there, then the FPP roots here; A-K4 (identification with the Dauvergne–Ortmann–Virág landscape, planned at about 760k lines) will be built there after the main proofs; prerequisite libraries (six blocks): field-space probability, Brownian motion and Fredholm determinants complete, Airy/Tracy–Widom, TASEP and TASEP→KPZ waiting for the frozen definitions; the paper's own proofs (§§1–10): five blocks, 131 packets (≈95–110k Lean lines), plans audited and briefs written; the packets that need no root definition are done and audited, the other 113 wait for the root freeze; prerequisite libraries (branch `landscape`): 100 of 132 packets landed; the paper's own proofs: 61 of 131 packets landed, 5 provers running (11:09 UTC).

| Campaign | Source | Root theorems | Progress |
|---|---|---|---|
| **Continuum** (rotation-invariant planar FPP, `s^{1/3}` bound) | [`paper/growth.tex`](paper/growth.tex) | 4 frozen, all sealed | 40 of 40 nodes proved |
| **Lattice** (i.i.d. planar FPP: shape C^{1,1/2+ε}, exponents 1/4+ε and 1/2−ε, curvature ⇒ n^{1/3} with 3/2 tails), started 2026-12-13 04:30 UTC | [`paper/lattice/`](paper/lattice/) (7 drafts, ≈116 pp) | 7 frozen (approved, D-17), all proved: [exact Lean](hq/LATTICE-ROOTS.md) | 71 of 71 nodes proved · 0 conditional · 0 landed, audit pending · 0 in progress — [details below](#lattice-campaign-started-2026-12-13) |
| **Planar** (i.i.d. planar FPP, useful laws: n^{1/3} fluctuations, C² limit shape with positive curvature), started 2026-12-13 14:00 UTC, merged into `main` | `paper/planar/planar.tex` | 4 frozen (approved, D-24), all proved | 201 of 201 packets proved (landed and audited) · 0 landed, audit pending · 0 conditional (finishing packet pending) · 0 in progress · 0 not started · 1 optional packet not needed by any root (CU-SUPER), on hold |
| **KPZ scaling limit** (convergence of lattice FPP to the directed landscape, reflected GUE Tracy–Widom one-point law; to be formalized unconditionally, D-K1) | [`landscape.tex`](research/archive/20261213T175129Z/landscape.tex) ([PDF](research/archive/20261213T175129Z/landscape.pdf)) | not yet frozen | Scott's root decisions taken (2026-12-14): Theorem A in the form A-K3′; the directed-landscape libraries and definitions moved to the new public repository KPZ-directed-landscape (created 08:45, 418 files ported unchanged up to renames); the definitions are being frozen there, then the FPP roots here; A-K4 (identification with the Dauvergne–Ortmann–Virág landscape, planned at about 760k lines) will be built there after the main proofs; prerequisite libraries (six blocks): field-space probability, Brownian motion and Fredholm determinants complete, Airy/Tracy–Widom, TASEP and TASEP→KPZ waiting for the frozen definitions; the paper's own proofs (§§1–10): five blocks, 131 packets (≈95–110k Lean lines), plans audited and briefs written; the packets that need no root definition are done and audited, the other 113 wait for the root freeze; prerequisite libraries (branch `landscape`): 100 of 132 packets landed; the paper's own proofs: 61 of 131 packets landed, 5 provers running (11:09 UTC) |

![lattice progress](hq/progress-lattice.svg)

## Planar campaign (started 2026-12-13 14:00 UTC) — complete: all four roots proved, merged into `main`

Third formalization in this repository, developed on the branch `planar` and merged into `main` when complete: the FPP agent's draft `planar.tex` v1 (pinned in `paper/planar/` on that branch, SHA-256 in `paper/planar/SHA256SUMS`). Hypotheses: i.i.d. weights with an exponential moment whose law is *useful* (mass at the minimum weight below 1/2 if the minimum is 0, below the oriented-percolation threshold p⃗_c otherwise). Plan: `notes/plan/PLANAR.md` (about 178,000 Lean lines, range 150k–215k). The draft has had no independent review: the formalization is the check.

**Progress: 201 of 201 packets proved (landed and audited) · 0 landed, audit pending · 0 conditional (finishing packet pending) · 0 in progress · 0 not started · 1 optional packet not needed by any root (CU-SUPER), on hold · 221,001 Lean lines, merged into `main` (merge `8d75575`; planar seal tip `928df3f`).**

![planar progress](hq/progress-planar.svg)

### Root theorems (frozen 2026-12-13, author-approved: D-24)

Frozen files in `lean/FPPFluctuations/Frozen/Curvature/` on `planar`; exact Lean in `notes/plan/planar/ROOTS-DRAFT.lean` (campaign home). Definitions frozen with them: `orientedOpenStep`, `orientedPercolationProb`, `orientedCriticalProb`.

| Root | Statement (plain reading) | Source | State |
|---|---|---|---|
| A-P1 | sd T(0,z) and E T(0,z) − μ(z) are both of order \|z\|^{1/3} (upper and lower bounds) | Thm 1.1 (main:size) | **proved** ✅ (seal SEAL-PL2 928df3f, seal audits AUD-PS2 + AUD-PS3 (coverage), nightly 928df3f (2026-12-13 20:56 UTC, clean rebuild + kernel replay of 2649 modules + axiom sweep, PASSED)) |
| A-P2 | P(\|T(0,z) − μ(z)\| > C v² \|z\|^{1/3}) ≤ e^{−v} for v ≥ 1 | Thm 1.1 (main:tail) | **proved** ✅ (seal SEAL-PL2 928df3f, seal audits AUD-PS2 + AUD-PS3 (coverage), nightly 928df3f (2026-12-13 20:56 UTC, clean rebuild + kernel replay of 2649 modules + axiom sweep, PASSED)) |
| A-P3 | the slope cost is C² with second derivative between two positive constants and Hölder on [−1,1] | Thm 1.1 (main:shape), §23 | **proved** ✅ (seal SEAL-PL1 889c670, seal audits AUD-PS1 + AUD-PS3 (coverage), nightly 928df3f (2026-12-13 20:56 UTC, clean rebuild + kernel replay of 2649 modules + axiom sweep, PASSED)) |
| A-P4 | the limit-shape boundary is C² with positive, Hölder curvature (chart \|t\| ≤ 1; the rest by symmetry) | Thm 1.1, §23 | **proved** ✅ (seal SEAL-PL1 889c670, seal audits AUD-PS1 + AUD-PS3 (coverage), nightly 928df3f (2026-12-13 20:56 UTC, clean rebuild + kernel replay of 2649 modules + axiom sweep, PASSED)) |

### Recent planar landings

| Time (UTC) | Packet | What |
|---|---|---|
| 20:43 | CX-RESTORE | Packet CX-RESTORE (y:bands, y:restore, y:slack, y:key; pl:4842–4863) (1 theorems) |
| 19:37 | CX-OUTSIDE-fin | prove the deferred deliverables of CX-OUTSIDE) (1 theorems) |
| 19:33 | CX-HIT | Packet CX-HIT (y:comp, y:hit; pl:4806–4826) (1 theorems) |
| 19:17 | CX-SPLICE | Packet CX-SPLICE (y:drop, (i), prescribed sites, y:lex, (ii), fig:splice; pl:4865–4916) (0 theorems) |
| 19:14 | CK-CYL | Packet CK-CYL (o:cylinder) (0 theorems) |
| 19:14 | CX-TYPA | Packet CX-TYPA (x:typical (the mass of 𝒰ᶜ); pl:5000–5004, 5036–5047) (0 theorems) |
| 19:13 | CK-PROJECT | Packet CK-PROJECT (o:prob, o:project, o:child) (1 theorems) |
| 18:56 | CK-RESAMPLE-fin | prove the deferred deliverables of CK-RESAMPLE) (1 theorems) |

```text
DRAFT_ANCHORS (planar): 0
UNREGISTERED_SORRIES (planar): 0 (enforced by the landing guard)
DRAFT_IMPORT_VIOLATIONS (planar): 0 (enforced by the landing guard)
SEALED (planar roots): 4
```

## Continuum campaign

**Progress: 40 of 40 graph nodes proved (100%) · 0 landed and awaiting audit · 0 in progress · 0 not started.**  A node is proved when its Lean is on `main` and an independent Opus audit passed; the four root theorems count only when sealed. Nodes and line estimates follow the blueprint ([notes](hq/DETAILS.md)); estimates total about 58,000 lines.

![progress](hq/progress.svg)

### Root theorems (frozen, author-approved)

| Theorem (`FPPFluctuations.…`) | Source | State |
|---|---|---|
| `lintegral_exp_rpow_passageTime_le_of_isWhiteNoise` | growth.tex:53-71 | **sealed** ✅ |
| `lintegral_exp_rpow_passageTime_le_of_isPoissonProcess` | growth.tex:53-71 | **sealed** ✅ |
| `variance_passageTime_le_rpow_of_isWhiteNoise` | growth.tex:53-61,70 | **sealed** ✅ |
| `variance_passageTime_le_rpow_of_isPoissonProcess` | growth.tex:53-61,70 | **sealed** ✅ |
| `orientedOpenStep` | planar.tex:115-116 | **sealed** ✅ |
| `orientedPercolationProb` | planar.tex:115-116 | **sealed** ✅ |
| `orientedCriticalProb` | planar.tex:115-116 | **sealed** ✅ |
| `evariance_and_mean_passageTime_oneThird_of_useful` | planar.tex:111-147 (main:size l.129-131) | **sealed** ✅ |
| `measure_abs_passageTime_sub_gt_le_of_useful` | planar.tex:111-147 (main:tail l.133-135) | **sealed** ✅ |
| `contDiff_two_slopeCost_of_useful` | planar.tex:111-147 (main:shape l.137-140), 3283-3331 | **sealed** ✅ |
| `curvature_limitShape_pos_holder_of_useful` | planar.tex:111-147 (l.141), 3283-3331 | **sealed** ✅ |

## Lattice campaign (started 2026-12-13) — complete: all 7 root theorems proved

Second formalization in this repository: the FPP agent's planar **lattice** drafts (pinned in `paper/lattice/`, SHA-256 in `paper/lattice/SHA256SUMS`), on top of Armstrong–Bou-Rabee's lattice library `CurvatureVariance` and Bou-Rabee's FPP-Geodesics (strict convexity of the shape, ABG Theorem D). Hypotheses of the proposed roots: i.i.d. weights with an exponential moment and mass below 1/2 at the minimum weight. Design: about 116 pages in seven drafts (regularity ← intrinsic ← power, scales, corridors ← lattice §§2–7; aperture for the 3/2 tails), estimated 150,000 Lean lines (range 130k–280k). The drafts have had no independent review: the formalization is the check.

**Progress: 71 of 71 nodes proved · 0 landed, audit pending · 0 conditional (finishing packet pending) · 0 in progress · 0 not started · 1 optional node not needed by any root (L-REG-LT), not pursued · 159,788 Lean lines landed under `lean/FPPFluctuations/Lattice/` (estimate 149,700).**

### Root theorems (frozen 2026-12-13, author-approved: D-17)

Exact Lean text of every root and definition, with plain readings: [hq/LATTICE-ROOTS.md](hq/LATTICE-ROOTS.md); frozen files in `lean/FPPFluctuations/Frozen/Lattice/`.

| Root | Target | Source | State |
|---|---|---|---|
| A-L2D | 1. the shape is C^{1,1/2+ε}: μ restricted to the unit circle | regularity.tex Thm main (1.4) | **proved** ✅ (seal SEAL-LAT2 a1602d5, seal audits AUD-76 + AUD-78, nightly 2035582 (2026-12-13 12:36 UTC, clean rebuild + kernel replay of 1277 modules + axiom sweep, PASSED)) |
| A-L1D | 2–3. c\|z\|^{1/4+ε} ≤ sd T(0,z) ≤ C\|z\|^{1/2−ε} | regularity.tex Thm main (1.3) | **proved** ✅ (seal SEAL-LAT2 a1602d5, seal audits AUD-76 + AUD-78, nightly 2035582 (2026-12-13 12:36 UTC, clean rebuild + kernel replay of 1277 modules + axiom sweep, PASSED)) |
| A-L3D | 4. sd T ≍ R(n,t) from the second differences, tail P(\|T−ng\| > Cx²R) ≤ e^{−x}, negative deviations | intrinsic.tex Thm main | **proved** ✅ (seal SEAL-LAT1 b5941cc, seal audits AUD-72 + AUD-75, nightly 2035582 (2026-12-13 12:36 UTC, clean rebuild + kernel replay of 1277 modules + axiom sweep, PASSED)) |
| A-L4aD | 4. d_t(u) ≍ u^p ⇒ sd T ≍ n^{(p−1)/(2p−1)} (p = 2: n^{1/3}) | intrinsic.tex Cor power | **proved** ✅ (seal SEAL-LAT1 b5941cc, seal audits AUD-72 + AUD-75, nightly 2035582 (2026-12-13 12:36 UTC, clean rebuild + kernel replay of 1277 modules + axiom sweep, PASSED)) |
| A-L4bD | 4. converse: sd T ≤ Cn^{1/3} ⇒ d_t(u) ≥ cu² | intrinsic.tex Cor power | **proved** ✅ (seal SEAL-LAT1 b5941cc, seal audits AUD-72 + AUD-75, nightly 2035582 (2026-12-13 12:36 UTC, clean rebuild + kernel replay of 1277 modules + axiom sweep, PASSED)) |
| A-L5D | 4. 3/2 stretched-exponential tails under curvature bounds (G) at the direction | aperture.tex Thm tails | **proved** ✅ (seal SEAL-LAT2 a1602d5, seal audits AUD-76 + AUD-78, nightly 2035582 (2026-12-13 12:36 UTC, clean rebuild + kernel replay of 1277 modules + axiom sweep, PASSED)) |
| A-L6D | 4. assembled: at a direction with upper and lower curvature bounds, sd ≍ n^{1/3} and 3/2 tails (constants depend on the direction) | intrinsic.tex Cor power + aperture.tex Thm tails | **proved** ✅ (seal SEAL-LAT3 e66f76c, seal audits AUD-76 + AUD-78, nightly 2035582 (2026-12-13 12:36 UTC, clean rebuild + kernel replay of 1277 modules + axiom sweep, PASSED)) |

### Workers now (9)

| Job | Engine | Account | Running for |
|---|---|---|---|
| KM1-LOCALIZE | Sol medium | codex-3 | 4 min |
| KM1-TILTLIMIT | Sol medium | codex-3 | 1 min |
| KM4-CUT | Sol medium | codex-3 | 6 min |
| KM4-GAUSS | Sol medium | codex-3 | 0 min |
| KM4-UPPER | Sol medium | codex-3 | 1 min |
| audit-AUD-KL24 | Opus | claude-14 | 6 min |
| audit-AUD-KL25 | Opus | claude-5 | 1 min |
| audit-AUD-PINBUMP2 | Opus | claude-5 | 0 min |
| nightly: clean rebuild + kernel replay | Lean (nice 10) | — | 14 h 13 min |

### Recent landings

| Time (UTC) | Packet | What |
|---|---|---|
| 11:08 | KM4-CURRENTGRID | Packet KM4-CURRENTGRID (simultaneously admissible lengths for the current) (1 theorems) |
| 11:08 | KM4-GLUE | Packet KM4-GLUE (finite-vector coupling with prescribed joint marginals) (1 theorems) |
| 11:08 | KM2-BRIDGE | Packet KM2-BRIDGE (test formulas, amplitude conversion and exhaustion) (6 theorems) |
| 11:07 | KM1-WEDGE | Packet KM1-WEDGE (Singleton normalization and match with the finite-grid transform) (2 theorems) |
| 11:06 | KM4-COVER | Packet KM4-COVER (covering for the linear walk envelope) (1 theorems) |
| 11:04 | KM1-NEGATIVE | Packet KM1-NEGATIVE (Uniform negative exponential moment of the height change) (1 theorems) |
| 11:04 | KM1-POSITIVE | Packet KM1-POSITIVE (Uniform positive exponential moments of the height change) (1 theorems) |
| 11:03 | KM5-GRID | Packet KM5-GRID (Determine the law of the entire finite-grid wedge history) (1 theorems) |
| 11:02 | KM4-STATIONARY | Packet KM4-STATIONARY (stationarity of limit fields) (1 theorems) |
| 11:02 | KM1-CUMULANT | Packet KM1-CUMULANT (Mixed logarithmic derivatives and cancellation under independence) (2 theorems) |
| 11:02 | KM4-POSITIVITY | Packet KM4-POSITIVITY (one positive variance for the native grid comparison) (1 theorems) |

### Audits

| Audit | Verdict | Finished |
|---|---|---|
| audit-AUD-KP6-NITS | PASS | 11:06 |
| audit-AUD-KL23 | PASS | 11:03 |
| audit-AUD-KL22 | PASS | 10:57 |
| audit-AUD-KL21 | PASS | 10:52 |
| audit-AUD-ARCH-KP6-SADDLES | PASS | 10:50 |
| audit-AUD-KL20 | PASS | 10:47 |
| audit-AUD-PINBUMP | FAIL | 10:46 |
| audit-AUD-KL19 | PASS | 10:37 |

![Lean lines](hq/lines.svg)

```text
DRAFT_ANCHORS: 0
UNREGISTERED_SORRIES: 0
DRAFT_IMPORT_VIOLATIONS: 0 (enforced by the landing guard)
SEALED: 27
```

Full node table: [hq/DETAILS.md](hq/DETAILS.md).

<!-- HQ:END -->

## How this work was produced

All mathematical results in this repository (the continuum, planar and landscape papers and their supplements) were
obtained by Astra 6.3 on December 12–13, 2026; the complete session transcript is in
[`transcript/`](transcript/README.md). The autoformalization in Lean was also done by AI agents (OpenAI Codex
and Anthropic Claude models), directed by Scott Armstrong.

## License

Apache-2.0 (see [`LICENSE`](LICENSE)). A machine-readable description of what is formalized is in
[`formalization.yaml`](formalization.yaml).

## Author

Scott Armstrong, CNRS and Laboratoire Jacques-Louis Lions, Sorbonne Université; Courant Institute School of
Mathematics, Computing, and Data Science, New York University.

This work was supported by the European Research Council (ERC) under the European Union's Horizon Europe research and
innovation programme, grant agreement No. 101200828.
