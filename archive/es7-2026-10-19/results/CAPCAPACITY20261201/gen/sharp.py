#!/usr/bin/env python3
"""Data for the sharp example: thirty integer points, orbits of R(u,v) = (-v, u-v); exact checks and tables for Lean."""
import itertools, sys
if hasattr(sys, 'set_int_max_str_digits'): sys.set_int_max_str_digits(0)
EIGHT = [[1000000, 0], [586073, 585545], [608515, 461276], [608404, 461433], [608295, 461590], [608187, 461747],
         [558360, 442504], [557685, 443202], [557516, 443395], [557660, 444456]]
SEVEN = [[100000000, 0], [77381968, 24233787], [80547694, 19561212], [77953692, 22274491], [77132594, 23134875],
         [75675484, 24738517], [75706756, 24729266], [130626770, 10948927]]
seven = len(sys.argv) > 2 and sys.argv[2] == 'seven'
gens = SEVEN if seven else EIGHT
NS = 'Sharp7' if seven else 'Sharp'
R = lambda p: (-p[1], p[0] - p[1])
orient = lambda a, b, c: (b[0] - a[0]) * (c[1] - a[1]) - (b[1] - a[1]) * (c[0] - a[0])
pts = []
for g in gens:
    p = tuple(g)
    for _ in range(3):
        pts.append(p); p = R(p)
O = (0, 0)
a, b = tuple(gens[0]), tuple(gens[1])
def ccap(x): return orient(a, b, x) > 0 and orient(a, x, R(a)) > 0 and orient(b, R(R(b)), x) > 0
print('Hx', orient(O, a, b) > 0, orient(O, b, R(a)) > 0, orient(a, b, R(a)) > 0, orient(b, R(a), R(b)) > 0)
print('ccap', [ccap(tuple(g)) for g in gens[2:]])
def orb(x): return [x, R(x), R(R(x))]
def inside(y, x): return all(orient(y, R(y), z) > 0 for z in orb(x))
if seven:
    y = tuple(gens[7]); xs7 = [tuple(g) for g in gens[:7]]
    print('contained', [inside(y, x) for x in xs7], 'incomparable', all(not inside(u, v) for u in xs7 for v in xs7 if u != v))
P = sorted(pts)
xs = [p[0] for p in P]
print('distinct x', len(set(xs)) == len(xs), len(P))
n = len(P)
bad = [t for t in itertools.combinations(range(n), 3) if orient(P[t[0]], P[t[1]], P[t[2]]) == 0]
print('collinear', len(bad))
sign = {}
for i, j, k in itertools.combinations(range(n), 3): sign[i, j, k] = orient(P[i], P[j], P[k]) > 0
# chain heights: H[v][h][i][j] = longest chain with turn v starting at h and ending with i,j (h<=i<j), 0 if none
H = {}
best = 0
E = {}
for v in (False, True):
    for h in range(n):
        for j in range(h + 1, n):
            H[v, h, h, j] = 2
        for j in range(h + 1, n):
            for i in range(h + 1, j):
                m = 0
                for g in range(h, i):
                    if H.get((v, h, g, i), 0) > 0 and sign[g, i, j] == v:
                        m = max(m, H[v, h, g, i] + 1)
                H[v, h, i, j] = m
        for j in range(h + 1, n):
            E[v, h, j] = max(H[v, h, i, j] for i in range(h, j))
tot = max(E[True, h, e] + E[False, h, e] - 2 for h in range(n) for e in range(h + 1, n))
print('largest convex subset', tot)
if len(sys.argv) > 1:
    idx = {p: i for i, p in enumerate(P)}
    with open(sys.argv[1], 'w') as f:
        f.write('/-! Generated tables for the sharp example (' + ('twenty-four' if seven else 'thirty') + ' points, coordinates in the order of their first coordinate). -/\n\nnamespace ErdosSzekeres.CapOrbit.' + NS + '\n\n')
        f.write('/-- coordinates, sorted -/\ndef pts : List (Int × Int) := [' + ', '.join(f'({p[0]}, {p[1]})' for p in P) + ']\n\n')
        f.write('/-- index of the rotated point -/\ndef rotIdx : List Nat := [' + ', '.join(str(idx[R(p)]) for p in P) + ']\n\n')
        # sign bits, index k*(k-1)*(k-2)/6 + j*(j-1)/2 + i
        s = 0
        for (i, j, k), v in sign.items():
            if v: s |= 1 << (k * (k - 1) * (k - 2) // 6 + j * (j - 1) // 2 + i)
        f.write(f'/-- sign bits: bit `k(k-1)(k-2)/6 + j(j-1)/2 + i` is set when the triple `i<j<k` is counterclockwise -/\ndef signBits : Nat := {s}\n\n')
        # heights: nibble index 2*((j-1)j(j+1)/6 + i(i+1)/2 + h) + v for h <= i < j
        t = 0
        for (v, h, i, j), m in H.items(): t |= m << (4 * (2 * ((j - 1) * j * (j + 1) // 6 + i * (i + 1) // 2 + h) + (1 if v else 0)))
        f.write(f'/-- chain heights, four bits each, index `2((j-1)j(j+1)/6 + i(i+1)/2 + h) + v` -/\ndef heightBits : Nat := {t}\n\n')
        e = 0
        for (v, h, j), m in E.items(): e |= m << (4 * (2 * (n * h + j) + (1 if v else 0)))
        f.write(f'/-- longest chain with given ends, four bits each, index `2({n}h + j) + v` -/\ndef endBits : Nat := {e}\n\nend ErdosSzekeres.CapOrbit.{NS}\n')
    print('reps idx', [idx[tuple(g)] for g in gens])
    print(len(str(s)), len(str(t)), len(str(e)))
