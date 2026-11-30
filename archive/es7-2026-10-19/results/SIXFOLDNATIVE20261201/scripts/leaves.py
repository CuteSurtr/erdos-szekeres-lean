"""Stage 5. Compile the 24 leaf theorems SixfoldLeaf{A,B}cXXXXX.unsat from the trimmed cores of stage 4, one after
another, each followed by an axioms audit in a new Lean process. With --wait the script waits for cores that are not
ready yet. --control compiles the small archived case A/c00100 and checks that Lean rejects a damaged copy of it.

The Lean kernel sees `native_decide`: every leaf depends on Lean.ofReduceBool and Lean.trustCompiler."""
from collections import defaultdict
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import time

import common
import cores
import formulas
import shared_modules

PAGE_BYTES = 4 << 20
MODULE_BYTES = 16 << 20


def unpack(source, target):
    with open(target, "wb") as out:
        subprocess.run(["zstd", "-dcq", "--long=31", "--", str(source)], stdout=out, check=True)


def shrink(path):
    """Transparent file compression on macOS; a no-op elsewhere. The content does not change."""
    if sys.platform != "darwin" or path.stat().st_size < 1 << 20:
        return
    before = common.sha(path)
    packed = path.with_suffix(".compressed")
    try:
        subprocess.run(["/usr/bin/ditto", "--hfsCompression", path, packed], check=True, capture_output=True)
        if common.sha(packed) == before and packed.stat().st_blocks < path.stat().st_blocks:
            os.replace(packed, path)
    finally:
        packed.unlink(missing_ok=True)


def compile_pages(lean, core, folder, name, compress):
    names, chunks, hashes, sources, objects = [], [], [], {}, {}
    data = bytearray()
    combined = hashlib.sha256()
    amount = 0

    def build():
        nonlocal amount
        module = name + "Part" + str(len(names))
        path = folder / (module + ".lean")
        values = ",\n".join('(include_str "' + chunk.name + '")' for chunk in chunks)
        path.write_text("import Init\nnamespace " + module + "\ndef pages : List String := [\n" + values + "\n]\nend " + module + "\n")
        obj = path.with_suffix(".olean")
        lean.compile(path, obj)
        objects[module], sources[module] = common.sha(obj), common.sha(path)
        if compress:
            shrink(obj)
        names.append(module)
        for chunk in chunks:
            chunk.unlink()
        chunks.clear()
        amount = 0

    def flush():
        nonlocal amount
        path = folder / (name + "Page" + str(len(hashes)) + ".txt")
        path.write_bytes(data)
        combined.update(data)
        hashes.append(hashlib.sha256(data).hexdigest())
        chunks.append(path)
        amount += len(data)
        data.clear()
        if amount >= MODULE_BYTES:
            build()

    with core.open("rb") as reader:
        for line in reader:
            if data and len(data) + len(line) > PAGE_BYTES:
                flush()
            data.extend(line)
    if data:
        flush()
    if chunks:
        build()
    if not names or combined.hexdigest() != common.sha(core):
        raise ValueError("reassembled proof pages differ from the core")
    return names, hashes, sources, objects


def leaf_source(name, module, texts):
    imports = "\n".join("import " + item for item in ["ArchivePageSelection", "SixfoldEncoderReflection", module, *texts])
    return imports + f"""
open Std.Sat ArchivedResearchCNF SixfoldEncoderReflection
namespace {name}
def cube : Cl := (Erdos810.SixteenCertificate.readDimacs (include_str "cube.txt")).head!
private def unitText := include_str "units.txt"
private def groups := readPositions (include_str "selection.txt")
private def proofPages : List String := {" ++ ".join(n+".pages" for n in texts)}
private theorem checked : CNF.Unsat (formula ({module}.pages ++ #[unitText])) := by
  apply unsat_of_selected_pages _ groups proofPages
  native_decide
theorem unsat : CNF.Unsat (formula {module}.pages ++ cubeUnits cube) := by
  have parsed : Erdos810.SixteenCertificate.readDimacs unitText = cubeUnits cube := by native_decide
  have layout (b : Array String) (s : String) :
      formula (b ++ #[s]) = formula b ++ Erdos810.SixteenCertificate.readDimacs s := by
    simp [formula]
  rw [← parsed, ← layout]
  exact checked
end {name}
"""


