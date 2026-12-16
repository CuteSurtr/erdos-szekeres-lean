#!/usr/bin/env python3
"""
Adaptive cube-and-conquer solver & cake_lpr certifier for N(8, 5, 7) <= 55 - L.
Strictly enforces host resource policy:
  - solve mode: max 4 concurrent lazymono_diag processes
  - certify mode: max 2 concurrent cadical/cake_lpr workers (1 if available RAM < 25 GiB)
"""
import argparse
import concurrent.futures
import gzip
import hashlib
import json
import os
import shutil
import subprocess
import sys
import threading
import time
from fractions import Fraction
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent
LAZYMONO = Path(os.environ.get("LAZYMONO", str(BASE_DIR / "lazymono_diag")))
SUB_DIAG = Path(os.environ.get("SUB_DIAG", str(BASE_DIR / "sub_diag")))
CADICAL = os.environ.get("CADICAL") or shutil.which("cadical") or "cadical"
CAKE_LPR = os.environ.get("CAKE_LPR") or shutil.which("cake_lpr") or "cake_lpr"

# Default split order (0-based state indices in N=56 sorted catalog):
# High-row isEnd states first, then remaining isEnd states, then high-row hub states.
DEFAULT_SPLIT = [
    38, 32, 42, 47, 43, 50, 55, 54, 53, 52, 51, 46, 37, 48, 26,
    22, 28, 20, 35, 27, 17, 33, 16, 21, 13, 14, 15, 25, 29, 30
]


def avail_ram_gib() -> float:
    with open("/proc/meminfo") as f:
        for line in f:
            if line.startswith("MemAvailable:"):
                return int(line.split()[1]) / (1024 * 1024)
    return 0.0


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def check_exact_partition(leaves: list[dict]) -> tuple[bool, str]:
    """Verify leaves form an exact disjoint partition of {0,1}^V."""
    # 1. Measure sum == 1 in exact rational arithmetic
    measure = Fraction(0, 1)
    lit_sets = []
    for lf in leaves:
        lits = lf["lits"]
        s = set(lits)
        if len(s) != len(lits):
            return False, f"duplicate literal in {lf['id']}"
        for l in s:
            if -l in s:
                return False, f"contradictory literal {l} in {lf['id']}"
        lit_sets.append(s)
        measure += Fraction(1, 1 << len(s))
    if measure != 1:
        return False, f"measure={measure} != 1"
    # 2. Pairwise disjoint (each pair must disagree on at least one variable)
    n = len(lit_sets)
    for i in range(n):
        si = lit_sets[i]
        for j in range(i + 1, n):
            sj = lit_sets[j]
            if not any(-l in sj for l in si):
                return False, f"overlapping leaves {leaves[i]['id']} and {leaves[j]['id']}"
    return True, f"EXACT_PARTITION ({n} leaves, measure=1, pairwise disjoint)"


def cube_id_from_lits(lits: list[int], split_order: list[int]) -> str:
    # Compact h/o string matching prefix of split_order
    chars = []
    for idx, l in enumerate(lits):
        s = abs(l) - 1
        assert s == split_order[idx], f"literal {l} does not match split_order[{idx}]={split_order[idx]}"
        chars.append("o" if l > 0 else "h")
    return "".join(chars) or "root"


def run_one_cube(args_tuple):
    cid, lits, L, rows_file, warm_file, cnf_dir, timeout_sec = args_tuple
    cnf_path = cnf_dir / f"cube_{cid}.cnf"
    cube_str = ",".join(str(l) for l in lits)
    cmd = [
        str(LAZYMONO), "3", "5", str(L), str(L),
        "--rows", str(rows_file),
        "--warm", str(warm_file),
        "--cube", cube_str,
        "--dump-cnf", str(cnf_path),
        "--time", str(timeout_sec),
    ]
    t0 = time.time()
    p = subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
    dt = time.time() - t0
    out_tail = p.stdout.strip().splitlines()[-1] if p.stdout.strip() else ""
    if p.returncode == 20 and cnf_path.exists():
        return {"id": cid, "lits": lits, "status": "SOLVED", "sec": round(dt, 2),
                "cnf": cnf_path.name, "tail": out_tail}
    elif p.returncode == 10:
        if cnf_path.exists():
            cnf_path.unlink()
        return {"id": cid, "lits": lits, "status": "SAT_WITNESS", "sec": round(dt, 2), "tail": out_tail}
    else:
        if cnf_path.exists():
            cnf_path.unlink()
        return {"id": cid, "lits": lits, "status": "TIMEOUT", "sec": round(dt, 2), "tail": out_tail}


