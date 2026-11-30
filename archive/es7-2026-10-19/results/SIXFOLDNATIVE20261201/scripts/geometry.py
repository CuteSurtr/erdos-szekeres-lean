"""Stage 6. The geometric chain: decode every row of encoder B, compile the geometry modules (one valuation satisfies
all 2,387,083 clauses; normalization; hull alternatives; rotation sets), the 60-point witness and the implication
`finite refutation -> greatest size 60`, and run the negative controls. Needs stages 1 and 3, no SAT proof."""
import itertools
import math
from pathlib import Path
import shutil

import angular_rows
import common
import encoder_b_rows
import formulas
import names
import shared_modules
import witness

GEOMETRY = common.LEAN_SOURCES / "geometry"
RECORDED = common.read_json(common.RECEIPTS / "2026-11-25/geometric-clauses.json")
LATER = {"HexagonNormalization.lean": common.read_json(common.RECEIPTS / "2026-11-25/hexagon-normalization.json")["source_sha256"],
         "HexagonOrbitHulls.lean": common.read_json(common.RECEIPTS / "2026-11-25/orbit-hulls.json")["source_sha256"],
         **common.read_json(common.RECEIPTS / "2026-11-25/rotational-sets.json")["source_sha256"]}
PURE = ("FanChain", "PolarAngles", "BackwardFan", "HexagonNesting", "OrbitTurns")
CHAIN = ("OrientationLiterals", "PhaseOrder", "NestingClauses", "BackwardRules", "ArchivedBackwardRows", "BackwardClauses",
         "SixfoldGeometryModel", "AngularRays", "AngularClauses", "HexagonNormalization", "HexagonOrbitHulls", "SixfoldRotationSets")
B_MODULE = "ArchivedBase" + formulas.BASE["B"][:20]


def check_rows(path, offset, nest_offset):
    """The 240 phase-order rows and the 330 nesting rows of one base, read from the DIMACS file."""
    pairs = {key: offset + i + 1 for i, key in enumerate(itertools.combinations(range(1, 11), 2))}
    with path.open("rb") as source:
        if source.readline().split() != [b"p", b"cnf", b"78059", b"2387083"]:
            raise ValueError("unexpected DIMACS header")
        for i, j, k in itertools.combinations(range(1, 11), 3):
            a, b, c = pairs[i, j], pairs[j, k], pairs[i, k]
            for row in ([-a, -b, c, 0], [a, b, -c, 0]):
                if list(map(int, source.readline().split())) != row:
                    raise ValueError(f"phase-order clause differs at layers {i}, {j}, {k}")
        for _ in range(10087):
            next(source)
        for i, j in itertools.combinations(range(11), 2):
            rings = 11 - i
            orbits = (math.comb(6 * rings, 3) + 4 * rings) // 6
            for k in range(6):
                literal = nest_offset + 7634 - orbits + 4 + 6 * (j - i - 1) + k
                if list(map(int, source.readline().split())) != [literal, 0]:
                    raise ValueError(f"nesting clause differs at rings {i}, {j} and sector {k}")


def rejected(lean, source, label, marks, forbidden=()):
    entry, text = lean.run(source, source.with_suffix(".olean"), check=False, log=lean.logs / ("negative-control-" + label + ".txt"))
    ok = entry["returncode"] != 0 and "native_decide" in text and "is false" in text and all(m in text for m in marks)
    if any(f in text for f in forbidden):
        raise ValueError("a positive control failed in " + label)
    if not ok:
        raise ValueError("Lean did not reject the damaged input: " + label)
    return dict(rejected_by_lean=True, returncode=entry["returncode"])


