#!/usr/bin/env python3
"""join.py: compare data/second.jsonl (30 Nov 2026, streaming checker) with the receipts already in this repository.
Reads only files of the repository; exit 1 if anything differs."""
import json, os, sys
H = os.path.dirname(os.path.abspath(__file__)); RES = os.path.normpath(os.path.join(H, '..', '..', '..'))
LRATS = '79f0aa0291552ee23236e20d164a1ab2da5250ad8008b53e6caeb699fbbded66'
LINE = 's VERIFIED UNSAT (LratS, streaming RUP checker proved sound in Lean: TextUnsat)'
rows = [json.loads(l) for l in open(H + '/../data/second.jsonl')]
bad = []
def check(c, m):
    if not c: bad.append(m)
n66 = {r['id']: r for r in rows if r['kind'] == 'n66'}; d1 = {r['id']: r for r in rows if r['kind'] == 'd1'}
check(len(rows) == 201 and len(n66) == 105 and len(d1) == 96, 'counts')
for r in rows:
    check(r['accepted'] == 'yes' and r['line'].startswith(LINE) and r['cnf_equal'] is True and r['lrat_equal'] is True
          and r['lrats_sha256'] == LRATS, r['id'])
# N66: certify_all.jsonl (cake_lpr, 26 Nov) and leaves.tsv (the receipts of the formulas)
C = [json.loads(l) for l in open(RES + '/N66N20261113/receipts/resolve-20261126/certify_all.jsonl')]
leaf = {}
for l in open(RES + '/N66N20261113/receipts/resolve-20261126/leaves.tsv'):
    p, h, _ = l.rstrip('\n').split('\t'); leaf[p] = h
check(len(C) == 105 and {c['leaf'] for c in C} == set(n66), 'N66 leaf ids')
for c in C:
    r = n66[c['leaf']]; rel = c['cnf'].split('/n66-20261113/')[1].rsplit('/trim.cnf', 1)[0]
    check(c['verdict'] == 's VERIFIED UNSAT' and r['cnf'] == c['cnf'] and r['cnf_sha256'] == c['cnf_sha256'] == leaf[rel]
          and r['lrat_sha256'] == c['lrat_sha256'], 'N66 ' + c['leaf'])
# D1: certify_all.jsonl (cake_lpr, 26 Nov) and the table of 24 Nov (formula and proof hashes of the deleted originals)
D = [json.loads(l) for l in open(RES + '/C6UPPER/receipts/resolve-20261126/certify_all.jsonl')]
T = [l.rstrip('\n').split('\t') for l in open(RES + '/C6UPPER/receipts/c6upper_proofs_20261124.tsv')]
col = {k: i for i, k in enumerate(T[0])}; old = {t[col['cnf_kept']]: t for t in T[1:]}
check(len(D) == 96 and {c['id'] for c in D} == set(d1), 'D1 ids'); hit = 0
for c in D:
    r = d1[c['id']]
    check(c['verdict'] == 's VERIFIED UNSAT' and r['cnf'] == c['cnf'] and r['cnf_sha256'] == c['cnf_sha256']
          and r['lrat_sha256'] == c['lrat_sha256'], 'D1 ' + c['id'])
    t = old.get(c['cnf'])
    if t: hit += 1; check(t[col['cnf_sha256']] == r['cnf_sha256'] and t[col['lrat_sha256_recorded']] == r['lrat_sha256'], 'D1 24 Nov ' + c['id'])
check(hit == 96, f'D1 rows of the 24 Nov table: {hit}')
# C4, C5, D2 (RECERT20261125)
sym = {json.loads(l)['name']: json.loads(l) for l in open(H + '/../data/sym.jsonl')}
R = [json.loads(l) for l in open(RES + '/RECERT20261125/data/certify.jsonl')]
check(len(R) == 3 and len(sym) == 3, 'C4/C5/D2 counts')
for c in R:
    r = sym[os.path.basename(c['cnf'])[:-4]]
    check(c['verdict'] == 's VERIFIED UNSAT' and r['cnf_sha256'] == c['cnf_sha256'] and r['lrat_sha256'] == c['lrat_sha256']
          and r['accepted'] == 'yes' and r['line'] == LINE and r['checked_unchanged'] is True and r['lrats_sha256'] == LRATS
          and (r['comment_lines'] > 0 or r['checked_sha256'] == r['cnf_sha256']), 'sym ' + r['name'])
wall = sum(r['wall_s'] for r in rows); big = max(int(r['time_s_kb'].split()[1]) for r in rows)
print(f'N66 {len(n66)}/105, D1 {len(d1)}/96, C4/C5/D2 {len(sym)}/3 joined; problems: {len(bad)}; checker wall time {wall} s (several at once), largest process {big} kB')
for b in bad[:20]: print('PROBLEM', b)
sys.exit(1 if bad else 0)
