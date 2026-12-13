#!/usr/bin/env python3
"""Regenerate the seven lattice Comparator keys from the pinned Lean sources.

Run with python3 Comparator/tools/gen_lattice.py from lean/. The lattice and
Euclidean vocabulary comes from FPPVariance's audited LatticeVariance Challenge
and matching CurvatureVariance statements. The planar vocabulary and theorem
types come from the frozen files named in the project's manifest.
"""
import json
from pathlib import Path
import re
import textwrap

LEAN = Path(__file__).resolve().parents[2]
PACKAGES = LEAN / ".lake/packages"
FPPVARIANCE = PACKAGES / "FPPVariance"
AUDIT = FPPVARIANCE / "Audit/LatticeVariance/Challenge.lean"
STATEMENTS = FPPVARIANCE / "CurvatureVariance/Statements"
FROZEN_DEFS = Path("FPPFluctuations/Frozen/Lattice/Defs")
NS = "FPPFluctuationsChallenge"

# The additional explicit arguments after the shared law and time-constant binders.
EXTRA_ARGS = {
    "LatticeL1": "",
    "LatticeL2": "",
    "LatticeL3": "",
    "LatticeL4a": "p a b u₀ hp ha hb hu₀",
    "LatticeL4b": "C n₀",
    "LatticeL5": "t₀ ht₀ d₀ D₀ b₀ δ r hd₀ hD₀ hδ hδ₁ hr hG",
    "LatticeL6": "t₀ ht₀ κ K b₀ r hκ hr hG",
}

SCOPE = """open MeasureTheory ProbabilityTheory Filter Set
open scoped NNReal ENNReal Topology
"""


def read(path: Path) -> str:
    return path.read_text(encoding="utf-8")


def definition(source: str, name: str) -> str:
    """Copy one documented definition from the source, excluding module scaffolding."""
    pattern = (r"^/-- (?:(?!-/)[\s\S])*?-/\n"
               rf"(?:noncomputable )?(?:abbrev|def) {re.escape(name)}\b"
               r"[^\n]*(?:\n +[^\n]+)*")
    matches = re.findall(pattern, source, flags=re.MULTILINE)
    if len(matches) != 1:
        raise ValueError(f"Expected one documented definition of {name}")
    return matches[0]


def vocabulary(anchor: dict) -> str:
    audit = read(AUDIT)
    chunks = [definition(audit, name) for name in
              ("Vertex", "latticeGraph", "Edge", "Config", "walkCost", "passageTime")]
    chunks += [definition(audit, name) for name in ("Pt", "point")]
    for path in ("Space/PtNorm", "Weights/IsIIDWeights", "TimeConstant/IsTimeConstant"):
        chunks.append(definition(read(STATEMENTS / f"{path}.lean"), path.split("/")[-1]))

    frozen = {Path(item["path"]) for item in anchor["definition_closure"]}
    for name in ("MinWeight", "Vtx", "Pt2", "SlopeCost", "SecondDiff", "ScaleR",
                 "IsC1HolderOnCircle"):
        path = FROZEN_DEFS / f"{name}.lean"
        if path in frozen:
            lean_name = name if name.startswith("Is") else name[0].lower() + name[1:]
            chunks.append(definition(read(LEAN / path), lean_name))
            frozen.remove(path)
    if frozen:
        raise ValueError(f"Unexpected frozen vocabulary for {anchor['id']}: {frozen}")
    return "\n\n".join(chunks)


def mathlib_imports(key: str) -> list[str]:
    imports = [
        "Mathlib.Analysis.InnerProductSpace.PiL2",
        "Mathlib.Analysis.InnerProductSpace.ProdL2",
        "Mathlib.Analysis.Normed.Module.Seminorm.Basic",
        "Mathlib.Analysis.SpecialFunctions.Pow.Real",
        "Mathlib.Combinatorics.SimpleGraph.Walk.Basic",
        "Mathlib.MeasureTheory.Integral.Bochner.Basic",
        "Mathlib.Probability.HasLaw",
        "Mathlib.Probability.Independence.Basic",
    ]
    if key in {"LatticeL3", "LatticeL4a", "LatticeL4b", "LatticeL6"}:
        imports.append("Mathlib.Algebra.Order.Round")
    if key == "LatticeL2":
        imports.append("Mathlib.Analysis.Calculus.FDeriv.Basic")
    if key not in {"LatticeL2", "LatticeL5"}:
        imports.append("Mathlib.Probability.Moments.Variance")
    return sorted(imports)


