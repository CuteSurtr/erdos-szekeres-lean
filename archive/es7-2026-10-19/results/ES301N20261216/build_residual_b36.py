#!/usr/bin/env python3
"""
Exact ResidualBound 117 (budget 36 exclusion on the 154-state residual catalog)
solver, assembler, and independent exact-integer replayer via scripts/omission_tree.check_tree.

Rows (2,656 total):
  - 2,650 Lean-proved rows of source-2650.json.gz (SHA-256 verified)
  - Lo   = {f_0 <= 4}               (70 states, rhs = 16, from N66 <= 54)
  - Lo*  = {f_0 <= 5 and f_3 >= 1}  (70 states, rhs = 16, from N66 <= 54)
  - F    = {f_0 >= 5}               (84 states, rhs = 19, from N5 <= 65; or 20 if N(8,5,7) <= 42)
  - R5a  = {f_0 == 5}               (56 states, rhs = 56 - c, from N(8,5,7) <= c)
  - R5b  = {f_0 <= 5 and f_3 == 0}  (56 states, rhs = 56 - c, from N(8,5,7) <= c)
  - R5c  = {f_0 >= 5 and f_3 >= 1}  (56 states, rhs = 56 - c, from N(8,5,7) <= c)

With c = 43 (N(8,5,7) <= 43, CERTIFIED by n857_L12/), budget 36 is excluded
(only pending leaf: state 0 missing, discharged by Lean zero_mem_residualOccupied),
yielding ResidualBound 117. Combined with Lean-checked BalancedBound 182 (ES302N20261124):
  182 + 117 + 2 = 301  =>  ES(8) <= 301!
"""
import argparse
import concurrent.futures
import gzip
import hashlib
import json
import os
import subprocess
import sys
import time
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent
REPO = BASE_DIR.parents[3]
SRC_GZ = REPO / "experiments/omission-residual32-rank-global-2026-10-10/source-2650.json.gz"
FASTBB = Path(os.environ.get("FASTBB", "fastbb256"))

sys.path.insert(0, str(REPO / "scripts"))
from omission_tree import check_tree


def sha256_file(p: Path) -> str:
    h = hashlib.sha256()
    with open(p, "rb") as f:
        for ch in iter(lambda: f.read(1 << 20), b""):
            h.update(ch)
    return h.hexdigest()


def build_rows(c_857: int, n5_bound: int):
    src_sha = sha256_file(SRC_GZ)
    with gzip.open(SRC_GZ, "rt") as f:
        src = json.load(f)
    states = src["states"]
    N = len(states)
    assert N == 154, f"expected 154 residual states, got {N}"
    assert states[0] == [0, 0, 0, 0, 0]

    # Verify the residual invariant f_0 == 6 => f_1 == 6 on all 154 states
    for s in states:
        assert s[4] == 0 and 6 >= s[0] >= s[1] >= s[2] >= s[3] >= 0
        if s[0] == 6:
            assert s[1] == 6, f"residual invariant violated at {s}"

    base_rows = [(r["support"], r["rhs"]) for r in src["constraints"]]
    assert len(base_rows) == 2650

    Lo = [i for i, s in enumerate(states) if s[0] <= 4]
    Lo_star = [i for i, s in enumerate(states) if s[0] <= 5 and s[3] >= 1]
    F_row = [i for i, s in enumerate(states) if s[0] >= 5]
    R5a = [i for i, s in enumerate(states) if s[0] == 5]
    R5b = [i for i, s in enumerate(states) if s[0] <= 5 and s[3] == 0]
    R5c = [i for i, s in enumerate(states) if s[0] >= 5 and s[3] >= 1]

    assert len(Lo) == 70 and len(Lo_star) == 70
    assert len(F_row) == 84
    assert len(R5a) == 56 and len(R5b) == 56 and len(R5c) == 56

    r5 = 56 - c_857
    f_rhs = 84 - n5_bound
    extra = [
        ("Lo", Lo, 16),
        ("Lo*", Lo_star, 16),
        ("F", F_row, f_rhs),
        ("R5a", R5a, r5),
        ("R5b", R5b, r5),
        ("R5c", R5c, r5),
    ]
    all_rows = base_rows + [(sup, rhs) for _, sup, rhs in extra]
    return N, states, all_rows, extra, src_sha