def cmd_solve(args):
    workdir = Path(args.workdir)
    cnf_dir = workdir / "cnfs"
    cnf_dir.mkdir(parents=True, exist_ok=True)
    state_path = workdir / "campaign_state.json"

    split_order = [int(x) for x in args.split.split(",")] if args.split else DEFAULT_SPLIT
    workers = min(args.workers, 4)  # hard cap: <= 4 SAT/C++ workers

    if state_path.exists() and not args.reset:
        state = json.loads(state_path.read_text())
        split_order = state["split_order"]
        solved = state["solved"]
        queue = state["queue"]
        splits = state["splits"]
        print(f"Resumed campaign: {len(solved)} solved, {len(queue)} queued, {len(splits)} splits", flush=True)
    else:
        solved = []
        splits = []
        queue = []
        d0 = args.init_depth
        for mask in range(1 << d0):
            lits = []
            for bit in range(d0):
                s = split_order[bit]
                # 0 -> hole (-), 1 -> occ (+)
                lits.append((s + 1) if ((mask >> (d0 - 1 - bit)) & 1) else -(s + 1))
            queue.append({"id": cube_id_from_lits(lits, split_order), "lits": lits})
        # Sort easiest first (more holes first!)
        queue.sort(key=lambda x: (sum(1 for l in x["lits"] if l > 0), len(x["lits"])))
        state = {
            "L": args.L,
            "rows_file": str(Path(args.rows).resolve()),
            "warm_file": str(Path(args.warm).resolve()),
            "split_order": split_order,
            "solved": solved,
            "queue": queue,
            "splits": splits,
        }
        state_path.write_text(json.dumps(state, indent=2))
        print(f"Initialized campaign L={args.L} depth={d0} ({len(queue)} cubes), workers={workers}", flush=True)

    t_start = time.time()
    max_wall = args.max_wall

    def save_state():
        state["solved"] = solved
        state["queue"] = queue
        state["splits"] = splits
        tmp = state_path.with_suffix(".tmp")
        tmp.write_text(json.dumps(state, indent=2))
        tmp.replace(state_path)

    with concurrent.futures.ThreadPoolExecutor(max_workers=workers) as ex:
        in_flight = {}
        while (queue or in_flight) and (time.time() - t_start < max_wall):
            # Submit up to `workers`
            while queue and len(in_flight) < workers and (time.time() - t_start < max_wall):
                if avail_ram_gib() < 16.0:
                    print(f"[MEMGUARD] RAM available {avail_ram_gib():.1f} GiB < 16 GiB, pausing submits", flush=True)
                    time.sleep(5)
                    break
                # Pick next: prefer shallower cubes, then more holes
                queue.sort(key=lambda x: (len(x["lits"]), sum(1 for l in x["lits"] if l > 0)))
                item = queue.pop(0)
                depth = len(item["lits"])
                # Adaptive timeout by depth
                if depth <= 5:
                    tlim = args.t_shallow
                elif depth <= 7:
                    tlim = args.t_mid
                else:
                    tlim = args.t_deep
                fut = ex.submit(
                    run_one_cube,
                    (item["id"], item["lits"], state["L"], state["rows_file"], state["warm_file"], cnf_dir, tlim),
                )
                in_flight[fut] = item

            if not in_flight:
                break
            done, _ = concurrent.futures.wait(in_flight.keys(), return_when=concurrent.futures.FIRST_COMPLETED)
            for fut in done:
                item = in_flight.pop(fut)
                res = fut.result()
                if res["status"] == "SOLVED":
                    solved.append(res)
                    print(f"  [SOLVED #{len(solved):3d}] {res['id']:12s} ({res['sec']:5.1f}s) q={len(queue)} | {res['tail']}", flush=True)
                elif res["status"] == "SAT_WITNESS":
                    print(f"  [!!! SAT WITNESS !!!] {res['id']} | {res['tail']}", flush=True)
                    queue.clear()
                    break
                else:
                    # Split on next variable in split_order
                    d = len(item["lits"])
                    if d >= len(split_order):
                        print(f"  [ERROR] max split depth reached on {item['id']}", flush=True)
                        queue.append(item)
                    else:
                        nxt = split_order[d] + 1
                        c_h = {"id": item["id"] + "h", "lits": item["lits"] + [-nxt]}
                        c_o = {"id": item["id"] + "o", "lits": item["lits"] + [nxt]}
                        splits.append({"id": item["id"], "lits": item["lits"], "sec": res["sec"], "tail": res["tail"]})
                        queue.append(c_h)
                        queue.append(c_o)
                        print(f"  [SPLIT  d={d:2d}] {item['id']:12s} ({res['sec']:5.1f}s) -> {c_h['id']}, {c_o['id']} (q={len(queue)})", flush=True)
                save_state()

        # If we stopped due to max_wall, put remaining in-flight items back after they finish
        for fut in concurrent.futures.as_completed(list(in_flight.keys())):
            item = in_flight.pop(fut)
            res = fut.result()
            if res["status"] == "SOLVED":
                solved.append(res)
                print(f"  [SOLVED #{len(solved):3d}] {res['id']:12s} ({res['sec']:5.1f}s) (drain)", flush=True)
            else:
                queue.append(item)
            save_state()

    if not queue:
        ok, msg = check_exact_partition(solved)
        print(f"=== CAMPAIGN COMPLETE: {msg} (solved={len(solved)}, splits={len(splits)}, wall={time.time()-t_start:.1f}s) ===", flush=True)
    else:
        print(f"=== CAMPAIGN PAUSED: solved={len(solved)}, remaining_queue={len(queue)}, splits={len(splits)}, wall={time.time()-t_start:.1f}s ===", flush=True)


