"""Prove the maximum convex subset size of the archived eightfold configurations over the real plane."""
import argparse
from collections import Counter
from datetime import datetime
import importlib.util
import json
import os
from pathlib import Path
import shutil
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent

def load(name, file):
    spec = importlib.util.spec_from_file_location(name, HERE / file)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module

geometry = load("eightfold_geometry_checks", "Check eightfold configurations.py")
witnesses = load("eightfold_polygon_witnesses", "Convex witnesses.py")
SOURCES = ("PlanarBoundaryChains", "EightfoldCoordinates", "EightfoldChains", "EightfoldVerifiedChains")

def check_case(record, root, builder, lean, env, project, original_files=False):
    name = record["case"]
    n = record["n"]
    maximum = record["claimed_maximum"]
    with tempfile.TemporaryDirectory(dir=root) as folder:
        work = Path(folder)
        data = work / "cases" / name
        data.mkdir(parents=True)
        coords, bits, _, _ = geometry.regenerate(record)
        (data / "points.txt").write_bytes(coords)
        (data / "orientations.hex").write_bytes(bits)
        heights = data / "heights.hex"
        ends = data / "ends.hex"
        computed = int(subprocess.check_output(
            [builder, str(n), data / "orientations.hex", heights, ends], text=True))
        if computed != maximum:
            raise ValueError(f"{name} gave maximum {computed}, historically {maximum}")
        ids = witnesses.read_witness(data, n, maximum)
        local = dict(env, LEAN_PATH=str(work) + os.pathsep + env["LEAN_PATH"])
        point_module = "Eightfold" + name
        bound_module = "EightfoldConvex" + name
        inputs = [
            (point_module, "Case.lean.in"),
            (bound_module, "Convex size.lean.in"),
        ]
        audit_target = bound_module
        names = [point_module + "." + field for field in ("valid", "size", "gp")]
        names += [bound_module + "." + field for field in ("valid_heights", "upper", "attained")]
        record_dir = HERE / "Lean convex sizes"
        if original_files:
            if len(record["names"]) != 2:
                raise ValueError("Expected two historical point files")
            for filename, historical_name in zip(("first.pts", "second.pts"), record["names"]):
                original = geometry.historical_points(record, historical_name)
                if geometry.exact.digest(original) != record["historical_points_sha256"][historical_name]:
                    raise ValueError(f"Original digest differs for {historical_name}")
                (data / filename).write_bytes(original)
            audit_target = "EightfoldOriginal" + name
            inputs.append((audit_target, "Original point sets.lean.in"))
            names += [audit_target + "." + field for field in
                      ("same_files", "full_input", "indexed_image", "second_file", "size",
                       "gp", "upper", "attained", "rotation")]
            record_dir = HERE / "Lean original point sets"
        for module, template in inputs:
            source = work / (module + ".lean")
            body = (HERE / template).read_text().replace("CHECKEDNAME", name).replace("POINTCOUNT", str(n))
            body = body.replace("MAXIMUM", str(maximum)).replace("WITNESSINDICES", ", ".join(map(str, ids)))
            source.write_text(body)
            geometry.compile_module(source, lean, local, project)
        axioms = geometry.audit_module(work, audit_target, names, lean, local, project)
        record_dir.mkdir(exist_ok=True)
        record_data = dict(
            completed=datetime.now().astimezone().isoformat(timespec="seconds"),
            case=name, n=n, maximum=maximum, witness_indices_in_x_order=ids,
            historical_point_files=record["names"], coordinates_sha256=record["sorted_rows_sha256"],
            heights_sha256=geometry.sha(heights), endpoints_sha256=geometry.sha(ends),
            source_sha256={module: geometry.sha(work / (module + ".lean")) for module, _ in inputs},
            compiled_sha256={module: geometry.sha(work / (module + ".olean")) for module, _ in inputs},
            independent_import=True, axioms=axioms,
        )
        if original_files:
            record_data.update(original_sha256=record["historical_points_sha256"],
                               original_coordinates_in_unit_directions=True,
                               general_position=True, closed_under_45_degree_rotation=True)
        geometry.save(record_dir / (name + ".json"), record_data)
        print(name, n, "real points, largest convex subset", maximum, "at", ids, flush=True)
        return record_data

