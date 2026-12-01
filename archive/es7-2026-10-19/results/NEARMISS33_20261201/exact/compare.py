#!/usr/bin/env python3
"""Compares the outputs of program A and program B with each other and with the saved records.

usage: compare.py POINTS_DIR A.tsv B.tsv CANDIDATES.jsonl CLASSES.json MEMBERS.jsonl MAPS_OUT.tsv SETS_OUT.tsv

Checks, for every number 1 ... 5196: general position, number and list of convex heptagons (A = B = saved list
= saved checker transcript, including the coordinates in the transcript); for the sets with one heptagon: the
partition into order types (A = B = saved classes), class sizes and representatives; every saved relabelling
(all 5,456 triples). Integers only.
"""
import sys, json, re, hashlib, os
from itertools import combinations
from collections import Counter, defaultdict

pts_dir, fa, fb, fc, fcl, fm, maps_out, sets_out = sys.argv[1:9]
N = 5196
fail = []


def need(ok, what):
    if not ok:
        fail.append(what)


def rows_of(i):
    return [tuple(map(int, l.split())) for l in open(os.path.join(pts_dir, f'best_{i:03d}.txt')) if l.strip()]


A = {}
for l in open(fa):
    n, h, gp, k, hs, un, ori = l.rstrip('\n').split('\t')
    A[int(n)] = (h, gp, int(k), [tuple(map(int, t.split(','))) for t in hs.split(';')], un, ori)
B = {}
for l in open(fb):
    n, gp, k, hs, cu, co = l.rstrip('\n').split('\t')
    B[int(n)] = (gp, int(k), [tuple(map(int, t.split(','))) for t in hs.split(';')], int(cu), int(co))
need(sorted(A) == list(range(1, N + 1)) and sorted(B) == list(range(1, N + 1)), 'numbers 1..5196')
reg = {}
for l in open(fc):
    d = json.loads(l)
    reg[d['id']] = d
need(sorted(reg) == list(range(1, N + 1)), 'registry numbers')

one = two = other = 0
allh = hashlib.sha256()
seen = Counter()
for i in range(1, N + 1):
    a, b, r = A[i], B[i], reg[i]
    raw = open(os.path.join(pts_dir, f'best_{i:03d}.txt'), 'rb').read()
    h = hashlib.sha256(raw).hexdigest()
    need(a[0] == h, f'hash {i}')
    allh.update(f'{h}  best_{i:03d}.txt\n'.encode())
    seen[h] += 1
    need(a[1] == 'GP' and b[0] == 'GP', f'general position {i}')
    need(a[2] == b[1] == r['count'] == len(a[3]), f'count {i}')
    saved = sorted(tuple(sorted(p)) for p in r['polygons'])
    need(sorted(a[3]) == saved and sorted(b[2]) == saved and len(set(saved)) == len(saved), f'heptagons {i}')
    need(all(len(p) == 7 and len(set(p)) == 7 for p in saved), f'seven labels {i}')
    # transcript of the supplied checker
    rows = rows_of(i)
    t = open(os.path.join(pts_dir, f'best_{i:03d}.check.txt')).read().splitlines()
    need(t[0] == 'points read: 33' and t[1] == 'general position: OK (no duplicates, no three collinear)'
         and t[2] == f'convex 7-subsets: {a[2]}' and len(t) == 4 + a[2], f'transcript {i}')
    got = []
    for line in t[3:3 + a[2]]:
        tr = re.findall(r'#(\d+) \((-?\d+), (-?\d+)\)', line)
        need(all(rows[int(p)] == (int(x), int(y)) for p, x, y in tr), f'transcript coordinates {i}')
        got.append(tuple(int(p) for p, _, _ in tr))
    need(sorted(got) == saved, f'transcript heptagons {i}')
    one += a[2] == 1
    two += a[2] == 2
    other += a[2] not in (1, 2)
print(f'sets {N}; exactly one convex heptagon {one}; exactly two {two}; other {other}')
print(f'different files (SHA-256): {len(seen)}; SHA-256 of the list of file hashes: {allh.hexdigest()}')
need((one, two, other) == (3819, 1377, 0), 'totals')

