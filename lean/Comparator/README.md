# Comparator Challenges

Every root theorem of the repository has a Challenge here: 15 keys. Each Challenge states the theorem using only Mathlib
and definitions written out in the file; its Solution proves it from the sealed FPPFluctuations theorem. `verify.sh` judges
each pair with `lake comparator` from the project toolchain, replaying the proof through Lean's kernel and the two bundled
independent kernels NanoDa and con-ron, as the Palomar registry does. All 15 pass (the 13 added on 13 December 2026 were
judged at commit `6f263d7`).

| Key | Root | Theorem in `FPPFluctuationsChallenge` |
| --- | --- | --- |
| `WhiteNoise` | continuum, Theorem A (white noise) | `lintegral_exp_rpow_passageTime_le_of_isWhiteNoise` |
| `Poisson` | continuum, Theorem A (Poisson) | `lintegral_exp_rpow_passageTime_le_of_isPoissonProcess` |
| `WhiteNoiseVariance` | continuum, variance bound (white noise) | `variance_passageTime_le_rpow_of_isWhiteNoise` |
| `PoissonVariance` | continuum, variance bound (Poisson) | `variance_passageTime_le_rpow_of_isPoissonProcess` |
| `LatticeL1` | lattice L1, variance exponent bounds | `evariance_passageTime_rpow_bounds_of_atom_lt_half` |
| `LatticeL2` | lattice L2, C^{1,α} regularity of the time constant | `isC1HolderOnCircle_timeConstant_of_atom_lt_half` |
| `LatticeL3` | lattice L3, passage-time scale bounds | `passageTime_scaleR_bounds_of_atom_lt_half` |
| `LatticeL4a` | lattice L4, variance asymptotics from curvature | `evariance_passageTime_asymp_of_secondDiff_of_atom_lt_half` |
| `LatticeL4b` | lattice L4, curvature from variance | `secondDiff_ge_of_evariance_le_of_atom_lt_half` |
| `LatticeL5` | lattice L5, tail bound | `measure_abs_passageTime_sub_gt_le_of_bounds_of_atom_lt_half` |
| `LatticeL6` | lattice L6, curvature implies n^{1/3} | `passageTime_oneThird_of_curvatureBounds_of_atom_lt_half` |
| `PlanarP1` | square lattice, sd and mean error of order n^{1/3} | `evariance_and_mean_passageTime_oneThird_of_useful` |
| `PlanarP2` | square lattice, tail bound | `measure_abs_passageTime_sub_gt_le_of_useful` |
| `PlanarP3` | square lattice, C^2 slope cost | `contDiff_two_slopeCost_of_useful` |
| `PlanarP4` | square lattice, positive Hölder curvature of the limit shape | `curvature_limitShape_pos_holder_of_useful` |

| File in each key's directory | Role |
| --- | --- |
| `Challenge.lean` | Self-contained statement with one `sorry` as the theorem body |
| `SolutionBasic.lean` | The same vocabulary as the Challenge |
| `Solution.lean` | Imports `SolutionBasic` and the corresponding sealed FPPFluctuations theorem, then proves the Challenge theorem |
| `comparator.json` | Declares the two modules, the theorem name and the three permitted axioms |

## Design

Each Challenge imports only Mathlib modules and includes every definition its statement uses.
[`tools/gen_challenge.py`](tools/gen_challenge.py) generates `Challenge.lean` and `SolutionBasic.lean`
using vocabulary copied from the pinned FPPVariance dependency's `Audit/WhiteNoiseGeneral/Challenge.lean`
and `Audit/PoissonGeneral/Challenge.lean`. The generator renames the vocabulary namespace to
`FPPFluctuationsChallenge` and omits the unused density section for white noise.

The separate namespace lets the Challenge and Solution use matching standalone definitions.
Each Solution transports the project's theorem using the equivalence between the two
`RectifiableCurve` structures, the resulting equality of passage times, and the conversion
from the Challenge's `IsLocalDensity` to the library's.

## Guards

The [guard allow-list](../scripts/guards/common.py) pins every Challenge path and theorem name.
The lint and frozen-anchor guards authorize the single `sorry` token in the body of the pinned
last theorem only when the file has no `admit`, its sibling configuration parses without
duplicate keys and has the expected modules and theorem name, its permitted axioms are standard,
NanoDa is enabled in the configuration, and the package uses the exact `Comparator` library
stanza with no other library rooted there. No source may import a Challenge. The import guard
also rejects imports of Comparator modules from outside `Comparator/`. The lint guard
rejects `stop` and `#exit` in every Comparator file. The Challenges and their
configurations are checked even in changed mode.

