#!/usr/bin/env python3
"""Re-runs both programs on the published data and compares the results with data/sets.tsv.

usage: recheck.py POINTS_DIR SETS.tsv MAPS.txt A.tsv B.tsv
(A.tsv and B.tsv are the outputs of check_a.py and "check_b sets" on 1 ... 5196)"""
import hashlib, json, sys
from collections import defaultdict

pts, tsv, maps, fa, fb = sys.argv[1:6]
S = {}
for l in list(open(tsv))[1:]:
    n, h, k, hs, ot = l.rstrip('\n').split('\t')
    S[int(n)] = (h, int(k), sorted(tuple(map(int, t.split(','))) for t in hs.split(';')), ot)
bad = 0
A, B = {}, {}
for l in open(fa):
    n, h, gp, k, hs, un, ori = l.rstrip('\n').split('\t')
    n = int(n)
    A[n] = un
    bad += not (gp == 'GP' and (h, int(k)) == S[n][:2] and sorted(tuple(map(int, t.split(','))) for t in hs.split(';')) == S[n][2])
for l in open(fb):
    n, gp, k, hs, cu, co = l.rstrip('\n').split('\t')
    n = int(n)
    B[n] = cu
    bad += not (gp == 'GP' and int(k) == S[n][1] and sorted(tuple(map(int, t.split(','))) for t in hs.split(';')) == S[n][2])
ones = [n for n in sorted(S) if S[n][1] == 1]


def part(key):
    g = defaultdict(list)
    for n in ones:
        g[key(n)].append(n)
    return sorted(g.values())


pa, pb, ps = part(lambda n: A[n]), part(lambda n: B[n]), part(lambda n: S[n][3])
mm = [l.split() for l in open(maps)]
ok_maps = sorted(int(m[0]) for m in mm) == ones and all(S[int(m[0])][3] == S[int(m[1])][3] for m in mm)
print(f'sets {len(S)}: one heptagon {len(ones)}, two {sum(v[1] == 2 for v in S.values())}; differences {bad}')
print(f'order types: A {len(pa)}, B {len(pb)}, listed {len(ps)}; equal partitions: {pa == pb == ps}; relabellings listed for all members: {ok_maps}')
print('SHA-256 of the sorted partition:', hashlib.sha256(json.dumps(pa).encode()).hexdigest())
good = bad == 0 and len(A) == len(B) == len(S) == 5196 and pa == pb == ps and ok_maps
print('RECHECK', 'PASS' if good else 'FAIL')
sys.exit(0 if good else 1)