def write_inputs(folder, core_folder, literals):
    positions = [int(x) for x in (core_folder / "positions.txt").read_bytes().split()]
    if positions != sorted(set(positions)) or not positions or positions[0] < 0 or positions[-1] >= formulas.CLAUSES + 6:
        raise ValueError("selected positions outside the formula")
    pages = (formulas.CLAUSES + shared_modules.PAGE - 1) // shared_modules.PAGE
    groups = defaultdict(list)
    for slot in positions:
        if slot < formulas.CLAUSES:
            key, offset = divmod(slot, shared_modules.PAGE)
        else:
            key, offset = pages, slot - formulas.CLAUSES
        groups[key].append(offset)
    (folder / "selection.txt").write_text("".join(" ".join(map(str, [key, *items])) + "\n" for key, items in groups.items()))
    (folder / "units.txt").write_bytes(b"".join(formulas.dimacs([v]) for v in literals))
    (folder / "cube.txt").write_bytes(formulas.dimacs(literals))
    return len(positions)


def build_leaf(lean, case, args):
    tag, cube = case.split("/")
    name = "SixfoldLeaf" + tag + cube
    folder = lean.work / "leaves" / name
    receipt = folder / "leaf.json"
    if receipt.is_file():
        record = common.read_json(receipt)
        if all(common.sha(folder / (m + ".olean")) == h for m, h in record["objects"].items()):
            lean.add(folder)
            return record
        raise ValueError("cached leaf objects changed: " + name)
    if folder.exists():
        shutil.rmtree(folder)
    started = time.monotonic()
    row = cores.recorded(case)
    stored = args.cores.absolute() / case.replace("/", "")
    core_record = common.read_json(stored / "core.json")
    module = "ArchivedBase" + formulas.BASE[tag][:20]
    temporary = folder.with_name(name + ".building")
    if temporary.exists():
        shutil.rmtree(temporary)
    temporary.mkdir(parents=True)
    saved = list(lean.paths)
    lean.add(temporary)
    try:
        scratch = temporary / "scratch"
        scratch.mkdir()
        for item in ("core.lrat", "positions.txt"):
            unpack(stored / (item + ".zst"), scratch / item)
        if common.sha(scratch / "core.lrat") != core_record["core_lrat_sha256"] or common.sha(scratch / "positions.txt") != core_record["positions_sha256"]:
            raise ValueError("stored core differs: " + case)
        literals = formulas.cube_literals(tag, cube)
        selected = write_inputs(temporary, scratch, literals)
        texts, pages, sources, objects = compile_pages(lean, scratch / "core.lrat", temporary, name + "Text", args.compress)
        pages_done = time.monotonic()
        shutil.rmtree(scratch)
        source = temporary / (name + ".lean")
        source.write_text(leaf_source(name, module, texts))
        entry = lean.compile(source, source.with_suffix(".olean"))
        objects[name] = common.sha(source.with_suffix(".olean"))
        axioms = lean.audit(name, [name + ".unsat"], lean.work / "audit", common.NATIVE, lean.logs / "axioms" / (name + ".txt"))
        record = dict(case=case, theorem=name + ".unsat", axioms=axioms[name + ".unsat"], cube_cnf_sha256=core_record["cube_cnf_sha256"],
                      core_lrat_sha256=core_record["core_lrat_sha256"], positions_sha256=core_record["positions_sha256"],
                      selected_clauses=selected, selection_sha256=common.sha(temporary / "selection.txt"), proof_pages=len(pages),
                      text_modules=len(texts), leaf_source_sha256=common.sha(source), page_sha256=pages, module_source_sha256=sources,
                      seconds=dict(pages=round(pages_done - started, 1), leaf=entry["seconds"], total=round(time.monotonic() - started, 1)),
                      leaf_max_rss_bytes=entry["max_rss_bytes"], objects=objects)
        record["equal_to_receipt"] = {k: record[k] == row[k] for k in
                                      ("selection_sha256", "core_lrat_sha256", "positions_sha256", "page_sha256",
                                       "module_source_sha256", "leaf_source_sha256", "selected_clauses")}
        common.save(temporary / "leaf.json", record)
        os.replace(temporary, folder)
    finally:
        lean.paths = saved
    lean.add(folder)
    print(case, record["axioms"], "all inputs equal to the 25 November receipt:", all(record["equal_to_receipt"].values()), record["seconds"],
          "max RSS", round(record["leaf_max_rss_bytes"] / 2**30, 2), "GiB", flush=True)
    return record


