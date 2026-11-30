"""Verify the reflection from the archived B formula to the archived A formula and transfer each negative phase cube."""

import argparse
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
PARENT = HERE.parent
spec = importlib.util.spec_from_file_location("original_phase_partitions", PARENT / "Reconstruct phase cubes.py")
phase = importlib.util.module_from_spec(spec)
spec.loader.exec_module(phase)
archive = phase.archive
central = archive.central
PAGE = 8192
VARIABLES = 78059
CLAUSES = 2387083
MAP_SHA = "e4764a94e5b772918df56a34fa7f219034362eb014bb81bbe5bf2a4f830f031f"
GENERATOR = phase.RESULTS.parent / "C7UPPER/gen.py"
NAMES = ["HistoricalSixfoldReflection." + n for n in ("models", "cube_count", "phase_refutations")]


def compile_deriver(work):
    compiler = os.environ.get("CXX") or shutil.which("c++")
    if not compiler:
        raise ValueError("A C++17 compiler is required")
    options = [None]
    if sys.platform == "darwin":
        root = Path("/Library/Developer/CommandLineTools/SDKs")
        options.extend(sorted(root.glob("MacOSX[0-9]*.*.sdk"), reverse=True))
    errors = []
    for sdk in options:
        env = dict(os.environ)
        if sdk:
            env["SDKROOT"] = str(sdk)
        dest = work / "clause-derivations"
        result = subprocess.run([compiler, "-std=c++17", "-O2", HERE / "Find clause derivations.cpp", "-o", dest],
                                capture_output=True, text=True, env=env)
        if result.returncode == 0:
            return dest
        errors.append(result.stderr[-280:])
    raise RuntimeError("Could not link the clause verifier\n" + "\n".join(errors))


def original_bases(work, library, lean, project, source):
    store = ({r["path"]: r for r in archive.storage.inventory()}, work)
    originals = {}
    modules = {}
    for tag in "AB":
        if source:
            path = source / tag / "base.cnf"
        else:
            path = work / (tag + ".cnf")
            name = phase.COLLECTION + tag + "6.cnf.zst"
            with archive.data_stream(name, store) as src, path.open("wb") as dest:
                shutil.copyfileobj(src, dest, 4 << 20)
        if central.sha(path) != phase.BASE[tag]:
            raise ValueError("Changed source formula " + tag)
        module, env = archive.paging.compile_base(path, work / "bases", lean, library, central)
        library = env
        if (module["clauses"], module["variables"], module["page_size"]) != (CLAUSES, VARIABLES, PAGE):
            raise ValueError("Unexpected original formula dimensions")
        originals[tag] = path
        modules[tag] = module["module"]
    return originals, modules, env


def unit_positions(original, dest):
    index = [0] * VARIABLES
    with original.open("rb") as stream:
        next(stream)
        for i, line in enumerate(stream, 1):
            parts = line.split()
            if len(parts) == 2:
                if parts[1] != b"0":
                    raise ValueError("Malformed original unit")
                index[abs(int(parts[0]))-1] = i
    dest.write_text("".join(str(n) + "\n" for n in index))
    return sum(n != 0 for n in index)


