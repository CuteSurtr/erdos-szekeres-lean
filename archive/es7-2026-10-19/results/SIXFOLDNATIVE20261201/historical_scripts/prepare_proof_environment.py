"""Reconstruct the two historical encodings and the independently checked phase and reflection modules."""

import json
import os
from pathlib import Path
import shutil

HERE = Path(__file__).resolve().parent
PHASE = HERE.parent


def load_module(name, path):
    import importlib.util
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


reflection = load_module("complete_sixfold_reflection", PHASE / "Encoder reflection/Check encoder reflection.py")
phases = load_module("complete_sixfold_partitions", PHASE / "Check sixfold phase covers.py")
archive = reflection.archive
central = archive.central


def published_cases():
    return {r["encoder"]: r for r in json.loads((PHASE / "Historical phase cube verification.json").read_bytes())["encoder_checks"]}


def path_environment(env, paths):
    return dict(env, LEAN_PATH=os.pathsep.join([*(str(p) for p in paths), env["LEAN_PATH"]]))


def fingerprint():
    files = [Path(__file__).resolve(), PHASE / "Check sixfold phase covers.py", PHASE / "Reconstruct phase cubes.py",
             PHASE / "HistoricalSixfoldCubes.lean", PHASE / "Historical phase cube verification.json",
             PHASE / "Encoder reflection/Verified encoder reflection.json", archive.HERE / "Check common base.py",
             archive.HERE / "Proof pages.py", archive.HERE / "PagedFormula.lean", archive.HERE / "ArchivePageSelection.lean",
             archive.HERE / "ArchivedLRATPages.lean", archive.CYC / "CyclicProofSoundness.lean",
             archive.AFTER / "Cyclic coverage/CyclicFrontierSoundness.lean"]
    files.extend(p for p in (PHASE / "Encoder reflection").iterdir() if p.suffix in {".py", ".cpp", ".lean"})
    return {str(p.relative_to(archive.AFTER)): central.sha(p) for p in files}


def read_or_prepare(work):
    work.mkdir(exist_ok=True, parents=True)
    lean, initial = central.environment(central.PROJECT, work)
    cfg = ({r["path"]: r for r in archive.storage.inventory()}, work)
    receipts = published_cases()
    sources = fingerprint()
    record = work / "Environment.json"
    fresh = not record.is_file()
    if fresh:
        actual = reflection.run(work, central.PROJECT, None)
        expected = json.loads((PHASE / "Encoder reflection/Verified encoder reflection.json").read_bytes())
        if actual != expected:
            raise ValueError("Rebuilt reflection differs from the published proof")
    library = initial
    bases = {}
    for tag in "AB":
        path = work / (tag + ".cnf")
        if central.sha(path) != reflection.phase.BASE[tag]:
            raise ValueError("Historical input hash differs for " + tag)
        bases[tag], library = archive.paging.compile_base(path, work / "bases", lean, library, central)
    if fresh:
        archive.proof_pages.setup(lean, library, work, central)
        for path in [archive.CYC / "CyclicProofSoundness.lean",
                     archive.AFTER / "Cyclic coverage/CyclicFrontierSoundness.lean", PHASE / "HistoricalSixfoldCubes.lean"]:
            dst = work / path.name
            shutil.copyfile(path, dst)
            assumptions = central.engine.run_lean(lean, library, central.PROJECT, work, dst)
            if not assumptions or any(set(a) - central.STANDARD for a in assumptions.values()):
                raise ValueError("Unexpected generic assumptions in " + path.name)
        logs = reflection.phase.history()
        for tag in "AB":
            folder = work / tag
            info = phases.prepare.prepare(tag, folder, cfg, logs)
            verified = phases.verify_group(tag, info, folder, library, bases[tag], lean, central.PROJECT)
            if verified != receipts[tag]:
                raise ValueError("Rebuilt historical phase partition differs for " + tag)
            duplicate = folder / "base.cnf"
            if central.sha(duplicate) != reflection.phase.BASE[tag]:
                raise ValueError("Changed duplicate input")
            duplicate.unlink()
        inputs = {}
        for parent in [work, work / "A", work / "B"]:
            for path in parent.iterdir():
                if path.is_file() and path.suffix in {".lean", ".olean"}:
                    inputs[str(path.relative_to(work))] = central.sha(path)
        central.save(record, dict(sources=sources, lean=central.sha(lean), objects=inputs))
    else:
        prior = json.loads(record.read_bytes())
        if prior["sources"] != sources or prior["lean"] != central.sha(lean):
            raise ValueError("The proof environment or Lean binary has changed. Use a new work directory.")
        for relative, digest in prior["objects"].items():
            if central.sha(work / relative) != digest:
                raise ValueError("The cached phase or reflection module differs: " + relative)
    return lean, path_environment(library, [work / "A", work / "B"]), bases, cfg, receipts


if __name__ == "__main__":
    import argparse
    import fcntl
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--work", type=Path, required=True)
    work = parser.parse_args().work.resolve()
    work.mkdir(parents=True, exist_ok=True)
    with (work / ".assembly.lock").open("a+") as guard:
        fcntl.flock(guard, fcntl.LOCK_EX)
        read_or_prepare(work / "shared")
    print("Both phase covers, both common bases and all reflection theorems reproduced", flush=True)

