#!/usr/bin/env python3
"""Cut loop for the fourfold formula encB(4,7,8) (gen_b2.py 4 7 8 = Lean exe `twin-base 4 7 8`, 22a67719...).

Each iteration: CaDiCaL on base + cuts; on SAT evaluate every three-term Grassmann-Pluecker relation
  [abc][ade] - [abd][ace] + [abe][acd] = 0
on the 32 points (5-subsets x 5 anchors) with the model's orientation signs; a relation whose three terms have one
common sign cannot hold for real points in general position, so the clause "not these six signs" (a clause over the
orbit variables, at most 6 literals) is sound for every real configuration.  Add the violated clauses (deduplicated
over the rotation, at most --cap per iteration) and repeat until UNSAT or no violation.
usage: cegar_gp.py WORKDIR MAXITER [CAP] [TIMELIMIT_S]"""
import itertools, json, os, random, subprocess, sys, time
import numpy as np

W, MAXIT = sys.argv[1], int(sys.argv[2])
CAP = int(sys.argv[3]) if len(sys.argv) > 3 else 4000
TL = int(sys.argv[4]) if len(sys.argv) > 4 else 1800
m, K, t = 4, 7, 8
BASE = os.path.join(W, "base_478.cnf")
MAP = json.load(open(BASE + ".map.json"))
assert (MAP["m"], MAP["K"], MAP["t"]) == (m, K, t)
CUTS = os.path.join(W, "gpcuts.jsonl")
LOG = open(os.path.join(W, "cegar_gp.log"), "a", buffering=1)
log = lambda s: LOG.write(time.strftime("%H:%M:%SZ ", time.gmtime()) + s + "\n")
orb = {tuple(map(tuple, c)): v for c, v in MAP["orb"]}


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


N = m * t
PT = [(i // m, i % m) for i in range(N)]
# literal of orient(P,Q,R) = + for every ordered distinct triple
LIT = np.zeros((N, N, N), dtype=np.int32)
for p, q, r in itertools.permutations(range(N), 3):
    LIT[p, q, r] = olit(PT[p], PT[q], PT[r])

# relations: anchor a, then b<c<d<e the other four, as index arrays
A, B, C, D, E = [], [], [], [], []
for five in itertools.combinations(range(N), 5):
    for a in five:
        b, c, d, e = [x for x in five if x != a]
        A.append(a); B.append(b); C.append(c); D.append(d); E.append(e)
A, B, C, D, E = map(lambda x: np.array(x, dtype=np.int16), (A, B, C, D, E))
log(f"setup: {N} points, {len(A)} anchored relations, {len(orb)} orbit variables, pid {os.getpid()}")


def solve(clauses):
    F = os.path.join(W, "cur_gp.cnf")
    with open(BASE) as f, open(F, "w") as g:
        hdr = f.readline().split()
        g.write(f"p cnf {int(hdr[2])} {int(hdr[3]) + len(clauses)}\n")
        for line in f:
            g.write(line)
        for c in clauses:
            g.write(" ".join(map(str, c)) + " 0\n")
    t0 = time.time()
    out = subprocess.run(["cadical", "-q", "-t", str(TL), F], capture_output=True, text=True).stdout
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


def violations(model):
    """indices of anchored relations whose three terms have one sign under the model's chi (chi = LIT value)."""
    V = model[np.abs(LIT)] * np.sign(LIT)          # chi[p,q,r] = +1/-1 for ordered triples
    X = lambda p, q, r: V[p, q, r]
    t1 = X(A, B, C) * X(A, D, E)
    t2 = -X(A, B, D) * X(A, C, E)
    t3 = X(A, B, E) * X(A, C, D)
    return np.nonzero((t1 == t2) & (t2 == t3))[0], V


def clause_for(idx, V):
    a, b, c, d, e = int(A[idx]), int(B[idx]), int(C[idx]), int(D[idx]), int(E[idx])
    six = [(a, b, c), (a, d, e), (a, b, d), (a, c, e), (a, b, e), (a, c, d)]
    lits = set()
    for (p, q, r) in six:
        L = int(LIT[p, q, r])
        # current chi = +1 iff literal L is true in the model; forbid it: if chi=+1 add -L else +L
        lits.add(-L if V[p, q, r] > 0 else L)
    return tuple(sorted(lits, key=abs))


cuts = {}
if os.path.exists(CUTS):
    for line in open(CUTS):
        cuts[tuple(json.loads(line))] = 1
for it in range(MAXIT):
    cl = [list(c) for c in cuts]
    t0 = time.time()
    st, model, dt = solve(cl)
    log(f"iter {it}: {len(cuts)} cuts -> {st} ({dt:.1f} s)")
    if st != "SATISFIABLE":
        break
    viol, V = violations(model)
    new = {}
    for idx in viol:
        c = clause_for(int(idx), V)
        if c not in cuts:
            new[c] = 1
    log(f"  violated relations {len(viol)}, distinct new clauses {len(new)}")
    if not new:
        log("  no GP violation left: model satisfies every 3-term GP relation on 32 points")
        json.dump([int(x) for x in model], open(os.path.join(W, "gpfree_model.json"), "w"))
        break
    newl = list(new)
    if len(newl) > CAP:
        random.shuffle(newl)
        newl = newl[:CAP]
    with open(CUTS, "a") as f:
        for c in newl:
            f.write(json.dumps(list(c)) + "\n")
            cuts[c] = 1
    log(f"  added {len(newl)} (total {len(cuts)}); iter wall {time.time() - t0:.1f} s")
log("stop")