def wrong_orientation(lean, folder):
    probe = lean.work / "controls/orientation"
    if probe.exists():
        shutil.rmtree(probe)
    probe.mkdir(parents=True)
    source = folder / "OrientationLiterals.lean"
    line = next(i for i, text in enumerate(source.read_text().splitlines(), 1) if text.startswith("private theorem all_triples"))
    shutil.copyfile(source, probe / "WrongOrbit.lean")
    shutil.copyfile(folder / "OrbitRepresentatives.txt", probe / "OrbitRepresentatives.txt")
    table = (folder / "RotationWitnesses.txt").read_text().split()
    position = encoder_b_rows.offset(0, 1, 2)
    if table[position] != "1":
        raise ValueError("the tested triple has an unexpected witness")
    table[position] = "4"
    (probe / "RotationWitnesses.txt").write_text(" ".join(table))
    result = rejected(lean, probe / "WrongOrbit.lean", "orientation", [f"WrongOrbit.lean:{line}:"])
    return dict(result, triple=[0, 1, 2], changed_witness=[1, 4])


def wrong_chain(lean, layout):
    results = []
    folder = lean.work / "controls"
    for depth, literal in ((2, 1), (3, 1), (7, 0)):
        index = layout["first_chain_row_zero_based"][depth]
        page, offset = divmod(index, shared_modules.PAGE)
        source = folder / f"WrongChain{depth}.lean"
        lines = ["import BackwardRules", "open HistoricalSixfoldBackward Erdos810.SixteenCertificate",
                 f"private def original := (readDimacs {B_MODULE}.pages[{page}]!)[{offset}]!",
                 "example : checked original = true := by native_decide",
                 f"example : checked (original.modify {literal} (fun l => (l.1, !l.2))) = true := by native_decide"]
        source.write_text("\n".join(lines) + "\n")
        result = rejected(lean, source, f"chain{depth}", [f"{source.name}:5:"], [f"{source.name}:4:"])
        results.append(dict(result, chain_length=depth, zero_based_row=index, flipped_literal_index=literal))
    return results


def wrong_angles(lean, layout):
    results = {}
    for kind, index in layout["controls"].items():
        page, offset = divmod(index + 240, shared_modules.PAGE)
        source = lean.work / "controls" / ("WrongAngle" + kind.title() + ".lean")
        source.write_text("import AngularClauses\nopen HistoricalSixfoldAngles Erdos810.SixteenCertificate\n"
                          f"private def row := (readDimacs {B_MODULE}.pages[{page}]!)[{offset}]!\n"
                          f"example : covered {index} row = true := by native_decide\n"
                          f"example : covered {index} (row.modify (row.length-1) (fun l => (l.1, !l.2))) = true := by native_decide\n")
        result = rejected(lean, source, "angle-" + kind, [f"{source.name}:5:"], [f"{source.name}:4:"])
        results[kind] = dict(result, zero_based_row=240 + index, flipped="orientation conclusion")
    return results


