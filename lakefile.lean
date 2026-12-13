import Lake

open Lake DSL

package FPPFluctuations

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "065356127b1dc0016f66b7283ce0ce2c4055aa55"

-- Armstrong–Bou-Rabee, rotationally invariant FPP: model, time constant, cell estimates.
require FPPVariance from git
  "https://github.com/nitromannitol/FPP-variance.git" @ "95ee324efc21343ba0149ef092418dffaf728ace"

@[default_target]
lean_lib FPPFluctuations where
  globs := #[.andSubmodules `FPPFluctuations]
  leanOptions := #[
    ⟨`autoImplicit, false⟩,
    ⟨`relaxedAutoImplicit, false⟩
  ]
