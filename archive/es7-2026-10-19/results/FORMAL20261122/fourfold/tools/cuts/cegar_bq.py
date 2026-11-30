#!/usr/bin/env python3
"""Phase 2 of the cut loop for encB(4,7,8): after the GP cuts (cegar_gp.py) the models satisfy every three-term
Grassmann-Pluecker relation on the 32 points, so refute the remaining models by realizability: a biquadratic final
polynomial (Bokowski-Richter) on an inner subset of points, found by LP (HiGHS, search only), made exact with
Fractions, re-verified from the signs (the certificate is the evidence, the LP is not).

Cut clause: "not all the bracket signs used by the certificate" (over orbit variables; valid for every real
configuration, no symmetry assumption is used in the certificate). Cuts are appended to bqcuts.jsonl.
usage: cegar_bq.py WORKDIR MAXITER"""
import itertools, json, os, subprocess, sys, time
from fractions import Fraction
from math import lcm
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix

W, MAXIT = sys.argv[1], int(sys.argv[2])
m, K, t, N = 4, 7, 8, 32
BASE = os.path.join(W, "base_478.cnf")
MAP = json.load(open(BASE + ".map.json"))
GP, BQ = os.path.join(W, "gpcuts.jsonl"), os.path.join(W, "bqcuts.jsonl")
LOG = open(os.path.join(W, "cegar_bq.log"), "a", buffering=1)
log = lambda s: LOG.write(time.strftime("%H:%M:%SZ ", time.gmtime()) + s + "\n")
orb = {tuple(map(tuple, c)): v for c, v in MAP["orb"]}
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


LIT = np.zeros((N, N, N), dtype=np.int32)
for p, q, r in itertools.permutations(range(N), 3):
    LIT[p, q, r] = olit(PT[p], PT[q], PT[r])
A, B, C, D, E = [], [], [], [], []
for five in itertools.combinations(range(N), 5):
    for a in five:
        b, c, d, e = [x for x in five if x != a]
        A.append(a); B.append(b); C.append(c); D.append(d); E.append(e)
A, B, C, D, E = map(lambda x: np.array(x, dtype=np.int16), (A, B, C, D, E))


def solve(clauses):
    F = os.path.join(W, "cur_bq.cnf")
    with open(BASE) as f, open(F, "w") as g:
        hdr = f.readline().split()
        g.write(f"p cnf {int(hdr[2])} {int(hdr[3]) + len(clauses)}\n")
        for line in f:
            g.write(line)
        for c in clauses:
            g.write(" ".join(map(str, c)) + " 0\n")
    t0 = time.time()
    out = subprocess.run(["cadical", "-q", "-t", "600", F], capture_output=True, text=True).stdout
    st = next((l[2:] for l in out.splitlines() if l.startswith("s ")), "UNKNOWN")
    model = None
    if st == "SATISFIABLE":
        model = np.zeros(int(hdr[2]) + 1, dtype=np.int8)
        for l in out.splitlines():
            if l.startswith("v "):
                for x in map(int, l[2:].split()):
                    if x:
                        model[abs(x)] = 1 if x > 0 else -1
    return st, model, time.time() - t0


def chi_table(model):
    return model[np.abs(LIT)] * np.sign(LIT)


def violations(V):
    X = lambda p, q, r: V[p, q, r]
    t1 = X(A, B, C) * X(A, D, E)
    t2 = -X(A, B, D) * X(A, C, E)
    t3 = X(A, B, E) * X(A, C, D)
    return np.nonzero((t1 == t2) & (t2 == t3))[0]


def gp_clause(idx, V):
    a, b, c, d, e = (int(x[idx]) for x in (A, B, C, D, E))
    lits = set()
    for (p, q, r) in [(a, b, c), (a, d, e), (a, b, d), (a, c, e), (a, b, e), (a, c, d)]:
        L = int(LIT[p, q, r])
        lits.add(-L if V[p, q, r] > 0 else L)
    return tuple(sorted(lits, key=abs))


