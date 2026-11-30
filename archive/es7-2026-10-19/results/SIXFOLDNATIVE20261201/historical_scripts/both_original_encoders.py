"""Verify the inverse signed reflection and use the archived B refutation to close the entire A formula."""
import argparse
import fcntl
import importlib.util
import json
from pathlib import Path
import subprocess

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("historical_complete_sixfold", HERE.parent / "Check complete sixfold formulas.py")
six = importlib.util.module_from_spec(spec)
spec.loader.exec_module(six)
reflection = six.environment.reflection
central = six.central
MODEL = "HistoricalSixfoldInverseModels"
FINAL = "HistoricalSixfoldBothEncoders"

def inverse_permutation(forward, target):
    if central.sha(forward) != reflection.MAP_SHA:
        raise ValueError("The signed forward permutation differs")
    entries = list(map(int, forward.read_text().split()))
    inverse = [0] * reflection.VARIABLES
    for i, v in enumerate(entries, 1):
        if not 1 <= abs(v) <= len(inverse) or inverse[abs(v)-1]:
            raise ValueError("The forward map is not a signed permutation")
        inverse[abs(v)-1] = i if v > 0 else -i
    if len(entries) != len(inverse) or not all(inverse):
        raise ValueError("Incomplete inverse map")
    target.write_text("".join(str(v) + "\n" for v in inverse))
    return central.sha(target)

def proof_pages(links, folder, lean, env):
    names = []
    remaining = reflection.CLAUSES
    with links.open("rb") as stream:
        while remaining:
            pages = []
            for _ in range(24):
                if not remaining:
                    break
                count = min(remaining, reflection.PAGE)
                page = folder / ("inverse-page-" + str(len(pages)) + ".txt")
                with page.open("wb") as fp:
                    for _ in range(count):
                        row = stream.readline()
                        if not row:
                            raise ValueError("Truncated clause map")
                        fp.write(b"0 0\n" if row == b"-1 0\n" else row)
                pages.append(page)
                remaining -= count
            name = "SixfoldInverseEvidence" + str(len(names))
            src = folder / (name + ".lean")
            inputs = ",\n".join('(include_str "' + page.name + '")' for page in pages)
            src.write_text("import Init\nnamespace " + name + "\ndef pages : List String := [\n" + inputs + "\n]\nend " + name + "\n")
            central.engine.run_lean(lean, env, central.PROJECT, folder, src)
            for page in pages:
                page.unlink()
            names.append(name)
        if stream.read(1):
            raise ValueError("Unexpected extra mapped clauses")
    return names

def compile_models(root, folder, lean, env):
    shared = root / "shared"
    for tag in "AB":
        if central.sha(shared/(tag+".cnf")) != reflection.phase.BASE[tag]:
            raise ValueError("Historical base changed")
    inverse_hash = inverse_permutation(shared/"variables.txt", folder/"variables.txt")
    links = folder/"inverse-links.txt"
    program = reflection.compile_deriver(folder)
    stats = subprocess.check_output([program, shared/"B.cnf", shared/"A.cnf", folder/"variables.txt", links], text=True).strip()
    if not stats.endswith("unmatched 0"):
        raise ValueError(stats)
    units = reflection.unit_positions(shared/"A.cnf", folder/"units.txt")
    link_hash = central.sha(links)
    modules = proof_pages(links, folder, lean, env)
    names = ["HistoricalSixfoldPhaseA", "HistoricalSixfoldPhaseB", "HistoricalSixfoldReflection", *modules]
    body = (HERE/"Inverse model theorem.lean.in").read_text()
    source = folder/(MODEL+".lean")
    source.write_text("".join("import "+m+"\n" for m in names) +
                      body.replace("INVERSE_CLAUSE_PAGES", " ++ ".join(m+".pages" for m in modules)))
    central.engine.run_lean(lean, env, central.PROJECT, folder, source)
    theorem_names = [MODEL+"."+n for n in ("model_of_A", "A_unsat_of_B", "unsat_iff", "invalid_reference_rejected")]
    axioms = six.audit(folder, MODEL, theorem_names, lean, env)
    receipt = dict(source_formula="A", target_formula="B", original_formula_sha256=reflection.phase.BASE,
                   variables=reflection.VARIABLES, verified_target_clauses=reflection.CLAUSES,
                   unit_variables=units, forward_map_sha256=reflection.MAP_SHA, inverse_map_sha256=inverse_hash,
                   clause_references_sha256=link_hash, derivation_program_output=stats, source_sha256=central.sha(source),
                   invalid_reference=reflection.CLAUSES+1, independent_import=axioms)
    six.publish(HERE/"Verified inverse models.json", receipt)
    links.unlink()
    print("Lean imported both model implications and the inverse refutation transfer", flush=True)

def finish(root, folder, lean, libs, bases, cfg, history):
    library = six.check_composition(root, lean, libs)
    catalog = {r["cnf_sha256"]:r for r in six.archive.candidates() if r["cnf"].startswith(six.phase.COLLECTION)}
    modules = []
    for tag in "AB":
        for cube in six.identifiers(tag, history[tag]):
            modules.append(six.verify_leaf(tag, cube, root, lean, library, bases, cfg, history, catalog, False))
    six.close_all(root, lean, library, history)
    current = six.environment.path_environment(library, [folder, root/"conclusions", *(root/n for n in modules)])
    source = folder/(FINAL+".lean")
    source.write_text((HERE/"Both encoded refutations.lean").read_text())
    central.engine.run_lean(lean, current, central.PROJECT, folder, source)
    axioms = six.audit(folder, FINAL, [FINAL+".A_unsat", FINAL+".B_unsat"], lean, current)
    evidence = dict(original_formula_sha256=reflection.phase.BASE, variables=reflection.VARIABLES,
                    clauses_per_formula=reflection.CLAUSES, positive_cases=len(modules), extra_unit_clauses=0,
                    inverse_model_evidence_sha256=central.sha(HERE/"Verified inverse models.json"),
                    finite_case_evidence_sha256=central.sha(HERE.parent/"Complete finite refutations.json"),
                    source_sha256=central.sha(source), independent_import=axioms)
    six.publish(HERE/"Both original formulas refuted.json", evidence)
    print("Independently imported unconditional A and B refutations", flush=True)

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--work", type=Path, required=True)
    parser.add_argument("--models-only", action="store_true")
    args = parser.parse_args()
    root = args.work.resolve()
    root.mkdir(parents=True, exist_ok=True)
    folder = root/"inverse"
    folder.mkdir(exist_ok=True)
    with (root/".assembly.lock").open("a+") as lock:
        fcntl.flock(lock, fcntl.LOCK_EX)
        lean, libs, bases, cfg, history = six.environment.read_or_prepare(root/"shared")
        env = six.environment.path_environment(libs, [folder])
        compile_models(root, folder, lean, env)
        if not args.models_only:
            finish(root, folder, lean, libs, bases, cfg, history)
