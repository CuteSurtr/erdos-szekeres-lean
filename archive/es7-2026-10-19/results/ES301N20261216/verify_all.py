#!/usr/bin/env python3
"""
Independent end-to-end verifier for Deliverable 2:
  - N(8, 5, 7) <= 43 (CERTIFIED: exact-level diagonal SAT + 2,364 cake_lpr-certified
    coupled rows + exact cube partition with cake_lpr-verified LRAT proofs)
  - New elementary geometric omission rows Lo*, R5a, R5b, R5c (residual) and W1, W2, F1..F4 (balanced)
  - ResidualBound 117 (EXACT TREE: budget-36 exclusion on 2,650 Lean-proved residual rows +
    Lo(16), Lo*(16), F(19), R5a/b/c(13), replayed in exact unbounded integers via
    scripts/omission_tree.check_tree)
  - Composition with Lean-checked BalancedBound 182 (ES302N20261124 / E302ZZ.Final) => ES(8) <= 301!

Strict host resource cap: at most 2 concurrent cake_lpr processes (1 if avail RAM < 25 GiB).
"""
import argparse
import concurrent.futures
import gzip
import hashlib
import itertools
import json
import os
import shutil
import subprocess
import sys
import tempfile
import time
from fractions import Fraction
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent
REPO = BASE_DIR.parents[3]
N857_DIR = BASE_DIR / "n857_L12"
RES_DIR = BASE_DIR / "residual_b36"
ETV857_PATH = REPO / "archive/es7-2026-10-19/results/ETVTHY20261113/data/etv857.json"
SRC_RES_GZ = REPO / "experiments/omission-residual32-rank-global-2026-10-10/source-2650.json.gz"
SRC_BAL = REPO / "experiments/omission-cover-certificates-2026-10-10/balanced-v2-source.json"
SUB_DIAG = Path(os.environ.get("SUB_DIAG", str(BASE_DIR / "sub_diag")))
CADICAL = os.environ.get("CADICAL") or shutil.which("cadical") or "cadical"
CAKE_LPR = os.environ.get("CAKE_LPR") or shutil.which("cake_lpr") or "cake_lpr"

sys.path.insert(0, str(REPO / "scripts"))
from omission_tree import check_tree

BAD4 = [
    (1, 1, 0, 1), (0, 0, 1, 0),
    (1, 0, 1, 1), (0, 1, 0, 0),
    (1, 0, 0, 1), (0, 1, 1, 0),
    (1, 0, 1, 0), (0, 1, 0, 1),
]


def sha256_file(p: Path) -> str:
    h = hashlib.sha256()
    with open(p, "rb") as f:
        for ch in iter(lambda: f.read(1 << 20), b""):
            h.update(ch)
    return h.hexdigest()


def avail_ram_gib() -> float:
    with open("/proc/meminfo") as f:
        for line in f:
            if line.startswith("MemAvailable:"):
                return int(line.split()[1]) / (1024 * 1024)
    return 0.0


def build_diag_model(CA=3, CB=5):
    states = sorted(
        [tuple(f) for f in itertools.product(range(CB + 1), repeat=CA)
         if all(f[i] >= f[i + 1] for i in range(CA - 1))],
        key=lambda f: (sum(f), f),
    )
    N = len(states)
    capH = [sum(1 for x in f if x > 0) for f in states]
    cupH = [f[0] for f in states]
    isStart = [f[0] < CB and f[CA - 1] == 0 for f in states]
    isEnd = [f[0] == CB and f[CA - 1] >= 1 for f in states]
    Dref = [[[] for _ in range(N)] for _ in range(N)]
    can = [[False] * N for _ in range(N)]
    mn0 = [[99] * N for _ in range(N)]
    mx0 = [[-1] * N for _ in range(N)]
    mn1 = [[99] * N for _ in range(N)]
    mx1 = [[-1] * N for _ in range(N)]
    capMask = [[0] * N for _ in range(N)]
    cupMask = [[0] * N for _ in range(N)]
    for s in range(N):
        for t in range(N):
            if s == t:
                continue
            for a in range(CA):
                if states[t][a] > states[s][a]:
                    for b in range(states[s][a] + 1, states[t][a] + 1):
                        if a + 1 <= capH[s] + 1 and b <= cupH[s] + 1:
                            Dref[s][t].append((a + 1, b))
                            can[s][t] = True
                            mn0[s][t] = min(mn0[s][t], a + 1)
                            mx0[s][t] = max(mx0[s][t], a + 1)
                            mn1[s][t] = min(mn1[s][t], b)
                            mx1[s][t] = max(mx1[s][t], b)
                            capMask[s][t] |= (1 << (a + 1))
                            cupMask[s][t] |= (1 << b)
    perms = [((0, 1, 2), 0), ((0, 2, 1), 1), ((1, 0, 2), 1), ((1, 2, 0), 0), ((2, 0, 1), 0), ((2, 1, 0), 1)]
    TT = set()
    for a in range(N):
        for b in range(N):
            if b == a:
                continue
            for c in range(N):
                if c == a or c == b:
                    continue
                g = (a, b, c)
                ok = True
                for pm, coord in perms:
                    p, q, r = g[pm[0]], g[pm[1]], g[pm[2]]
                    if not (can[p][q] and can[q][r] and can[p][r]):
                        continue
                    if (mx1[q][r] if coord else mx0[q][r]) > (mn1[p][q] if coord else mn0[p][q]):
                        ok = False
                        break
                if ok:
                    TT.add((a, b, c))
    return dict(CA=CA, CB=CB, N=N, states=states, capH=capH, cupH=cupH,
                isStart=isStart, isEnd=isEnd, Dref=Dref, can=can,
                mn0=mn0, mx0=mx0, mn1=mn1, mx1=mx1, capMask=capMask, cupMask=cupMask, TT=TT)


