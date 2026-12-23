"""Check the exact ETV control and a model of its Lean-rendered CNF. No proof production."""
from fractions import Fraction
import itertools
import json
import os
from pathlib import Path
import subprocess

from bind_rows import digest
from gen_data import ROOT, inputs, require


def main():
    work = Path(os.environ["L13_WORK"])
    campaign = Path(os.environ["L13_CAMPAIGN"])
    base = ROOT.parents[1] / "archive/es7-2026-10-19/results"
    file = base / "ETVTHY20261113/data/etv857.json"
    require(digest(file) == "b6d48e68477841068fe7f6a8bcb58a4f6b13ba8c7a33bc56eeea86c48adde7ab", "ETV pin")
    pts = sorted(json.loads(file.read_bytes()))
    n = len(pts)
    require(n == len({x for x, y in pts}) == 41 and all(type(t) is int for p in pts for t in p),
            "integer point set")
    edges = {(i,j): Fraction(pts[j][1]-pts[i][1], pts[j][0]-pts[i][0])
             for i,j in itertools.combinations(range(n), 2)}
    require(all(edges[i,j] != edges[j,k] for i,j,k in itertools.combinations(range(n), 3)), "collinear")
    def chains(reverse):
        length = [[int(i == j) for j in range(n)] for i in range(n)]
        rank = {}
        for (u, v), _ in sorted(edges.items(), key=lambda e: e[1], reverse=reverse):
            rank[u,v] = max(row[u] for row in length)
            for s in range(u+1):
                if length[s][u]:
                    length[s][v] = max(length[s][v], length[s][u]+1)
        return length, rank
    caps, cr = chains(True)
    cups, ur = chains(False)
    limits = [max(cr.values())+1, max(ur.values())+1, max(caps[i][j]+cups[i][j]-2 for i,j in edges)]
    require(limits == [4, 6, 7], "endpoint bounds")
    shapes = sorted((s for s in itertools.product(range(6), repeat=3) if s[0]>=s[1]>=s[2]),
                    key=lambda s: (sum(s), s))
    occ = sorted(shapes.index(tuple(max((ur[i,j] for i in range(j) if cr[i,j] >= a), default=0)
                                    for a in (1,2,3))) for j in range(n))
    require(len(set(occ)) == 41, "occupied state count")
    mask = sum(1 << s for s in occ)
    masks, _ = inputs(campaign)
    require(all(r & ~mask for r in masks), "ETV violates a coupled row")
    ctrl = work / "etv"
    ctrl.mkdir(exist_ok=True)
    cnf, cpp = ctrl / "lean.cnf", ctrl / "cpp.cnf"
    with cnf.open("wb") as out:
        subprocess.run([work / "bin/etv-print", *map(str, occ)], stdout=out, check=True)
    sub_src = base / "ES301N20261216/sub_diag.cpp"
    subprocess.run(["c++", "-std=c++17", "-O2", sub_src, "-o", ctrl / "sub_diag"], check=True)
    subprocess.run([ctrl / "sub_diag", "3", "5", cpp, ",".join(map(str, occ))], check=True)
    require(cnf.read_bytes() == cpp.read_bytes(), "ETV C++/Lean byte mismatch")
    solver = Path("/usr/bin/cadical")
    res = subprocess.run([solver, "-q", cnf], capture_output=True)
    (ctrl / "solver.stdout").write_bytes(res.stdout)
    (ctrl / "solver.stderr").write_bytes(res.stderr)
    lines = res.stdout.splitlines()
    require(res.returncode == 10 and lines.count(b"s SATISFIABLE") == 1 and not res.stderr,
            "positive solver exit or verdict")
    model = [int(x) for line in lines if line.startswith(b"v ") for x in line[2:].split()]
    require(model and model[-1] == 0 and 0 not in model[:-1], "model terminator")
    true_lits = set(model[:-1])
    with cnf.open("rb") as f:
        p, kind, nv, nc = f.readline().split()
        require((p, kind) == (b"p", b"cnf"), "DIMACS header")
        require(len(true_lits) == len(model)-1 == int(nv) and
                {abs(x) for x in true_lits} == set(range(1, int(nv)+1)), "incomplete model")
        count = 0
        for line in f:
            *xs, zero = map(int, line.split())
            require(zero == 0 and any(x in true_lits for x in xs), f"false clause {count+1}")
            count += 1
        require(count == int(nc), "clause count")
    result = dict(points=n, max_cap=limits[0], max_cup=limits[1], max_combined=limits[2],
                  occupied=occ, violated_rows=0, rows=len(masks), cnf_sha256=digest(cnf),
                  clauses=count, variables=int(nv), model_stdout_sha256=digest(ctrl / "solver.stdout"),
                  solver_sha256=digest(solver), solver_exit=res.returncode)
    print(json.dumps(result, sort_keys=True))
    (ctrl / "result.json").write_text(json.dumps(result, indent=2)+"\n")


if __name__ == "__main__":
    main()
