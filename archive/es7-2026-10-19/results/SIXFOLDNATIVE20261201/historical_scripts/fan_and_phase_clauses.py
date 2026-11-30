"""Verify sixfold geometric rules in Lean, match order and nesting clauses in both inputs and decode the full second encoder."""
import argparse
import fcntl
import importlib.util
import itertools
import math
import os
from pathlib import Path
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("sixfold_reflection", HERE.parent / "Encoder reflection/Check encoder reflection.py")
reflection = importlib.util.module_from_spec(spec)
spec.loader.exec_module(reflection)
archive, central = reflection.archive, reflection.central
row_spec = importlib.util.spec_from_file_location("archived_backward_rows", HERE / "Check backward encoder rows.py")
backward_rows = importlib.util.module_from_spec(row_spec)
row_spec.loader.exec_module(backward_rows)
angle_spec = importlib.util.spec_from_file_location("archived_angular_rows", HERE / "Check angular encoder rows.py")
angular_rows = importlib.util.module_from_spec(angle_spec)
angle_spec.loader.exec_module(angular_rows)
FANS = ["ErdosSzekeres.SixfoldEncoding." + name for name in
        ("polygon_of_fan", "polygon_of_rotated_fan", "reach_start", "reach_extend", "octagon_of_reach_seven",
         "terminal_clause", "tangent_support", "terminal_clause_in_disk")]
ORDERS = ["HistoricalSixfoldOrder." + name for name in
          ("assign_pair", "assign_outside", "rows_true", "order_true", "historical_order_clauses")]
POLAR = ["ErdosSzekeres.SixfoldEncoding." + name for name in
         ("polar_radius", "orient_polar", "sin_split_strict", "polar_outer_middle",
          "polar_surrounding", "terminal_clause_for_rings")]
HEXAGON = ["ErdosSzekeres.SixfoldEncoding." + name for name in
           ("polar_same_circle", "hex_edge_nonnegative", "nested_hexagon_edge")]
NESTING = ["HistoricalSixfoldNesting." + name for name in
           ("nested_edge_signs", "archived_B_nesting", "historical_order_and_nesting")]
BACKWARD = ["ErdosSzekeres.SixfoldEncoding." + name for name in
            ("backward_start", "backward_extend", "forward_of_backward_seven", "backward_terminal_for_rings")]
ORBITS = ["ErdosSzekeres.SixfoldEncoding." + name for name in
          ("sector_angle_lt_iff", "angle_antipode", "angle_next_turn", "polar_next_turn",
           "next_hex_vertex", "advance_sector_val", "turn_rotate_sectors", "turn_permutations")]
LITERALS = ["HistoricalSixfoldOrbits." + name for name in
            ("layout_count", "valid_witness", "signed_turn", "literal_truth", "dimacs_range", "other_variables",
             "archived_literal_evaluates", "all_literals_in_general_position")]
RULES = ["HistoricalSixfoldBackward." + name for name in ("checked_witness", "variable_layout")]
ARCHIVED_RULES = ["HistoricalSixfoldBackward." + name for name in ("archived_rule_count", "archived_rules")]
CHAIN_CLAUSES = ["HistoricalSixfoldBackward." + name for name in
                 ("auxiliary_true", "negative_turn_true", "rule_true", "historical_backward_clauses")]
MODEL = ["HistoricalSixfoldGeometry." + name for name in
         ("label_point", "model_phase_clauses", "model_phase_pair", "model_positive_turn", "model_nesting_clauses",
          "outside_angular_block", "angular_block_of_refutation")]
RAYS = ["HistoricalSixfoldAngles." + name for name in
        ("rank_lt_iff", "rank_eq_iff", "point_at_lift", "before_iff", "positive_of_circle_order")]
ANGLES = ["HistoricalSixfoldAngles." + name for name in
          ("historical_angular_clauses", "geometric_model", "convex_octagon_of_refutation")]


