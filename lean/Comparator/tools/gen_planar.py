#!/usr/bin/env python3
"""Regenerate the four planar Comparator keys from the pinned vocabulary and sealed roots."""

import json
from pathlib import Path
import re


LEAN = Path(__file__).resolve().parents[2]
COMPARATOR = LEAN / "Comparator"
VARIANCE = LEAN / ".lake/packages/FPPVariance"
STATEMENTS = VARIANCE / "CurvatureVariance/Statements"
FROZEN = LEAN / "FPPFluctuations/Frozen"
NAMESPACE = "FPPFluctuationsChallenge"
OPEN = """open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology
"""
VOCABULARY_IMPORTS = (
    "Analysis.InnerProductSpace.PiL2",
    "Analysis.InnerProductSpace.ProdL2",
    "Analysis.Normed.Module.Seminorm.Basic",
    "Analysis.SpecialFunctions.Exp",
    "Combinatorics.SimpleGraph.Paths",
    "Logic.Relation",
    "MeasureTheory.Function.L1Space.Integrable",
    "Probability.Distributions.SetBernoulli",
    "Probability.HasLaw",
    "Probability.Independence.Basic",
)
REGULARITY_IMPORTS = (
    "Analysis.Calculus.ContDiff.Defs",
    "Analysis.Calculus.IteratedDeriv.Defs",
    "Topology.MetricSpace.Holder",
)
FROZEN_VOCABULARY = (
    ("Curvature/Defs/OrientedOpenStep", "orientedOpenStep"),
    ("Curvature/Defs/OrientedPercolationProb", "orientedPercolationProb"),
    ("Curvature/Defs/OrientedCriticalProb", "orientedCriticalProb"),
    ("Lattice/Defs/MinWeight", "minWeight"),
)
SLOPE_VOCABULARY = (
    ("Lattice/Defs/Pt2", "pt2"),
    ("Lattice/Defs/SlopeCost", "slopeCost"),
)


def declaration(source: str, name: str) -> str:
    """Extract one documented declaration, which ends at the next blank line."""
    header = re.search(rf"(?m)^(?:noncomputable )?(?:abbrev|def|theorem) {name}\b", source)
    if header is None:
        raise ValueError(f"missing declaration {name}")
    start = source.rindex("/--", 0, header.start())
    end = source.index("\n\n", header.end())
    return source[start:end]


def vocabulary(audited: str, regularity: bool) -> str:
    names = ("Vertex", "latticeGraph", "Edge", "Config", "walkCost", "passageTime",
             "openGraph", "Pt", "point")
    definitions = [declaration(audited, name) for name in names]
    for path in ("Space/PtNorm", "Weights/IsIIDWeights", "TimeConstant/IsTimeConstant"):
        definitions.append(declaration((STATEMENTS / f"{path}.lean").read_text(encoding="utf-8"),
                                       path.split("/")[-1]))
    for path, name in FROZEN_VOCABULARY + (SLOPE_VOCABULARY if regularity else ()):
        definitions.append(declaration((FROZEN / f"{path}.lean").read_text(encoding="utf-8"), name))
    return f"@[expose] public section\n\n{OPEN}\nnamespace {NAMESPACE}\n\n" + "\n\n".join(definitions)


def write(path: Path, content: str) -> None:
    data = content.encode("utf-8")
    if not path.exists() or path.read_bytes() != data:
        path.write_bytes(data)


def main() -> None:
    audited = (VARIANCE / "Audit/LatticeVariance/Challenge.lean").read_text(encoding="utf-8")
    copyright_header = audited.split("module\n", 1)[0]
    manifest = json.loads((LEAN / "frozen-anchors.json").read_text(encoding="utf-8"))
    anchors = {entry["id"]: entry for entry in manifest["anchors"]}
    for index in range(1, 5):
        root = f"A-P{index}"
        key = f"PlanarP{index}"
        anchor = anchors[f"thm_planar_{root}_v1"]
        if anchor["kind"] != "theorem" or anchor["state"] != "SEALED":
            raise ValueError(f"{root} must be a sealed theorem")
        path = Path(anchor["path"])
        export = anchor["export"]
        name = export.split(".")[-1]
        source = (LEAN / path).read_text(encoding="utf-8")
        statement, marker, _ = declaration(source, name).partition(
            " :=\n-- FROZEN_ANCHOR_PROOF_BEGIN\n")
        if not marker:
            raise ValueError(f"missing frozen proof boundary for {root}")
        directory = COMPARATOR / key
        directory.mkdir(exist_ok=True)

        regularity = index >= 3
        imports = set(VOCABULARY_IMPORTS)
        if regularity:
            imports.update(REGULARITY_IMPORTS)
        if index != 3:
            imports.add("Analysis.SpecialFunctions.Pow.Real")
        if index == 1:
            imports.update(("MeasureTheory.Integral.Bochner.Basic", "Probability.Moments.Variance"))
        header = copyright_header + "module\n\n" + "".join(
            f"public import Mathlib.{module}\n" for module in sorted(imports)
        )
        body = vocabulary(audited, regularity)
        closing = f"\n\nend {NAMESPACE}\n"
        write(directory / "Challenge.lean", f"""{header}
/-!
# Planar first-passage percolation, {root}

This is the statement of `{export}` from the sealed planar roots
of `paper/planar/planar.tex`. The lattice vocabulary is from the pinned FPPVariance dependency,
with the oriented percolation and usefulness definitions from the project's frozen vocabulary.
-/

{body}

{statement} := by
  sorry{closing}""")
        write(directory / "SolutionBasic.lean", f"""{header}
/-! Standalone vocabulary for `Comparator.{key}.Challenge`. -/

{body}{closing}""")

        module = ".".join(path.with_suffix("").parts)
        write(directory / "Solution.lean", f"""module

public import Comparator.{key}.SolutionBasic
import {module}

/-!
# Planar first-passage percolation, {root} solution

The standalone vocabulary agrees with the sealed theorem's vocabulary by unfolding.
-/

public section

{OPEN}
namespace {NAMESPACE}

{statement} := by
  exact @{export}
    F inferInstance hexp huse₀ huse P ‹IsProbabilityMeasure P› hP μ hμ{closing}""")
        write(directory / "comparator.json", json.dumps({
            "challenge_module": f"Comparator.{key}.Challenge",
            "solution_module": f"Comparator.{key}.Solution",
            "theorem_names": [f"{NAMESPACE}.{name}"],
            "definition_names": [],
            "permitted_axioms": ["propext", "Quot.sound", "Classical.choice"],
            "enable_nanoda": True,
        }, indent=2) + "\n")


if __name__ == "__main__":
    main()