# ---- biquadratic final polynomials (after Bokowski-Richter; code adapted from C4CUT/c4cut.py)
key3 = lambda t: tuple(sorted(t))


def comparisons(V, pts):
    """rows: (plus pair of triples, minus pair, quintuple, used triples): log|plus| > log|minus|"""
    def chi(a, b, c):
        return int(V[a, b, c])
    rows = []
    for a in pts:
        rest = [x for x in pts if x != a]
        for b, c, d, e in itertools.combinations(rest, 4):
            terms = [((a, b, c), (a, d, e), 1), ((a, b, d), (a, c, e), -1), ((a, b, e), (a, c, d), 1)]
            sg = [co * chi(*t1) * chi(*t2) for t1, t2, co in terms]
            if len(set(sg)) == 1:
                raise ValueError("GP sign violation")
            mi = next(x for x in range(3) if sg.count(sg[x]) == 1)
            used = tuple(sorted({key3(tt) for t1, t2, _ in terms for tt in (t1, t2)}))
            for o in range(3):
                if o != mi:
                    rows.append(((key3(terms[mi][0]), key3(terms[mi][1])), (key3(terms[o][0]), key3(terms[o][1])),
                                 (a, b, c, d, e), used, mi, o))
    return rows


def exact_null(rows, sup):
    trip = sorted({x for n in sup for x in rows[n][0] + rows[n][1]})
    ti = {x: r for r, x in enumerate(trip)}
    M = [[Fraction(0)] * len(sup) for _ in trip]
    for k, n in enumerate(sup):
        for x in rows[n][0]: M[ti[x]][k] += 1
        for x in rows[n][1]: M[ti[x]][k] -= 1
    piv, r = [], 0
    for c in range(len(sup)):
        p = next((i for i in range(r, len(M)) if M[i][c] != 0), None)
        if p is None:
            continue
        M[r], M[p] = M[p], M[r]
        f = M[r][c]
        M[r] = [x / f for x in M[r]]
        for i in range(len(M)):
            if i != r and M[i][c] != 0:
                g = M[i][c]
                M[i] = [x - g * y for x, y in zip(M[i], M[r])]
        piv.append(c)
        r += 1
    free = [c for c in range(len(sup)) if c not in piv]
    if len(free) != 1:
        return None
    lam = [Fraction(0)] * len(sup)
    lam[free[0]] = Fraction(1)
    for i, c in enumerate(piv):
        lam[c] = -M[i][free[0]]
    if any(x < 0 for x in lam):
        lam = [-x for x in lam]
    if any(x < 0 for x in lam):
        return None
    L = lcm(*[x.denominator for x in lam])
    return [int(x * L) for x in lam]


def certificate(V, pts):
    rows = comparisons(V, pts)
    cols = sorted({x for r in rows for x in r[0] + r[1]})
    ci = {x: n for n, x in enumerate(cols)}
    data, ri, cj = [], [], []
    for n, r in enumerate(rows):
        for x in r[0]: ri.append(n); cj.append(ci[x]); data.append(1.0)
        for x in r[1]: ri.append(n); cj.append(ci[x]); data.append(-1.0)
    Mx = csr_matrix((data, (ri, cj)), shape=(len(rows), len(cols)))
    Aeq = csr_matrix(np.vstack([Mx.T.toarray(), np.ones((1, len(rows)))]))
    beq = np.zeros(len(cols) + 1); beq[-1] = 1.0
    res = linprog(np.ones(len(rows)), A_eq=Aeq, b_eq=beq, bounds=(0, None), method="highs")
    if res.status != 0:
        return None, len(rows)
    sup = [n for n in range(len(rows)) if res.x[n] > 1e-9]
    lam = exact_null(rows, sup)
    if lam is None:
        # try to shrink support using a basic solution with a sparser objective
        return "inexact", len(rows)
    cert = [(rows[n], lam[k]) for k, n in enumerate(sup) if lam[k] != 0]
    verify(V, cert)
    return cert, len(rows)