def certify_one_cube(args_tuple):
    lf, cnf_dir, lrat_dir, keep_gz, cake_sem = args_tuple
    cid = lf["id"]
    cnf_path = cnf_dir / lf["cnf"]
    lrat_path = lrat_dir / f"cube_{cid}.lrat"
    gz_path = lrat_dir / f"cube_{cid}.lrat.gz"

    t0 = time.time()
    p1 = subprocess.run([CADICAL, "--lrat", "--no-binary", str(cnf_path), str(lrat_path)],
                        stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
    t_solve = time.time() - t0
    if p1.returncode != 20:
        return {"id": cid, "ok": False, "error": f"cadical rc={p1.returncode}"}

    with cake_sem:
        while avail_ram_gib() < 16.0:
            time.sleep(5)
        t1 = time.time()
        p2 = subprocess.run([CAKE_LPR, str(cnf_path), str(lrat_path)],
                            stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
        t_cake = time.time() - t1
    cake_out = p2.stdout.strip()
    ok = (p2.returncode == 0 and "s VERIFIED UNSAT" in cake_out)

    cnf_sha = sha256_file(cnf_path)
    lrat_sha = sha256_file(lrat_path)
    lrat_bytes = lrat_path.stat().st_size

    if keep_gz and ok:
        with open(lrat_path, "rb") as fin, gzip.open(gz_path, "wb", compresslevel=1) as fout:
            shutil.copyfileobj(fin, fout)
        lrat_path.unlink()
    elif ok:
        lrat_path.unlink()

    return {
        "id": cid,
        "lits": lf["lits"],
        "ok": ok,
        "cnf": cnf_path.name,
        "cnf_sha256": cnf_sha,
        "lrat_sha256": lrat_sha,
        "lrat_bytes": lrat_bytes,
        "lrat_gz": gz_path.name if (keep_gz and ok) else None,
        "solve_sec": round(t_solve, 2),
        "cake_sec": round(t_cake, 2),
        "cake_out": cake_out,
    }


def cmd_certify(args):
    workdir = Path(args.workdir)
    state = json.loads((workdir / "campaign_state.json").read_text())
    if state["queue"]:
        print(f"ERROR: campaign not complete ({len(state['queue'])} cubes still queued)", file=sys.stderr)
        sys.exit(1)
    ok_part, msg = check_exact_partition(state["solved"])
    print(f"Partition check: {msg}", flush=True)
    if not ok_part:
        sys.exit(1)

    cnf_dir = workdir / "cnfs"
    lrat_dir = workdir / "lrats"
    lrat_dir.mkdir(parents=True, exist_ok=True)
    rec_path = workdir / "cube_receipts.json"
    receipts = {}
    if rec_path.exists():
        for r in json.loads(rec_path.read_text())["cubes"]:
            if r.get("ok"):
                receipts[r["id"]] = r

    todo = [lf for lf in state["solved"] if lf["id"] not in receipts]
    avail = avail_ram_gib()
    max_cake = 1 if avail < 25.0 else min(args.cake_workers, 2)  # STRICT policy: max 2 cake_lpr!
    max_sat = min(args.sat_workers, 4)  # STRICT policy: max 4 cadical!
    cake_sem = threading.Semaphore(max_cake)
    print(f"Certifying {len(todo)}/{len(state['solved'])} cubes (sat_workers={max_sat}, cake_max={max_cake}, avail_ram={avail:.1f} GiB)", flush=True)

    with concurrent.futures.ThreadPoolExecutor(max_workers=max_sat) as ex:
        futs = [ex.submit(certify_one_cube, (lf, cnf_dir, lrat_dir, args.keep_gz, cake_sem)) for lf in todo]
        for fut in concurrent.futures.as_completed(futs):
            r = fut.result()
            if not r["ok"]:
                print(f"  [FAIL] {r['id']}: {r}", flush=True)
                sys.exit(1)
            receipts[r["id"]] = r
            print(f"  [VERIFIED {len(receipts):3d}/{len(state['solved'])}] {r['id']:12s} "
                  f"solve={r['solve_sec']:5.1f}s cake={r['cake_sec']:4.1f}s lrat={r['lrat_bytes']/1e6:5.1f}MB", flush=True)
            rec_path.write_text(json.dumps({
                "L": state["L"],
                "partition": msg,
                "rows_file": state["rows_file"],
                "rows_sha256": sha256_file(Path(state["rows_file"])),
                "cubes": [receipts[lf["id"]] for lf in state["solved"] if lf["id"] in receipts],
            }, indent=2))
    print(f"=== ALL {len(receipts)} CUBES VERIFIED BY CAKE_LPR! ===", flush=True)


def certify_one_row(args_tuple):
    idx, sup, tmp_dir = args_tuple
    cnf_path = tmp_dir / f"row_{idx:05d}.cnf"
    lrat_path = tmp_dir / f"row_{idx:05d}.lrat"
    sup_str = ",".join(str(s) for s in sup)
    p0 = subprocess.run([str(SUB_DIAG), "3", "5", str(cnf_path), sup_str],
                        stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
    if p0.returncode != 0:
        return {"idx": idx, "ok": False, "error": f"sub_diag rc={p0.returncode}"}
    p1 = subprocess.run([CADICAL, "--lrat", "--no-binary", str(cnf_path), str(lrat_path)],
                        stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
    if p1.returncode != 20:
        return {"idx": idx, "ok": False, "error": f"cadical rc={p1.returncode}"}
    p2 = subprocess.run([CAKE_LPR, str(cnf_path), str(lrat_path)],
                        stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
    ok = (p2.returncode == 0 and "s VERIFIED UNSAT" in p2.stdout)
    cnf_sha = sha256_file(cnf_path)
    lrat_sha = sha256_file(lrat_path)
    cnf_path.unlink()
    lrat_path.unlink()
    return {"idx": idx, "support": sup, "ok": ok, "cnf_sha256": cnf_sha, "lrat_sha256": lrat_sha}


def cmd_certify_rows(args):
    workdir = Path(args.workdir)
    rows_path = Path(args.rows)
    rows = []
    with open(rows_path) as f:
        for line in f:
            p = line.split()
            if p and p[0].isdigit():
                assert int(p[0]) == 1
                rows.append([int(x) for x in p[2:]])
    tmp_dir = workdir / "_tmp_rows"
    tmp_dir.mkdir(parents=True, exist_ok=True)
    avail = avail_ram_gib()
    max_w = 1 if avail < 25.0 else min(args.cake_workers, 2)  # STRICT policy: max 2 cake_lpr!
    print(f"Certifying all {len(rows)} coupled rows via sub_diag + cadical --lrat + cake_lpr (workers={max_w})...", flush=True)
    t0 = time.time()
    results = [None] * len(rows)
    done = 0
    with concurrent.futures.ThreadPoolExecutor(max_workers=max_w) as ex:
        futs = [ex.submit(certify_one_row, (i, r, tmp_dir)) for i, r in enumerate(rows)]
        for fut in concurrent.futures.as_completed(futs):
            res = fut.result()
            if not res["ok"]:
                print(f"  [ROW FAIL] {res}", flush=True)
                sys.exit(1)
            results[res["idx"]] = res
            done += 1
            if done % 200 == 0 or done == len(rows):
                print(f"  Verified {done}/{len(rows)} rows ({time.time()-t0:.1f}s)", flush=True)
    shutil.rmtree(tmp_dir, ignore_errors=True)
    out_path = workdir / "row_receipts.json"
    out_path.write_text(json.dumps({
        "rows_file": str(rows_path.resolve()),
        "rows_sha256": sha256_file(rows_path),
        "count": len(rows),
        "all_verified": True,
        "elapsed_sec": round(time.time() - t0, 2),
        "rows": results,
    }, indent=2))
    print(f"=== ALL {len(rows)} COUPLED ROWS VERIFIED BY CAKE_LPR in {time.time()-t0:.1f}s! ===", flush=True)


def main():
    ap = argparse.ArgumentParser()
    sub = ap.add_subparsers(dest="cmd", required=True)

    s1 = sub.add_parser("solve")
    s1.add_argument("--workdir", required=True)
    s1.add_argument("--L", type=int, default=12)
    s1.add_argument("--rows", required=True)
    s1.add_argument("--warm", required=True)
    s1.add_argument("--init-depth", type=int, default=4)
    s1.add_argument("--split", default="")
    s1.add_argument("--workers", type=int, default=4)
    s1.add_argument("--t-shallow", type=float, default=60.0)
    s1.add_argument("--t-mid", type=float, default=90.0)
    s1.add_argument("--t-deep", type=float, default=120.0)
    s1.add_argument("--max-wall", type=float, default=900.0)
    s1.add_argument("--reset", action="store_true")

    s2 = sub.add_parser("certify")
    s2.add_argument("--workdir", required=True)
    s2.add_argument("--sat-workers", type=int, default=4)
    s2.add_argument("--cake-workers", type=int, default=2)
    s2.add_argument("--keep-gz", action="store_true")

    s3 = sub.add_parser("certify-rows")
    s3.add_argument("--workdir", required=True)
    s3.add_argument("--rows", required=True)
    s3.add_argument("--cake-workers", type=int, default=2)

    args = ap.parse_args()
    if args.cmd == "solve":
        cmd_solve(args)
    elif args.cmd == "certify":
        cmd_certify(args)
    elif args.cmd == "certify-rows":
        cmd_certify_rows(args)


if __name__ == "__main__":
    main()
