"""Exact random tests (integers): sets of eleven orbits under the linear map R(u, v) = (-v, u - v) of order three, and such
sets with moved points as long as the signs stay invariant. Every literal has the stated meaning and all clauses hold.
A wrong phase (C index j instead of s - j) must be violated by some of the sets, and so must a set without the symmetry.

    python3 -B test_geometry.py CLAUSES [SETS]
"""
import itertools
import random
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import gen_clauses


def det(a, b, c):
    return (b[0] - a[0]) * (c[1] - a[1]) - (b[1] - a[1]) * (c[0] - a[0])


def R(p):
    return (-p[1], p[0] - p[1])


def main():
    clauses = [tuple(map(int, l.split()))[:-1] for l in Path(sys.argv[1]).read_text().splitlines()]
    sets = int(sys.argv[2]) if len(sys.argv) > 2 else 40
    rnd = random.Random(20261201)
    m, n = 11, 33
    tab = gen_clauses.Table(m)
    trip = list(itertools.combinations(range(n), 3))
    exact = moved = wrong = asym = asym_bad = 0
    while exact < sets:
        pt = [None] * n
        for a in range(m):
            v = (rnd.randint(-2000, 2000), rnd.randint(-2000, 2000))
            for j in range(3):
                pt[(a - j * m) % n] = v
                v = R(v)
        if any(det(pt[a], pt[b], pt[c]) == 0 for a, b, c in trip):
            continue
        exact += 1
        variants = [pt]
        for _ in range(20):                                         # move every point a little
            q = [(50 * x + rnd.randint(-3, 3), 50 * y + rnd.randint(-3, 3)) for x, y in pt]
            rot = lambda i: (i - m) % n
            if all(det(q[a], q[b], q[c]) != 0 and
                   (det(q[a], q[b], q[c]) > 0) == (det(q[rot(a)], q[rot(b)], q[rot(c)]) > 0) for a, b, c in trip):
                variants.append(q)
                moved += 1
        for q in variants:
            val = {v: det(*(q[i] for i in t)) > 0 for t, v in tab.var.items()}
            true = lambda l: val[abs(l)] == (l > 0)
            for t in trip:
                for x in itertools.permutations(t):
                    assert true(tab.literal(*x)) == (det(*(q[i] for i in x)) > 0)
            assert all(any(true(l) for l in c) for c in clauses)
        # wrong phase
        for a, b, c in itertools.combinations(range(m), 3):
            signs = {det(pt[a], pt[(b - j * m) % n], pt[(c - j * m) % n]) > 0 for j in range(3)}
            wrong += len(signs) == 1
        # no symmetry: random points
        q = [(rnd.randint(-2000, 2000), rnd.randint(-2000, 2000)) for _ in range(n)]
        asym += 1
        asym_bad += any(len({det(q[a], q[(b - j * m) % n], q[(c - (s - j) % 3 * m) % n]) > 0 for j in range(3)}) == 1
                        for a, b, c in itertools.combinations(range(m), 3) for s in range(3))
    print(f"{exact} symmetric sets and {moved} sets with moved points and invariant signs: all literals and all {len(clauses)} clauses hold")
    print(f"control: the wrong phase is monochromatic {wrong} times; {asym_bad} of {asym} sets without symmetry violate a clause")
    assert wrong > 0 and asym_bad > 0


if __name__ == "__main__":
    main()
