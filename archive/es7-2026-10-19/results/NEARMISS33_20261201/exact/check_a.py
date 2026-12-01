#!/usr/bin/env python3
"""Program A: exact re-check of 33-point sets (Python integers only).

For every file best_NNN.txt (one point "x y" per line):
  * 33 rows, general position (all 5,456 determinants are nonzero),
  * all 7-subsets in convex position, by a dynamic programme over convex chains:
    for every lowest point p, pairs (x, y) of points above p that end a chain of k points with left
    turns, counterclockwise around p (bit masks), for k = 2, ..., 6, followed by a backward
    enumeration of the chains of 6 points (each gives one convex heptagon),
  * for sets with exactly one heptagon: a canonical form of the order type up to relabelling and
    reflection: for every hull vertex v and both orientations, sort the other points around v (they
    lie in an open half plane) and write all signs of triples in that order; take the least word.
    The same without reflection gives the oriented form.

usage: check_a.py DIR FIRST LAST OUT.tsv
"""
import sys, hashlib, functools, os
from itertools import combinations


def read_points(path):
    raw = open(path, 'rb').read()
    rows = []
    for line in raw.decode('ascii').splitlines():
        if not line.strip():
            continue
        a, b = line.split()
        rows.append((int(a), int(b)))
    return raw, rows


def det(a, b, c):
    return (b[0] - a[0]) * (c[1] - a[1]) - (b[1] - a[1]) * (c[0] - a[0])


def left_masks(P):
    """left[b][c] = bit mask of the x with det(b, c, x) > 0; None if a triple is collinear."""
    n = len(P)
    left = [[0] * n for _ in range(n)]
    for i, j, k in combinations(range(n), 3):
        d = det(P[i], P[j], P[k])
        if d == 0:
            return None
        if d > 0:
            left[i][j] |= 1 << k
            left[j][k] |= 1 << i
            left[k][i] |= 1 << j
        else:
            left[j][i] |= 1 << k
            left[k][j] |= 1 << i
            left[i][k] |= 1 << j
    return left


def bits(m):
    while m:
        b = m & -m
        yield b.bit_length() - 1
        m ^= b


def convex_subsets(P, left, size):
    """All subsets of the given size in convex position, as sorted tuples of labels."""
    n = len(P)
    out = []
    for p in range(n):
        up = [q for q in range(n) if (P[q][1], P[q][0]) > (P[p][1], P[p][0])]
        A = sum(1 << q for q in up)
        # S[k][c] = mask of the b such that some chain of k points ends with b, c
        S2 = {c: left[c][p] & A for c in up}      # b before c around p: det(p, b, c) = det(c, p, b) > 0
        levels = [None, None, S2]
        for k in range(3, size):
            prev = levels[-1]
            cur = {}
            for c in up:
                m = 0
                for b in bits(S2[c]):
                    if prev[b] & left[b][c]:
                        m |= 1 << b
                cur[c] = m
            levels.append(cur)

        def back(k, chain):
            # chain = (x_k, x_{k+1}, ..., x_{size-1}) already chosen; extend to the front
            if k == 1:
                out.append(tuple(sorted((p,) + chain)))
                return
            c = chain[0]
            for b in bits(levels[k][c]):
                if len(chain) >= 2 and not (left[c][chain[1]] >> b) & 1:
                    continue
                back(k - 1, (b,) + chain)

        for c in up:
            if levels[size - 1][c]:
                back(size - 1, (c,))
    out.sort()
    return out


def canonical(P, left):
    """(unoriented, oriented) canonical words of the order type."""
    n = len(P)
    sign = lambda a, b, c: (left[a][b] >> c) & 1
    hull = [v for v in range(n)
            if any(left[v][q] == ((1 << n) - 1) ^ (1 << v) ^ (1 << q) for q in range(n) if q != v)]
    words = {0: [], 1: []}
    for v in hull:
        rest = [q for q in range(n) if q != v]
        rest.sort(key=functools.cmp_to_key(lambda i, j: -1 if sign(v, i, j) else 1))
        for rev in (0, 1):
            order = [v] + (rest[::-1] if rev else rest)
            w = 0
            for i, j, k in combinations(order, 3):
                w = (w << 1) | (((left[i][j] >> k) & 1) ^ rev)
            words[rev].append(w)
    nb = n * (n - 1) * (n - 2) // 6
    ori = min(words[0]).to_bytes((nb + 7) // 8, 'big')
    uno = min(words[0] + words[1]).to_bytes((nb + 7) // 8, 'big')
    return uno, ori, len(hull)


def main():
    d, first, last, outp = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), sys.argv[4]
    with open(outp, 'w') as out:
        for i in range(first, last + 1):
            raw, P = read_points(os.path.join(d, f'best_{i:03d}.txt'))
            h = hashlib.sha256(raw).hexdigest()
            left = left_masks(P)
            if len(P) != 33 or left is None:
                out.write(f'{i}\t{h}\tBAD\t-\t-\t-\t-\n')
                continue
            hep = convex_subsets(P, left, 7)
            txt = ';'.join(','.join(map(str, t)) for t in hep)
            if len(hep) == 1:
                uno, ori, hv = canonical(P, left)
                out.write(f'{i}\t{h}\tGP\t{len(hep)}\t{txt}\t{hashlib.sha256(uno).hexdigest()}\t{hashlib.sha256(ori).hexdigest()}\n')
            else:
                out.write(f'{i}\t{h}\tGP\t{len(hep)}\t{txt}\t-\t-\n')
            if i % 100 == 0:
                out.flush()


if __name__ == '__main__':
    main()
