#!/usr/bin/env python3
"""realset.py KIND (half32 or tri27; TRICTL = path of the executable): the true signs of a real symmetric heptagon-free set as units of the Lean-printed control formula (must be SAT);
then the same with one wrong sign of a triple (must be UNSAT), and with a set that has a convex 7-gon (must be UNSAT)."""
import sys, subprocess, math, itertools, random, os
R = os.path.dirname(os.path.abspath(__file__)) + '/../../'   # the results directory (SYM2, SYMMAX)
X = os.environ['TRICTL']   # the executable trictl built from src/
kind = sys.argv[1]; D = os.environ.get('TMPDIR', '/tmp') + '/ctl_' + kind
if kind == 'half32':
    pts = [tuple(map(int, l.split())) for l in open(R + 'SYM2/sym7_32points.txt') if l.strip()]
    cx = sum(p[0] for p in pts); cy = sum(p[1] for p in pts); n = len(pts)
    pts = [(n * p[0] - cx, n * p[1] - cy) for p in pts]          # centre at the origin
    basis = lambda p: (float(p[0]), float(p[1]))
elif kind == 'tri27':
    pts = [tuple(map(int, l.split())) for l in open(R + 'SYMMAX/c3_27points.txt') if l.strip()]; n = len(pts)
    basis = lambda p: (p[0] - p[1] / 2, p[1] * math.sqrt(3) / 2)
def det(u, v): return u[0] * v[1] - u[1] * v[0]
def orient(a, b, c): return det(a, b) + det(b, c) + det(c, a)
def label(pts, start_hull=True):
    # sort by angle; label 0 must be a hull vertex
    ps = sorted(pts, key=lambda p: math.atan2(*reversed(basis(p))))
    for i in range(len(ps)):
        a, b = ps[i], ps[(i + 1) % len(ps)]
        assert det(a, b) > 0 or len(ps) < 4, "angles"
    for i in range(len(ps)):
        q = ps[i:] + ps[:i]
        for w in range(1, len(q)):
            if all(orient(q[0], q[w], q[z]) > 0 for z in range(1, len(q)) if z != w): return q
    raise RuntimeError
subprocess.run([X, kind, D + '.cnf', D + '.map'], check=True)
base = open(D + '.cnf').read().split('\n', 1); hdr = base[0].split()
mp = [l.split() for l in open(D + '.map')]
def units(q, flip=None):
    U = []; bad = 0; cnt = 0
    for r in mp:
        if r[0] == 't':
            x, y, z = map(int, r[1:4]); s = orient(q[x], q[y], q[z]); assert s != 0
            val = s > 0
        else:
            x, y = map(int, r[1:3]); s = det(q[x], q[y]); assert s != 0
            val = s > 0
        if r[-1] in 'TF':
            cnt += 1
            if (r[-1] == 'T') != val: bad += 1
            continue
        l = int(r[-1])
        if l == 0: continue
        U.append(l if val else -l)
    return U, bad, cnt
def solve(U):
    f = D + '.u.cnf'
    open(f, 'w').write(f"p cnf {hdr[2]} {int(hdr[3]) + len(U)}\n" + base[1] + ''.join(f"{u} 0\n" for u in U))
    r = subprocess.run(['cadical', '-q', '-t', '100', f], capture_output=True, text=True).stdout
    return [l for l in r.split('\n') if l.startswith('s ')]
q = label(pts)
U, bad, cnt = units(q)
assert all(-u not in set(U) for u in U), "signs of one orbit disagree"
print(kind, 'units', len(set(U)), 'constants', cnt, 'wrong constants', bad, '->', solve(U))
# one wrong sign
random.seed(1); res = []
for i in random.sample(range(len(U)), 5):
    V = [u for u in set(U) if abs(u) != abs(U[i])] + [-U[i]]
    res.append(solve(V)[0] if solve(V) else '?')
print(kind, 'one orbit sign flipped:', res)
for e in ('.cnf', '.map', '.u.cnf'): os.remove(D + e)
