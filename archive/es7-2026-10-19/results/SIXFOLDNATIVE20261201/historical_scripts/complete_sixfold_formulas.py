"""Rebuild finite sixfold refutations against the two archived CNFs and independently import the results."""

import argparse
from collections import defaultdict
import fcntl
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import shutil
import tempfile

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("sixfold_assembly_environment", HERE / "Prepare proof environment.py")
environment = importlib.util.module_from_spec(spec)
spec.loader.exec_module(environment)
archive = environment.archive
central = archive.central
pages = environment.load_module("sixfold_named_pages", HERE / "Named proof pages.py")
phase = environment.reflection.phase
COMPOSITION = ["CompleteSixfoldSAT." + name for name in ("counts","b_cases","forward_of_positive","backward_of_positive")]
CONTROL = ("A", "c00100")


def audit(folder, module, names, lean, library):
    path = folder / ("Import" + module + ".lean")
    path.write_text("import " + module + "\n" + "".join("assert_no_sorry " + k + "\n#print axioms " + k + "\n" for k in names))
    results = central.engine.run_lean(lean, library, central.PROJECT, folder, path)
    if set(results) != set(names) or any(set(a) - central.EVAL for a in results.values()):
        raise ValueError("Missing imported theorem or unexpected assumptions: " + module)
    return results


def publish(path, receipt):
    if path.is_file():
        if json.loads(path.read_bytes()) != receipt:
            raise ValueError("Rebuilt theorem evidence differs: " + str(path))
    else:
        path.parent.mkdir(exist_ok=True, parents=True)
        central.save(path, receipt)


def identifiers(tag, receipt):
    return [r["cube"] for r in receipt["cases"] if r["cube"].startswith("c") and r["cube"] not in receipt["rejected_names"]]


def check_composition(work, lean, library):
    source = HERE / "FiniteSixfoldAssembly.lean"
    folder = work / "composition"
    folder.mkdir(exist_ok=True)
    destination = folder / source.name
    shutil.copyfile(source, destination)
    env = environment.path_environment(library, [folder])
    central.engine.run_lean(lean, env, central.PROJECT, folder, destination)
    assumptions = audit(folder, destination.stem, COMPOSITION, lean, env)
    publish(HERE / "Verified phase composition.json", dict(original_cnf_sha256=phase.BASE, source_sha256=central.sha(source),
            positive_cases_per_encoder=12, derived_negative_cases=12, imported=assumptions, positive_refutations_are_hypotheses=True))
    return env


def doubled_hash(base, units):
    with base.open("rb") as stream:
        if stream.readline() != b"p cnf 78059 2387083\n":
            raise ValueError("Unexpected original DIMACS header")
        result = hashlib.sha256(b"p cnf 78059 2387089\n")
        for block in iter(lambda: stream.read(4 << 20), b""):
            result.update(block)
        result.update(units)
    return result.hexdigest()


def case_identity(tag, cube, receipts, rows, raw):
    record = next(r for r in receipts[tag]["cases"] if r["cube"] == cube)
    historical = rows[record["cnf_sha256"]]
    if historical["cnf"] != phase.COLLECTION + tag + "6_cubes/" + cube + ".cnf.zst" or historical["clauses"]:
        raise ValueError("Historical certificate points to a different original formula")
    variables = receipts[tag]["ordering_variables"]
    literals = [v if bit == "1" else -v for v, bit in zip(variables, "1" + cube[1:], strict=True)]
    units = b"".join(phase.dimacs([v]) for v in literals)
    if doubled_hash(raw, units) != historical["cnf_sha256"]:
        raise ValueError("The selected base and units differ from the exact historical DIMACS")
    return historical, literals, units