def module_header(imports: list[str], title: str, doc: str, proof_import: str = "") -> str:
    block = "\n".join(f"public import {name}" for name in imports)
    if proof_import:
        block += f"\nimport {proof_import}"
    return f"module\n\n{block}\n\n/-!\n# {title}\n\n{doc}\n-/\n\n"


def write(path: Path, contents: str) -> None:
    data = contents.encode("utf-8")
    if not path.exists() or path.read_bytes() != data:
        path.write_bytes(data)


def generate(key: str, root: str, anchor: dict) -> None:
    if anchor["state"] != "SEALED":
        raise ValueError(f"Expected a sealed anchor for {root}")
    frozen_path = Path(anchor["path"])
    export = anchor["export"]
    name = export.rsplit(".", 1)[-1]
    prefix, marker, _ = read(LEAN / frozen_path).partition("\n-- FROZEN_ANCHOR_PROOF_BEGIN\n")
    doc_start = prefix.index("/--")
    statement = prefix[doc_start:]
    if not marker or not statement.endswith(" :=") or f"\ntheorem {name} " not in statement:
        raise ValueError(f"Unexpected frozen declaration layout in {frozen_path}")

    imports = mathlib_imports(key)
    body = f"@[expose] public section\n\n{SCOPE}\nnamespace {NS}\n\n{vocabulary(anchor)}"
    footer = f"\n\nend {NS}\n"
    challenge = module_header(imports, f"{root} in Mathlib terms", f"""\
The planar lattice first-passage percolation statement of the sealed anchor
`{export}` in the lattice drafts.

The nearest-neighbour lattice, walk cost, passage time and Euclidean coordinates are copied from
`Audit/LatticeVariance/Challenge.lean` of FPPVariance (Scott Armstrong and Ahmed Bou-Rabee,
Apache 2.0). The i.i.d. law and almost sure time-constant predicates and the type of norms come
from that dependency's CurvatureVariance statements. The planar definitions and theorem statement
are copied from the frozen lattice declarations.""")
    basic = module_header(imports, f"Definitions for {root}",
                          f"The Mathlib vocabulary of `Comparator.{key}.Challenge`.")
    solution = module_header(
        [f"Comparator.{key}.SolutionBasic"],
        f"Solution for {root}",
        f"The Challenge's vocabulary agrees by unfolding with the seal's.\n"
        f"The proof applies `{export}`.",
        proof_import=".".join(frozen_path.with_suffix("").parts),
    )
    # The configuration types agree by unfolding. Pass the probability instances explicitly
    # because typeclass search uses reduced transparency.
    args = ("F ‹IsProbabilityMeasure F› hexp hatom P ‹IsProbabilityMeasure P› hP μ hμ "
            + EXTRA_ARGS[key]).rstrip()
    proof = textwrap.fill(f"exact @{export} {args}", width=100,
                          initial_indent="  ", subsequent_indent="    ")
    directory = LEAN / "Comparator" / key
    directory.mkdir(exist_ok=True)
    write(directory / "Challenge.lean", challenge + body + "\n\n" + statement + " by\n  sorry" + footer)
    write(directory / "SolutionBasic.lean", basic + body + footer)
    write(directory / "Solution.lean", solution + f"public section\n\n{SCOPE}\nnamespace {NS}\n\n"
          + statement + f" by\n{proof}" + footer)
    config = {
        "challenge_module": f"Comparator.{key}.Challenge",
        "solution_module": f"Comparator.{key}.Solution",
        "theorem_names": [f"{NS}.{name}"],
        "definition_names": [],
        "permitted_axioms": ["propext", "Quot.sound", "Classical.choice"],
        "enable_nanoda": True,
    }
    write(directory / "comparator.json", json.dumps(config, indent=2) + "\n")


def main() -> None:
    manifest = json.loads(read(LEAN / "frozen-anchors.json"))
    anchors = {entry["id"]: entry for entry in manifest["anchors"]}
    for key in EXTRA_ARGS:
        root = f"A-{key.removeprefix('Lattice')}D"
        generate(key, root, anchors[f"thm_lattice_{root}_v1"])


if __name__ == "__main__":
    main()