def verify(V, cert):
    expo = {}
    for (plus, minus, (a, b, c, d, e), used, mi, o), w in cert:
        terms = [((a, b, c), (a, d, e), 1), ((a, b, d), (a, c, e), -1), ((a, b, e), (a, c, d), 1)]
        sg = [co * int(V[t1]) * int(V[t2]) for t1, t2, co in terms]
        keys = [(key3(t1), key3(t2)) for t1, t2, _ in terms]
        assert sg.count(sg[mi]) == 1 and mi != o and w > 0
        assert keys[mi] == plus and keys[o] == minus
        for x in plus: expo[x] = expo.get(x, 0) + w
        for x in minus: expo[x] = expo.get(x, 0) - w
    assert all(v == 0 for v in expo.values()) and cert


def cut_from_cert(V, cert):
    used = sorted({x for (p, mn, q, us, mi, o), w in cert for x in us})
    lits, conf = set(), False
    for x in used:
        L = int(LIT[x])
        s = -L if V[x] > 0 else L
        lits.add(s)
    return tuple(sorted(lits, key=abs)), used


LAYER = lambda o: list(range(4 * o, 4 * o + 4))
SUBSETS = [sum((LAYER(o) for o in range(5, 8)), []), sum((LAYER(o) for o in range(4, 8)), []),
           sum((LAYER(o) for o in range(3, 8)), []), list(range(32))]

gp = [tuple(json.loads(l)) for l in open(GP)] if os.path.exists(GP) else []
bq = [json.loads(l) for l in open(BQ)] if os.path.exists(BQ) else []
gpset = set(gp)
log(f"start: {len(gp)} gp cuts, {len(bq)} bq cuts")
for it in range(MAXIT):
    cl = [list(c) for c in gp] + [c["clause"] for c in bq]
    st, model, dt = solve(cl)
    log(f"iter {it}: {len(gp)} gp + {len(bq)} bq cuts -> {st} ({dt:.1f} s)")
    if st != "SATISFIABLE":
        log("UNSAT: done" if st == "UNSATISFIABLE" else "stopped: " + st)
        break
    V = chi_table(model)
    viol = violations(V)
    if len(viol):
        new = {}
        for idx in viol[:200000]:
            c = gp_clause(int(idx), V)
            if c not in gpset:
                new[c] = 1
        newl = list(new)[:8000]
        with open(GP, "a") as f:
            for c in newl:
                f.write(json.dumps(list(c)) + "\n")
        gp += newl
        gpset.update(newl)
        log(f"  {len(viol)} GP violations, added {len(newl)} gp clauses")
        continue
    found = False
    for pts in SUBSETS:
        cert, nrows = certificate(V, pts)
        log(f"  subset of {len(pts)}: {nrows} comparisons, certificate: "
            f"{'none' if cert is None else cert if isinstance(cert, str) else str(len(cert)) + ' rows'}")
        if cert and not isinstance(cert, str):
            clause, used = cut_from_cert(V, cert)
            rec = {"iter": it, "subset": pts, "clause": list(clause), "used": [list(x) for x in used],
                   "cert": [{"q": list(q), "plus": [list(x) for x in p], "minus": [list(x) for x in mn],
                             "mi": mi, "o": o, "w": w} for (p, mn, q, us, mi, o), w in cert]}
            with open(BQ, "a") as f:
                f.write(json.dumps(rec) + "\n")
            bq.append(rec)
            log(f"  bq cut {len(bq)}: {len(clause)} literals, {len(cert)} comparisons, "
                f"max weight {max(w for _, w in cert)}")
            found = True
            break
    if not found:
        log("  no certificate on any subset; stopping")
        break
log("stop")