# order types
cls = json.load(open(fcl))['classes']
mem = {}
for l in open(fm):
    d = json.loads(l)
    mem[int(d['member'][5:])] = d
ones = [i for i in range(1, N + 1) if A[i][2] == 1]
need(sorted(mem) == ones, 'members = sets with one heptagon')


def partition(key):
    g = defaultdict(list)
    for i in ones:
        g[key(i)].append(i)
    return sorted(g.values())


pa, pb = partition(lambda i: A[i][4]), partition(lambda i: B[i][3])
oa, ob = partition(lambda i: A[i][5]), partition(lambda i: B[i][4])
ps = partition(lambda i: mem[i]['order_type'])
print(f'order types: A {len(pa)}, B {len(pb)}, saved {len(ps)}; orientation preserving: A {len(oa)}, B {len(ob)}')
need(pa == pb == ps and len(pa) == 473, 'partition')
need(oa == ob and len(oa) == 473, 'oriented partition')
need(oa == pa, 'oriented partition = partition')
size = {d['order_type']: d['member_count'] for d in cls}
repn = {d['order_type']: int(d['representative'][5:]) for d in cls}
need(len(size) == 473 and Counter(mem[i]['order_type'] for i in ones) == Counter(size), 'class sizes')
need(all(mem[repn[t]]['order_type'] == t for t in repn), 'representatives')
print('class sizes: minimum', min(size.values()), 'maximum', max(size.values()), 'sum', sum(size.values()))
print('SHA-256 of the sorted partition:', hashlib.sha256(json.dumps(pa).encode()).hexdigest())


def signs(i):
    P = rows_of(i)
    s = {}
    for a, b, c in combinations(range(33), 3):
        d = (P[b][0] - P[a][0]) * (P[c][1] - P[a][1]) - (P[b][1] - P[a][1]) * (P[c][0] - P[a][0])
        s[a, b, c] = 1 if d > 0 else -1 if d < 0 else 0
    return s


def ev(s, a, b, c):
    p, q, r = sorted((a, b, c))
    odd = ((a > b) + (a > c) + (b > c)) & 1
    return -s[p, q, r] if odd else s[p, q, r]


RS, trip, refl = {}, 0, 0
with open(maps_out, 'w') as out:
    for i in sorted(ones, key=lambda i: (repn[mem[i]['order_type']], i)):
        d = mem[i]
        rp = repn[d['order_type']]
        need(d['representative'] == f'best_{rp:03d}' or d['representative'] == f'best_{rp}', f'member record {i}')
        p, g = d['map_to_representative'], d['orientation_multiplier']
        out.write(f'{i} {rp} {g} ' + ' '.join(map(str, p)) + '\n')
        refl += g == -1
        need(sorted(p) == list(range(33)) and g in (1, -1), f'permutation {i}')
        if rp not in RS:
            RS = {rp: signs(rp)}
        S = signs(i)
        ok = all(v == g * ev(RS[rp], p[a], p[b], p[c]) for (a, b, c), v in S.items())
        trip += len(S)
        need(ok, f'relabelling {i}')
        need(sorted(p[x] for x in A[i][3][0]) == sorted(A[rp][3][0]), f'heptagon image {i}')
print(f'saved relabellings: {len(ones)}, orientation reversing {refl}, triples compared {trip}')
with open(sets_out, 'w') as out:
    out.write('number\tsha256\tconvex_heptagons\tlabels\torder_type\n')
    for i in range(1, N + 1):
        out.write(f"{i}\t{A[i][0]}\t{A[i][2]}\t{';'.join(','.join(map(str, t)) for t in sorted(A[i][3]))}\t{mem[i]['order_type'] if i in mem else '-'}\n")
print('failures:', len(fail), fail[:20])
print('RESULT', 'ALL AGREE' if not fail else 'DIFFERENCES')
sys.exit(1 if fail else 0)
