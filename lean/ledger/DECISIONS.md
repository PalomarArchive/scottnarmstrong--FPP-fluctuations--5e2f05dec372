# Decisions for the authors

Pinned source: `paper/growth.tex` (see `../../paper/PIN.md`). The orchestrator records every ruling here. A decision taken
before the authors confirmed it is marked `presumed`; the authors confirm or reverse each one. A reversal is applied as a
versioned successor (frozen statements are never edited in place).

| # | Date (UTC) | Decision taken | Alternatives | Status |
|---|---|---|---|---|
| D-1 | 2026-12-13 01:33 | Scott approved the four root anchors as shown (exact Lean text, scratch copies in /home/scott/data/fpp-lean/scratch/anchors/frozen/): A1 `lintegral_exp_rpow_passageTime_le_of_isWhiteNoise`, A2 `…_of_isPoissonProcess` (Theorem `main`, growth.tex 53–71, tail bound), A3 `variance_passageTime_le_rpow_of_isWhiteNoise`, A4 `…_of_isPoissonProcess` (line 70, variance). Theorem `main` is split into these four independent declarations (INDEPENDENT_BY_AUTHOR: the variance constant is independent of C; μ appears only in the tail anchors). Stated in the `IsotropicVariance` vocabulary (Pt 1, passageTime, IsLocalDensity, IsWhiteNoise, IsPoissonProcess), direction e₁ only, s ≥ 1, as in the source. Statement audit: notes/audits/A-roots-statement-audit.md (all FAITHFUL WITH NOTES). Frozen with the frame of the SS campaign (provider-slot import, markers, `by sorry` on its own line); declarations byte-identical otherwise. | (all |x| ≥ 1 instead of s e₁; one joint declaration) | approved (Scott: "approve all four") |
| D-2 | 2026-12-13 | The campaign branch is `main` (Scott's rule: push straight to main, no pull requests). | separate `lean-campaign` branch | standing rule |
| D-3 | 2026-12-13 | Everything below the four roots is proof machinery: internal definitions (strip metric, contacts, records, cells…) are not frozen; their fidelity matters only through the proofs, which the kernel checks. Intermediate interfaces may be frozen later if useful for parallel work. | freeze intermediate propositions now | orchestrator, per the small-frozen-surface rule |
