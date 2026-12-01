#!/usr/bin/env python3
"""Negative and positive controls for programs A and B (integers only, fixed pseudo random seed).

usage: controls.py POINTS_DIR SETS.tsv MAPS.tsv CHECK_B WORK_DIR

 1 collinear      a point is replaced by the reflection of a second point in a third one: both programs must
                  report BAD (three collinear points)
 2 duplicate      a point is replaced by a copy of another one: both programs must report BAD
 3 missing row    32 rows: both programs must report BAD
 4 broken vertex  a vertex of a listed heptagon is moved into the hull of the other points (rounded mean of
                  three other vertices, shifted until the set is in general position): the saved list must no
                  longer be reported, A = B = brute force
 5 perturbed      one random coordinate is changed by a random amount: A = B = brute force; the number of sets
                  whose reported list differs from the saved list is printed
 6 order types    the points are relabelled, reflected and sheared: A and B must give the same class as before,
                  and the classes of the originals must stay apart
 7 relabellings   two images of a saved relabelling are exchanged, or the orientation multiplier is changed:
                  program B must reject every one
"""
import os, random, subprocess, sys
from itertools import combinations
import check_a

pts_dir, sets_tsv, maps_tsv, check_b, work = sys.argv[1:6]
rng = random.Random(20261201)
saved = {}
for l in list(open(sets_tsv))[1:]:
    n, h, k, hs, ot = l.rstrip('\n').split('\t')
    saved[int(n)] = (sorted(tuple(map(int, t.split(','))) for t in hs.split(';')), ot)


def rows(i):
    return [tuple(map(int, l.split())) for l in open(os.path.join(pts_dir, f'best_{i:03d}.txt')) if l.strip()]


def put(name, sets):
    d = os.path.join(work, name)
    os.makedirs(d, exist_ok=True)
    for k, P in enumerate(sets, 1):
        open(os.path.join(d, f'best_{k:03d}.txt'), 'w').write(''.join(f'{x} {y}\n' for x, y in P))
    n = len(sets)
    sys.argv = ['check_a', d, '1', str(n), os.path.join(work, name + '.a.tsv')]
    check_a.main()
    A = [l.rstrip('\n').split('\t') for l in open(os.path.join(work, name + '.a.tsv'))]
    b = subprocess.run([check_b, 'sets', d, '1', str(n)], capture_output=True, text=True, check=True).stdout
    B = [l.split('\t') for l in b.splitlines()]
    return d, A, B


def lists(t):
    return [] if t in ('', '-') else sorted(tuple(map(int, x.split(','))) for x in t.split(';'))


def gp(P):
    return all((P[b][0] - P[a][0]) * (P[c][1] - P[a][1]) != (P[b][1] - P[a][1]) * (P[c][0] - P[a][0])
               for a, b, c in combinations(range(len(P)), 3))


bad = 0


def say(ok, text):
    global bad
    bad += not ok
    print(('ok   ' if ok else 'FAIL ') + text, flush=True)


ids = rng.sample(range(1, 5197), 60)
for name in ('collinear', 'duplicate', 'missing'):
    S = []
    for i in ids:
        P = rows(i)
        a, b, c = rng.sample(range(33), 3)
        if name == 'collinear':
            P[c] = (2 * P[b][0] - P[a][0], 2 * P[b][1] - P[a][1])
        elif name == 'duplicate':
            P[c] = P[a]
        else:
            del P[c]
        S.append(P)
    _, A, B = put(name, S)
    say(all(r[2] == 'BAD' for r in A) and all(r[1] == 'BAD' for r in B), f'{name}: {len(S)} sets, all rejected by A and B')