def check_rows(path, offset, nest_offset):
    pairs = {key: offset + i + 1 for i, key in enumerate(itertools.combinations(range(1, 11), 2))}
    with path.open("rb") as source:
        if source.readline().split() != [b"p", b"cnf", b"78059", b"2387083"]:
            raise ValueError("Unexpected historical DIMACS header")
        for i, j, k in itertools.combinations(range(1, 11), 3):
            a, b, c = pairs[i, j], pairs[j, k], pairs[i, k]
            for row in ([-a, -b, c, 0], [a, b, -c, 0]):
                if list(map(int, source.readline().split())) != row:
                    raise ValueError(f"Phase-order clause differs at layers {i}, {j}, {k}")
        for _ in range(10087):
            next(source)
        for i, j in itertools.combinations(range(11), 2):
            rings = 11 - i
            orbits = (math.comb(6 * rings, 3) + 4 * rings) // 6
            for k in range(6):
                literal = nest_offset + 7634 - orbits + 4 + 6 * (j - i - 1) + k
                if list(map(int, source.readline().split())) != [literal, 0]:
                    raise ValueError(f"Nesting clause differs at rings {i}, {j} and sector {k}")


def original_modules(shared, lean, env):
    shared.mkdir(parents=True, exist_ok=True)
    inventory = {row["path"]: row for row in archive.storage.inventory()}
    hashes = reflection.phase.BASE
    for tag, offset, nest_offset in (("A", 7634, 0), ("B", 0, 45)):
        cnf = shared / (tag + ".cnf")
        if not cnf.exists():
            with tempfile.TemporaryDirectory(dir=shared) as scratch:
                staging = Path(scratch) / "original.cnf"
                name = reflection.phase.COLLECTION + tag + "6.cnf.zst"
                with archive.data_stream(name, (inventory, Path(scratch))) as source, staging.open("xb") as out:
                    shutil.copyfileobj(source, out, 4 << 20)
                if central.sha(staging) != hashes[tag]:
                    raise ValueError("Recovered historical formula differs for " + tag)
                try:
                    os.link(staging, cnf)
                except FileExistsError:
                    pass
        if cnf.is_symlink() or central.sha(cnf) != hashes[tag]:
            raise ValueError("Historical formula checksum differs for " + tag)
        check_rows(cnf, offset, nest_offset)
        module, env = archive.paging.compile_base(cnf, shared / "bases", lean, env, central)
        if (module["variables"], module["clauses"]) != (78059, 2387083):
            raise ValueError("Archived paged formula dimensions differ")
    return env


def check_module(stem, names, folder, repo, lean, env, allowed):
    source = folder / (stem + ".lean")
    shutil.copyfile(HERE / source.name, source)
    central.engine.run_lean(lean, env, repo, folder, source)
    audit = folder / ("Import" + stem + ".lean")
    audit.write_text("import " + stem + "\nimport Mathlib.Util.AssertNoSorry\n" +
                     "".join("assert_no_sorry " + n + "\n#print axioms " + n + "\n" for n in names))
    assumptions = central.engine.run_lean(lean, env, repo, folder, audit)
    # Constructive statements sometimes have no axioms. The independent import
    # checks every name above, even when Lean prints no dependency list for it.
    if set(assumptions) - set(names) or any(set(group) - allowed for group in assumptions.values()):
        raise ValueError("Unexpected axiom dependency in " + stem)
    if not assumptions.get(names[-1]):
        raise ValueError("Missing audit output for the main theorem in " + stem)
    return {name: assumptions.get(name, []) for name in names}