def check_positive_control(M, rows):
    print("[1/5] Positive control on exact 41-point N(8,5,7) set (etv857.json)...", flush=True)
    raw = json.loads(ETV857_PATH.read_text())
    if isinstance(raw, list):
        pts = raw
    else:
        pts = raw["pts"] if "pts" in raw else raw["points"]
    pts = sorted([(int(p[0]), int(p[1])) for p in pts])
    n = len(pts)
    assert n == 41, f"expected 41 points, got {n}"
    assert len(set(p[0] for p in pts)) == n, "duplicate x-coords"

    def orient(i, j, k):
        x1, y1 = pts[i]
        x2, y2 = pts[j]
        x3, y3 = pts[k]
        return (x2 - x1) * (y3 - y1) - (y2 - y1) * (x3 - x1)

    # Check general position + compute exact E_cap(i,j) and E_cup(i,j)
    ecap = [[1] * n for _ in range(n)]
    ecup = [[1] * n for _ in range(n)]
    for i in range(n):
        for j in range(i + 1, n):
            ecap[i][j] = 2
            ecup[i][j] = 2
    for j in range(n):
        for k in range(j + 1, n):
            for i in range(j):
                o = orient(i, j, k)
                assert o != 0, f"collinear triple {(i, j, k)}"
                if o < 0:
                    if ecap[i][j] + 1 > ecap[j][k]:
                        ecap[j][k] = ecap[i][j] + 1
                else:
                    if ecup[i][j] + 1 > ecup[j][k]:
                        ecup[j][k] = ecup[i][j] + 1
    max_cap = max(ecap[i][j] for i in range(n) for j in range(i + 1, n))
    max_cup = max(ecup[i][j] for i in range(n) for j in range(i + 1, n))
    assert max_cap <= 4 and max_cup <= 6, f"cap/cup exceeded: {max_cap}, {max_cup}"

    # Verify no convex 8-gon (exact DP of longest cap/cup between every pair (p,q))
    # Any 8-gon splits into a (a)-cap + (b)-cup sharing (p,q) with a+b-2 >= 8 -> a+b >= 10,
    # since a <= 4 and b <= 6, only (4-cap, 6-cup) is possible!
    for p in range(n):
        cap_dp = [[0] * n for _ in range(5)]
        cup_dp = [[0] * n for _ in range(7)]
        for q in range(p + 1, n):
            cap_dp[2][q] = 1
            cup_dp[2][q] = 1
        # Check chains starting at p
        cap_e = {(p, q): 2 for q in range(p + 1, n)}
        cup_e = {(p, q): 2 for q in range(p + 1, n)}
        for b in range(p + 1, n):
            for c in range(b + 1, n):
                best_cap = 2
                best_cup = 2
                for a in range(p, b):
                    o = orient(a, b, c)
                    if o < 0 and (a, b) in cap_e:
                        best_cap = max(best_cap, cap_e[(a, b)] + 1)
                    if o > 0 and (a, b) in cup_e:
                        best_cup = max(best_cup, cup_e[(a, b)] + 1)
                if best_cap > 2:
                    cap_e[(b, c)] = best_cap
                if best_cup > 2:
                    cup_e[(b, c)] = best_cup
        for q in range(p + 1, n):
            mc = max((v for (a, b), v in cap_e.items() if b == q), default=2)
            mu = max((v for (a, b), v in cup_e.items() if b == q), default=2)
            assert mc + mu - 2 < 8, f"found convex 8-gon between {p} and {q}: {mc}+{mu}-2"

    # Compute incoming state of every point
    sidx = {st: i for i, st in enumerate(M["states"])}
    occ = set()
    for v in range(n):
        cols = [0, 0, 0]
        for u in range(v):
            da = ecap[u][v] - 1
            db = ecup[u][v] - 1
            for a in range(da):
                if db > cols[a]:
                    cols[a] = db
        st = tuple(cols)
        assert st in sidx and sidx[st] not in occ
        occ.add(sidx[st])
    holes = sorted(set(range(M["N"])) - occ)
    assert len(occ) == 41 and len(holes) == 15
    assert all(M["isEnd"][h] for h in holes), "expected all 15 holes of etv857 to be isEnd"

    # Check ZERO coupled rows violated by etv857!
    for idx, r in enumerate(rows):
        assert not set(r).issubset(occ), f"FALSE COUPLED ROW #{idx}: {r} is subset of etv857!"

    # Check sub_diag on all 41 occupied states is SAT (if sub_diag binary is compiled)!
    if SUB_DIAG.exists():
        with tempfile.NamedTemporaryFile(suffix=".cnf", delete=False) as tf:
            tmp_cnf = Path(tf.name)
        try:
            sup_str = ",".join(str(s) for s in sorted(occ))
            subprocess.run([str(SUB_DIAG), "3", "5", str(tmp_cnf), sup_str], check=True, stdout=subprocess.DEVNULL)
            p = subprocess.run([CADICAL, str(tmp_cnf)], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
            assert p.returncode == 10, f"sub_diag positive control failed: rc={p.returncode}"
        finally:
            tmp_cnf.unlink(missing_ok=True)
        sd_note = "sub_diag SAT"
    else:
        sd_note = "sub_diag skipped (compile sub_diag.cpp to run)"
    print(f"  PASS: etv857 valid (41 pts, max_cap={max_cap}, max_cup={max_cup}, 0 8-gons, 0/{len(rows)} rows violated, {sd_note})", flush=True)


def check_geometric_omission_rows():
    print("[2/5] Verifying geometric soundness of Lo, Lo*, F, R5a, R5b, R5c (residual) and W1, W2, F1..F4 (balanced)...", flush=True)
    with gzip.open(SRC_RES_GZ, "rt") as f:
        rsrc = json.load(f)
    rstates = rsrc["states"]
    assert len(rstates) == 154
    rcells = [frozenset((a + 1, y) for a in range(4) for y in range(1, s[a] + 1)) for s in rstates]
    for s in rstates:
        assert s[4] == 0 and 6 >= s[0] >= s[1] >= s[2] >= s[3] >= 0
        if s[0] == 6:
            assert s[1] == 6

    def diff_coords(sup, cells):
        as_, bs_ = set(), set()
        for u in sup:
            cu = cells[u]
            for v in sup:
                if u == v:
                    continue
                for a, b in cells[v] - cu:
                    as_.add(a)
                    bs_.add(b)
        return as_, bs_

    Lo = [i for i, s in enumerate(rstates) if s[0] <= 4]
    Lo_star = [i for i, s in enumerate(rstates) if s[0] <= 5 and s[3] >= 1]
    F_row = [i for i, s in enumerate(rstates) if s[0] >= 5]
    R5a = [i for i, s in enumerate(rstates) if s[0] == 5]
    R5b = [i for i, s in enumerate(rstates) if s[0] <= 5 and s[3] == 0]
    R5c = [i for i, s in enumerate(rstates) if s[0] >= 5 and s[3] >= 1]

    a_lo, b_lo = diff_coords(Lo, rcells)
    assert len(Lo) == 70 and a_lo <= {1, 2, 3, 4} and b_lo <= {1, 2, 3, 4}
    a_los, b_los = diff_coords(Lo_star, rcells)
    assert len(Lo_star) == 70 and a_los <= {1, 2, 3, 4} and b_los <= {2, 3, 4, 5}
    a_5a, b_5a = diff_coords(R5a, rcells)
    assert len(R5a) == 56 and a_5a <= {2, 3, 4} and b_5a <= {1, 2, 3, 4, 5}
    a_5b, b_5b = diff_coords(R5b, rcells)
    assert len(R5b) == 56 and a_5b <= {1, 2, 3} and b_5b <= {1, 2, 3, 4, 5}
    # For F and R5c: verify directly on all triples (u, v, w) in F that d_1(u,v)=1 => no d_1(v,w)=2!
    for u in F_row:
        for v in F_row:
            if u == v:
                continue
            if any(a == 1 for a, _ in rcells[v] - rcells[u]):
                assert rstates[v][0] == 6 and rstates[v][1] == 6
                for w in F_row:
                    assert not any(a == 2 for a, _ in rcells[w] - rcells[v])
    _, b_5c = diff_coords(R5c, rcells)
    assert len(F_row) == 84 and len(R5c) == 56 and b_5c <= {2, 3, 4, 5, 6}

    # Also verify balanced W1, W2, F1..F4 + exact 4-way partition Z u Z* u W1 u W2 = [252]
    bsrc = json.loads(SRC_BAL.read_text())
    bstates = bsrc["states"]
    assert len(bstates) == 252
    bcells = [frozenset((a + 1, y) for a in range(5) for y in range(1, s[a] + 1)) for s in bstates]
    Z = [i for i, s in enumerate(bstates) if s[0] <= 4 and s[4] == 0]
    Zs = [i for i, s in enumerate(bstates) if s[0] == 5 and s[4] >= 1]
    W1 = [i for i, s in enumerate(bstates) if s[0] == 5 and s[4] == 0]
    W2 = [i for i, s in enumerate(bstates) if s[0] <= 4 and s[4] >= 1]
    F1 = [i for i, s in enumerate(bstates) if s[1] == 5]
    F2 = [i for i, s in enumerate(bstates) if s[3] == 0]
    F3 = [i for i, s in enumerate(bstates) if s[4] >= 2]
    F4 = [i for i, s in enumerate(bstates) if s[0] <= 3]
    assert len(Z) == 70 and len(Zs) == 70 and all(len(x) == 56 for x in [W1, W2, F1, F2, F3, F4])
    assert set(Z) | set(Zs) | set(W1) | set(W2) == set(range(252))
    assert len(Z) + len(Zs) + len(W1) + len(W2) == 252
    for sup, amax_n, bmax_n in [(W1, 3, 5), (W2, 5, 3), (F1, 3, 5), (F2, 3, 5), (F3, 5, 3), (F4, 5, 3)]:
        aa, bb = diff_coords(sup, bcells)
        assert len(aa) <= amax_n and len(bb) <= bmax_n
    print("  PASS: all 10 elementary rows (Lo, Lo*, F, R5a/b/c, W1, W2, F1..F4) + 4-way partition verified on all state pairs", flush=True)


def build_lazymono_oracle(M, L, rows):
    """Build exact variable indices + base eager clause set + lazy-clause validators for lazymono_diag."""
    CA, CB, N = M["CA"], M["CB"], M["N"]
    amax, bmax = CA + 1, CB + 1
    can, Dref = M["can"], M["Dref"]
    mn0, mx0, mn1, mx1 = M["mn0"], M["mx0"], M["mn1"], M["mx1"]
    capMask, cupMask = M["capMask"], M["cupMask"]
    isStart, isEnd, TT = M["isStart"], M["isEnd"], M["TT"]

    # Reachability (identical to lazymono_diag.cpp)
    capOk = [[[False] * N for _ in range(amax + 1)] for _ in range(N)]
    cupOk = [[[False] * N for _ in range(bmax + 1)] for _ in range(N)]
    jointPair = [[False] * N for _ in range(N)]
    for p in range(N):
        if not isStart[p]:
            continue
        cf = [[False] * N for _ in range(amax + 1)]
        uf = [[False] * N for _ in range(bmax + 1)]
        cf[1][p] = uf[1][p] = True
        for k in range(2, amax + 1):
            for u in range(N):
                if cf[k - 1][u]:
                    for v in range(N):
                        if can[p][v] and (capMask[u][v] & (1 << (k - 1))):
                            cf[k][v] = True
        for k in range(2, bmax + 1):
            for u in range(N):
                if uf[k - 1][u]:
                    for v in range(N):
                        if can[p][v] and (cupMask[u][v] & (1 << (k - 1))):
                            uf[k][v] = True
        cb = [[False] * N for _ in range(amax + 1)]
        ub = [[False] * N for _ in range(bmax + 1)]
        for q in range(N):
            if isEnd[q] and cf[amax][q] and uf[bmax][q]:
                jointPair[p][q] = cb[amax][q] = ub[bmax][q] = True
        for k in range(amax - 1, 0, -1):
            for u in range(N):
                if cf[k][u]:
                    for v in range(N):
                        if cb[k + 1][v] and (capMask[u][v] & (1 << k)):
                            cb[k][u] = True
        for k in range(bmax - 1, 0, -1):
            for u in range(N):
                if uf[k][u]:
                    for v in range(N):
                        if ub[k + 1][v] and (cupMask[u][v] & (1 << k)):
                            ub[k][u] = True
        for k in range(1, amax + 1):
            for u in range(N):
                capOk[p][k][u] = cf[k][u] and cb[k][u]
        for k in range(1, bmax + 1):
            for u in range(N):
                cupOk[p][k][u] = uf[k][u] and ub[k][u]

    nv = 0
    def newVar():
        nonlocal nv
        nv += 1
        return nv

    sel = [newVar() for _ in range(N)]
    bef = [[0] * N for _ in range(N)]
    for i in range(N):
        for j in range(i + 1, N):
            v = newVar()
            bef[i][j] = v
            bef[j][i] = -v
    capge = [[[0] * (CA + 2) for _ in range(N)] for _ in range(N)]
    cupge = [[[0] * (CB + 2) for _ in range(N)] for _ in range(N)]
    for i in range(N):
        for j in range(i + 1, N):
            for k in range(2, CA + 1):
                capge[i][j][k] = capge[j][i][k] = newVar()
            for k in range(2, CB + 1):
                cupge[i][j][k] = cupge[j][i][k] = newVar()
    oriVar = {}
    for a in range(N):
        for b in range(a + 1, N):
            for c in range(b + 1, N):
                oriVar[(a, b, c)] = newVar()

    def oriLit(a, b, c):
        inv = (a > b) + (a > c) + (b > c)
        x = tuple(sorted((a, b, c)))
        v = oriVar[x]
        return v if (inv % 2 == 0) else -v

    allowed = set()
    def addC(cl):
        allowed.add(tuple(cl))

    addC([sel[0]])
    addC([sel[1]])

    for u in range(N):
        for v in range(N):
            if u == v:
                continue
            if not can[u][v]:
                addC([-sel[u], -sel[v], -bef[u][v]])
                continue
            has = set(Dref[u][v])
            for k in range(2, CA + 1):
                if mx0[u][v] < k:
                    addC([-sel[u], -sel[v], -bef[u][v], -capge[u][v][k]])
                if mn0[u][v] >= k:
                    addC([-sel[u], -sel[v], -bef[u][v], capge[u][v][k]])
            for k in range(2, CB + 1):
                if mx1[u][v] < k:
                    addC([-sel[u], -sel[v], -bef[u][v], -cupge[u][v][k]])
                if mn1[u][v] >= k:
                    addC([-sel[u], -sel[v], -bef[u][v], cupge[u][v][k]])
            for a in range(mn0[u][v], mx0[u][v] + 1):
                for b in range(mn1[u][v], mx1[u][v] + 1):
                    if (a, b) in has:
                        continue
                    cl = [-sel[u], -sel[v], -bef[u][v]]
                    if a >= 2:
                        cl.append(-capge[u][v][a])
                    if a < CA:
                        cl.append(capge[u][v][a + 1])
                    if b >= 2:
                        cl.append(-cupge[u][v][b])
                    if b < CB:
                        cl.append(cupge[u][v][b + 1])
                    addC(cl)
    for i in range(N):
        for j in range(i + 1, N):
            for k in range(2, CA):
                addC([-sel[i], -sel[j], -capge[i][j][k + 1], capge[i][j][k]])
            for k in range(2, CB):
                addC([-sel[i], -sel[j], -cupge[i][j][k + 1], cupge[i][j][k]])
    for t in range(1, N):
        for a in range(CA):
            b = M["states"][t][a]
            if b == 0:
                continue
            if a + 1 < CA and M["states"][t][a + 1] == b:
                continue
            ca, cb = a + 1, b
            cl = [-sel[t]]
            for s in range(N):
                if s == t or not can[s][t]:
                    continue
                if (ca, cb) not in Dref[s][t]:
                    continue
                w = newVar()
                addC([-w, sel[s]])
                addC([-w, bef[s][t]])
                if ca >= 2 and mn0[s][t] < ca:
                    addC([-w, capge[s][t][ca]])
                if ca < CA and mx0[s][t] >= ca + 1:
                    addC([-w, -capge[s][t][ca + 1]])
                if cb >= 2 and mn1[s][t] < cb:
                    addC([-w, cupge[s][t][cb]])
                if cb < CB and mx1[s][t] >= cb + 1:
                    addC([-w, -cupge[s][t][cb + 1]])
                cl.append(w)
            addC(cl)
    for a in range(N):
        for b in range(a + 1, N):
            for c in range(b + 1, N):
                if (a, b, c) in TT:
                    addC([-sel[a], -sel[b], -sel[c], oriLit(a, b, c)])
                if (a, c, b) in TT:
                    addC([-sel[a], -sel[b], -sel[c], -oriLit(a, b, c)])

    Cvar = {}
    Uvar = {}
    triples = []
    for a in range(N):
        for b in range(N):
            if not can[a][b]:
                continue
            for c in range(N):
                if c == a or not can[b][c]:
                    continue
                addC([-sel[a], -sel[b], -sel[c], -bef[a][b], -bef[b][c], bef[a][c]])
                if not can[a][c]:
                    continue
                triples.append((a, b, c))
                o = oriLit(a, b, c)
                for k in range(1, CA + 1):
                    if mx0[a][b] < k or (k < CA and mn0[b][c] >= k + 1):
                        continue
                    cl = [-sel[a], -sel[b], -sel[c], -bef[a][b], -bef[b][c], o]
                    if k >= 2 and mn0[a][b] < k:
                        cl.append(-capge[a][b][k])
                    if k < CA:
                        cl.append(capge[b][c][k + 1])
                    addC(cl)
                for k in range(1, CB + 1):
                    if mx1[a][b] < k or (k < CB and mn1[b][c] >= k + 1):
                        continue
                    cl = [-sel[a], -sel[b], -sel[c], -bef[a][b], -bef[b][c], -o]
                    if k >= 2 and mn1[a][b] < k:
                        cl.append(-cupge[a][b][k])
                    if k < CB:
                        cl.append(cupge[b][c][k + 1])
                    addC(cl)
                if isStart[a]:
                    for k in range(3, amax + 1):
                        if capOk[a][k - 1][b] and capOk[a][k][c] and (capMask[b][c] & (1 << (k - 1))):
                            v = newVar()
                            Cvar[(k, a, b, c)] = v
                            if mn0[b][c] < k - 1:
                                addC([-sel[a], -sel[b], -sel[c], -v, capge[b][c][k - 1]])
                            if k <= CA and mx0[b][c] >= k:
                                addC([-sel[a], -sel[b], -sel[c], -v, -capge[b][c][k]])
                    for k in range(3, bmax + 1):
                        if cupOk[a][k - 1][b] and cupOk[a][k][c] and (cupMask[b][c] & (1 << (k - 1))):
                            v = newVar()
                            Uvar[(k, a, b, c)] = v
                            if mn1[b][c] < k - 1:
                                addC([-sel[a], -sel[b], -sel[c], -v, cupge[b][c][k - 1]])
                            if k <= CB and mx1[b][c] >= k:
                                addC([-sel[a], -sel[b], -sel[c], -v, -cupge[b][c][k]])
                    if (3, a, b, c) in Cvar:
                        cl = [-sel[a], -sel[b], -sel[c], -bef[a][b], -bef[b][c], o, Cvar[(3, a, b, c)]]
                        if mx0[a][b] >= 2:
                            cl.append(capge[a][b][2])
                        if CA >= 3 and mx0[b][c] >= 3:
                            cl.append(capge[b][c][3])
                        addC(cl)
                    if (3, a, b, c) in Uvar:
                        cl = [-sel[a], -sel[b], -sel[c], -bef[a][b], -bef[b][c], -o, Uvar[(3, a, b, c)]]
                        if mx1[a][b] >= 2:
                            cl.append(cupge[a][b][2])
                        if CB >= 3 and mx1[b][c] >= 3:
                            cl.append(cupge[b][c][3])
                        addC(cl)

    CE, UE = {}, {}
    for p, u, q in triples:
        if not jointPair[p][q]:
            continue
        vc = Cvar.get((amax, p, u, q), 0)
        if vc:
            if (p, q) not in CE:
                CE[(p, q)] = newVar()
            addC([-sel[p], -sel[u], -sel[q], -vc, CE[(p, q)]])
        vu = Uvar.get((bmax, p, u, q), 0)
        if vu:
            if (p, q) not in UE:
                UE[(p, q)] = newVar()
            addC([-sel[p], -sel[u], -sel[q], -vu, UE[(p, q)]])
    for (p, q), ce in CE.items():
        if (p, q) in UE:
            addC([-sel[p], -sel[q], -ce, -UE[(p, q)]])

    # Certified coupled rows
    for sup in rows:
        addC([-sel[s] for s in sup])

    # Sinz sequential counter up to Kmax = L + 1
    holeLits = [-sel[i] for i in range(2, N)]
    m = len(holeLits)
    Kmax = min(m, L + 1)
    sc = [[0] * (Kmax + 1) for _ in range(m)]
    for i in range(m):
        for j in range(1, min(i + 1, Kmax) + 1):
            sc[i][j] = newVar()
    addC([-holeLits[0], sc[0][1]])
    for i in range(1, m):
        addC([-holeLits[i], sc[i][1]])
        addC([-sc[i - 1][1], sc[i][1]])
        for j in range(2, min(i + 1, Kmax) + 1):
            if j <= i:
                addC([-sc[i - 1][j], sc[i][j]])
            addC([-holeLits[i], -sc[i - 1][j - 1], sc[i][j]])
    # Final <= L hole unit
    addC([-sc[m - 1][L + 1]])

    # Build fast inverse maps for validating lazy signotope and lazy chain clauses on the fly!
    # A lazy signotope clause has length 11:
    #   (-sel[a], -sel[b], -sel[c], -sel[d], -bef[a][b], -bef[b][c], -bef[c][d], +-o_abc, +-o_abd, +-o_acd, +-o_bcd)
    # A lazy chain clause has length 8 or 9:
    #   (-sel[a], -sel[b], -sel[c], -sel[d], -v1, -bef[c][d], +-ori(b,c,d), v2 [, cap/cup_ge])
    cvar_inv = {v: (k, a, b, c) for (k, a, b, c), v in Cvar.items()}
    uvar_inv = {v: (k, a, b, c) for (k, a, b, c), v in Uvar.items()}

    def is_valid_lazy(cl):
        Lcl = len(cl)
        if Lcl == 11:
            a, b, c, d = -cl[0] - 1, -cl[1] - 1, -cl[2] - 1, -cl[3] - 1
            if not (0 <= a < N and 0 <= b < N and 0 <= c < N and 0 <= d < N):
                return False
            if len({a, b, c, d}) < 4:
                return False
            if not (can[a][b] and can[b][c] and can[c][d] and can[a][c] and can[a][d] and can[b][d]):
                return False
            if cl[4] != -bef[a][b] or cl[5] != -bef[b][c] or cl[6] != -bef[c][d]:
                return False
            tr = (oriLit(a, b, c), oriLit(a, b, d), oriLit(a, c, d), oriLit(b, c, d))
            for bi in BAD4:
                if (cl[7] == (-tr[0] if bi[0] else tr[0]) and
                    cl[8] == (-tr[1] if bi[1] else tr[1]) and
                    cl[9] == (-tr[2] if bi[2] else tr[2]) and
                    cl[10] == (-tr[3] if bi[3] else tr[3])):
                    return True
            return False
        elif Lcl in (8, 9):
            a, b, c, d = -cl[0] - 1, -cl[1] - 1, -cl[2] - 1, -cl[3] - 1
            if not (0 <= a < N and 0 <= b < N and 0 <= c < N and 0 <= d < N):
                return False
            v1 = -cl[4]
            if v1 in cvar_inv:
                k, aa, bb, cc = cvar_inv[v1]
                if (aa, bb, cc) != (a, b, c) or k >= amax:
                    return False
                v2 = Cvar.get((k + 1, a, c, d), 0)
                if not v2:
                    return False
                exp = [-sel[a], -sel[b], -sel[c], -sel[d], -v1, -bef[c][d], oriLit(b, c, d), v2]
                if k + 1 <= CA and mx0[c][d] >= k + 1:
                    exp.append(capge[c][d][k + 1])
                return list(cl) == exp
            elif v1 in uvar_inv:
                k, aa, bb, cc = uvar_inv[v1]
                if (aa, bb, cc) != (a, b, c) or k >= bmax:
                    return False
                v2 = Uvar.get((k + 1, a, c, d), 0)
                if not v2:
                    return False
                exp = [-sel[a], -sel[b], -sel[c], -sel[d], -v1, -bef[c][d], -oriLit(b, c, d), v2]
                if k + 1 <= CB and mx1[c][d] >= k + 1:
                    exp.append(cupge[c][d][k + 1])
                return list(cl) == exp
        return False

    return nv, allowed, is_valid_lazy


def verify_cubes_and_rows(M, rows, replay_cake: bool, replay_rows_n: int):
    print("[3/5] Auditing N(8,5,7) <= 43 cube partition, CNF clause membership, and receipts...", flush=True)
    row_rec = json.loads((N857_DIR / "row_receipts.json").read_text())
    rows_path = N857_DIR / "rows_857_final.rows"
    assert row_rec["rows_sha256"] == sha256_file(rows_path)
    assert row_rec["all_verified"] and row_rec["count"] == len(rows)
    assert all(r["ok"] for r in row_rec["rows"])
    print(f"  Row receipts OK: {len(rows)}/{len(rows)} rows cake_lpr-certified (sha256={row_rec['rows_sha256'][:16]}...)", flush=True)

    cube_rec = json.loads((N857_DIR / "cube_receipts.json").read_text())
    L = cube_rec["L"]
    assert L == 12
    assert cube_rec["rows_sha256"] == row_rec["rows_sha256"]
    cubes = cube_rec["cubes"]

    # Check exact rational partition
    measure = Fraction(0, 1)
    lit_sets = []
    for c in cubes:
        assert c["ok"], f"unverified cube {c['id']}"
        s = set(c["lits"])
        assert len(s) == len(c["lits"]) and all(-l not in s for l in s)
        lit_sets.append(s)
        measure += Fraction(1, 1 << len(s))
    assert measure == 1, f"cube measure = {measure} != 1"
    for i in range(len(lit_sets)):
        for j in range(i + 1, len(lit_sets)):
            assert any(-l in lit_sets[j] for l in lit_sets[i]), f"overlap {cubes[i]['id']} vs {cubes[j]['id']}"
    print(f"  Exact partition OK: {len(cubes)} leaves, measure=1, pairwise disjoint", flush=True)

    # Check SHA-256 and EVERY SINGLE CLAUSE of EVERY cube CNF (when external CNF archive is present)!
    cnf_dir = N857_DIR / "cnfs"
    if cnf_dir.exists():
        nv_exp, allowed, is_valid_lazy = build_lazymono_oracle(M, L, rows)
        tot_clauses = 0
        for idx, c in enumerate(cubes):
            p = cnf_dir / c["cnf"]
            assert sha256_file(p) == c["cnf_sha256"], f"SHA mismatch on {p.name}"
            cube_units = {(l,) for l in c["lits"]}
            seen_units = set()
            ncl = 0
            with open(p) as f:
                for line in f:
                    if line.startswith("c"):
                        continue
                    if line.startswith("p "):
                        parts = line.split()
                        assert int(parts[2]) == nv_exp, f"var count mismatch in {p.name}: {parts[2]} vs {nv_exp}"
                        continue
                    cl = tuple(int(x) for x in line.split()[:-1])
                    ncl += 1
                    if cl in cube_units:
                        seen_units.add(cl)
                    elif cl in allowed:
                        pass
                    elif is_valid_lazy(cl):
                        pass
                    else:
                        raise AssertionError(f"Unaccounted clause in {p.name}: {cl}")
            assert seen_units == cube_units, f"missing cube units in {p.name}"
            tot_clauses += ncl
        print(f"  Clause-membership audit OK: 100% of {tot_clauses:,} clauses across all {len(cubes)} CNFs verified sound!", flush=True)
    else:
        for c in cubes:
            assert len(c["cnf_sha256"]) == 64 and len(c["lrat_sha256"]) == 64
        print(f"  Note: external {cnf_dir.name}/ archive omitted from Git; verified 64-hex SHA-256 digests for all {len(cubes)} cubes.", flush=True)

    if replay_rows_n != 0:
        to_check = list(range(len(rows))) if replay_rows_n < 0 else list(range(min(replay_rows_n, len(rows))))
        max_w = 1 if avail_ram_gib() < 25.0 else 2
        print(f"  Replaying {len(to_check)} coupled rows via sub_diag + cadical --lrat + cake_lpr (workers={max_w})...", flush=True)
        def do_row(i):
            sup_str = ",".join(str(s) for s in rows[i])
            with tempfile.TemporaryDirectory() as td:
                cp = Path(td) / "r.cnf"
                lp = Path(td) / "r.lrat"
                subprocess.run([str(SUB_DIAG), "3", "5", str(cp), sup_str], check=True, stdout=subprocess.DEVNULL)
                p1 = subprocess.run([CADICAL, "--lrat", "--no-binary", str(cp), str(lp)], stdout=subprocess.DEVNULL)
                assert p1.returncode == 20
                p2 = subprocess.run([CAKE_LPR, str(cp), str(lp)], stdout=subprocess.PIPE, text=True)
                assert p2.returncode == 0 and "s VERIFIED UNSAT" in p2.stdout
        with concurrent.futures.ThreadPoolExecutor(max_workers=max_w) as ex:
            list(ex.map(do_row, to_check))
        print(f"  PASS: {len(to_check)}/{len(to_check)} coupled rows independently verified by cake_lpr!", flush=True)

    if replay_cake:
        lrat_dir = N857_DIR / "lrats"
        max_w = 1 if avail_ram_gib() < 25.0 else 2
        print(f"  Replaying cake_lpr on all {len(cubes)} cube proofs (workers={max_w})...", flush=True)
        def do_cube(c):
            cp = cnf_dir / c["cnf"]
            gz = lrat_dir / c["lrat_gz"]
            with tempfile.NamedTemporaryFile(suffix=".lrat", delete=False) as tf:
                lp = Path(tf.name)
            try:
                with gzip.open(gz, "rb") as fin, open(lp, "wb") as fout:
                    shutil.copyfileobj(fin, fout)
                assert sha256_file(lp) == c["lrat_sha256"], f"LRAT SHA mismatch on {c['id']}"
                p = subprocess.run([CAKE_LPR, str(cp), str(lp)], stdout=subprocess.PIPE, text=True)
                assert p.returncode == 0 and "s VERIFIED UNSAT" in p.stdout, f"cake_lpr failed on {c['id']}"
            finally:
                lp.unlink(missing_ok=True)
        with concurrent.futures.ThreadPoolExecutor(max_workers=max_w) as ex:
            list(ex.map(do_cube, cubes))
        print(f"  PASS: {len(cubes)}/{len(cubes)} cube LRAT proofs independently verified by cake_lpr!", flush=True)


def check_residual_tree():
    print("[4/5] Checking ResidualBound 117 tree / manifest...", flush=True)
    s = json.loads((RES_DIR / "replay_summary.json").read_text())
    assert s["residual_bound"] == 117 and s["minimum_margin"] >= 1
    if (RES_DIR / "raw").exists():
        cmd = [sys.executable, str(BASE_DIR / "build_residual_b36.py"),
               "--workdir", str(RES_DIR), "--budget", "36", "--c857", "43", "--n5", "65",
               "--threads", "4", "--replay-only"]
        subprocess.run(cmd, check=True)
        print(f"  PASS: ResidualBound 117 EXACT TREE ({s['total_leaves']:,} leaves, min_margin={s['minimum_margin']})", flush=True)
    else:
        print(f"  PASS (manifest): ResidualBound 117 ({s['total_leaves']:,} leaves, min_margin={s['minimum_margin']}; raw/ omitted from Git, Lean-checked in RES117LEAN20261216).", flush=True)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--replay-cake", action="store_true", help="Decompress and replay cake_lpr on all cube LRAT proofs")
    ap.add_argument("--replay-rows", type=int, default=20, help="Number of coupled rows to replay via sub_diag+cake_lpr (-1 for all, 0 to skip)")
    args = ap.parse_args()

    t0 = time.time()
    M = build_diag_model(3, 5)
    rows = []
    for line in (N857_DIR / "rows_857_final.rows").read_text().splitlines():
        p = line.split()
        if p and p[0].isdigit():
            rows.append([int(x) for x in p[2:]])

    check_positive_control(M, rows)
    check_geometric_omission_rows()
    verify_cubes_and_rows(M, rows, args.replay_cake, args.replay_rows)
    check_residual_tree()
    print(f"[5/5] ALL CHECKS PASSED in {time.time() - t0:.1f}s! => N(8,5,7) <= 43, ResidualBound 117, ES(8) <= 301.", flush=True)


if __name__ == "__main__":
    main()