def replay_one_context(args_tuple):
    k, path, side_dir, cid, leaf, N, rows, B = args_tuple
    if cid is not None:
        with gzip.open(Path(side_dir) / f"ctx-{cid}.json.gz", "rt") as f:
            sub = json.load(f)
        pm = {v for v, b in path if b == 1 and v != 0}
        po = {v for v, b in path if b == 0 and v != 0} | {0}
        assert set(sub["missing"]) == pm and set(sub["occupied"]) == po, f"path mismatch on ctx {cid}"
        root, nodes = sub["root"], sub["nodes"]
    else:
        root, nodes = 0, [leaf]

    # Prefix with exact path branches (starting with state 0 occupied; state 0 missing is pending)
    L = len(path)
    full = [None] * (2 * L)
    for j, (v, b) in enumerate(path):
        cont, side = 2 * (j + 1), 2 * j + 1
        full[2 * j] = {"type": "branch", "vertex": v, "zero": cont if b == 0 else side, "one": cont if b == 1 else side}
        full[side] = {"type": "pending"}
    order = [root] + [j for j in range(len(nodes)) if j != root]
    pos = {j: 2 * L + t for t, j in enumerate(order)}
    for j in order:
        s = dict(nodes[j])
        if s["type"] == "branch":
            s["zero"] = pos[s["zero"]]
            s["one"] = pos[s["one"]]
        full.append(s)

    r = check_tree(N, rows, B, full, 0, allow_pending=True)
    ok = (r["pending"] == L) and (r["minimum_margin"] is None or r["minimum_margin"] >= 1)
    return {
        "context": k,
        "cid": cid,
        "ok": ok,
        "pending": r["pending"],
        "expected_pending": L,
        "leaves": r["leaves"] - r["pending"],
        "nodes": len(nodes),
        "minimum_margin": r["minimum_margin"],
    }


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--workdir", required=True)
    ap.add_argument("--budget", type=int, default=36)
    ap.add_argument("--c857", type=int, default=43)
    ap.add_argument("--n5", type=int, default=65)
    ap.add_argument("--threads", type=int, default=4)
    ap.add_argument("--contexts", type=int, default=128)
    ap.add_argument("--replay-only", action="store_true")
    args = ap.parse_args()

    threads = min(args.threads, 4)  # hard cap: <= 4 workers
    workdir = Path(args.workdir)
    workdir.mkdir(parents=True, exist_ok=True)
    raw_dir = workdir / "raw"
    rows_file = workdir / f"res_b{args.budget}_c{args.c857}.rows"

    N, states, all_rows, extra, src_sha = build_rows(args.c857, args.n5)
    with open(rows_file, "w") as out:
        out.write(f"FASTBB-ROWS 1\nsource {SRC_GZ.name}\nsource_sha256 {src_sha}\nextra -\nextra_sha256 -\n")
        out.write(f"states {N}\nbase_rows {len(all_rows)}\nrows {len(all_rows)}\n")
        for sup, rhs in all_rows:
            out.write(f"{rhs} {len(sup)} " + " ".join(map(str, sup)) + "\n")

    if not args.replay_only:
        raw_dir.mkdir(parents=True, exist_ok=True)
        cmd = [str(FASTBB), "solve", str(rows_file), str(args.budget), str(threads), str(args.contexts), str(raw_dir)]
        print("Running:", " ".join(cmd), flush=True)
        t0 = time.time()
        p = subprocess.run(cmd)
        if p.returncode != 0:
            print(f"ERROR: fastbb256 solve exited with rc={p.returncode}", file=sys.stderr)
            sys.exit(p.returncode)
        print(f"fastbb256 solve CLOSED budget={args.budget} in {time.time()-t0:.2f}s!", flush=True)

    # Walk master.json and verify complete cover of state-0-occupied side
    master = json.loads((raw_dir / "master.json").read_text())
    assert master["budget"] == args.budget
    mnodes = master["nodes"]
    descriptors = []
    stack = [(master["root"], [(0, 0)])]
    seen = set()
    while stack:
        i, path = stack.pop()
        assert i not in seen
        seen.add(i)
        nd = mnodes[i]
        if nd["type"] == "branch":
            v = nd["vertex"]
            assert v != 0
            stack.append((nd["zero"], path + [(v, 0)]))
            stack.append((nd["one"], path + [(v, 1)]))
        elif nd["type"] == "context":
            descriptors.append((path, str(raw_dir), nd["context"], None))
        elif nd["type"] in ("weighted", "over_budget"):
            descriptors.append((path, str(raw_dir), None, nd))
        else:
            raise ValueError(f"Unexpected master node type: {nd['type']}")
    assert len(seen) == len(mnodes), "unreachable nodes in master.json"
    print(f"Master tree valid: {len(mnodes)} master nodes, {len(descriptors)} contexts/leaves to replay...", flush=True)

    t1 = time.time()
    tasks = [(k, path, sdir, cid, leaf, N, all_rows, args.budget)
             for k, (path, sdir, cid, leaf) in enumerate(descriptors)]
    results = []
    with concurrent.futures.ProcessPoolExecutor(max_workers=threads) as ex:
        for res in ex.map(replay_one_context, tasks):
            if not res["ok"]:
                print("REPLAY FAIL:", res, file=sys.stderr)
                sys.exit(1)
            results.append(res)

    tot_leaves = sum(r["leaves"] for r in results)
    tot_nodes = sum(r["nodes"] for r in results)
    margins = [r["minimum_margin"] for r in results if r["minimum_margin"] is not None]
    min_margin = min(margins) if margins else None
    summary = {
        "status": "EXACT TREE (scripts/omission_tree.check_tree)",
        "catalog": str(SRC_GZ.name),
        "catalog_sha256": src_sha,
        "states": N,
        "budget_excluded": args.budget,
        "residual_bound": N - 1 - args.budget,
        "c_857_used": args.c857,
        "n5_bound_used": args.n5,
        "rows_total": len(all_rows),
        "extra_rows": [{"name": nm, "size": len(sup), "rhs": rhs} for nm, sup, rhs in extra],
        "master_nodes": len(mnodes),
        "contexts_replayed": len(results),
        "total_leaves": tot_leaves,
        "total_nodes": tot_nodes,
        "minimum_margin": min_margin,
        "pending_lemma_path": "0:1 (state 0 missing, discharged by Lean zero_mem_residualOccupied)",
        "replay_sec": round(time.time() - t1, 2),
    }
    (workdir / "replay_summary.json").write_text(json.dumps(summary, indent=2))
    print(json.dumps(summary, indent=2), flush=True)


if __name__ == "__main__":
    main()