def reject_wrong_orientation(folder, lean, geom):
    source = folder / "OrientationLiterals.lean"
    check_line = next(i for i, line in enumerate(source.read_text().splitlines(), 1)
                      if line.startswith("private theorem all_triples"))
    with tempfile.TemporaryDirectory(dir=folder) as tmp:
        probe = Path(tmp)
        target = probe / "WrongOrbit.lean"
        shutil.copyfile(source, target)
        shutil.copyfile(folder / "OrbitRepresentatives.txt", probe / "OrbitRepresentatives.txt")
        witnesses = (folder / "RotationWitnesses.txt").read_text().split()
        position = backward_rows.offset(0, 1, 2)
        if witnesses[position] != "1":
            raise ValueError("The tested canonical triple has an unexpected witness")
        witnesses[position] = "4"
        wrong = probe / "RotationWitnesses.txt"
        wrong.write_text(" ".join(witnesses))
        env = dict(geom, LEAN_PATH=str(probe) + os.pathsep + geom["LEAN_PATH"])
        try:
            central.engine.run_lean(lean, env, central.CHECKOUT, probe, target)
        except RuntimeError as exc:
            message = str(exc)
            if f"WrongOrbit.lean:{check_line}:" not in message or "native_decide" not in message or "is false" not in message:
                raise
        else:
            raise ValueError("Lean accepted the wrong orientation polarity")
        return dict(triple=[0, 1, 2], changed_witness=[1, 4], rejected_by="all_triples", wrong_table_sha256=central.sha(wrong))


def reject_wrong_chain_literals(folder, lean, env, layout):
    rejected = []
    for depth, literal in ((2, 1), (3, 1), (7, 0)):
        index = layout["first_chain_row_zero_based"][depth]
        page, offset = divmod(index, archive.paging.PAGE)
        source = folder / f"WrongChain{depth}.lean"
        lines = [
            "import BackwardRules",
            "open HistoricalSixfoldBackward Erdos810.SixteenCertificate",
            f"private def original := (readDimacs ArchivedBase479e31a9e8d58d752c86.pages[{page}]!)[{offset}]!",
            "example : checked original = true := by native_decide",
            f"example : checked (original.modify {literal} (fun l => (l.1, !l.2))) = true := by native_decide",
        ]
        source.write_text("\n".join(lines) + "\n")
        try:
            central.engine.run_lean(lean, env, central.PROJECT, folder, source)
        except RuntimeError as exc:
            message = str(exc)
            if f"{source.name}:{len(lines)}:" not in message or "native_decide" not in message or "is false" not in message:
                raise
            if f"{source.name}:{len(lines)-1}:" in message:
                raise ValueError("The original clause failed its positive control") from exc
        else:
            raise ValueError("Lean accepted a backward-chain clause with reversed polarity")
        rejected.append(dict(chain_length=depth, zero_based_row=index, flipped_literal_index=literal))
    return rejected


def reject_wrong_angular_literals(folder, lean, env, layout):
    rejected = {}
    for kind, index in layout["controls"].items():
        page, offset = divmod(index + 240, archive.paging.PAGE)
        source = folder / ("WrongAngle" + kind.title() + ".lean")
        source.write_text(
            "import AngularClauses\nopen HistoricalSixfoldAngles Erdos810.SixteenCertificate\n"
            f"private def row := (readDimacs ArchivedBase479e31a9e8d58d752c86.pages[{page}]!)[{offset}]!\n"
            f"example : covered {index} row = true := by native_decide\n"
            f"example : covered {index} (row.modify (row.length-1) (fun l => (l.1, !l.2))) = true := by native_decide\n")
        try:
            central.engine.run_lean(lean, env, central.PROJECT, folder, source)
        except RuntimeError as exc:
            message = str(exc)
            if (f"{source.name}:5:" not in message or f"{source.name}:4:" in message or
                    "native_decide" not in message or "is false" not in message):
                raise
        else:
            raise ValueError("Lean accepted the reversed angular conclusion")
        rejected[kind] = dict(zero_based_row=240+index, flipped="orientation conclusion")
    return rejected


