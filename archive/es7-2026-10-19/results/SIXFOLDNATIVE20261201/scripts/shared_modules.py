"""Stage 3. Build the modules shared by all cases: both base formulas as checked text pages, the signed reflection of
encoder B into encoder A, the phase covers of both encoders, the composition theorem and the inverse reflection.

Every generated source is compared with the hashes recorded on 25 November 2026 (receipts/2026-11-25)."""
from collections import defaultdict
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys

import common
import formulas
import names

FINITE = common.LEAN_SOURCES / "finite"
PAGE = 8192
MODULE_PAGES = 24
VARIABLES, CLAUSES = formulas.VARIABLES, formulas.CLAUSES
MAP_SHA = "e4764a94e5b772918df56a34fa7f219034362eb014bb81bbe5bf2a4f830f031f"
CORE_POSITIONS = {}
REFERENCE = common.read_json(common.RECEIPTS / "2026-11-25/shared-environment.json")["files"]
RECORDED_REFLECTION = common.read_json(common.RECEIPTS / "2026-11-25/encoder-reflection.json")
RECORDED_PHASES = {r["encoder"]: r for r in common.read_json(common.RECEIPTS / "2026-11-25/phase-cubes.json")["encoder_checks"]}
RECORDED_INVERSE = common.read_json(common.RECEIPTS / "2026-11-25/inverse-models.json")
RECORDED_COMPOSITION = common.read_json(common.RECEIPTS / "2026-11-25/phase-composition.json")
comparison = []


def compare(label, value, recorded, required=True):
    comparison.append(dict(item=label, sha256=value, recorded=recorded, equal=value == recorded))
    if required and value != recorded:
        raise ValueError("differs from the 25 November record: " + label)


def reference(path, relative, required=True):
    """Compare a generated file with the 25 November hash list of the shared environment."""
    if relative in REFERENCE:
        compare("shared/" + relative, common.sha(path), REFERENCE[relative], required)


# ---------------------------------------------------------------- base formulas as clause-aligned pages
def compile_base(lean, raw, folder):
    folder.mkdir(parents=True, exist_ok=True)
    lean.add(folder)
    digest = common.sha(raw)
    base_name = "ArchivedBase" + digest[:20]
    state = folder / (base_name + ".json")
    if state.is_file():
        record = common.read_json(state)
        if record["base_sha256"] == digest and all(common.sha(folder / (n + ".olean")) == h for n, h in record["objects"].items()):
            return record
    n, pages, header = 0, 0, None
    objects, sources, arrays, texts = {}, {}, [], []
    buffer = bytearray()
    pattern = re.compile(rb" *(?:-?[1-9][0-9]* +)*0 *\n?")

    def page():
        nonlocal pages
        if buffer:
            text = folder / (base_name + "Text" + str(pages) + ".txt")
            text.write_bytes(buffer)
            texts.append(text)
            buffer.clear()
            pages += 1

    def group():
        if texts:
            name = base_name + "Part" + str(len(arrays))
            path = folder / (name + ".lean")
            path.write_text("import Init\nnamespace " + name + "\ndef pages : Array String := #[\n" +
                            ",\n".join('(include_str "' + p.name + '")' for p in texts) + "\n]\nend " + name + "\n")
            lean.compile(path, path.with_suffix(".olean"))
            objects[name], sources[name] = common.sha(path.with_suffix(".olean")), common.sha(path)
            arrays.append(name)
            for p in texts:
                p.unlink()
            texts.clear()

    with raw.open("rb") as stream:
        for line in stream:
            buffer.extend(line)
            if line.startswith(b"c") or line == b"\n":
                continue
            if line.startswith(b"p"):
                match = re.fullmatch(rb"p +cnf +([0-9]+) +([0-9]+) *\n?", line)
                if not match or header is not None or n:
                    raise ValueError("unexpected DIMACS header")
                header = tuple(map(int, match.groups()))
                continue
            if header is None or not pattern.fullmatch(line):
                raise ValueError("noncanonical or incomplete DIMACS clause")
            n += 1
            if n % PAGE == 0:
                page()
                if len(texts) == MODULE_PAGES:
                    group()
    page()
    group()
    if header != (VARIABLES, CLAUSES) or n != CLAUSES or pages != (n + PAGE - 1) // PAGE:
        raise ValueError("unexpected base dimensions")
    source = folder / (base_name + ".lean")
    source.write_text("\n".join("import " + name for name in arrays) + "\nnamespace " + base_name +
                      "\ndef pages : Array String := " + " ++ ".join(name + ".pages" for name in arrays) + "\nend " + base_name + "\n")
    lean.compile(source, source.with_suffix(".olean"))
    objects[base_name], sources[base_name] = common.sha(source.with_suffix(".olean")), common.sha(source)
    record = dict(module=base_name, base_sha256=digest, pages=pages, clauses=n, variables=header[0], page_size=PAGE,
                  objects=objects, sources=sources)
    common.save(state, record)
    print("base", base_name, n, "clauses in", pages, "pages", flush=True)
    return record


