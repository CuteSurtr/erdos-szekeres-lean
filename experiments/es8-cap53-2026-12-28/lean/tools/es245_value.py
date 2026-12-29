#!/usr/bin/env python3
"""es245_value.py: the value of the public 246 certificate, from its Lean source text, with the capacity of the N66 families at 54 and at 53.
Reads Split/A244{Rows,Fam,RowsOk,Check}.lean only; exact integers; no Lean, no number typed in by hand except the capacities."""
import re, sys
from fractions import Fraction
S = '/home/jay/research/data/verify246-20261227/src/Split/A244'
rd = lambda f: open(S + f + '.lean').read()
num = lambda s: int(s, 0)

def tree(text, name):
    """the table `def name : BT _ := .node a b | .leaf x`, read as a list: index i goes left for even i"""
    s = re.search(r'^def %s : BT \w+ := (.*)$' % name, text, re.M).group(1)
    toks = re.findall(r'[()]|\.node|\.leaf|\w+', s); p = 0
    def rec():
        nonlocal p
        if toks[p] == '(':
            p += 1; r = rec(); assert toks[p] == ')'; p += 1; return r
        if toks[p] == '.leaf': p += 2; return toks[p - 1]
        assert toks[p] == '.node'; p += 1; a = rec(); return (a, rec())
    r = rec(); assert p == len(toks)
    def get(i):
        t = r
        while isinstance(t, tuple): t, i = t[i % 2], i // 2
        return t
    return get

R, F = rd('Rows'), rd('Fam')
row = {m[1]: (num(m[5]), num(m[6])) for m in re.finditer(r'^def (\w+) : RowD := ⟨(\w+), (\w+), (\w+), (\w+), (\w+)⟩$', R, re.M)}
fam = {m[1]: (m[2], num(m[3]), num(m[4])) for m in re.finditer(r'^def (\w+) : FamD := ⟨(.*), (0x\w+), (\d+)⟩$', F, re.M)}
RT, FT = tree(R, 'RT'), tree(F, 'FT')
rows = [row[RT(p)] for p in range(3510)]; fams = [fam[FT(q)] for q in range(366)]
ok, ck = rd('RowsOk'), rd('Check')
yI, yY = map(num, re.search(r'def A : Side := ⟨\[\], (\d+), (\d+), \d+, \d+⟩', ok).groups())
T = num(re.search(r'def SK : ℕ := (0x\w+)', ok)[1])
slack = 0
while T: slack += T % 2 ** 40; T >>= 40
z, q, D2, b1, b2 = (num(re.search(r'\(%s := (\d+)\)' % k, ck)[1]) for k in ('z', 'q', 'D2', 'b₁', 'b₂'))
print('rows', len(rows), 'families', len(fams), 'slack', slack, 'yI', yI, 'yY', yY, 'z', z, 'q', q, 'D2', D2, 'b1', b1, 'b2', b2)
hit = [i for i, f in enumerate(fams) if f[2] == 54]
print('families with capacity 54:', [(i, fams[i][0]) for i in hit])
print('rows of these families:', sum(f in hit for _, f in rows), 'sum of multipliers', sum(y for y, f in rows if f in hit))
for cap in (54, 53):
    C = sum(y * (cap if fams[f][2] == 54 else fams[f][2]) for y, f in rows)
    v = Fraction(2 * (C + 54 * yI + 94 * yY) + z * q + slack - 2 * (b1 + b2), D2)
    print(f'capacity {cap}: C = {C}, value = {v.numerator}/{v.denominator} = {float(v):.12f}, whole part {v.numerator // v.denominator}')
