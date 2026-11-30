#!/usr/bin/env python3
"""Shrink the cut set: CNF = base + cuts, CaDiCaL DRAT proof, drat-trim -c core; keep only the cuts in the core.
Repeats until the number of cuts stops shrinking (at most --rounds). Writes cuts_core.jsonl (same records).
usage: core.py WORKDIR ROUNDS"""
import json, os, subprocess, sys, time

W, ROUNDS = sys.argv[1], int(sys.argv[2])
BASE = os.path.join(W, "base_478.cnf")
gp = [tuple(json.loads(l)) for l in open(os.path.join(W, "gpcuts.jsonl"))]
bq = [json.loads(l) for l in open(os.path.join(W, "bqcuts.jsonl"))]
cuts = [("gp", c, None) for c in gp] + [("bq", tuple(r["clause"]), r) for r in bq]
base_lines = open(BASE).read().splitlines()[1:]
nv = int(open(BASE).readline().split()[2])
base_set = {frozenset(map(int, l.split()[:-1])) for l in base_lines}


def run(cuts, tag):
    F, P, C = (os.path.join(W, f"core_{tag}.{x}") for x in ("cnf", "drat", "core"))
    with open(F, "w") as g:
        g.write(f"p cnf {nv} {len(base_lines) + len(cuts)}\n")
        g.write("\n".join(base_lines) + "\n")
        for _, c, _ in cuts:
            g.write(" ".join(map(str, c)) + " 0\n")
    t0 = time.time()
    st = subprocess.run(["cadical", "-q", F, P], capture_output=True, text=True)
    assert "UNSATISFIABLE" in st.stdout, st.stdout[:200]
    t1 = time.time()
    out = subprocess.run(["drat-trim", F, P, "-c", C, "-t", "3600"], capture_output=True, text=True).stdout
    assert "s VERIFIED" in out, out[-500:]
    core = set()
    for l in open(C):
        if l[0] in "pc":
            continue
        core.add(frozenset(int(x) for x in l.split()[:-1]))
    os.remove(P)
    return core, t1 - t0, time.time() - t1


cur = cuts
for r in range(ROUNDS):
    core, ts, tc = run(cur, r)
    keep = [x for x in cur if frozenset(x[1]) in core]
    nb = len(core) - sum(frozenset(x[1]) in core for x in cur)
    print(f"round {r}: {len(cur)} cuts -> core {len(core)} clauses ({nb} base), cuts kept {len(keep)} "
          f"({sum(1 for x in keep if x[0]=='bq')} bq); solve {ts:.1f}s trim {tc:.1f}s", flush=True)
    if len(keep) == len(cur):
        break
    cur = keep
with open(os.path.join(W, "cuts_core.jsonl"), "w") as f:
    for k, c, rec in cur:
        f.write(json.dumps({"kind": k, "clause": list(c), "rec": rec}) + "\n")
print("final cuts:", len(cur))