def compare_bases(bases):
    """The old cache folders carry a layout name, so match the files by their last component."""
    table = {Path(k).name: v for k, v in REFERENCE.items() if k.startswith("bases/")}
    for record in bases.values():
        for name in record["sources"]:
            compare("bases/" + name + ".lean", record["sources"][name], table[name + ".lean"])
            compare("bases/" + name + ".olean", record["objects"][name], table[name + ".olean"], required=False)


# ---------------------------------------------------------------- encoder B -> encoder A
def compile_deriver(work, cxx):
    target = work / "clause-derivations"
    subprocess.run([cxx, "-std=c++17", "-O2", str(common.PACKAGE / "scripts/find_clause_derivations.cpp"), "-o", str(target)], check=True)
    return target


def unit_positions(original, dest):
    index = [0] * VARIABLES
    with original.open("rb") as stream:
        next(stream)
        for i, line in enumerate(stream, 1):
            parts = line.split()
            if len(parts) == 2:
                if parts[1] != b"0":
                    raise ValueError("malformed unit")
                index[abs(int(parts[0])) - 1] = i
    dest.write_text("".join(str(n) + "\n" for n in index))
    return sum(n != 0 for n in index)


def hint_modules(lean, links, work, prefix, page_prefix, by_row):
    """Embed the clause references as pages aligned with the clause pages."""
    modules, rows = [], 0
    with links.open("rb") as stream:
        while rows < CLAUSES:
            local = []
            while len(local) < MODULE_PAGES and rows < CLAUSES:
                page = work / (page_prefix + str(rows // PAGE if by_row else len(local)) + ".txt")
                count = min(PAGE, CLAUSES - rows)
                with page.open("wb") as out:
                    for _ in range(count):
                        pair = stream.readline()
                        if not pair:
                            raise ValueError("truncated clause derivation file")
                        out.write(b"0 0\n" if pair == b"-1 0\n" else pair)
                local.append(page)
                rows += count
            name = prefix + str(len(modules))
            source = work / (name + ".lean")
            embedded = ",\n".join('(include_str "' + p.name + '")' for p in local)
            source.write_text("import Init\nnamespace " + name + "\ndef pages : List String := [\n" + embedded + "\n]\nend " + name + "\n")
            lean.compile(source, source.with_suffix(".olean"))
            for page in local:
                page.unlink()
            modules.append(name)
        if stream.read(1):
            raise ValueError("extra clause derivations")
    return modules


def cube_pairs(bases, work):
    history = formulas.history()
    pairings, buffers = [], {"A": [], "B": []}
    todo = {"A": [], "B": []}
    for word in range(32):
        bits = f"{word:05b}"
        inverse = "".join("1" if x == "0" else "0" for x in bits)
        row = {}
        for tag, name in (("A", "c" + inverse), ("B", "n" + bits)):
            literals = formulas.cube_literals(tag, name)
            buffers[tag].append(formulas.dimacs(literals))
            todo[tag].append((name, literals))
            row[tag] = dict(name=name, cnf_sha256=history[tag, name]["cnf_sha256"])
        pairings.append(row)
    for tag, lines in buffers.items():
        (work / (tag + "-cubes.txt")).write_bytes(b"".join(lines))
        values = formulas.cube_hashes(bases[tag], [l for _, l in todo[tag]])
        if values != [history[tag, n]["cnf_sha256"] for n, _ in todo[tag]]:
            raise ValueError("ordering pattern disagrees with its cube")
    return pairings


def build_reflection(lean, bases, modules, work, cxx):
    work.mkdir(parents=True, exist_ok=True)
    lean.add(work)
    generic = FINITE / "SixfoldEncoderReflection.lean"
    if common.sha(generic) != RECORDED_REFLECTION["generic_sha256"]:
        raise ValueError("generic reflection source differs from the record")
    lean.compile(generic, work / "SixfoldEncoderReflection.olean")
    reference(work / "SixfoldEncoderReflection.olean", "SixfoldEncoderReflection.olean", False)
    mapping = work / "variables.txt"
    subprocess.run([sys.executable, "-B", str(common.PACKAGE / "scripts/reconstruct_variable_map.py"),
                    str(common.PACKAGE / "encoders/encoder_a_gen.py"), str(mapping)], check=True, stdout=subprocess.DEVNULL)
    if common.sha(mapping) != MAP_SHA:
        raise ValueError("signed variable permutation differs")
    program = compile_deriver(work, cxx)
    links = work / "clause-links.txt"
    output = subprocess.check_output([program, bases["A"], bases["B"], mapping, links], text=True).strip()
    if not output.endswith("unmatched 0"):
        raise ValueError(output)
    print(output, flush=True)
    units = unit_positions(bases["B"], work / "units.txt")
    link_sha = common.sha(links)
    hints = hint_modules(lean, links, work, "SixfoldReflectedHints", "ReflectedLinks", True)
    links.unlink()
    pairs = cube_pairs(bases, work)
    name = "HistoricalSixfoldReflection"
    source = work / (name + ".lean")
    imports = "\n".join("import " + m for m in [*modules.values(), *hints, "SixfoldEncoderReflection"])
    proofs = " ++ ".join(n + ".pages" for n in hints)
    source.write_text(imports + f"""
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
    lean.compile(source, source.with_suffix(".olean"))
    compare("HistoricalSixfoldReflection.lean", common.sha(source), RECORDED_REFLECTION["source_sha256"])
    compare("clause-links.txt", link_sha, RECORDED_REFLECTION["clause_links_sha256"])
    if (units, output, pairs) != (RECORDED_REFLECTION["unit_variables"], RECORDED_REFLECTION["derivations"], RECORDED_REFLECTION["cube_pairs"]):
        raise ValueError("reflection statistics differ from the record")
    for path in sorted(work.glob("*.lean")):
        reference(path, path.name)
        if path.with_suffix(".olean").is_file():
            reference(path.with_suffix(".olean"), path.stem + ".olean", False)
    return dict(units=units, derivations=output, hint_modules=len(hints))


# ---------------------------------------------------------------- phase covers
def prove(target, clauses, variables, args):
    cnf, proof = target.with_suffix(".cnf"), target.with_suffix(".lrat")
    cnf.write_bytes(f"p cnf {variables} {len(clauses)}\n".encode() + b"".join(map(formulas.dimacs, clauses)))
    solver = subprocess.run([args.cadical, "-q", "--lrat", "--binary=false", cnf, proof], capture_output=True)
    if solver.returncode != 20:
        raise ValueError("small formula is not UNSAT: " + target.name)
    checked = subprocess.run([args.lrat_trim, "-S", cnf, proof], capture_output=True)
    if checked.returncode != 20 or b"s VERIFIED" not in checked.stdout.splitlines():
        raise ValueError("invalid small refutation " + target.name)
    return common.sha(proof)


def prepare_phase(tag, base, work, args):
    from itertools import combinations, product
    work.mkdir(parents=True, exist_ok=True)
    logs = formulas.history()
    pairs = list(combinations(range(1, 5), 2))
    variables = formulas.phase_variables(tag)
    num = dict(zip(pairs, variables))
    wanted = {}
    for i, j, k in combinations(range(1, 5), 3):
        v = (-num[i, j], -num[j, k], num[i, k])
        for clause in (v, tuple(-x for x in v)):
            wanted[frozenset(clause)] = None
    with base.open("rb") as stream:
        next(stream)
        first = {str(i).encode() for v in variables for i in (v, -v)}
        for number, line in enumerate(stream):
            if len(line) < 50 and line.split(None, 1)[0] in first:
                values = tuple(map(int, line.split()))
                if len(values) == 4 and values[-1] == 0:
                    clause = frozenset(values[:-1])
                    if clause in wanted and wanted[clause] is None:
                        wanted[clause] = (number, values[:-1])
    if any(v is None for v in wanted.values()):
        raise ValueError("a transitivity clause is absent from the base")
    ordered = sorted(wanted.values())
    core, positions = [v for _, v in ordered], [i for i, _ in ordered]
    (work / "core.txt").write_bytes(b"".join(map(formulas.dimacs, core)))
    groups = defaultdict(list)
    for i in positions:
        groups[i // PAGE].append(i % PAGE)
    (work / "positions.txt").write_text("".join(" ".join(map(str, [b, *lines])) + "\n" for b, lines in groups.items()))
    possible, rejected, table, source_rows = [], [], [], []
    for sign in ([1] if tag == "A" else [1, -1]):
        for other in product((0, 1), repeat=5):
            name = ("c" if sign == 1 else "n") + "".join(map(str, other))
            literals = [variables[0] * sign] + [v if bit else -v for v, bit in zip(variables[1:], other)]
            bad = any(all(-v in literals for v in clause) for clause in core)
            (rejected if bad else possible).append((name, literals))
            table.append(literals)
            source_rows.append((name, literals))
    for (name, _), value in zip(source_rows, formulas.cube_hashes(base, table), strict=True):
        if value != logs[tag, name]["cnf_sha256"]:
            raise ValueError("cube formula differs: " + name)
    if (len(table), len(possible), len(rejected)) != ((32, 12, 20) if tag == "A" else (64, 24, 40)):
        raise ValueError("unexpected strict-order split")
    gate = [[variables[0]]] if tag == "A" else []
    (work / "gate.txt").write_bytes(b"".join(map(formulas.dimacs, gate)))
    (work / "all.txt").write_bytes(b"".join(map(formulas.dimacs, table)))
    (work / "possible.txt").write_bytes(b"".join(formulas.dimacs(l) for _, l in possible))
    (work / "rejected.txt").write_bytes(b"".join(formulas.dimacs(l) for _, l in rejected))
    proofs = {}
    for name, literals in rejected:
        proofs[name] = prove(work / name, core + [[v] for v in literals], max(variables), args)
    proofs["cover"] = prove(work / "cover", gate + [[-v for v in p] for p in table], max(variables), args)
    proofs["orders"] = prove(work / "orders", core + gate + [[-v for v in p] for _, p in possible], max(variables), args)
    recorded = RECORDED_PHASES[tag]
    if (positions, variables, [n for n, _ in rejected]) != (recorded["transitivity_positions"], recorded["ordering_variables"], recorded["rejected_names"]):
        raise ValueError("phase cover differs from the record")
    for name, value in proofs.items():
        compare(tag + "/" + name + ".lrat", value, recorded["small_lrat_sha256"][name], required=False)
    return dict(rejected_names=[n for n, _ in rejected], sign_patterns=len(table), possible_orders=len(possible),
                impossible_patterns=len(rejected), small_lrat_sha256=proofs)


def build_phase(lean, tag, module, base, work, args):
    row = prepare_phase(tag, base, work, args)
    lean.add(work)
    name = "HistoricalSixfoldPhase" + tag
    ns = module + ".pages"
    proofs = ",\n".join('proof (include_str "' + n + '.lrat")' for n in row["rejected_names"])
    source = work / (name + ".lean")
    source.write_text(f'''import {module}
import HistoricalSixfoldCubes
open Std.Sat Std.Tactic.BVDecide ArchivedResearchCNF Erdos810.CyclicFrontier HistoricalSixfoldCubes
namespace {name}
def base := {ns}
def positions := readPositions (include_str "positions.txt")
def core := Erdos810.SixteenCertificate.readDimacs (include_str "core.txt")
def gate := Erdos810.SixteenCertificate.readDimacs (include_str "gate.txt")
def cases := Erdos810.SixteenCertificate.readDimacs (include_str "all.txt")
def possible := Erdos810.SixteenCertificate.readDimacs (include_str "possible.txt")
def impossibleCases := Erdos810.SixteenCertificate.readDimacs (include_str "rejected.txt")
private def evidence : List (CNF.Clause Nat × Array LRAT.IntAction) :=
  impossibleCases.zip [
{proofs}]
private theorem chosen : selected base positions = core := by native_decide
private theorem original_cases : evidence.map Prod.fst = impossibleCases := by native_decide
private theorem checks : evidence.all (fun e ↦ LRAT.check e.2 (core ++ units e.1))=true := by native_decide
private theorem partition_check : LRAT.check (proof (include_str "cover.lrat"))
    (([] : CNF Nat) ++ gate ++ blockers cases)=true := by native_decide
private theorem order_check : LRAT.check (proof (include_str "orders.lrat"))
    (core ++ gate ++ blockers possible)=true := by native_decide
theorem counts : cases.length={row["sign_patterns"]} ∧ possible.length={row["possible_orders"]} ∧
    impossibleCases.length={row["impossible_patterns"]} ∧ core.length=8 ∧ gate.length={1 if tag=="A" else 0} := by native_decide
theorem covers (a : Nat → Bool) (agrees : CNF.eval a gate=true) :
    ∃ cube∈cases,CNF.eval a (units cube)=true :=
  HistoricalSixfoldCubes.covered partition_check a rfl agrees
theorem covers_by_phase_orders (a : Nat → Bool) (model : CNF.eval a (formula base)=true)
    (agrees : CNF.eval a gate=true) : ∃ cube∈possible,CNF.eval a (units cube)=true := by
  have hc : CNF.eval a core=true := by
    rw [← chosen]
    exact selected_true a model
  exact HistoricalSixfoldCubes.covered order_check a hc agrees
theorem impossible_cases (c : CNF.Clause Nat) (member : c∈impossibleCases) :
    CNF.Unsat (formula base ++ units c) := by
  rw [← original_cases] at member
  obtain ⟨e,belongs,rfl⟩ := List.mem_map.mp member
  exact HistoricalSixfoldCubes.rejected chosen checks e belongs
end {name}
''')
    lean.compile(source, source.with_suffix(".olean"))
    compare(name + ".lean", common.sha(source), RECORDED_PHASES[tag]["source_sha256"])
    for path in sorted(work.iterdir()):
        if path.suffix in (".lean", ".olean", ".txt", ".lrat", ".cnf"):
            reference(path, tag + "/" + path.name, path.suffix == ".lean")
    return row


# ---------------------------------------------------------------- encoder A -> encoder B
def build_inverse(lean, bases, shared, work, cxx):
    work.mkdir(parents=True, exist_ok=True)
    lean.add(work)
    entries = list(map(int, (shared / "variables.txt").read_text().split()))
    inverse = [0] * VARIABLES
    for i, v in enumerate(entries, 1):
        if not 1 <= abs(v) <= VARIABLES or inverse[abs(v) - 1]:
            raise ValueError("the forward map is not a signed permutation")
        inverse[abs(v) - 1] = i if v > 0 else -i
    if len(entries) != VARIABLES or not all(inverse):
        raise ValueError("incomplete inverse map")
    (work / "variables.txt").write_text("".join(str(v) + "\n" for v in inverse))
    compare("inverse variables.txt", common.sha(work / "variables.txt"), RECORDED_INVERSE["inverse_map_sha256"])
    program = compile_deriver(work, cxx)
    links = work / "inverse-links.txt"
    output = subprocess.check_output([program, bases["B"], bases["A"], work / "variables.txt", links], text=True).strip()
    if output != RECORDED_INVERSE["derivation_program_output"]:
        raise ValueError(output)
    print(output, flush=True)
    units = unit_positions(bases["A"], work / "units.txt")
    if units != RECORDED_INVERSE["unit_variables"]:
        raise ValueError("unit count differs")
    compare("inverse-links.txt", common.sha(links), RECORDED_INVERSE["clause_references_sha256"])
    modules = hint_modules(lean, links, work, "SixfoldInverseEvidence", "inverse-page-", False)
    links.unlink()
    imports = ["HistoricalSixfoldPhaseA", "HistoricalSixfoldPhaseB", "HistoricalSixfoldReflection", *modules]
    body = (FINITE / "HistoricalSixfoldInverseModels.lean.in").read_text()
    source = work / "HistoricalSixfoldInverseModels.lean"
    source.write_text("".join("import " + m + "\n" for m in imports) +
                      body.replace("INVERSE_CLAUSE_PAGES", " ++ ".join(m + ".pages" for m in modules)))
    lean.compile(source, source.with_suffix(".olean"))
    compare("HistoricalSixfoldInverseModels.lean", common.sha(source), RECORDED_INVERSE["source_sha256"])


def paths(lean):
    """Search path of the finished shared modules."""
    return lean.add(*(lean.work / p for p in ("library", "support", "bases/A", "bases/B", "shared", "shared/A", "shared/B", "inverse", "composition")))


def main():
    parser = common.parser(__doc__)
    parser.add_argument("--formulas", type=Path, required=True)
    parser.add_argument("--cadical", type=Path, required=True)
    parser.add_argument("--lrat-trim", type=Path, required=True)
    parser.add_argument("--cxx", default="c++")
    args = parser.parse_args()
    lean = common.Lean(args)
    lean.add(lean.work / "library", lean.work / "support")
    with common.locked(lean.work / "stage3"):
        formulas.check(args.formulas)
        inputs = {tag: args.formulas.absolute() / (tag + ".cnf") for tag in "AB"}
        bases = {tag: compile_base(lean, inputs[tag], lean.work / "bases" / tag) for tag in "AB"}
        compare_bases(bases)
        shared = lean.work / "shared"
        modules = {tag: bases[tag]["module"] for tag in "AB"}
        receipt = {}
        receipt["reflection"] = build_reflection(lean, inputs, modules, shared, args.cxx)
        lean.compile(FINITE / "HistoricalSixfoldCubes.lean", shared / "HistoricalSixfoldCubes.olean")
        reference(shared / "HistoricalSixfoldCubes.olean", "HistoricalSixfoldCubes.olean", False)
        for tag in "AB":
            receipt["phase" + tag] = build_phase(lean, tag, modules[tag], inputs[tag], shared / tag, args)
        lean.add(lean.work / "composition")
        lean.compile(FINITE / "FiniteSixfoldAssembly.lean", lean.work / "composition/FiniteSixfoldAssembly.olean")
        compare("FiniteSixfoldAssembly.lean", common.sha(FINITE / "FiniteSixfoldAssembly.lean"), RECORDED_COMPOSITION["source_sha256"])
        build_inverse(lean, inputs, shared, lean.work / "inverse", args.cxx)
        axioms, logs, audit = {}, lean.logs / "axioms", lean.work / "audit"
        for module, declared in names.FINITE_GENERIC.items():
            axioms.update(lean.audit(module, declared, audit, common.STANDARD, logs / (module + ".txt")))
        for module, declared in (("HistoricalSixfoldReflection", names.REFLECTION), ("HistoricalSixfoldPhaseA", names.PHASE["A"]),
                                 ("HistoricalSixfoldPhaseB", names.PHASE["B"]), ("FiniteSixfoldAssembly", names.COMPOSITION),
                                 ("HistoricalSixfoldInverseModels", names.INVERSE)):
            axioms.update(lean.audit(module, declared, audit, common.NATIVE, logs / (module + ".txt")))
        receipt.update(axioms=axioms, lean=lean.version(), formulas=formulas.BASE, comparison=comparison,
                       bases={t: {k: v for k, v in b.items() if k in ("module", "pages", "clauses", "variables")} for t, b in bases.items()})
        common.save(lean.work / "receipts/stage3-shared-modules.json", receipt)
        print(sum(c["equal"] for c in comparison), "of", len(comparison), "files equal the 25 November record", flush=True)


if __name__ == "__main__":
    main()
