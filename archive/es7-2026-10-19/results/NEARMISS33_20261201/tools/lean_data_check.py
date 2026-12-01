#!/usr/bin/env python3
"""Reads the coordinates and heptagons back from the Lean modules (own parser, does not use the generator)
and compares them with the point files and with sets.tsv.

usage: lean_data_check.py LEAN_DATA_DIR PREFIX POINTS_DIR SETS.tsv [EXPECTED_COUNT]
"""
import glob, hashlib, os, re, sys

d, prefix, pts, tsv = sys.argv[1:5]
want = int(sys.argv[5]) if len(sys.argv) > 5 else None
S = {}
for l in list(open(tsv))[1:]:
    n, h, k, hs, ot = l.rstrip('\n').split('\t')
    S[int(n)] = (h, sorted(tuple(map(int, t.split(','))) for t in hs.split(';')))
REC = re.compile(r'/-- `(best_\d+)\.txt`[^`]*`([0-9a-f]{64})`\. -/\ndef r(\d+) : Record := ⟨(\d+), \[([^\]]*)\],\s*\[((?:\[[\d, ]*\](?:,\s*)?)*)\]⟩\ndef a(\d+) : Aux := ⟨(\d+), (\d+), \[([^\]]*)\]⟩\ntheorem ok(\d+) : check r(\d+) a(\d+) = true := by decide \+kernel\n')
PT = re.compile(r'\((-?\d+), (-?\d+)\)')
seen, bad = [], 0
for f in sorted(glob.glob(os.path.join(d, prefix + '*.lean'))):
    t = open(f).read()
    m = list(REC.finditer(t))
    if len(m) != t.count(': Record :=') or len(m) != t.count('by decide +kernel') - t.count('theorem size') - t.count('theorem one'):
        bad += 1; print('unparsed text in', os.path.basename(f))
    names = re.search(r'def records : List \(Record × Aux\) := \[([^\]]*)\]', t).group(1)
    listed = [tuple(map(int, x)) for x in re.findall(r'\(r(\d+), a(\d+)\)', names)]
    okl = [int(x) for x in re.findall(r'all_cons ok(\d+) <\|', t)]
    if listed != [(int(x.group(3)), int(x.group(3))) for x in m] or okl != [a for a, _ in listed] or names.count('(') != len(listed):
        bad += 1; print('list of records differs in', os.path.basename(f))
    for x in m:
        n = int(x.group(3))
        ids = {x.group(i) for i in (3, 4, 7, 11, 12, 13)}
        rows = [tuple(map(int, q)) for q in PT.findall(x.group(5))]
        raw = open(os.path.join(pts, x.group(1) + '.txt'), 'rb').read()
        file_rows = [tuple(map(int, l.split())) for l in raw.decode().splitlines() if l.strip()]
        hs = sorted(tuple(sorted(map(int, h.split(',')))) for h in re.findall(r'\[([\d, ]+)\]', x.group(6)))
        ok = (len(ids) == 1 and int(x.group(1)[5:]) == n and rows == file_rows and len(rows) == 33 and x.group(5).count('(') == 33
              and hashlib.sha256(raw).hexdigest() == x.group(2) == S[n][0] and hs == S[n][1])
        if not ok:
            bad += 1; print('record', n, 'differs')
        seen.append(n)
print(f'{prefix}: {len(seen)} records, {len(set(seen))} different numbers, {bad} differences')
sys.exit(1 if bad or len(set(seen)) != len(seen) or (want is not None and len(seen) != want) else 0)