def verify_leaf(tag, cube, work, lean, library, bases, cfg, receipts, rows, control):
    base = bases[tag]
    name = "SixfoldLeaf" + tag + cube
    folder = work / name
    candidate, literals, units = case_identity(tag, cube, receipts, rows, work / "shared" / (tag + ".cnf"))
    evidence = HERE / ("Controls" if control else "Checked cases") / (tag + cube + ".json")
    version = {p.name:central.sha(p) for p in [Path(__file__), Path(pages.__file__), HERE / "FiniteSixfoldAssembly.lean",
               archive.HERE / "ArchivePageSelection.lean", archive.HERE / "ArchivedLRATPages.lean",
               archive.CYC / "Select LRAT core.py", archive.CYC / "tools/lrat-trim"]}
    if folder.exists():
        cached = json.loads((folder / "Compiled proof.json").read_bytes())
        if cached["checker_files"] != version or cached["formula"] != candidate["cnf_sha256"] or cached["proof"] != candidate["proof_sha256"]:
            raise ValueError("The requested case differs from its compiled proof")
        for module, digest in cached["objects"].items():
            if central.sha(folder / (module + ".olean")) != digest:
                raise ValueError("Compiled case module changed: " + module)
        assumptions = audit(folder, name, [name + ".unsat"], lean, environment.path_environment(library, [folder]))
        if assumptions != cached["evidence"]["independent_import"]:
            raise ValueError("Independent import disagrees with the recorded case")
        publish(evidence, cached["evidence"])
        return name

    with tempfile.TemporaryDirectory(dir=work, prefix="derive-" + tag + cube + "-") as root:
        scratch = Path(root)
        built = scratch / "modules"
        built.mkdir()
        env = environment.path_environment(library, [built])
        _, proof_hash, selected, additions = central.prepare_refutation(
            candidate, cfg, scratch, scratch / "input.cnf", archive.fetch, compact=archive.retained_core)
        if proof_hash != candidate["proof_sha256"]:
            raise ValueError("Archive proof identity changed for " + name)
        # The original trace and CNF remain recoverable from the historical archive.
        for n in ["input.lrat", "trimmed.lrat", "input.cnf", "core.cnf"]:
            (scratch / n).unlink(missing_ok=True)
        positions = [int(x) for x in (scratch / "positions.txt").read_bytes().split()]
        if len(positions) != selected or positions != sorted(set(positions)) or not positions or positions[0] < 0 or positions[-1] >= base["clauses"] + 6:
            raise ValueError("Selected LRAT positions are outside the original clause set")
        groups = defaultdict(list)
        for slot in positions:
            if slot < base["clauses"]:
                key, offset = divmod(slot, base["page_size"])
            else:
                key, offset = base["pages"], slot - base["clauses"]
            groups[key].append(offset)
        (built / "selection.txt").write_text("".join(" ".join(map(str, [key, *items])) + "\n" for key,items in groups.items()))
        (built / "units.txt").write_bytes(units)
        (built / "cube.txt").write_bytes(phase.dimacs(literals))
        names, packed = pages.compile_pages(scratch / "core.lrat", built, name + "Text", lean, env, archive)
        imports = "\n".join("import " + item for item in ["ArchivePageSelection", "SixfoldEncoderReflection", base["module"], *names])
        src = built / (name + ".lean")
        src.write_text(imports + f"""
open Std.Sat ArchivedResearchCNF SixfoldEncoderReflection
namespace {name}
def cube : Cl := (Erdos810.SixteenCertificate.readDimacs (include_str "cube.txt")).head!
private def unitText := include_str "units.txt"
private def groups := readPositions (include_str "selection.txt")
private def proofPages : List String := {" ++ ".join(n+".pages" for n in names)}
private theorem checked : CNF.Unsat (formula ({base["module"]}.pages ++ #[unitText])) := by
  apply unsat_of_selected_pages _ groups proofPages
  native_decide
theorem unsat : CNF.Unsat (formula {base["module"]}.pages ++ cubeUnits cube) := by
  have parsed : Erdos810.SixteenCertificate.readDimacs unitText = cubeUnits cube := by native_decide
  have layout (b : Array String) (s : String) :
      formula (b ++ #[s]) = formula b ++ Erdos810.SixteenCertificate.readDimacs s := by
    simp [formula]
  rw [← parsed, ← layout]
  exact checked
end {name}
""")
        central.engine.run_lean(lean, env, central.PROJECT, built, src)
        axioms = audit(built, name, [name + ".unsat"], lean, env)
        identity = dict(encoder=tag, cube=cube, signed_literals=literals, original_base_sha256=base["base_sha256"],
                        original_cnf=candidate["cnf"], original_cnf_sha256=candidate["cnf_sha256"],
                        archived_proof=candidate["proof"], archived_proof_sha256=proof_hash,
                        historical_raw_proof_bytes=candidate["raw_bytes"], selected_clauses=selected,
                        derived_clauses=additions, positions_sha256=central.sha(scratch / "positions.txt"),
                        selection_sha256=central.sha(built / "selection.txt"), core_lrat_sha256=packed["core_sha256"],
                        page_sha256=packed["pages"], module_source_sha256=packed["compiler_inputs"],
                        leaf_source_sha256=central.sha(src), theorem=name + ".unsat", independent_import=axioms)
        objects = dict(packed["objects"], **{name:central.sha(src.with_suffix(".olean"))})
        central.save(built / "Compiled proof.json", dict(checker_files=version, formula=candidate["cnf_sha256"],
                     proof=proof_hash, objects=objects, evidence=identity))
        os.replace(built, folder)
        publish(evidence, identity)
        print("Independently imported", tag, cube, len(packed["pages"]), "LRAT pages", flush=True)
    return name


