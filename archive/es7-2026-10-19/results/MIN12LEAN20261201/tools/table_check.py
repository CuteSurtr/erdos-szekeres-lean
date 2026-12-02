#!/usr/bin/env python3
"""table_check.py: the four coordinate tables in src/Minimal12.lean are the columns of the table in docs/MINIMAL12_OBSTRUCTION.md."""
import os, re, sys
H = os.path.dirname(os.path.abspath(__file__)); note = open(H + '/../../../../../docs/MINIMAL12_OBSTRUCTION.md').read(); lean = open(H + '/../src/Minimal12.lean').read()
rows = re.findall(r'^\| (\d+) \| (.+?) \|$', note, re.M)
rows = [(int(a), [None if x.strip() == '—' else tuple(map(int, re.findall(r'-?\d+', x))) for x in b.split('|')]) for a, b in rows if b.count('|') == 3][:12]
assert [a for a, _ in rows] == [0, 2, 3, 4, 8, 10, 11, 12, 16, 18, 19, 20], rows
want = [[r[c] or (0, 0) for _, r in rows] for c in range(4)]
body = lean[lean.index('def cols'):lean.index('/-- The point `i` of the table')]
got = [tuple(map(int, t)) for t in re.findall(r'\((-?\d+), (-?\d+)\)', body)]
ok = got == [p for c in want for p in c]; print('48 table entries equal:', ok); sys.exit(0 if ok and len(got) == 48 else 1)
