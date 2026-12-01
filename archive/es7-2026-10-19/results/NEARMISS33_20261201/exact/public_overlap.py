#!/usr/bin/env python3
"""Which of the 473 order types occur among 274 of the 33-point sets with one convex heptagon that are already in
the public repository (the sets of two files and one set from the literature; the repository has more such sets,
see README.md)?  Integers and exact fractions only.

usage: public_overlap.py A.tsv LITERATURE.json NEARFULL.txt...
(A.tsv: output of check_a.py. NEARFULL: archive/es7-2026-10-19/inputs/nearfull_p2c.txt and nearfull_p2d.txt,
lines "label k 33 x1 y1 ...". LITERATURE: the JSON file with the key "points_7" in the same directory.)"""
import hashlib, json, math, os, sys
from fractions import Fraction
import check_a

ours = {}
for l in open(sys.argv[1]):
    f = l.rstrip('\n').split('\t')
    if f[5] != '-':
        ours.setdefault(f[5], []).append(int(f[0]))
sets = []
for name in sys.argv[3:]:
    for l in open(name):
        t = l.split()
        v = list(map(int, t[3:]))
        assert int(t[2]) == 33 and len(v) == 66
        sets.append((os.path.basename(name), [(v[2 * i], v[2 * i + 1]) for i in range(33)]))
d = json.load(open(sys.argv[2]), parse_float=Fraction)['points_7']
den = math.lcm(*[Fraction(c).denominator for p in d for c in p])
sets.append(('literature', [(int(Fraction(x) * den), int(Fraction(y) * den)) for x, y in d]))
pub, cnt = {}, {}
for name, P in sets:
    left = check_a.left_masks(P)
    h = check_a.convex_subsets(P, left, 7)
    cnt[name, len(h)] = cnt.get((name, len(h)), 0) + 1
    if len(h) == 1:
        pub.setdefault(hashlib.sha256(check_a.canonical(P, left)[0]).hexdigest(), []).append(name)
common = [w for w in pub if w in ours]
for (name, k), n in sorted(cnt.items()):
    print(f'{name}: {n} sets with {k} convex heptagon(s)')
print(f'different order types among them: {len(pub)}')
print(f'of the 473 order types of this record: {len(common)} (with {sum(len(ours[w]) for w in common)} of the 3,819 sets)')
print('the literature set has one of the 473 order types:', any('literature' in pub[w] for w in common))
