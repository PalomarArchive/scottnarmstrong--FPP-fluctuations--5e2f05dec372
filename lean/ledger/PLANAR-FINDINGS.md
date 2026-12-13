# Planar campaign: findings in the pinned source (planar.tex v1)

Each entry: pinned location, quoted text, evidence, status. Errata confirmed by the source's author side are applied in
the Lean statements; open findings are resolved by the reading stated in the packet brief (see PLANAR-DEVIATIONS.md).

| # | Location | Finding | Status |
|---|---|---|---|
| PF-1 | pl:3300, (23.14) | The left side should read `(n/Q³) A(p, rλ)`: the rescaled function has prefactor `n/Q`, and the second difference at step `rw` contributes `(rλ)²/(rw)² = 1/Q²` since `w = Qλ`. | erratum recorded in `research/GUIDE.md` (2026-12-13 13:36); applied |
| PF-2 | pl:1787, proof of Proposition 13.5 | Distinguish the target logarithmic exponent `K` from the exponent `K'` available in (13.17): fix `K`, then take `J > K+2`, `M > 2J` and `K' > M+2`; use `K'` in the angular estimate and `K` in the conclusion on the rate function. | erratum recorded in `research/GUIDE.md` (2026-12-13 13:36); applied |
