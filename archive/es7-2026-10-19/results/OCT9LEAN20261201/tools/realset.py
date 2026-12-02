#!/usr/bin/env python3
"""realset.py SET.pts LO HI FACTS(R) : control of the printed phase rules on the exact signs of a real 8-fold 128-point set (Z[zeta_8] coordinates) whose phases increase on LO..HI. Run
with --r to print the cube's R first (exact: psi < 22.5 deg by doubling the angle). FACTS is the output of Facts.lean for the cube (one clause per line, codes of EncB). Every clause is evaluated exactly. A near
miss has convex 9-gons, so only the phase rules (no chain clauses) are evaluated. This tests the printed text, not the mathematics (clausesOf_sound is proved)."""
import os, sys
H = os.path.dirname(os.path.abspath(__file__)); sys.dont_write_bytecode = True; sys.path.insert(0, os.path.join(H, '..', '..', 'LBK9OCT20261111', 'tools'))
import label8 as L8
rows = L8.read_pts(sys.argv[1]); lo, hi = int(sys.argv[2]), int(sys.argv[3]); t, P, ids, reps = L8.label(rows); assert t == 16
def cmul(a, b): return (L8.zsub(L8.zmul(a[0], b[0]), L8.zmul(a[1], b[1])), L8.zadd(L8.zmul(a[0], b[1]), L8.zmul(a[1], b[0])))
p0 = reps[0]; conj0 = (p0[0], (-p0[1][0], -p0[1][1])); zeta = ((0, 1), (0, 1)); low = [None]
for i in range(1, 16): w = cmul(reps[i], conj0); d = L8.zsign(*L8.det(cmul(w, w), zeta)); assert d != 0; low.append(d > 0)
lt = lambda i, j: L8.zsign(*L8.det(reps[i], reps[j])) > 0
assert all(lt(i, i + 1) for i in range(lo, hi)), 'phases do not increase on the window'
r = sum(low[i] for i in range(lo, hi + 1)); assert all(low[i] == (i < lo + r) for i in range(lo, hi + 1))
if len(sys.argv) < 5: print(r); sys.exit()
cache = {}; bad = n = 0
def val(x):
    c = abs(x)
    if c < 273: v = lt((c - 1) // 16, (c - 1) % 16)
    else:
        if c not in cache:
            y = c - 273; o = L8.orient(P[ids[y // 16384]], P[ids[y // 128 % 128]], P[ids[y % 128]]); assert o != 0; cache[c] = o > 0
        v = cache[c]
    return v == (x > 0)
for l in open(sys.argv[4]):
    cl = [int(x) for x in l.split()]; n += 1
    if not any(val(x) for x in cl): bad += 1
print(os.path.basename(sys.argv[1]), 'window', lo, hi, 'r', r, 'clauses', n, 'violated', bad, 'orbits', len(cache)); sys.exit(1 if bad else 0)