S = []
for i in ids:
    P = rows(i)
    h = saved[i][0][0]
    v = rng.choice(h)
    u = rng.sample([x for x in h if x != v], 3)
    x, y = sum(P[q][0] for q in u) // 3, sum(P[q][1] for q in u) // 3
    for t in range(200):
        Q = list(P)
        Q[v] = (x + rng.randint(-t // 20, t // 20), y + rng.randint(-t // 20, t // 20))
        if gp(Q):
            break
    S.append(Q)
d, A, B = put('broken', S)
br = subprocess.run([check_b, 'brute', d, '1', str(len(S))], capture_output=True, text=True, check=True).stdout.splitlines()
br = [int(l.split('\t')[2]) if 'BAD' not in l else None for l in br]
ok = all(a[2] == 'GP' and b[1] == 'GP' and lists(a[4]) == lists(b[3]) and int(a[3]) == int(b[2]) == n for a, b, n in zip(A, B, br))
say(ok, f'broken vertex: {len(S)} sets, A = B = brute force; numbers of heptagons {sorted(set(br))}')
say(all(lists(a[4]) != saved[i][0] for a, i in zip(A, ids)), 'broken vertex: the saved list is not reported for any of them')

S, use = [], []
for i in rng.sample(range(1, 5197), 200):
    P = rows(i)
    m = max(max(abs(a), abs(b)) for a, b in P)
    k = rng.randrange(33)
    e = rng.choice((1, 4, 16, 64)) * max(1, m // 1000)
    P[k] = (P[k][0] + rng.randint(-e, e), P[k][1] + rng.randint(-e, e))
    S.append(P)
    use.append(i)
d, A, B = put('perturbed', S)
br = subprocess.run([check_b, 'brute', d, '1', str(len(S))], capture_output=True, text=True, check=True).stdout.splitlines()
br = [int(l.split('\t')[2]) if 'BAD' not in l else None for l in br]
ok = all((a[2] == 'GP') == (b[1] == 'GP') == (n is not None) and
         (n is None or (lists(a[4]) == lists(b[3]) and int(a[3]) == int(b[2]) == n)) for a, b, n in zip(A, B, br))
say(ok, f'perturbed: {len(S)} sets, A = B = brute force; largest number of heptagons {max(n for n in br if n is not None)}')
diff = sum(a[2] == 'BAD' or lists(a[4]) != saved[i][0] for a, i in zip(A, use))
say(diff > 0, f'perturbed: {diff} of {len(S)} sets no longer match the saved list')

ones = [i for i in range(1, 5197) if len(saved[i][0]) == 1]
pick = rng.sample(ones, 60)
S = []
for i in pick:
    S.append(rows(i))
for i in pick:
    P = rows(i)
    rng.shuffle(P)
    p, q = rng.randint(-3, 3), rng.randint(-3, 3)
    P = [(-(x + p * y), y + q * (x + p * y)) for x, y in P]        # determinant -1
    S.append(P)
d, A, B = put('ordertype', S)
n = len(pick)
say(all(A[k][5] == A[n + k][5] for k in range(n)), 'order types, A: 60 relabelled, reflected and sheared sets keep their word')
say(all(B[k][4] == B[n + k][4] for k in range(n)), 'order types, B: the same')
t = [saved[i][1] for i in pick]
say(all((t[j] == t[k]) == (A[j][5] == A[k][5]) == (B[j][4] == B[k][4]) for j in range(n) for k in range(n)),
    f'order types: {len(set(t))} different classes among them, separated by A and B as in the saved records')

M = [l.split() for l in open(maps_tsv)]
pick = [M[k] for k in sorted(rng.sample(range(len(M)), 200))]
with open(os.path.join(work, 'badmaps.tsv'), 'w') as o:
    for k, r in enumerate(pick):
        r = list(r)
        if k % 2:
            r[2] = str(-int(r[2]))
        else:
            a, b = rng.sample(range(3, 36), 2)
            r[a], r[b] = r[b], r[a]
        o.write(' '.join(r) + '\n')
out = subprocess.run([check_b, 'maps', pts_dir, os.path.join(work, 'badmaps.tsv')], capture_output=True, text=True, check=True).stdout
say(out.strip().splitlines()[-1].endswith('bad 200') and 'maps 200' in out, 'relabellings: 200 damaged relabellings, all rejected by B')
print('CONTROLS', 'PASS' if bad == 0 else f'{bad} FAILED')
sys.exit(1 if bad else 0)