def join_refutation(root, folder, lean, combined):
    proof = HERE.parent / "Complete finite refutations"
    spec = importlib.util.spec_from_file_location("complete_sixfold_proofs", proof / "Check complete sixfold formulas.py")
    six = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(six)
    root.mkdir(parents=True, exist_ok=True)
    with (root / ".assembly.lock").open("a+") as guard:
        fcntl.flock(guard, fcntl.LOCK_EX)
        compiler, library, bases, cfg, history = six.environment.read_or_prepare(root/"shared")
        if central.sha(compiler) != central.sha(lean):
            raise ValueError("The geometry and finite modules use different compilers")
        library = six.check_composition(root, lean, library)
        records = {r["cnf_sha256"]:r for r in six.archive.candidates() if r["cnf"].startswith(six.phase.COLLECTION)}
        modules = [six.verify_leaf(tag, cube, root, lean, library, bases, cfg, history, records, False)
                   for tag in "AB" for cube in six.identifiers(tag, history[tag])]
        six.close_all(root, lean, library, history)
        env = six.environment.path_environment(library, [folder, root/"conclusions", *(root/name for name in modules)])
        env = dict(env, LEAN_PATH=env["LEAN_PATH"] + os.pathsep + combined["LEAN_PATH"])
        result = check_module("ArchivedNormalizedOctagon", ["HistoricalSixfoldAngles.convex_octagon"],
                              folder, central.PROJECT, lean, env, central.EVAL)
        return dict(independent_import=result, checked_cases=len(modules), finite_proof_sha256=central.sha(proof/"Complete finite refutations.json"),
                    geometric_model_sha256=central.sha(HERE/"Verified geometric clauses.json"),
                    source_sha256=central.sha(HERE/"ArchivedNormalizedOctagon.lean"), original_B_sha256=reflection.phase.BASE["B"])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--work", type=Path, required=True)
    parser.add_argument("--shared", type=Path, help="Reuse the common historical CNF working directory")
    parser.add_argument("--refutation-work", type=Path, help="Also rebuild or import the 24 finite cases and prove the convex octagon theorem")
    opts = parser.parse_args()
    work = opts.work.resolve()
    work.mkdir(parents=True, exist_ok=True)
    shared = opts.shared.resolve() if opts.shared else (opts.refutation_work.resolve()/"shared" if opts.refutation_work else work/"bases-and-inputs")
    with (work / ".check.lock").open("a+") as lock, tempfile.TemporaryDirectory(dir=work) as temp:
        fcntl.flock(lock, fcntl.LOCK_EX)
        folder = Path(temp)
        lean, geom = central.environment(central.CHECKOUT, folder)
        fan_audit = check_module("FanChain", FANS, folder, central.CHECKOUT, lean, geom, central.STANDARD)
        polar_audit = check_module("PolarAngles", POLAR, folder, central.CHECKOUT, lean, geom, central.STANDARD)
        backward_audit = check_module("BackwardFan", BACKWARD, folder, central.CHECKOUT, lean, geom, central.STANDARD)
        hex_audit = check_module("HexagonNesting", HEXAGON, folder, central.CHECKOUT, lean, geom, central.STANDARD)
        orbit_audit = check_module("OrbitTurns", ORBITS, folder, central.CHECKOUT, lean, geom, central.STANDARD)
        _, env = central.environment(central.PROJECT, folder)
        env = original_modules(shared, lean, env)
        arch_root = Path(archive.storage.settings()["original_root"])
        mapping = arch_root / "es8-c6-octagon-2026-11-03/encb/B_m6K8t11.cnf.map.json"
        layout = backward_rows.check(shared / "B.cnf", mapping, folder)
        angles = angular_rows.check(shared / "B.cnf", mapping, folder)
        literal_audit = check_module("OrientationLiterals", LITERALS, folder, central.CHECKOUT, lean, geom, central.EVAL)
        negative_control = reject_wrong_orientation(folder, lean, geom)
        order_audit = check_module("PhaseOrder", ORDERS, folder, central.PROJECT, lean, env, central.EVAL)
        combined = dict(env, LEAN_PATH=env["LEAN_PATH"] + os.pathsep + geom["LEAN_PATH"])
        nest_audit = check_module("NestingClauses", NESTING, folder, central.PROJECT, lean, combined, central.EVAL)
        rule_audit = check_module("BackwardRules", RULES, folder, central.PROJECT, lean, combined, central.EVAL)
        archived_rules = check_module("ArchivedBackwardRows", ARCHIVED_RULES, folder, central.PROJECT, lean, combined, central.EVAL)
        chain_audit = check_module("BackwardClauses", CHAIN_CLAUSES, folder, central.PROJECT, lean, combined, central.EVAL)
        model_audit = check_module("SixfoldGeometryModel", MODEL, folder, central.PROJECT, lean, combined, central.EVAL)
        ray_audit = check_module("AngularRays", RAYS, folder, central.PROJECT, lean, combined, central.EVAL)
        angle_audit = check_module("AngularClauses", ANGLES, folder, central.PROJECT, lean, combined, central.EVAL)
        wrong_chain = reject_wrong_chain_literals(folder, lean, combined, layout)
        wrong_angles = reject_wrong_angular_literals(folder, lean, combined, angles)
        record = dict(original_formula_sha256=reflection.phase.BASE, clauses_per_formula=2387083,
                      phase_order_rows_per_formula=240, phase_order_variable_count=45,
                      phase_order_dimacs_first_variable={"A": 7635, "B": 1}, fan_chain_vertices=7,
                      polygon_vertices=8, nesting_rows_per_formula=330, nesting_row_indices_zero_based=[10327,10657],
                      geometric_axioms=fan_audit, polar_axioms=polar_audit, regular_hexagon_axioms=hex_audit,
                      phase_order_axioms=order_audit, archive_nesting_axioms=nest_audit, backward_fan_axioms=backward_audit,
                      orientation_orbit_axioms=orbit_audit, archived_literal_axioms=literal_audit, independently_decoded_B_rows=layout,
                      orientation_negative_control=negative_control,
                      backward_rule_axioms=rule_audit, archived_backward_layout_axioms=archived_rules,
                      archived_backward_geometry_axioms=chain_audit, backward_negative_controls=wrong_chain,
                      backward_rows_B=sum(layout[f"chain_length_{n}"] for n in range(2, 8)),
                      common_assignment_axioms=model_audit, common_assignment_B_rows=layout["original_rows"],
                      angular_witnesses=angles, angular_ray_axioms=ray_audit, archived_angular_geometry_axioms=angle_audit,
                      angular_negative_controls=wrong_angles,
                      angular_block_zero_based=[240,10327],
                      backward_variable_table_sha256=central.sha(folder/"BackwardVariables.txt"),
                      orientation_table_sha256={name: central.sha(folder/name) for name in
                                                ("OrbitRepresentatives.txt", "RotationWitnesses.txt")},
                      source_sha256={name: central.sha(HERE/name) for name in
                                     ("FanChain.lean", "PolarAngles.lean", "HexagonNesting.lean", "PhaseOrder.lean",
                                      "NestingClauses.lean", "BackwardFan.lean", "OrbitTurns.lean",
                                      "OrientationLiterals.lean", "BackwardRules.lean", "ArchivedBackwardRows.lean",
                                      "BackwardClauses.lean", "SixfoldGeometryModel.lean", "AngularRays.lean", "AngularClauses.lean",
                                      "Check angular encoder rows.py", "Check backward encoder rows.py", Path(__file__).name)})
        central.save(HERE / "Verified geometric clauses.json", record)
        print("Lean imported the common geometric model of all", record["common_assignment_B_rows"], "clauses of encoder B.", flush=True)
        if opts.refutation_work:
            conclusion = join_refutation(opts.refutation_work.resolve(), folder, lean, combined)
            central.save(HERE / "Verified normalized octagon.json", conclusion)
            print("Lean independently imported the normalized convex octagon theorem with all 24 finite cases.", flush=True)


if __name__ == "__main__":
    main()
