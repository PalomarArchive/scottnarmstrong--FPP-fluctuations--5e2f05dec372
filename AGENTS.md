# FPP-fluctuations campaign: agent policy

Binds every agent in this repository. Precedence: the authors' explicit instructions, then the installed Lean
formalization skills (`lean-orchestrator`, `lean-statement-audit`, `lean-project-architecture`, `lean-learnings`,
`lean-proof-patterns`, `lean-search-discovery`, `lean-naming-style`), then this file. Report conflicts to the
orchestrator. The plan, pins, agents and workspace will be in `lean/CAMPAIGN.md` (written by the orchestrator); rulings in
`lean/ledger/DECISIONS.md`; progress in the Status section of `README.md`.

The Lake package is `lean/` (library `FPPFluctuations`; the branch is `main`). The source is `paper/growth.tex`, the pinned
research draft "Two sources and the fluctuation scale in planar first-passage percolation" (see `paper/PIN.md` for the
SHA-256 hashes and the timestamps), read-only. Statements are copied from this pin at quoted lines, never from memory; later
changes of the paper enter only through `lean/ledger/ERRATA.md` and `lean/ledger/DEVIATIONS.md`.

Dependencies (pinned to exact commits in `lean/lakefile.lean`, read-only inputs): Mathlib `065356127b` and the package
`FPPVariance` `95ee324` (Armstrong and Bou-Rabee), of which the library `IsotropicVariance` is used for the continuum and, for the lattice campaign (Scott, 2026-12-13), the library `CurvatureVariance`; and, for the lattice campaign only (D-18), the package `AhlbergHoffman` @9e730be
(FPP-Geodesics, Ahlberg–Bou-Rabee–Hoffman), library `AhlbergHoffman`.

## Roles

- **Orchestrator** (Claude Opus, primary session; `lean-orchestrator` skill). Owns source interpretation, the exact
  Lean text of every frozen declaration and its presentation to the authors, the manifest, the dependency graph,
  packet design, acceptance of every diff, approvals of protected changes, sealing, landings and status reports.
- **Provers** write Lean: GPT-6.2 Sol at effort `medium` through `codex-N exec` on `codex-2` and `codex-3` only, each in
  its own tmux session and owned paths. A prover decides decomposition, lemmas and files inside its packet, leaves its work
  uncommitted, and stops at its stop condition or when the frozen interface is insufficient or wrong.
- **Auditors** (Claude Opus; subagents of the orchestrator, or headless `claude-N -p --model opus`, refute-first,
  independent, never edit sources, never audit their own work). Headless accounts in this order: `claude-13`, `claude-14`,
  `claude-8`, `claude-10`, `claude-5`.
- **Never** `claude-0`, `claude-4`, `claude-6`, `claude-9`, `codex-1` or `codex-4`.
- No job spawns subagents.

## Frozen-anchor discipline

- Only author-approved exact Lean declarations are frozen: one public declaration per file under
  `lean/FPPFluctuations/Frozen/`, one entry in `lean/frozen-anchors.json`, a theorem's body `by sorry` with
  state `DRAFT_SORRY` until it is sealed. These are the only permitted `sorry`. Until the first freeze the manifest is
  the bootstrap state (`DRAFT`, no anchors), which permits nothing.
- Never edit a frozen file. If it looks wrong, stop and report. Corrections are versioned successors approved by the
  authors.
- A seal changes only the proof body, to `by exact Provider.export` applied to the theorem's explicit binders in
  order, on one line; the closure is replayed in the kernel before the seal is submitted.
- Forbidden: unmanifested `sorry` or `admit`; any `axiom` (the only axioms are `propext`, `Classical.choice`,
  `Quot.sound`); placeholder definitions; conclusion-shaped or theorem-shaped hypotheses; bundled
  "input/bridge/consequence" predicates standing in for a source theorem; importing a draft anchor or its quarantined
  provider.
- Constants are quantified before the data they must not depend on, exactly as in the source.
- An object the paper only says exists, but whose construction is used later, gets an explicit definition and a
  characterization theorem. Choosing from mere existence is forbidden; `Classical.choose` from a proved `∃!` is fine.
- Armstrong–Bou-Rabee's results are used only through proved theorems of the `IsotropicVariance` library (package
  `FPPVariance` at `95ee324`), never assumed as hypotheses. Their contracts are used as stated; a result that is not proved
  there is proved here.
- A node is `PROVED` only after sealing (for an anchor), the axiom sweep, a kernel replay in the nightly clean rebuild
  and an independent audit. A landing is not credit.

## Build and landing procedure

