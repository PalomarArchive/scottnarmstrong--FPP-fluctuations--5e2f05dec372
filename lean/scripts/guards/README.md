# Lean landing guards

Run from the Lean package (`lean/`) with the campaign environment (`. /home/scott/data/fpp-lean/env.sh`).

- `bash scripts/guards/land_static.sh --base REF` checks pending changes with the guards exported from the trusted
  base commit (`git archive`), after pinning `lean-toolchain`, `lakefile.lean`, `lake-manifest.json` and
  `frozen-anchors.json` byte for byte to that commit. The integrator calls it as `static_cmd` (it appends
  `--base REF`). Layers: `lint_forbidden` (masked-code lint: `sorry` limited to DRAFT_SORRY anchors and the two
  fixed Comparator Challenges, `admit`, `axiom`,
  metaprogramming, `native_decide`, heartbeat options, attributes that run code, files over 1000 lines, missing
  `module` header), `check_lakefile`, `check_imports` (allow-list over the transitive closure, mined and audit roots
  and umbrellas refused, draft quarantine), `check_lean_modules`, `check_duplicate_names`, and in `--changed` mode
  `frozen_check` (frozen bytes, seals) and the advisory `interface_check`; without `--changed`,
  `check_frozen_anchors`.
- After `LAKE_RESTORE_ARTIFACTS=true lake build`, `python3 scripts/guards/axiom_sweep.py --changed REF` checks the
  transitive axioms of every constant (private ones included) of the changed modules: only `propext`,
  `Classical.choice`, `Quot.sound`, plus `sorryAx` for the export of a manifest-registered DRAFT_SORRY anchor. The
  integrator calls it as `axiom_cmd`. `kernel_replay.py --changed REF | --full` replays modules in the kernel. Both
  support `--full`.
- `bash scripts/guards/nightly.sh --ref REF --deps /home/scott/data/fpp-lean/deps` builds a fresh clone with a private
  empty cache (dependencies read-only through bubblewrap), runs the static layers, builds each Comparator Solution,
  checks each Solution's theorem axioms in a separate process, and runs the full axiom sweep and kernel replay.
  Set `GUARD_RUN_DIR` to an existing scratch directory. The launcher is `/home/scott/data/fpp-lean/bin/nightly.sh`.
- The manifest may be the bootstrap state (`manifest_state: DRAFT`, no anchors) until the first freeze; it
  authorizes nothing.

The [Comparator guards](../../Comparator/README.md#guards) pin the Challenge paths and theorem names
for `WhiteNoise` and `Poisson`, check their configurations even in changed mode, and exclude exactly
their six modules from the project axiom sweep and kernel replay. After building an individual Solution,
run `python3 scripts/guards/comparator_axioms.py --root . --key WhiteNoise` (or `--key Poisson`)
to check that its theorem uses exactly the three standard axioms.

Tests (no compile) and mutations (toy core-only packages; compiles go through the gate):

```sh
python3 -B -m unittest discover -s scripts/guards/tests
bash scripts/guards/run_mutations.sh
```
