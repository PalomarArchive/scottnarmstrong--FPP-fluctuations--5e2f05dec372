# FPP-fluctuations (private)

Working repository for a Lean 4 / Mathlib formalization of a proposed proof that, for planar
rotation-invariant first-passage percolation (the model of Armstrong–Bou-Rabee, Assumption A
with d = 2),

    E exp[ (|T_s − μ s| / (C s^{1/3}))^{3/2} ] ≤ 2   for all s ≥ 1,

in particular Var T_s ≤ C s^{2/3}.

**Status.** The source proof (`source/growth.tex`, pinned in `source/SHA256SUMS`) is under
independent review. No formalization work has started yet.

Dependencies: Mathlib and [FPP-variance](https://github.com/nitromannitol/FPP-variance)
(Lean toolchain and Mathlib pin shared with FPP-variance and FPP-Geodesics).
