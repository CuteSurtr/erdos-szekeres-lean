"""Print, solve and certify the 18 formulas named in cases.tsv, one after the other.

For every case:
  1. the Lean program Write*.lean prints the formula (DIMACS) in the Lean interpreter;
     its SHA-256 must be the one in cases.tsv;
  2. CaDiCaL refutes it and writes an LRAT proof (exit code 20, line "s UNSATISFIABLE");
  3. lrat-trim trims the proof (only to make it smaller; its verdict is not used as evidence);
  4. cake_lpr checks the trimmed proof against the full printed formula. The case is ACCEPTED only if
     cake_lpr prints a line that is exactly "s VERIFIED UNSAT". The exit code is not used.
  5. two negative controls: the proof without its empty clause, and the same proof against the formula in
     which one used clause got an additional literal of an unused variable. Both must not be accepted.

Environment: LEAN (lean 4.24.0), LEAN_PATH (compiled encoder modules, project library, Mathlib), CADICAL,
LRAT_TRIM, CAKE_LPR. Everything is written below the current directory. A run that does not finish is UNKNOWN.
"""
import argparse
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import time

HERE = Path(__file__).resolve().parent
ACCEPT = b"s VERIFIED UNSAT"


def sha(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for block in iter(lambda: f.read(8 << 20), b""):
            h.update(block)
    return h.hexdigest()


def run(cmd, log, **kw):
    start = time.time()
    with open(log, "wb") as out:
        code = subprocess.run(cmd, stdout=out, stderr=subprocess.STDOUT, **kw).returncode
    return code, round(time.time() - start, 2)


def lines(log):
    return Path(log).read_bytes().split(b"\n")


def cake(cnf, proof, log, heap, stack):
    """Return (accepted, verdict line, exit code, seconds)."""
    code, sec = run([os.environ["CAKE_LPR"], f"--CML_HEAP_SIZE={heap}", f"--CML_STACK_SIZE={stack}", cnf, proof], log)
    out = lines(log)
    verdict = b" | ".join(x for x in out if x.strip())[:200].decode(errors="replace")
    return ACCEPT in out, verdict, code, sec


def drop_empty_clause(proof, target):
    """Copy the proof without the lines that add the empty clause."""
    dropped = 0
    with open(proof, "rb") as src, open(target, "wb") as dst:
        for line in src:
            f = line.split(None, 2)
            if len(f) >= 2 and f[1] == b"0":
                dropped += 1
                continue
            dst.write(line)
    return dropped


def weaken_clause(cnf, proof, target):
    """Add a fresh variable to the last hint (the conflict clause) of the first step that ends in an original clause."""
    with open(cnf, "rb") as f:
        header = f.readline().split()
    variables, total = int(header[2]), int(header[3])
    chosen = None
    with open(proof, "rb") as f:
        for line in f:
            ns = line.split()
            if len(ns) < 2 or ns[1] == b"d":
                continue
            nums = list(map(int, ns))
            hints = nums[nums.index(0, 1) + 1:-1]
            if hints and 0 < hints[-1] <= total:
                chosen = hints[-1]
                break
    if chosen is None:
        raise RuntimeError("no original clause found in the hints")
    with open(cnf, "rb") as src, open(target, "wb") as dst:
        src.readline()
        dst.write(b"p cnf %d %d\n" % (variables + 1, total))
        for i, line in enumerate(src, 1):
            if i == chosen:
                body = line.split()
                if body[-1] != b"0":
                    raise RuntimeError("clause line without terminator")
                line = b" ".join(body[:-1] + [b"%d" % (variables + 1), b"0"]) + b"\n"
            dst.write(line)
    return chosen


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--cases", default=str(HERE.parent / "certificates" / "cases.tsv"))
    ap.add_argument("--lean-dir", required=True, help="directory with Write*.lean (and compiled encoder modules)")
    ap.add_argument("--only", help="comma separated case names")
    ap.add_argument("--heap", type=int, default=6000)
    ap.add_argument("--stack", type=int, default=1000)
    ap.add_argument("--no-controls", action="store_true")
    args = ap.parse_args()
    for d in ("cnf", "proofs", "logs", "tmp"):
        Path(d).mkdir(exist_ok=True)
    results = Path("results.jsonl")
    done = set()
    if results.exists():
        done = {json.loads(x)["case"] for x in results.read_text().splitlines() if x.strip()}
    rows = [x.split("\t") for x in Path(args.cases).read_text().splitlines()[1:] if x.strip()]
    for name, family, n, writer, term, expected in rows:
        if args.only and name not in args.only.split(","):
            continue
        if name in done:
            continue
        rec = {"case": name, "family": family, "n": int(n), "term": term, "started": time.strftime("%Y-%m-%d %H:%M:%S %z")}
        cnf, raw, proof = f"cnf/{name}.cnf", f"tmp/{name}.raw.lrat", f"proofs/{name}.lrat"
        out = str(Path(cnf).resolve())
        code, rec["print_seconds"] = run([os.environ["LEAN"], "-j1", "-s", "65536", "-DwarningAsError=true", "--run",
                                          writer + ".lean", n, out], f"logs/{name}.print.log", cwd=args.lean_dir)
        if code != 0:
            raise SystemExit(f"{name}: printing failed, see logs/{name}.print.log")
        rec["cnf_sha256"], rec["cnf_bytes"] = sha(cnf), os.path.getsize(cnf)
        with open(cnf, "rb") as f:
            rec["cnf_header"] = f.readline().decode().strip()
        rec["cnf_matches_reference"] = rec["cnf_sha256"] == expected
        if not rec["cnf_matches_reference"]:
            raise SystemExit(f"{name}: the printed formula has SHA-256 {rec['cnf_sha256']}, expected {expected}")
        code, rec["solve_seconds"] = run([os.environ["CADICAL"], "-q", "--lrat", "--binary=false", cnf, raw], f"logs/{name}.cadical.log")
        rec["cadical_exit"] = code
        if code != 20 or b"s UNSATISFIABLE" not in lines(f"logs/{name}.cadical.log"):
            raise SystemExit(f"{name}: no refutation (exit {code}): UNKNOWN or SAT")
        rec["raw_sha256"], rec["raw_bytes"] = sha(raw), os.path.getsize(raw)
        code, rec["trim_seconds"] = run([os.environ["LRAT_TRIM"], "-a", cnf, raw, proof], f"logs/{name}.trim.log")
        if code != 20 or not Path(proof).exists():
            raise SystemExit(f"{name}: trimming failed (exit {code})")
        rec["proof_sha256"], rec["proof_bytes"] = sha(proof), os.path.getsize(proof)
        ok, verdict, code, sec = cake(cnf, proof, f"logs/{name}.cake.out", args.heap, args.stack)
        rec.update(accepted=ok, cake_line=verdict, cake_exit=code, cake_seconds=sec, heap_mb=args.heap, stack_mb=args.stack)
        rec["hashes_unchanged_after_check"] = (sha(cnf), sha(proof)) == (rec["cnf_sha256"], rec["proof_sha256"])
        if not args.no_controls:
            bad = f"tmp/{name}.noempty.lrat"
            rec["control1_dropped_lines"] = drop_empty_clause(proof, bad)
            ok1, v1, c1, s1 = cake(cnf, bad, f"logs/{name}.control1.out", args.heap, args.stack)
            os.remove(bad)
            rec.update(control1_accepted=ok1, control1_line=v1, control1_seconds=s1)
            weak = f"tmp/{name}.weak.cnf"
            rec["control2_clause"] = weaken_clause(cnf, proof, weak)
            ok2, v2, c2, s2 = cake(weak, proof, f"logs/{name}.control2.out", args.heap, args.stack)
            os.remove(weak)
            rec.update(control2_accepted=ok2, control2_line=v2, control2_seconds=s2)
        code, _ = run([os.environ["CAKE_LPR"], f"--CML_HEAP_SIZE={args.heap}", f"--CML_STACK_SIZE={args.stack}", cnf], f"tmp/{name}.parsed")
        rec["checker_parse_identical"] = sha(f"tmp/{name}.parsed") == rec["cnf_sha256"]
        os.remove(f"tmp/{name}.parsed")
        os.remove(raw)
        rec["finished"] = time.strftime("%Y-%m-%d %H:%M:%S %z")
        with results.open("a") as f:
            f.write(json.dumps(rec) + "\n")
        print(name, "ACCEPTED" if ok else "NOT ACCEPTED", rec["cnf_sha256"][:12], rec["proof_sha256"][:12], rec["proof_bytes"],
              f"solve {rec['solve_seconds']}s cake {sec}s", flush=True)
        if not ok:
            print(f"{name}: verdict line: {verdict}", flush=True)


if __name__ == "__main__":
    main()
