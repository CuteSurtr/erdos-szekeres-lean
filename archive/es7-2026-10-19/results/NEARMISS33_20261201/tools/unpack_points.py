#!/usr/bin/env python3
"""Writes the point files best_NNN.txt (one point "x y" per line) from data/points.txt and compares every
SHA-256 with data/sets.tsv.

usage: unpack_points.py data/points.txt data/sets.tsv OUT_DIR"""
import hashlib, os, sys

src, tsv, out = sys.argv[1:4]
want = {}
for l in list(open(tsv))[1:]:
    f = l.rstrip('\n').split('\t')
    want[int(f[0])] = f[1]
os.makedirs(out, exist_ok=True)
n = bad = 0
for l in open(src):
    f = l.split()
    i, v = int(f[0]), f[1:]
    t = ''.join(f'{v[2 * k]} {v[2 * k + 1]}\n' for k in range(len(v) // 2)).encode()
    bad += hashlib.sha256(t).hexdigest() != want.pop(i, None)
    open(os.path.join(out, f'best_{i:03d}.txt'), 'wb').write(t)
    n += 1
print(f'{n} point files, {bad} hash differences, {len(want)} missing')
sys.exit(1 if bad or want else 0)
