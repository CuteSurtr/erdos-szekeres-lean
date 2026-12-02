#!/usr/bin/env python3
"""cake_outputs.py HALFTURN_DIR THREEFOLD_DIR: every accepted row has a cake_lpr output that is exactly the line 's VERIFIED UNSAT': run/logs/TAG.cake.out, or
data/halfturn/cake14/TAG.cake.out for the 14 pieces of the incident. Read-only."""
import json, os, re, sys
H = os.path.dirname(os.path.abspath(__file__)); bad = []; n = 0
for w, d, fs in (('halfturn', sys.argv[1], ('results.jsonl',)), ('threefold', sys.argv[2], ('results.jsonl', 'results_five.jsonl'))):
    acc = {}
    for f in fs:
        for l in open(f'{H}/../data/{w}/{f}'):
            r = json.loads(re.sub(r':\.(\d)', r':0.\1', l))
            if r['verdict'] == 's VERIFIED UNSAT': acc[r['tag']] = r
    for t in acc:
        c = [p for p in (f'{H}/../data/{w}/cake14/{t}.cake.out', f'{d}/run/logs/{t}.cake.out') if os.path.exists(p)]
        if not c or open(c[0]).read() != 's VERIFIED UNSAT\n': bad.append((w, t))
        n += 1
print('accepted rows', n, 'without an output that is exactly the line:', len(bad), bad[:5]); sys.exit(1 if bad else 0)
