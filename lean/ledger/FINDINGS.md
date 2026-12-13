# Findings: source issues found by the formalization

Pinned source: `paper/growth.tex` (see `../../paper/PIN.md`). The working ledger of issues in the paper found while formalizing
(F-n): location in the pinned text, quoted raw TeX, the issue, the proposed fix, the Lean evidence and who found it. Only the
orchestrator edits this file; provers and auditors report suspected errors in their handoff (`Source notes:`). A finding becomes
an erratum (`ERRATA.md`, E-n) only after an independent verifier has checked it against the pinned source; a deliberate difference
that is not a source error is a deviation (`DEVIATIONS.md`).

| # | Location | Kind | Quoted text | Issue | Paper fix | Lean evidence | Found by | Status |
|---|---|---|---|---|---|---|---|---|

Referee findings on the pin (independent Sol-xhigh reviews, 2026-12-13; verdicts: all three CORRECT MODULO MINOR ISSUES). Each has a complete repair in its report; packets that formalize the cited lines follow the repair.

| # | Location | Kind | Quoted text | Issue | Paper fix | Lean evidence | Found by | Status |
|---|---|---|---|---|---|---|---|---|
| R1-01 | growth.tex 132–136 | referee MINOR | see report | see `/home/scott/data/fpp-review/jobs/R1/REPORT.md` | complete repair in the report | — | Sol-xhigh referee R1 (2026-12-13) | OPEN (to be used by the packet that formalizes these lines) |
| R1-02 | growth.tex 169–171 | referee MINOR | see report | see `/home/scott/data/fpp-review/jobs/R1/REPORT.md` | complete repair in the report | — | Sol-xhigh referee R1 (2026-12-13) | OPEN (to be used by the packet that formalizes these lines) |
| R1-03 | growth.tex 209–223, 288–293, 372 | referee MINOR | see report | see `/home/scott/data/fpp-review/jobs/R1/REPORT.md` | complete repair in the report | — | Sol-xhigh referee R1 (2026-12-13) | OPEN (to be used by the packet that formalizes these lines) |
| R1-04 | growth.tex 282–286, 332–338 | referee MINOR | see report | see `/home/scott/data/fpp-review/jobs/R1/REPORT.md` | complete repair in the report | — | Sol-xhigh referee R1 (2026-12-13) | OPEN (to be used by the packet that formalizes these lines) |
| R1-05 | growth.tex 430–434 | referee MINOR | see report | see `/home/scott/data/fpp-review/jobs/R1/REPORT.md` | complete repair in the report | — | Sol-xhigh referee R1 (2026-12-13) | OPEN (to be used by the packet that formalizes these lines) |
| R2-1 | growth.tex 190, 195–200, 213–229, 234–245, 280–286, 808–810, 828 | referee MINOR | see report | see `/home/scott/data/fpp-review/jobs/R2/REPORT.md` | complete repair in the report | — | Sol-xhigh referee R2 (2026-12-13) | OPEN (to be used by the packet that formalizes these lines) |
| R2-2 | growth.tex 280–286 | referee MINOR | see report | see `/home/scott/data/fpp-review/jobs/R2/REPORT.md` | complete repair in the report | — | Sol-xhigh referee R2 (2026-12-13) | OPEN (to be used by the packet that formalizes these lines) |
| R2-3 | growth.tex 430–436 | referee MINOR | see report | see `/home/scott/data/fpp-review/jobs/R2/REPORT.md` | complete repair in the report | — | Sol-xhigh referee R2 (2026-12-13) | OPEN (to be used by the packet that formalizes these lines) |
| R2-4 | growth.tex 725–727, 752–782 | referee MINOR | see report | see `/home/scott/data/fpp-review/jobs/R2/REPORT.md` | complete repair in the report | — | Sol-xhigh referee R2 (2026-12-13) | OPEN (to be used by the packet that formalizes these lines) |
| R3-01 | growth.tex 518, 571–575, 662, 721 | referee MINOR | see report | see `/home/scott/data/fpp-review/jobs/R3/REPORT.md` | complete repair in the report | — | Sol-xhigh referee R3 (2026-12-13) | OPEN (to be used by the packet that formalizes these lines) |
| R3-02 | growth.tex 616–617 | referee MINOR | see report | see `/home/scott/data/fpp-review/jobs/R3/REPORT.md` | complete repair in the report | — | Sol-xhigh referee R3 (2026-12-13) | OPEN (to be used by the packet that formalizes these lines) |
| R3-03 | growth.tex 331–342 | referee MINOR | see report | see `/home/scott/data/fpp-review/jobs/R3/REPORT.md` | complete repair in the report | — | Sol-xhigh referee R3 (2026-12-13) | OPEN (to be used by the packet that formalizes these lines) |

## Source notes from the Opus audits (2026-12-13; each OPEN until the release errata pass)

| # | Where | Kind | Note | Source |
|---|---|---|---|---|
| A1-1 | growth.tex 70 | presentation | the variance deduction from the tail bound is left implicit (Lean: `C' = 4C²`, `Assembly/TailToVariance.lean`) | audit-AUD-1 |
| A1-2 | growth.tex 63 | presentation | `C > 0` and measurability of `T_s` are implicit | audit-AUD-1 |
| A1-3 | growth.tex 168–171 | proof route | the K₃,₃ step is proved by lattice winding numbers instead of polygonal approximation (R1-02) | audit-AUD-1/AUD-2 |
| A3-1 | growth.tex 105 | interpretation | "minimizing prefix": l.97 disclaims attainment; the Lean uses δ-near-minimizing curves with a margin | audit-AUD-3 |
| A3-2 | growth.tex 93 | presentation | "(ell) holds for d too" only for points of the strip | audit-AUD-3 |
| A3-3 | growth.tex 93, 112 | interpretation | "within distance one/h" read as closed; the witnesses of `both` are taken in the strip | audit-AUD-3 |
| A3-4 | growth.tex 120 | presentation | the crude bound needs `F(a) ≤ Mn` (unstated); the factor `h` comes from the `c`-integral via (band) | audit-AUD-3 |
