import Lake
open Lake DSL

/-! Lean formalization of the two-source proof of the `s^{1/3}` fluctuation bound for planar
rotation-invariant first-passage percolation. Pinned source: `../paper/growth.tex` (see `../paper/PIN.md`).
Policy: `../AGENTS.md`. Dependencies are pinned to exact commits and are read-only inputs. -/

package «fpp_fluctuations» where
  enableArtifactCache := true
  leanOptions := #[
    ⟨`autoImplicit, false⟩,
    ⟨`relaxedAutoImplicit, false⟩,
    ⟨`linter.unusedVariables, true⟩,
    ⟨`linter.unusedSectionVars, true⟩,
    ⟨`linter.unusedSimpArgs, true⟩,
    ⟨`linter.unnecessarySimpa, true⟩,
    ⟨`linter.deprecated, true⟩,
    ⟨`warn.classDefReducibility, false⟩
  ]

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "065356127b1dc0016f66b7283ce0ce2c4055aa55"

require FPPVariance from git
  "https://github.com/nitromannitol/FPP-variance.git" @ "95ee324efc21343ba0149ef092418dffaf728ace"

-- Lattice campaign (D-18): Ahlberg–Bou-Rabee–Hoffman's FPP-Geodesics, for ABG Theorem D (strict convexity of the
-- shape), long paths with many high edges, Harris and BK.  It resolves against the FPPVariance pin above.
require AhlbergHoffman from git
  "https://github.com/nitromannitol/FPP-Geodesics.git" @ "9e730be7ed4d18f8fbc5b5d78447c65f77e258cd"

@[default_target]
lean_lib «FPPFluctuations» where
  globs := #[.andSubmodules `FPPFluctuations]

lean_lib «Comparator» where
  globs := #[.submodules `Comparator]