def generate_links(work, originals, lean, env, project):
    mapping_file = work / "variables.txt"
    subprocess.run([sys.executable, "-B", HERE / "Reconstruct variable map.py", GENERATOR, mapping_file], check=True)
    if central.sha(mapping_file) != MAP_SHA:
        raise ValueError("Reflected signed variable permutation differs")
    executable = compile_deriver(work)
    file = work / "clause-links.txt"
    output = subprocess.check_output([executable, originals["A"], originals["B"], mapping_file, file], text=True).strip()
    if not output.endswith("unmatched 0"):
        raise ValueError(output)
    print(output, flush=True)
    units = unit_positions(originals["B"], work / "units.txt")
    digest = central.sha(file)
    local = []
    names = []
    rows = 0
    with file.open("rb") as links:
        while rows < CLAUSES:
            page = work / ("ReflectedLinks" + str(rows // PAGE) + ".txt")
            n = min(PAGE, CLAUSES - rows)
            with page.open("wb") as out:
                for _ in range(n):
                    pair = links.readline()
                    if not pair:
                        raise ValueError("Truncated clause derivation file")
                    out.write(b"0 0\n" if pair == b"-1 0\n" else pair)
            local.append(page)
            rows += n
            if len(local) == 24 or rows == CLAUSES:
                name = "SixfoldReflectedHints" + str(len(names))
                src = work / (name + ".lean")
                embedded = ",\n".join('(include_str "' + p.name + '")' for p in local)
                src.write_text("import Init\nnamespace " + name + "\ndef pages : List String := [\n" + embedded + "\n]\nend " + name + "\n")
                central.engine.run_lean(lean,env,project,work,src)
                for page in local:
                    page.unlink()
                local.clear()
                names.append(name)
        if links.read(1):
            raise ValueError("Extra clause derivations")
    file.unlink()
    return names, dict(clause_links_sha256=digest, unit_variables=units, derivations=output)


def cube_pairs(originals, work):
    checked = json.loads((PARENT / "Historical phase cube verification.json").read_bytes())
    rows = {r["encoder"]: r for r in checked["encoder_checks"]}
    history = phase.history()
    prefix = {}
    for tag, src in originals.items():
        with src.open("rb") as stream:
            if stream.readline() != b"p cnf 78059 2387083\n":
                raise ValueError("Unexpected historical header")
            h = hashlib.sha256(b"p cnf 78059 2387089\n")
            for data in iter(lambda: stream.read(1 << 20), b""):
                h.update(data)
            prefix[tag] = h
    pairings = []
    buffers = {"A": [], "B": []}
    for word in range(32):
        bits = f"{word:05b}"
        inverse = "".join("1" if x == "0" else "0" for x in bits)
        row = {}
        for tag, name, signs in (("A","c"+inverse,"1"+inverse), ("B","n"+bits,"0"+bits)):
            variables = rows[tag]["ordering_variables"]
            lits = [v if sign == "1" else -v for v,sign in zip(variables,signs)]
            h = prefix[tag].copy()
            h.update(b"".join(phase.dimacs([v]) for v in lits))
            if h.hexdigest() != history[tag,name]["cnf_sha256"]:
                raise ValueError("Ordering pattern disagrees with its original cube " + name)
            buffers[tag].append(phase.dimacs(lits))
            row[tag] = dict(name=name,cnf_sha256=h.hexdigest())
        pairings.append(row)
    for tag, lines in buffers.items():
        (work / (tag + "-cubes.txt")).write_bytes(b"".join(lines))
    return pairings


def run(work, project, source):
    lean, initial = central.environment(project, work)
    originals, modules, env = original_bases(work, initial, lean, project, source)
    generic = work / "SixfoldEncoderReflection.lean"
    shutil.copyfile(HERE / generic.name, generic)
    rules = central.engine.run_lean(lean,env,project,work,generic)
    if len(rules) != 2 or any(set(a) - central.STANDARD for a in rules.values()):
        raise ValueError("Unexpected assumptions in the generic reflection theorem")
    hints, info = generate_links(work, originals, lean, env, project)
    pairs = cube_pairs(originals, work)
    name = "HistoricalSixfoldReflection"
    src = work / (name + ".lean")
    imports = "\n".join("import " + m for m in [*modules.values(), *hints, "SixfoldEncoderReflection"])
    proofs = " ++ ".join(n+".pages" for n in hints)
    src.write_text(imports + f"""
open Std.Sat ArchivedResearchCNF SixfoldEncoderReflection
namespace {name}
def forward := {modules["A"]}.pages
def backward := {modules["B"]}.pages
def variables : Array Lit := ((Erdos810.SixteenCertificate.readDimacs (include_str "variables.txt")).flatMap id).toArray
private def facts : Array Nat := (((include_str "units.txt").splitOn "\\n").filterMap String.toNat?).toArray
private def evidence := {proofs}
private theorem checked : pagesChecked (original (database backward)) facts variables forward.toList evidence=true := by
  native_decide
theorem models (b : Nat → Bool) (hb : CNF.eval b (formula backward)=true) :
    CNF.eval (reflected variables b) (formula forward)=true := model_reflection checked b hb
def cases : List (Cl × Cl) := (Erdos810.SixteenCertificate.readDimacs (include_str "A-cubes.txt")).zip
    (Erdos810.SixteenCertificate.readDimacs (include_str "B-cubes.txt"))
theorem cube_count : cases.length=32 := by native_decide
private theorem all_matching : cases.all (fun p ↦ p.1.map (mapped variables)==p.2)=true := by native_decide
theorem phase_refutations (p : Cl × Cl) (hp : p∈cases)
    (forward_case : CNF.Unsat (formula forward ++ cubeUnits p.1)) :
    CNF.Unsat (formula backward ++ cubeUnits p.2) := by
  have matching : p.1.map (mapped variables)=p.2 := by simpa using (List.all_eq_true.mp all_matching p hp)
  exact transfer_refutation models matching forward_case
end {name}
""")
    print("Checking the complete signed reflection in Lean", flush=True)
    central.engine.run_lean(lean,env,project,work,src)
    independent = work / "IndependentReflectionImport.lean"
    independent.write_text("import " + name + "\n" + "".join("assert_no_sorry " + k + "\n#print axioms " + k + "\n" for k in NAMES))
    axioms = central.engine.run_lean(lean,env,project,work,independent)
    if set(axioms) != set(NAMES) or any(set(a) - central.EVAL for a in axioms.values()):
        raise ValueError("Incomplete independent import or unexpected assumptions")
    return dict(info, original_formulas=phase.BASE, clauses_per_base=CLAUSES, mapped_variables=VARIABLES,
                variable_map_sha256=MAP_SHA, cube_pairs=pairs, source_sha256=central.sha(src), generic_sha256=central.sha(generic),
                imported_axioms=axioms, lean_version=subprocess.check_output([lean,"--version"],text=True).strip())


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--work", required=True, type=Path)
    parser.add_argument("--project", type=Path, default=central.PROJECT)
    parser.add_argument("--existing-bases", type=Path, help="Use A/base.cnf and B/base.cnf after checking their original hashes")
    args = parser.parse_args()
    args.work.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=args.work) as tmp:
        result = run(Path(tmp).resolve(), args.project.resolve(), args.existing_bases)
    receipt = HERE / "Verified encoder reflection.json"
    if receipt.is_file() and json.loads(receipt.read_bytes()) != result:
        raise ValueError("Replay differs from the recorded model reflection")
    if not receipt.is_file():
        central.save(receipt, result)
    print("Imported model reflection and all 32 historical phase transfers", flush=True)


if __name__ == "__main__":
    main()

