#!/usr/bin/env python3
"""Sanity check of the cut clauses on real fourfold symmetric sets (exact integers).

A set of 8 orbits under the rotation by 90 degrees, (x,y) -> (-y,x): label (i,k) = R^k p_i, 32 points in general
position.  Every orbit variable gets the true value orient(canonical rep) > 0; the script checks
 (1) olit(P,Q,R) is true exactly when the actual orientation of the ordered triple (P,Q,R) is positive, for every
     ordered triple;
 (2) every cut clause (cuts_core.jsonl) is satisfied.
Real points in general position satisfy every sound cut, so (2) must hold for each set.
usage: realcheck.py WORKDIR NSETS SEED"""
import itertools, json, random, sys

W, NS, SEED = sys.argv[1], int(sys.argv[2]), int(sys.argv[3])
m, K, t = 4, 7, 8
MAP = json.load(open(f"{W}/base_478.cnf.map.json"))
orb = {tuple(map(tuple, c)): v for c, v in MAP["orb"]}
N = 32
PT = [(i // m, i % m) for i in range(N)]


def canon(tri):
    best = None
    for (i0, k0) in tri:
        s = (-k0) % m
        rt = tuple(sorted((i, (k + s) % m) for (i, k) in tri))
        if best is None or rt < best:
            best = rt
    return best


def perm_sign(seq):
    s = 1
    a = list(seq)
    for x in range(len(a)):
        for y in range(x + 1, len(a)):
            if a[x] > a[y]:
                s = -s
    return s


def olit(P, Q, R):
    tri = [P, Q, R]
    c = canon(tri)
    for (i0, k0) in tri:
        s = (-k0) % m
        rt = [(i, (k + s) % m) for (i, k) in tri]
        if tuple(sorted(rt)) == c:
            order = sorted(range(3), key=lambda r: rt[r])
            v = orb[c]
            return v if perm_sign(order) > 0 else -v
    raise RuntimeError


LIT = {}
for p, q, r in itertools.permutations(range(N), 3):
    LIT[p, q, r] = olit(PT[p], PT[q], PT[r])
cuts = [json.loads(l) for l in open(f"{W}/cuts_core.jsonl")]
rng = random.Random(SEED)


def orient(a, b, c):
    return (b[0] - a[0]) * (c[1] - a[1]) - (b[1] - a[1]) * (c[0] - a[0])


ntest = 0
ntrip = 0
fails = 0
while ntest < NS:
    base = [(rng.randint(-400, 400), rng.randint(-400, 400)) for _ in range(t)]
    pts = []
    for (x, y) in base:
        for k in range(4):
            xx, yy = [(x, y), (-y, x), (-x, -y), (y, -x)][k]
            pts.append((xx, yy))
    if len(set(pts)) != N or any(p == (0, 0) for p in pts):
        continue
    # general position: no three collinear
    ok = True
    for i in range(N):
        for j in range(i + 1, N):
            for k in range(j + 1, N):
                if orient(pts[i], pts[j], pts[k]) == 0:
                    ok = False
                    break
            if not ok:
                break
        if not ok:
            break
    if not ok:
        continue
    ntest += 1
    val = {}
    for c, v in orb.items():
        a, b, d = c
        val[v] = orient(pts[4 * a[0] + a[1]], pts[4 * b[0] + b[1]], pts[4 * d[0] + d[1]]) > 0
    for (p, q, r), L in LIT.items():
        act = orient(pts[p], pts[q], pts[r]) > 0
        lit = val[abs(L)] if L > 0 else not val[abs(L)]
        ntrip += 1
        if act != lit:
            fails += 1
            if fails < 5:
                print("MISMATCH", p, q, r, L)
    # negative control: the clause that excludes this set's own sign pattern on a random relation must be violated
    f5 = rng.sample(range(N), 5)
    a, b, c, d, e = f5
    six = [(a, b, c), (a, d, e), (a, b, d), (a, c, e), (a, b, e), (a, c, d)]
    ctl = []
    for tr in six:
        L = LIT[tr]
        act = orient(pts[tr[0]], pts[tr[1]], pts[tr[2]]) > 0
        ctl.append(-L if act else L)
    if any((val[abs(l)] if l > 0 else not val[abs(l)]) for l in ctl):
        fails += 1
        print("CONTROL FAILED (satisfied clause that excludes the actual signs)")
    ctl_n = globals().get("ctl_n", 0) + 1
    for n, c in enumerate(cuts):
        sat = any((val[abs(l)] if l > 0 else not val[abs(l)]) for l in c["clause"])
        if not sat:
            fails += 1
            print("CUT VIOLATED", n, c["kind"])
            if fails > 10:
                sys.exit(1)
print(f"tested {ntest} sets ({ctl_n} negative controls violated as expected), {ntrip} ordered-triple evaluations, {len(cuts)} cuts each; failures: {fails}")
