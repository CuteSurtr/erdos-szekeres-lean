"""Stage 4. One trimmed core per leaf formula, with a cake_lpr verdict for each.

For each of the 24 leaf formulas (cube = base + 6 units) this script takes the recorded CaDiCaL 3.0.1 LRAT trace
(--traces: a TSV with the columns case, path; plain or .zst), or solves the cube again (--solve), or takes a stored
core (--objects: a TSV with the columns case, zip file holding core.lrat and positions.txt). It
  1. rebuilds the cube CNF and checks its SHA-256 against the public ledger,
  2. hashes the trace and trims it (lrat-trim -a),
  3. restricts the trimmed proof to the input clauses that it uses (select_core) -> core.cnf, core.lrat, positions.txt,
  4. compares counts and hashes with the 25 November receipt (receipts/2026-11-25/leaves.jsonl),
  5. runs cake_lpr on (core.cnf, core.lrat), and with --full also on (cube CNF, trimmed proof); only the exact output
     line `s VERIFIED UNSAT` counts, the exit code proves nothing,
  6. stores core.cnf, core.lrat and positions.txt compressed below --out, with core.json.
Nothing is trusted from the tools of step 2 and 3: cake_lpr and Lean check their result."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import subprocess
import tempfile
import time
import zipfile

import common
import formulas

LEAVES = {r["encoder"] + "/" + r["cube"]: r for r in
          map(json.loads, (common.RECEIPTS / "2026-11-25/leaves.jsonl").read_text().splitlines())}
CONTROL = common.read_json(common.RECEIPTS / "2026-11-25/control-Ac00100.json")
ACCEPT = b"s VERIFIED UNSAT"


def order():
    return sorted(LEAVES)


def recorded(case):
    return CONTROL if case == "A/c00100" else LEAVES[case]


def table(path):
    if path is None:
        return {}
    rows = [line.rstrip("\n").split("\t") for line in Path(path).read_text().splitlines() if line and not line.startswith("#")]
    return {r[0]: Path(r[1]) for r in rows}


def copy_hash(stream, target):
    h, n = hashlib.sha256(), 0
    with open(target, "wb") as out:
        for block in iter(lambda: stream.read(4 << 20), b""):
            h.update(block)
            out.write(block)
            n += len(block)
    return h.hexdigest(), n


def unpack(path, target):
    if path.suffix == ".zst":
        with subprocess.Popen(["zstd", "-dcq", "--long=31", "--", str(path)], stdout=subprocess.PIPE) as process:
            result = copy_hash(process.stdout, target)
            if process.wait():
                raise ValueError("zstd failed on the stored trace")
        return result
    with open(path, "rb") as stream:
        return copy_hash(stream, target)


def pack(source, target, level="8"):
    subprocess.run(["zstd", "-q", "-f", "-T1", "-" + level, "--long=27", str(source), "-o", str(target)], check=True)


def cake(binary, cnf, proof, heap=2400, stack=400):
    """Returns (accepted, stdout). Accepted means: the exact line `s VERIFIED UNSAT` was printed."""
    run = subprocess.run([binary, f"--CML_HEAP_SIZE={heap}", f"--CML_STACK_SIZE={stack}", cnf, proof], capture_output=True)
    lines = run.stdout.splitlines()
    return lines == [ACCEPT], (run.stdout + run.stderr).decode(errors="replace").strip()


def core_cnf_from_positions(cube, positions, target):
    ids = list(map(int, positions.read_bytes().split()))
    if not ids or ids != sorted(set(ids)) or ids[0] < 0:
        raise ValueError("invalid positions")
    with open(cube, "rb") as source, open(target, "wb") as out:
        source.readline()
        out.write(b"p cnf %d %d\n" % (formulas.VARIABLES, len(ids)))
        pending = iter(ids)
        at = next(pending, None)
        for count, line in enumerate(source):
            if count == at:
                out.write(line)
                at = next(pending, None)
    if at is not None:
        raise ValueError("positions outside the formula")
    return len(ids)


def check_subset(cube, positions, core):
    """core.cnf is exactly the header plus the cube clauses at the recorded positions."""
    with tempfile.TemporaryDirectory(dir=Path(core).parent) as folder:
        again = Path(folder) / "again.cnf"
        core_cnf_from_positions(cube, positions, again)
        if common.sha(again) != common.sha(core):
            raise ValueError("core.cnf is not the selection of the cube formula")


def process(case, args, traces, objects):
    out = args.out.absolute() / case.replace("/", "")
    if (out / "core.json").is_file():
        return common.read_json(out / "core.json")
    tag, cube = case.split("/")
    row = recorded(case)
    started = time.monotonic()
    seconds = {}

    def lap(name):
        nonlocal started
        now = time.monotonic()
        seconds[name] = round(now - started, 1)
        started = now

    args.scratch.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=args.scratch, prefix=case.replace("/", "") + "-") as folder:
        d = Path(folder)
        base = args.formulas.absolute() / (tag + ".cnf")
        literals = formulas.cube_literals(tag, cube)
        if literals != row["signed_literals"]:
            raise ValueError("cube literals differ from the receipt")
        formulas.write_cube(base, literals, d / "cube.cnf")
        cube_sha = common.sha(d / "cube.cnf")
        if cube_sha != row["original_cnf_sha256"] or cube_sha != formulas.history()[tag, cube]["cnf_sha256"]:
            raise ValueError("cube formula differs")
        record = dict(case=case, cube_cnf_sha256=cube_sha, base_sha256=formulas.BASE[tag], signed_literals=literals)
        if case in objects and not (args.solve and case not in traces):
            with zipfile.ZipFile(objects[case]) as box:
                for name in ("core.lrat", "positions.txt"):
                    with box.open(name) as stream:
                        copy_hash(stream, d / name)
            core_cnf_from_positions(d / "cube.cnf", d / "positions.txt", d / "core.cnf")
            record.update(source="stored core (the raw trace was not read)", raw_trace_sha256=None)
            lap("stored core")
        else:
            if case in traces:
                raw_sha, size = unpack(traces[case], d / "input.lrat")
                record["source"] = "recorded CaDiCaL 3.0.1 trace"
            elif args.solve:
                run = subprocess.run([args.cadical, "-q", "--lrat", "--binary=false", d / "cube.cnf", d / "input.lrat"], capture_output=True)
                if run.returncode != 20:
                    raise ValueError("the solver did not return UNSAT: " + case)
                raw_sha, size = common.sha(d / "input.lrat"), (d / "input.lrat").stat().st_size
                record["source"] = "CaDiCaL run by this script"
            else:
                return None
            lap("trace")
            record.update(raw_trace_sha256=raw_sha, raw_trace_bytes=size,
                          raw_trace_equals_receipt=raw_sha == row["archived_proof_sha256"] and size == row["historical_raw_proof_bytes"])
            if not record["raw_trace_equals_receipt"] and not args.allow_new_traces:
                raise ValueError("the trace differs from the recorded one: " + case)
            run = subprocess.run([args.lrat_trim, "-a", d / "cube.cnf", d / "input.lrat", d / "trimmed.lrat"], capture_output=True)
            if run.returncode != 20 or b"s VERIFIED" not in run.stdout.splitlines():
                raise ValueError("lrat-trim rejected the trace: " + case)
            (d / "input.lrat").unlink()
            lap("lrat-trim")
            subprocess.run([args.select_core, d / "cube.cnf", d / "trimmed.lrat", d], check=True, stdout=subprocess.DEVNULL)
            lap("select core")
            record["trimmed_lrat_sha256"] = common.sha(d / "trimmed.lrat")
        check_subset(d / "cube.cnf", d / "positions.txt", d / "core.cnf")
        with (d / "core.cnf").open("rb") as stream:
            selected = int(stream.readline().split()[3])
        record.update(selected_clauses=selected, core_cnf_sha256=common.sha(d / "core.cnf"), core_lrat_sha256=common.sha(d / "core.lrat"),
                      core_lrat_bytes=(d / "core.lrat").stat().st_size, positions_sha256=common.sha(d / "positions.txt"))
        record["core_equals_receipt"] = (record["core_lrat_sha256"], record["positions_sha256"], selected) == \
            (row["core_lrat_sha256"], row["positions_sha256"], row["selected_clauses"])
        lap("hashes")
        accepted, text = cake(args.cake_lpr, d / "core.cnf", d / "core.lrat", args.heap)
        lap("cake_lpr core")
        record["cake_lpr_core"] = text
        if not accepted:
            raise ValueError("cake_lpr did not accept the core of " + case + ": " + text[-300:])
        if args.full and (d / "trimmed.lrat").is_file():
            accepted, text = cake(args.cake_lpr, d / "cube.cnf", d / "trimmed.lrat", args.heap_full)
            lap("cake_lpr full formula")
            record["cake_lpr_full_formula"] = text
            record["cake_lpr_full_formula_accepted"] = accepted
        out.mkdir(parents=True, exist_ok=True)
        for name in ("core.cnf", "core.lrat", "positions.txt"):
            pack(d / name, out / (name + ".zst"))
            record[name.replace(".", "_") + "_zst_sha256"] = common.sha(out / (name + ".zst"))
        lap("compress")
        record.update(cake_lpr_sha256=common.sha(args.cake_lpr), lrat_trim_sha256=common.sha(args.lrat_trim), seconds=seconds)
        common.save(out / "core.json", record)
    print(case, "cake_lpr: s VERIFIED UNSAT;", "core equal to the 25 November receipt" if record["core_equals_receipt"] else "new core", seconds, flush=True)
    return record


def add_arguments(parser):
    parser.add_argument("--formulas", type=Path, required=True)
    parser.add_argument("--out", type=Path, required=True, help="folder for the compressed cores")
    parser.add_argument("--scratch", type=Path, required=True)
    parser.add_argument("--traces", type=Path)
    parser.add_argument("--objects", type=Path)
    parser.add_argument("--solve", action="store_true", help="run CaDiCaL for cases without a stored trace")
    parser.add_argument("--allow-new-traces", action="store_true")
    parser.add_argument("--cadical", type=Path)
    parser.add_argument("--lrat-trim", type=Path, required=True)
    parser.add_argument("--select-core", type=Path, required=True)
    parser.add_argument("--cake-lpr", type=Path, required=True)
    parser.add_argument("--full", action="store_true", help="also run cake_lpr on the cube formula with the trimmed proof")
    parser.add_argument("--heap", type=int, default=2400)
    parser.add_argument("--heap-full", type=int, default=2800)
    parser.add_argument("--case", action="append")


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    add_arguments(parser)
    args = parser.parse_args()
    traces, objects = table(args.traces), table(args.objects)
    with common.locked(args.out):
        done = [process(case, args, traces, objects) for case in (args.case or order())]
    print(sum(r is not None for r in done), "cores ready", flush=True)


if __name__ == "__main__":
    main()
