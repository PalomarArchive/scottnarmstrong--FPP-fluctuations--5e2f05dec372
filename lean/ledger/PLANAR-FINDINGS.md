# Planar campaign: findings in the pinned source (planar.tex v1)

Each entry: pinned location, quoted text, evidence, status. Errata confirmed by the source's author side are applied in
the Lean statements; open findings are resolved by the reading stated in the packet brief (see PLANAR-DEVIATIONS.md).

| # | Location | Finding | Status |
|---|---|---|---|
| PF-1 | pl:3300, (23.14) | The left side should read `(n/Q³) A(p, rλ)`: the rescaled function has prefactor `n/Q`, and the second difference at step `rw` contributes `(rλ)²/(rw)² = 1/Q²` since `w = Qλ`. | erratum recorded in `research/GUIDE.md` (2026-12-13 13:36); applied |
| PF-2 | pl:1787, proof of Proposition 13.5 | Distinguish the target logarithmic exponent `K` from the exponent `K'` available in (13.17): fix `K`, then take `J > K+2`, `M > 2J` and `K' > M+2`; use `K'` in the angular estimate and `K` in the conclusion on the rate function. | erratum recorded in `research/GUIDE.md` (2026-12-13 13:36); applied |
| PF-3 | pl:4499–4501, pl:4922 | "Each fixed combination acts on disjoint coordinates across constructions, hence has bounded joint density": disjoint supports alone do not bound the joint density. If the change on `S₁` reads weights of `S₂` and vice versa, the joint law can concentrate (two bit fields with `y₁ = y₂ = x₁ ⊕ x₂`, each conditionally uniform, jointly on the diagonal). | open; reading: `LocalChange.prod` requires that neither change reads the other's support (`ReadsOutside` both ways); block G2 arranges that each change's decision reads only its own support and coordinates changed by neither (FOUND SF-4) |
| PF-4 | pl:286, citation [J] for `b:strict` | Cites Jacquet arXiv 2310.04091, Theorem 1.5, which proves only the cases of infinite weights or unbounded support; the bounded-support case (typically `1/2 ≤ ν{τ_*} < p⃗_c`) is Jacquet arXiv 2204.02021 §3. | citation reading; formalized from 2204.02021 §§2–3 (pinned in the campaign's `refs/`, sha256 of the TeX source `c004d3b5…`) (U2 F1) |
| PF-5 | Jacquet 2204.02021 l.423 (input to PF-4) | The typical-box item (i) for the bounded case rests on "one can check … same proof" for Andjel–Vares. | avoided: the briefs use a one-step modification that does not need item (i); fallback packet if it is needed (U2 F3) |