- Source `/home/scott/data/fpp-lean/env.sh` in every shell. All worktrees share one Lake artifact cache.
- **Check, don't build.** Check edits with `python3 /home/scott/data/fpp-lean/bin/pipeline/lean_check.py check FILE`
  (about a second; `--goals L:C` prints a goal). Run `nice -n 5 lake build <Module>` once per finished file, one build
  at a time, only for the modules you changed or that `lean_check` names. Never build the whole library.
- Waiting for a compile slot (`waiting for a compile slot`) is normal. Do not retry or start a second build.
- **New lemmas go in new files.** Do not add declarations to a landed file that other packets import. Use plain
  `import` for what only proofs need and `public import` only for what statements need.
- **Never change a landed public signature** inside an ordinary packet. Stop and ask for an interface packet, which
  fixes every consumer and lands alone.
- One integrator lands packets (`land.py`, tmux `fpp-land`). Once it runs, nobody else writes `main`. Provers never commit,
  push or run git write commands; they edit only their owned paths.
- Protected paths (`AGENTS.md`, `CLAUDE.md`, `paper/`, `lean/frozen-anchors.json`, `lean/scripts/`, `lean/lakefile.lean`,
  `lean/lake-manifest.json`, `lean/lean-toolchain`, `lean/FPPFluctuations/Frozen/`) change only in an
  orchestrator-reviewed `--policy` packet whose exact tip the orchestrator approved.
- The nightly clean build (fresh clone, no shared cache), the full axiom sweep and the full kernel replay certify;
  they also run before every seal.

## Lean hard rules

- Every `.lean` file is a `module`: first token `module`, then imports, a module docstring, `public section` where
  declarations are exported, `@[expose]` on definitions whose bodies consumers must unfold. Namespace
  `FPPFluctuations.<...>`.
- At most 1000 lines per file; aim for 100–400.
- No `set_option maxHeartbeats`, `synthInstance.maxHeartbeats`, `maxRecDepth` or any other limit override. Split
  the proof instead.
- No `sorry`, `admit`, `axiom`, `native_decide`, `decide +native`, `unsafe`, `implemented_by`, `extern`, `opaque`,
  `#eval`, `run_cmd` (or any `run_*`/`by_elab`), `macro`, `syntax` or `elab` declarations, simprocs,
  `initialize`, `meta` code, `set_option debug.*`, or attributes that run code at build time. The landing guard
  (`lean/scripts/guards/lint_forbidden.py`) and the axiom sweep are the authority on this list.
- Imports: only `Mathlib.*` modules, `IsotropicVariance.*` and `CurvatureVariance.*` modules (of `FPPVariance`; the latter for
  the lattice campaign), `AhlbergHoffman.*` modules (FPP-Geodesics; lattice campaign) and `FPPFluctuations.*`, each the narrowest
  module that has what you need. No `import Mathlib`, no `import IsotropicVariance`, no `import CurvatureVariance` and no
  `import AhlbergHoffman` (umbrellas), no `AhlbergHoffmanTools.*` or `AhlbergHoffmanAudit.*`, no `import Lean`, `Qq` or `Lake`, no direct import
  of `Batteries`, `Aesop` or the other packages below Mathlib, and no import of the dependencies' `Audit`/`docs` libraries. The guard `lean/scripts/guards/check_imports.py` is the authority.
- No `lake clean`, `lake update` or Mathlib cache downloads. `lean/.lake/packages` (the pinned dependencies) is
  read-only.
- Zero warnings (manifest-registered drafts excepted). Public names unique in the package; prefix generic helper
  names. Follow `lean-learnings`, `lean-proof-patterns` and `lean-naming-style`.

## Other repositories

FPP-Geodesics (nitromannitol/FPP-Geodesics, public, Apache-2.0) is a pinned dependency for the lattice campaign (D-18): lake
package `AhlbergHoffman` @9e730be. Its `AhlbergHoffman.*` modules may be imported (narrowest module; the umbrella
`import AhlbergHoffman`, `AhlbergHoffmanTools.*` and `AhlbergHoffmanAudit.*` are refused); it is never edited. Its files may still be
ported when a node needs a variant: every ported file says `Ported from nitromannitol/FPP-Geodesics@9e730be: <path>` in its module
docstring, is re-read against its new statement, and earns credit only after a new audit.

## Errata

Report suspected source errors with pinned location, quoted raw TeX, the defect and the evidence. The orchestrator
records them in `lean/ledger/ERRATA.md`. Never silently repair a source defect; a deliberate difference from the
source is a deviation (`lean/ledger/DEVIATIONS.md`) with a ruling.

## Machine

Shared machine (16 cores, heavily loaded; 32 GB soft memory limit for the account's processes; disk nearly full).
Campaign files live under `/home/scott/data/fpp-lean`. Delete large scratch output. Never touch other sessions'
processes, files, tmux sessions or compile gates; kill only by PID, never with `pkill`/`killall` patterns. Stage
explicit paths; never `git add -A`.
