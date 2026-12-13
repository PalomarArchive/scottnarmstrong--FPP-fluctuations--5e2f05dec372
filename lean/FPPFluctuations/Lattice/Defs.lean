module

public import FPPFluctuations.Frozen.Lattice.Defs.Vtx
public import FPPFluctuations.Frozen.Lattice.Defs.Pt2
public import FPPFluctuations.Frozen.Lattice.Defs.SlopeCost
public import FPPFluctuations.Frozen.Lattice.Defs.SecondDiff
public import FPPFluctuations.Frozen.Lattice.Defs.ScaleR
public import FPPFluctuations.Frozen.Lattice.Defs.MinWeight
public import FPPFluctuations.Frozen.Lattice.Defs.IsC1HolderOnCircle

/-!
# Definitions of the planar lattice formalization

The slope chart of the time constant and the fluctuation scale of the lattice drafts
(`paper-lattice/intrinsic.tex` l.99–106, `regularity.tex` l.117–121), in the vocabulary of the
`CurvatureVariance` library of Armstrong–Bou-Rabee (planar case `m = 1`). Design:
`notes/plan/LATTICE.md` §(d). The definitions are frozen anchors (author-approved with the lattice roots, D-17), one per file
under `FPPFluctuations/Frozen/Lattice/Defs/`; this module re-exports them.
-/
