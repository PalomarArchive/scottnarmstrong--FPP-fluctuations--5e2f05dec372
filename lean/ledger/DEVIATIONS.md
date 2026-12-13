# Deviations ledger (pinned source `paper/growth.tex`, see `../../paper/PIN.md`)

Deliberate differences between the Lean development and the printed source that
are not defects of the source (errata candidates are in `ERRATA.md`). At release
the two ledgers become `docs/ERRATA-AND-DEVIATIONS.md`. Only the orchestrator
edits this file. Status: RULED (author approval: quote or approval record),
INTERPRETED (the text does not decide; the reading is recorded), SCOPE,
HARMLESS WEAKENING or HARMLESS STRENGTHENING (an internal statement differs
from the print; say why every consumer is unaffected or the extra is proved).

## Statement deviations

| # | Where (file:line, label) | Lean reads | Effect on the formal statement | Status |
|---|---|---|---|---|
| DV-1 | `Shift/Transport.lean` `U_copy_le`; `Shift/Main.lean` (growth.tex l.122–150, Proposition `shift`) | extra hypothesis `a + 1 < b` | none on the roots: the only consumer, flatinc (l.792–795), applies `shift` while `b − a > 1` | HARMLESS WEAKENING (D-5) |
| DV-2 | `Explore/CopyCoupling.lean` `exists_copy_coupling` (proof of `shift`, l.132–138) | cell space standard Borel | none: both cell spaces are standard Borel; the unrestricted form is false | HARMLESS WEAKENING (D-4) |

## Proof-route deviations (the frozen statement is unchanged)

| # | Where | What replaces the printed argument | Reason and cost | Status |
|---|---|---|---|---|

## Readings of undetermined text

| # | Where | Reading | Status |
|---|---|---|---|
| RV-1 | `Record/Basic.lean` (`tendsto_envelope_div`, `qScale_le_sqrt`), l.178 | AB `classicalBoundsStatement_holds` gives `q(s) = O(√(s log s))`, hence `o(s)` | the printed Efron–Stein sketch is not formalized; cost: none | RULED by orchestrator (D-6) |
| RV-2 | everywhere a minimizing curve is used (l.95, 105, 164, 597, …) | δ-optimal curves with δ below the relevant gap | no existence-of-geodesics theorem needed | INTERPRETED (D-7) |
