#!/usr/bin/env python3
"""coverage36.py [VERDICTS.tsv]: exact coverage of the two cases of rung N = 36 by the cube leaves that are CERTIFIED in the table.
A leaf is a set of unit clauses on the occupancy variables occ[s] = variable 32759 + s (s = 0..55).  For each case: the leaves are pairwise
disjoint (two leaves always disagree on a variable), the covered fraction is the number of sign patterns of the split variables that some leaf
contains, and the uncovered patterns are grouped into the maximal prefix cubes of the list of open cubes (data/open_cubes_A.tsv) if it is there."""
import csv, itertools, sys
from fractions import Fraction
from pathlib import Path
HERE = Path(__file__).resolve().parent.parent
rows = list(csv.DictReader(open(sys.argv[1] if len(sys.argv) > 1 else HERE / 'verdicts.tsv'), delimiter='\t'))
ok = True
for case in 'AB':
    L = [(r['case'], frozenset(map(int, r['units'].split()))) for r in rows if r['family'] == 'rung36-' + case and r['units'].strip() and r['verdict'] == 'CERTIFIED']
    for (a, x), (b, y) in itertools.combinations(L, 2): assert any(-u in y for u in x), ('not disjoint', a, b)
    V = sorted({abs(u) for _, x in L for u in x}); n = 0
    for s in itertools.product((-1, 1), repeat=len(V)):
        p = {v * e for v, e in zip(V, s)}; k = sum(x <= p for _, x in L); assert k <= 1; n += k
    f = Fraction(n, 2 ** len(V)); assert f == sum(Fraction(1, 2 ** len(x)) for _, x in L)
    print(f'case {case}: {len(L)} certified leaves, pairwise disjoint, split variables {V} (states {[v - 32759 for v in V]}), covered {n}/{2 ** len(V)} = {f}')
    for r in rows:
        if r['family'] == 'rung36-' + case and not r['units'].strip(): print(f"case {case}: the uncut case formula {r['cnf_sha256'][:16]}...: {r['verdict']}" + (' (covers the whole case by itself)' if r['verdict'] == 'CERTIFIED' else ''))
    o = HERE / f'data/open_cubes_{case}.tsv'
    if o.exists():
        O = [(r['id'], frozenset(map(int, r['units'].split()))) for r in csv.DictReader(open(o), delimiter='\t')]
        W = sorted({abs(u) for _, x in L + O for u in x}); a = b = 0
        for s in itertools.product((-1, 1), repeat=len(W)):
            p = {v * e for v, e in zip(W, s)}; k = sum(x <= p for _, x in L); m = sum(x <= p for _, x in O); assert k + m == 1, 'leaves and open cubes do not partition the case'; a += k; b += m
        print(f'case {case}: the {len(O)} open cubes and the certified leaves partition all {2 ** len(W)} sign patterns of {len(W)} variables: {a} covered, {b} open = {Fraction(b, 2 ** len(W))}')