def control(lean, args):
    """The small archived case A/c00100 is accepted; copies that prove nothing must be rejected by Lean.

    The controls remove something that is needed: the whole derivation, the first derived step, the only clause of the
    selection that is not a unit, or the sign of one cube unit. (Dropping the last hint of the last step would not be a
    control: Lean's checker propagates the unit clauses of the formula on its own, so that proof stays valid.)"""
    record = build_leaf(lean, "A/c00100", args)
    name = "SixfoldLeafAc00100"
    folder = lean.work / "leaves" / name
    bad = lean.work / "controls/leaf"
    if bad.exists():
        shutil.rmtree(bad)
    bad.mkdir(parents=True)
    unpack(args.cores.absolute() / "Ac00100" / "core.lrat.zst", bad / "core.txt")
    lines = (bad / "core.txt").read_text().splitlines()
    additions = [i for i, l in enumerate(lines) if l.split()[1] != "d"]
    selection = (folder / "selection.txt").read_text().splitlines()
    units = (folder / "units.txt").read_text().splitlines()
    sound = dict(page=lines, selection=selection, units=units)
    damaged = {
        "no_derivation": dict(sound, page=[l for l in lines if l.split()[1] == "d"]),
        "first_step_removed": dict(sound, page=lines[:additions[0]] + lines[additions[0] + 1:]),
        "selection_without_the_base_clause": dict(sound, selection=selection[1:]),
        "cube_unit_negated": dict(sound, units=[units[0].lstrip("-") if units[0].startswith("-") else "-" + units[0]] + units[1:]),
    }
    results = {}
    for kind, parts in damaged.items():
        work = bad / kind
        work.mkdir()
        shutil.copyfile(folder / "cube.txt", work / "cube.txt")
        for item, body in (("page.txt", parts["page"]), ("selection.txt", parts["selection"]), ("units.txt", parts["units"])):
            (work / item).write_text("\n".join(body) + "\n")
        source = work / "Damaged.lean"
        text = leaf_source("Damaged", "ArchivedBase" + formulas.BASE["A"][:20], ["X"])
        source.write_text(text.replace("import X\n", "").replace("X.pages", '[include_str "page.txt"]'))
        entry, output = lean.run(source, work / "Damaged.olean", check=False, log=lean.logs / ("negative-control-leaf-" + kind + ".txt"))
        rejected = entry["returncode"] != 0 and "native_decide" in output and "is false" in output
        results[kind] = dict(rejected_by_lean=rejected, returncode=entry["returncode"])
        if not rejected:
            raise ValueError("not a rejection by native_decide: " + kind + "\n" + output[-600:])
    common.save(lean.work / "receipts/stage5-controls.json", dict(
        positive=dict(case="A/c00100", theorem=record["theorem"], axioms=record["axioms"], equal_to_receipt=record["equal_to_receipt"]), negative=results))
    print("control: A/c00100 accepted;", len(results), "damaged copies rejected", flush=True)


def main():
    parser = common.parser(__doc__)
    parser.add_argument("--cores", type=Path, required=True)
    parser.add_argument("--case", action="append")
    parser.add_argument("--control", action="store_true")
    parser.add_argument("--wait", action="store_true")
    parser.add_argument("--lane", default="", help="name of this process if two processes build different cases at the same time")
    parser.add_argument("--compress", action="store_true", help="store large objects with transparent compression (macOS)")
    args = parser.parse_args()
    lean = common.Lean(args)
    shared_modules.paths(lean)
    with common.locked(lean.work / ("stage5" + args.lane)):
        if args.control:
            control(lean, args)
            return
        waiting = list(args.case or cores.order())
        while waiting:
            ready = [c for c in waiting if (args.cores / c.replace("/", "") / "core.json").is_file()]
            if not ready:
                if not args.wait:
                    print("cores missing:", waiting, flush=True)
                    return
                time.sleep(5)
                continue
            build_leaf(lean, ready[0], args)
            waiting.remove(ready[0])
        print("all requested leaves compiled", flush=True)


if __name__ == "__main__":
    main()