def main():
    parser = common.parser(__doc__)
    parser.add_argument("--formulas", type=Path, required=True)
    parser.add_argument("--cxx", default="c++")
    args = parser.parse_args()
    lean = common.Lean(args)
    shared_modules.paths(lean)
    folder = lean.work / "geometry"
    lean.add(folder)
    with common.locked(lean.work / "stage6"):
        for name, value in {**RECORDED["source_sha256"], **LATER}.items():
            if name.endswith(".lean") and common.sha(GEOMETRY / name) != value:
                raise ValueError("geometry source differs from the 25 November record: " + name)
        formulas.check(args.formulas)
        for tag, offset, nest_offset in (("A", 7634, 0), ("B", 0, 45)):
            check_rows(args.formulas / (tag + ".cnf"), offset, nest_offset)
        layout = encoder_b_rows.check(args.formulas / "B.cnf", args.formulas / "B.cnf.map.json", folder)
        angles = angular_rows.check(args.formulas / "B.cnf", args.formulas / "B.cnf.map.json", folder)
        plain = {str(k): ({str(a): b for a, b in v.items()} if isinstance(v, dict) else v) for k, v in layout.items()}
        tables = {n: common.sha(folder / n) for n in ("OrbitRepresentatives.txt", "RotationWitnesses.txt")}
        same = dict(decoded_rows=plain == RECORDED["independently_decoded_B_rows"], angular=angles == RECORDED["angular_witnesses"],
                    orbit_tables=tables == RECORDED["orientation_table_sha256"],
                    chain_table=common.sha(folder / "BackwardVariables.txt") == RECORDED["backward_variable_table_sha256"])
        print("decoded", layout["original_rows"], "rows of encoder B; equal to the record:", same, flush=True)
        if not all(same.values()):
            raise ValueError("the decoded rows differ from the record")
        axioms = {}
        for module in CHAIN:
            source, target, stamp = folder / (module + ".lean"), folder / (module + ".olean"), folder / (module + ".sha256")
            shutil.copyfile(GEOMETRY / source.name, source)
            if not (target.is_file() and stamp.is_file() and stamp.read_text().split() == [common.sha(source), common.sha(target)]):
                lean.compile(source, target)
                stamp.write_text(common.sha(source) + " " + common.sha(target) + "\n")
            axioms.update(lean.audit(module, names.GEOMETRY[module], lean.work / "audit", common.NATIVE, lean.logs / "axioms" / (module + ".txt")))
            print("compiled and imported", module, flush=True)
        controls = dict(orientation=wrong_orientation(lean, folder), chain=wrong_chain(lean, layout), angles=wrong_angles(lean, angles))
        sixty, rows = witness.build(lean, [f"Sixfold0{k}" for k in range(6)], args.cxx)
        module = "SixfoldExtremal"
        shutil.copyfile(GEOMETRY / (module + ".lean"), folder / (module + ".lean"))
        lean.compile(folder / (module + ".lean"), folder / (module + ".olean"))
        axioms.update(lean.audit(module, names.GEOMETRY[module], lean.work / "audit", common.NATIVE, lean.logs / "axioms" / (module + ".txt")))
        bridge = lean.work / "bridge"
        lean.add(bridge)
        lean.compile(common.LEAN_SOURCES / "bridge/SixfoldRotationBridge.lean", bridge / "SixfoldRotationBridge.olean")
        bridge_axioms = lean.audit("SixfoldRotationBridge", names.BRIDGE, lean.work / "audit", common.STANDARD,
                                   lean.logs / "axioms/SixfoldRotationBridge.txt")
        print("compiled and imported SixfoldRotationBridge", flush=True)
        for module in PURE:
            text = (lean.logs / "axioms" / (module + ".txt")).read_text()
            axioms.update(common.parse_axioms(text))
        standard = [n for n in axioms if set(axioms[n]) <= common.STANDARD]
        if sorted(standard) != sorted(names.STANDARD_LEMMAS):
            raise ValueError("the set of lemmas with standard axioms differs: " + str(set(standard) ^ set(names.STANDARD_LEMMAS)))
        old = {}
        for key in RECORDED:
            if key.endswith("_axioms"):
                old.update(RECORDED[key])
        for name in ("hexagon-normalization", "orbit-hulls", "rotational-sets"):
            old.update(common.read_json(common.RECEIPTS / "2026-11-25" / (name + ".json"))["independently_imported"])
        same["axioms"] = {n: sorted(a) for n, a in axioms.items()} == old
        common.save(lean.work / "receipts/stage6-geometry.json", dict(
            lean=lean.version(), decoded_rows=plain, angular_witnesses=angles, tables=tables, equal_to_25_november=same,
            negative_controls=controls, sixty_point_sets=rows, axioms=axioms, sixty_point_axioms=sixty,
            standard_axioms_only=sorted(standard), bridge_axioms=bridge_axioms))
        print(len(standard), "lemmas with standard axioms only,", len(axioms) - len(standard), "native; axioms equal to the record:", same["axioms"], flush=True)


if __name__ == "__main__":
    main()
