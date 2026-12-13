module

public import FPPFluctuations.Lattice.PowWidth.Comparison
public import FPPFluctuations.Lattice.PowWidth.Endpoints
public import FPPFluctuations.Lattice.PowWidth.Iteration
public import FPPFluctuations.Lattice.PowWidth.Regularity
public import FPPFluctuations.Lattice.PowWidth.VariableDelay

/-!
# Widths of derivative windows

This module exports the derivative windows, their endpoint and envelope
estimates, and the two decay theorems from `power.tex`, lines 574–586 and
640–658. Each decay theorem takes the shrink bound for its own regime.
-/

public section