The project axiom sweep and kernel replay exclude the fixed modules
`Comparator.<Key>.{Challenge,SolutionBasic,Solution}` of every key and fail on unexpected Comparator sources.
The nightly builds each Solution and runs [`comparator_axioms.py`](../scripts/guards/comparator_axioms.py)
in a separate process per key. Each Solution theorem must depend on exactly `propext`,
`Classical.choice`, and `Quot.sound`.

The 31 Comparator mutation fixtures exercise the exception in disposable packages. The
`comparator_control_real` fixture uses both campaign Challenges with their Mathlib imports
stripped for the core-only fixture. JSON overlays are stored as `comparator.json.txt`.

## Status of the comparator runs

All 15 keys passed on 2026-12-13 with the toolchain's own `lake comparator`
(`leanprover/lean4:v4.35.0-rc2`, the judge the Palomar registry uses), run by
[`tools/verify.sh`](tools/verify.sh). `WhiteNoise` and `Poisson` were judged on the tree of commit `fa2304c` plus these
files, the other 13 keys at commit `6f263d7`. Before each run the Challenge's build outputs were deleted, so the
comparator compiled the Challenge from source (Mathlib only) before building any Solution code. Every Solution was
accepted by all three kernels (con-ron, NanoDa and Lean's), with the verdict "Your solution is okay!".

| Key | Result | Judged at (UTC) | Wall time |
| --- | --- | --- | --- |
| `WhiteNoise` | PASS | 06:25, tree `fa2304c` | 7.5 min |
| `Poisson` | PASS | 06:31, tree `fa2304c` | 6 min |
| `PlanarP1` | PASS | 22:26, commit `6f263d7` | 9 min |
| `PlanarP2` | PASS | 22:35, commit `6f263d7` | 8.5 min |
| `PlanarP3` | PASS | 22:43, commit `6f263d7` | 8.5 min |
| `PlanarP4` | PASS | 22:52, commit `6f263d7` | 8.5 min |
| `LatticeL1` | PASS | 22:59, commit `6f263d7` | 7.5 min |
| `LatticeL2` | PASS | 23:07, commit `6f263d7` | 7.5 min |
| `LatticeL3` | PASS | 23:15, commit `6f263d7` | 7.5 min |
| `LatticeL4a` | PASS | 23:22, commit `6f263d7` | 7.5 min |
| `LatticeL4b` | PASS | 23:29, commit `6f263d7` | 7 min |
| `LatticeL5` | PASS | 23:35, commit `6f263d7` | 6 min |
| `LatticeL6` | PASS | 23:43, commit `6f263d7` | 7.5 min |
| `WhiteNoiseVariance` | PASS | 23:47, commit `6f263d7` | 4 min |
| `PoissonVariance` | PASS | 23:51, commit `6f263d7` | 3.5 min |

The Challenges depend only on the frozen statements. A change of proof files does not invalidate
them, but a re-run should precede a release. The independent Challenge audit (refute-first,
AUD-CMP) passed: the Challenge theorems are the text of the frozen roots A1/A2 with `sorry` as the
body, their elaborated types equal the Solutions' character for character, and the hypotheses can be
met for the Challenges' own definitions.

## Running

From `lean/`, source the campaign environment. If the Solutions need building, build
`Comparator.WhiteNoise.Solution` and `Comparator.Poisson.Solution` individually with
`LAKE_RESTORE_ARTIFACTS=true nice -n 5 lake build`. Then run [`tools/verify.sh`](tools/verify.sh). `lake comparator` resolves the dependencies inside a
sandbox, so `.lake/packages` must hold real package directories: a symlinked `.lake/packages` (as in
the campaign's shared trees) fails with "already exists". A copy of the tree whose `.lake/packages`
is a hard-linked copy of the dependencies (`cp -al`) works.

```sh
bash Comparator/tools/verify.sh
bash Comparator/tools/verify.sh WhiteNoise
```

With no key the script checks both Solutions. It requires bubblewrap and uses the toolchain's
`lake comparator` to judge each Solution against its Challenge with Lean's kernel and the
bundled independent kernels NanoDa and con-ron.