def close_all(work, lean, library, receipts):
    names = {tag:["SixfoldLeaf" + tag + key for key in identifiers(tag, receipts[tag])] for tag in "AB"}
    modules = names["A"] + names["B"]
    if len(modules) != 24 or len(set(modules)) != 24:
        raise ValueError("Expected 24 distinct positive cases")
    env = environment.path_environment(library, [work / module for module in modules])
    folder = work / "conclusions"
    folder.mkdir(exist_ok=True)
    env = environment.path_environment(env, [folder])
    name = "HistoricalSixfoldFiniteConclusions"
    source = "\n".join("import " + mod for mod in ["FiniteSixfoldAssembly", *modules])
    source += "\nopen Std.Sat ArchivedResearchCNF SixfoldEncoderReflection CompleteSixfoldSAT\nnamespace " + name + "\n"
    for tag, group in names.items():
        source += "private def list" + tag + " : List Cl := [" + ", ".join(n + ".cube" for n in group) + "]\n"
        source += f"private theorem same{tag} : positive{tag} = list{tag} := by native_decide\n"
        source += f"private theorem covers{tag} (c : Cl) (member : c ∈ positive{tag}) : CNF.Unsat (formula HistoricalSixfoldPhase{tag}.base ++ cubeUnits c) := by\n"
        source += f"  rw [same{tag}] at member\n  simp only [list{tag}, List.mem_cons, List.not_mem_nil, or_false] at member\n"
        source += "  rcases member with " + " | ".join("h" for _ in group) + "\n"
        source += "".join("  · subst c\n    exact " + n + ".unsat\n" for n in group)
    source += """
theorem positive_A_unsat : CNF.Unsat (formula HistoricalSixfoldPhaseA.base ++ HistoricalSixfoldPhaseA.gate) :=
  forward_of_positive coversA
theorem B_unsat : CNF.Unsat (formula HistoricalSixfoldPhaseB.base) :=
  backward_of_positive coversA coversB
end HistoricalSixfoldFiniteConclusions
"""
    src = folder / (name + ".lean")
    src.write_text(source)
    central.engine.run_lean(lean, env, central.PROJECT, folder, src)
    axioms = audit(folder, name, [name + ".positive_A_unsat", name + ".B_unsat"], lean, env)
    publish(HERE / "Complete finite refutations.json", dict(original_formula_sha256=phase.BASE, positive_cases=24,
            unconditional_original_B=True, A_gate=receipts["A"]["ordering_variables"][0],
            source_sha256=central.sha(src), cases={m:central.sha(work / m / "Compiled proof.json") for m in modules},
            independent_import=axioms))
    print("Imported the unconditional historical B refutation and the gated A refutation", flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--work", type=Path, required=True)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--composition-only", action="store_true")
    mode.add_argument("--control", action="store_true", help="Exercise a small real archived refutation through the complete leaf checker")
    mode.add_argument("--case", help="Check one historical positive case, such as A/c10000")
    args = parser.parse_args()
    work = args.work.resolve()
    work.mkdir(exist_ok=True, parents=True)
    with (work / ".assembly.lock").open("a+") as guard:
        fcntl.flock(guard, fcntl.LOCK_EX)
        lean, library, bases, cfg, receipts = environment.read_or_prepare(work / "shared")
        library = check_composition(work, lean, library)
        if args.composition_only:
            return
        records = {r["cnf_sha256"]:r for r in archive.candidates() if r["cnf"].startswith(phase.COLLECTION)}
        targets = [(tag,key) for tag in "AB" for key in identifiers(tag, receipts[tag])]
        if args.control:
            targets = [CONTROL]
        elif args.case:
            targets = [(tag, key) for tag, key in targets if tag + "/" + key == args.case]
            if len(targets) != 1:
                raise ValueError("Unknown positive case")
        for tag, cube in targets:
            verify_leaf(tag, cube, work, lean, library, bases, cfg, receipts, records, args.control)
        if not args.control and not args.case:
            close_all(work, lean, library, receipts)


if __name__ == "__main__":
    main()

