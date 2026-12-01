#!/usr/bin/env python3
"""Numerical sanity checks (evidence only; the theorems are proved in Lean, nothing here is used there).
1. Random strictly nested triples of orbits, and triples whose rays nearly coincide: no six of the nine points are in convex position.
2. The parabola and the spiral construction for h = 1..5: strict nesting, general position for random parameters (smallest determinant), the chosen set of h + 2 points is in
   convex position and no h + 3 points are."""
import itertools, math, random

random.seed(20261201)
S = math.sqrt(3)

def rot(p): return (-p[0] / 2 - S / 2 * p[1], S / 2 * p[0] - p[1] / 2)
def orient(a, b, c): return (b[0] - a[0]) * (c[1] - a[1]) - (b[1] - a[1]) * (c[0] - a[0])
def orbit(p): return [p, rot(p), rot(rot(p))]
def inside(q, p):
    a, b, c = orbit(p)
    return min(orient(a, b, q), orient(b, c, q), orient(c, a, q)) > 1e-12
def convex(P):
    """every point is strictly outside the hull of the others"""
    for i, x in enumerate(P):
        ang = sorted(math.atan2(q[1] - x[1], q[0] - x[0]) for j, q in enumerate(P) if j != i)
        gap = max([ang[k + 1] - ang[k] for k in range(len(ang) - 1)] + [ang[0] + 2 * math.pi - ang[-1]])
        if gap <= math.pi + 1e-11: return False
    return True
def scaled(p, r, t): return (r * (p[0] * math.cos(t) - p[1] * math.sin(t)), r * (p[0] * math.sin(t) + p[1] * math.cos(t)))

tested = hexagons = fives = 0
for it in range(60000):
    a = (1.0, 0.0)
    if it % 2:
        w = [random.random() ** random.choice([0.3, 1, 3]) for _ in range(3)]; s = sum(w); A = orbit(a)
        b = tuple(sum(w[k] / s * A[k][i] for k in range(3)) for i in range(2))
        w = [random.random() ** random.choice([0.3, 1, 3]) for _ in range(3)]; s = sum(w); B = orbit(b)
        c = tuple(sum(w[k] / s * B[k][i] for k in range(3)) for i in range(2))
    else:
        b = scaled(a, random.uniform(0.4, 1), random.choice([0, 1e-3, 0.1]) * random.uniform(-1, 1))
        c = scaled(b, random.uniform(0.4, 1), random.choice([0, 1e-3, 0.1]) * random.uniform(-1, 1))
    if not (inside(b, a) and inside(c, b)): continue
    tested += 1
    P = orbit(a) + orbit(b) + orbit(c)
    if any(convex([P[i] for i in I]) for I in itertools.combinations(range(9), 6)): hexagons += 1
    if it % 50 == 0 and any(convex([P[i] for i in I]) for I in itertools.combinations(range(9), 5)): fives += 1
print(f'random nested triples: {tested} tested, {hexagons} with six points in convex position; every 50th also tested for five points: {fives} have five')

curves = {'parabola': lambda t: (1 - 2 * t, t - t * t), 'spiral': lambda t: (math.exp(-2 * t) * math.cos(t), math.exp(-2 * t) * math.sin(t))}
inner = (-0.1, 0.0)
for name, q in curves.items():
    for h in range(1, 6):
        ts = [0.01 * (i + random.uniform(0.25, 0.75)) / (h - 1) for i in range(h - 1)]
        reps = [q(t) for t in ts] + [inner]
        nested = all(inside(reps[j], reps[i]) for i in range(h) for j in range(i + 1, h))
        P = [x for r in reps for x in orbit(r)]
        gp = min([abs(orient(P[i], P[j], P[k])) for i, j, k in itertools.combinations(range(len(P)), 3)])
        chosen = [q(t) for t in ts] + orbit(inner)
        more = sum(1 for I in itertools.combinations(range(len(P)), h + 3) if convex([P[i] for i in I]))
        print(f'{name} h={h}: nested {nested}, smallest |determinant| {gp:.1e}, the chosen {len(chosen)} points in convex position {convex(chosen)}, subsets of {h + 3} in convex position: {more}')
