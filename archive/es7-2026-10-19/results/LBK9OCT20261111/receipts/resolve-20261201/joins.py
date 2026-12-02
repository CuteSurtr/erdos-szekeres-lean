#!/usr/bin/env python3
"""joins.py: compare results.jsonl (re-solve) and second.jsonl (second check) with receipts/k9lb_recheck_20261124.tsv. Reads only files of this repository."""
import csv, json, os
H = os.path.dirname(os.path.abspath(__file__)); P = []
J = {r['id']: r for r in csv.DictReader(open(H + '/../k9lb_recheck_20261124.tsv'), delimiter='\t')}
R = {}; S = {}
for l in open(H + '/results.jsonl'):
    r = json.loads(l)
    if r.get('accepted'): R[r['id']] = r
for l in open(H + '/second.jsonl'):
    r = json.loads(l)
    if r.get('ok'): S[r['id']] = r
for i, j in J.items():
    r, s = R.get(i), S.get(i)
    if r is None: P.append((i, 'not solved')); continue
    if r['cnf_sha256'] != j['cnf_sha256']: P.append((i, 'formula'))
    if r['lrat_sha256'] != j['lrat_sha256_recorded'] or r['zst_sha256'] == '': P.append((i, 'proof'))
    if r['verdict'] != 's VERIFIED UNSAT': P.append((i, 'verdict'))
    if s is None: P.append((i, 'no second check')); continue
    if s['cnf_sha256'] != j['cnf_sha256'] or s['lrat_sha256'] != j['lrat_sha256_recorded'] or s['subset_clauses'] != s['sub']['used'] or not s['line'].startswith('s VERIFIED UNSAT (LratS'): P.append((i, 'second check'))
print(len(J), 'cubes; re-solved and accepted', len(R), '; formulas equal', sum(R[i]['cnf_sha256'] == J[i]['cnf_sha256'] for i in R), '; proofs byte-identical', sum(R[i]['lrat_sha256'] == J[i]['lrat_sha256_recorded'] for i in R),
      '; second check', len(S), '; problems', len(P), P[:5])
