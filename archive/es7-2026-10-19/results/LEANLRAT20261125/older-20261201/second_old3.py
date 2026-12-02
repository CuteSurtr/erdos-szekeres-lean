#!/usr/bin/env python3
"""second_old3.py [--workers N] [--budget MB] [--list]: the proofs that second_old.py could not pair: the formula with the same stem elsewhere in the same work folder (exactly one such file,
or one whose folder differs by cert -> cnf). Same checks and result lines as second_old2.py, written to this folder's second.jsonl. Reads only."""
import argparse, collections, hashlib, json, os, re, sys
from concurrent.futures import ThreadPoolExecutor
W = os.path.dirname(os.path.abspath(__file__)); sys.dont_write_bytecode = True; sys.path.insert(0, W)
import second_old as so, second_old2 as s2
so.W = s2.W = W; B = so.B
def pairs():
    have = {p for p, _ in so.pairs()}; out = []; skip = collections.Counter()
    for f0 in so.F:
        idx = collections.defaultdict(list); prf = []
        for d, ds, fs in os.walk(f'{B}/{f0}'):
            ds.sort()
            for f in sorted(fs):
                m = re.match(r'(.*?)\.cnf(\.zst)?$', f)
                if m: idx[m.group(1)].append(f'{d}/{f}')
                m = re.match(r'(.*?)(\.trim)?\.lrat(\.zst|\.xz|\.gz)?$', f)
                if m and f'{d}/{f}' not in have: prf.append((f'{d}/{f}', m.group(1), m.group(2)))
        for p, st, tr in prf:
            c = idx.get(st, []); d = os.path.dirname(p)
            if len(c) > 1: c = [x for x in c if os.path.dirname(x) in (d.replace('/cert', '/cnf'), d + '/cnf', os.path.dirname(d) + '/cnf', os.path.dirname(d))]
            if len(c) == 1: out.append((p, c[0]))
            else: skip[f0 + ('/none' if not c else '/several')] += 1
    return out, skip
if __name__ == '__main__':
    ap = argparse.ArgumentParser(); ap.add_argument('--workers', type=int, default=8); ap.add_argument('--budget', type=int, default=11000); ap.add_argument('--list', action='store_true'); a = ap.parse_args()
    P, skip = pairs(); print(len(P), 'pairs; not paired', dict(skip), flush=True)
    print(collections.Counter('/'.join(p[len(B) + 1:].split('/')[:3]) for p, _ in P).most_common(8), flush=True)
    if a.list: sys.exit()
    D = set()
    if os.path.exists(W + '/second.jsonl'): D = {json.loads(l)['proof'] for l in open(W + '/second.jsonl')}
    open(W + '/tools3.sha256', 'w').write(''.join(f'{hashlib.sha256(open(x, "rb").read()).hexdigest()}  {x}\n' for x in (os.path.abspath(__file__), W + '/second_old.py', W + '/second_old2.py', so.X)))
    with ThreadPoolExecutor(a.workers) as p: list(p.map(lambda x: s2.run(x, a.budget), [x for x in P if x[0][len(B) + 1:] not in D]))
    print('finished', flush=True)