def build_tools(root, project, sysroot, original_files=False):
    lean = Path(subprocess.check_output(["lake", "env", "which", "lean"], cwd=project, text=True).strip())
    deps = subprocess.check_output(["lake", "env", "printenv", "LEAN_PATH"], cwd=project, text=True).strip()
    env = dict(os.environ, LEAN_NUM_THREADS="1", LEAN_PATH=os.pathsep.join(
        [str(root), *(str((project / d).resolve()) for d in deps.split(os.pathsep) if d)]))
    builder = root / "chain-bounds"
    command = ["c++", "-std=c++17", "-O2"]
    if sysroot:
        command += ["-isysroot", sysroot]
    subprocess.run([*command, HERE / "Chain bounds.cpp", "-o", builder], check=True)
    for module in (*SOURCES, *(("EightfoldOriginalCoordinates",) if original_files else ())):
        source = root / (module + ".lean")
        shutil.copyfile(HERE / source.name, source)
        geometry.compile_module(source, lean, env, project)
    return builder, lean, env

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--work", type=Path, required=True)
    parser.add_argument("--project", type=Path, default=Path(os.environ["LIBRARY_CHECKOUT"]))
    parser.add_argument("--case", help="Recheck one inventory entry, for example Case00")
    parser.add_argument("--original-files", action="store_true",
                        help="Prove the results on the original point files and check rotation by 45 degrees")
    parser.add_argument("--sysroot", type=Path, help="Optional SDK used to compile the height producer")
    args = parser.parse_args()
    records = json.loads((HERE / "Point configurations.json").read_bytes())
    if args.case:
        records = [r for r in records if r["case"] == args.case]
        if not records:
            parser.error("The case is absent from the inventory")
    project = args.project.resolve()
    args.work.mkdir(exist_ok=True, parents=True)
    with tempfile.TemporaryDirectory(dir=args.work) as folder:
        root = Path(folder).resolve()
        builder, lean, env = build_tools(root, project, args.sysroot, args.original_files)
        results = [check_case(r, root, builder, lean, env, project, args.original_files) for r in records]
        if not args.case:
            case_counts = Counter(r["maximum"] for r in results)
            file_counts = Counter()
            for r in results:
                file_counts[r["maximum"]] += len(r["historical_point_files"])
            summary = dict(
                completed=datetime.now().astimezone().isoformat(timespec="seconds"),
                independent_point_sets=len(results), historical_point_files=sum(file_counts.values()),
                point_sets_by_maximum=case_counts, historical_files_by_maximum=file_counts,
                all_independently_imported=all(r["independent_import"] for r in results),
                generic_sources_sha256={m: geometry.sha(HERE / (m + ".lean")) for m in SOURCES},
                checker_sha256=geometry.sha(Path(__file__)),
                lean_version=subprocess.check_output([lean, "--version"], text=True).strip(),
            )
            if args.original_files:
                summary.update(
                    historical_files_sha256={key: value for r in results for key, value in r["original_sha256"].items()},
                    all_in_general_position=all(r["general_position"] for r in results),
                    all_closed_under_45_degree_rotation=all(r["closed_under_45_degree_rotation"] for r in results),
                )
                summary["generic_sources_sha256"]["EightfoldOriginalCoordinates"] = geometry.sha(HERE / "EightfoldOriginalCoordinates.lean")
            filename = "Original geometric verification.json" if args.original_files else "Convex size verification.json"
            geometry.save(HERE / filename, summary)
if __name__ == "__main__":
    main()
