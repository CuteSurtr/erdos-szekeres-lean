#!/usr/bin/env python3
"""gen245.py: writes src/ES245/Final245.lean from the text of the public Split/Final246.lean and Split/A244Check.lean (read only).
Changes: hypothesis `c` (105 cubes) -> `cubes` (609 leaves of N66L16); A244.asymmetric -> asymmetric53; 246 -> 245. Everything else is copied."""
import re
S = '/home/jay/research/data/verify246-20261227/src/Split/'
t, ck = open(S + 'Final246.lean').read(), open(S + 'A244Check.lean').read()
def one(a, b, s):
    assert s.count(a) == 1, (s.count(a), a[:80]); return s.replace(a, b)
def thm(name):
    i = t.index('theorem ' + name); return t[i:re.compile(r'\n\n(?=/--|theorem |end )').search(t, i).start()]

CUBES = '(cubes : ∀ c ∈ N66L16.tree609.leaves, ¬ EncB.DimacsSatisfiable (N66L16.fullCnf16 N66L16.R16 c))'
# --- from verdicts
v = thm('forces_246_of_verdicts')
v = one('theorem forces_246_of_verdicts', 'theorem forces_245_of_verdicts', v)
v = one('(c : N66R15Enc.CubesUnsat105R)', CUBES, v)
v = one('ForcesConvexNGon 246 8', 'ForcesConvexNGon 245 8', v)
v = one('(A244.asymmetric ⟨', '(asymmetric53 ⟨', v)
v = one('N66R15.n66_bound_54 c r,', 'N66Bound.mono (N66L16.n66_bound_53 cubes r) (by decide),', v)
v = one('hc) (L13.rows_of_verdicts sound hr)⟩\n', 'hc) (L13.rows_of_verdicts sound hr)⟩\n    (N66L16.n66_bound_53 cubes r)\n', v)
# the facts of the split classes: arguments of A244.asymmetric in order, and the list that it builds from them
i = v.index('    (Ends.Group.holds '); head, args = v[:i], v[i:]
terms = re.findall(r'\(Ends\.Group\.holds \w+ \(by decide\) (?:false|true)\)', args)
assert re.sub(r'\s', '', args) == re.sub(r'\s', '', ''.join(terms)) + ')'
sig = ck[ck.index('theorem asymmetric'):ck.index(': AsymmetricBound 244')]
names = re.findall(r'\((\w+) : \((?:Ends\.\w+\.\w+)\.split (?:false|true)\)\.Holds\)', sig); assert len(names) == len(terms) == 86, (len(names), len(terms))
lst = re.search(r'bound_of_walk_ends_ext E_ok (\(List\.forall_mem_cons.*?⟩\)) \(A := A\)', ck, re.S).group(1)
used = re.findall(r'\bH\w+[LR]\b', lst); assert used == names
for n, x in zip(names, terms): lst = re.sub(r'\b%s\b' % n, lambda _: x, lst)
lst = lst.replace('⟨(Ends', '\n      ⟨(Ends')
v = head + '    ' + lst + ')'
# --- from texts
C = t[t.index('    (c : ∀ l ∈ N66E15.leaves105'):]; C = C[:C.index('\n    (r : ')]
f = thm('forces_246_of_texts'); e = thm('esNumber_eight_le_246_of_texts')
f = one(C, '    ' + CUBES, f); e = one(C, '    ' + CUBES, e)
f = one('(N66R15.cubesUnsat105R_of_texts c)', 'cubes', f)
e = one('k2 k3 k4 k5 c r', 'k2 k3 k4 k5 cubes r', e)
f, e = (re.sub(r'(forces_|le_)246', r'\g<1>245', x) for x in (f, e))
f = one('ForcesConvexNGon 246 8', 'ForcesConvexNGon 245 8', f); e = one('esNumber 8 ≤ 246', 'esNumber 8 ≤ 245', e)
assert not any('246' in x for x in (v, f, e))
open('/home/jay/research/data/es8-cap53-20261228/lean/src/ES245/Final245.lean', 'w').write('''import Split.Final246
import N66L16.Statement
import ES245.Cap53

/-! `esNumber 8 ≤ 245` under hypotheses: a CONDITIONAL theorem. Written by tools/gen245.py from the text of `Split.Final246`.

`cubes`: the 609 formulas of `N66L16` are unsatisfiable; this was not established when the file was written. All other hypotheses are those of
`TwoCase.Split.esNumber_eight_le_246_of_texts`, word for word (compared in `ES245.Audit`); its hypothesis `c` is not needed. -/

open ErdosSzekeres ErdosSzekeres.Omission ES301Rows ES8H3 N857Enc TwoCase.Typed TwoCase TwoCase.Split TwoCase.Split.A244

namespace ES245

''' + v + '\n\n/-- **CONDITIONAL**: 245 points, if the listed formulas and texts are unsatisfiable. -/\n' + f + '\n\n/-- **CONDITIONAL**: see `forces_245_of_texts`. -/\n' + e + '\n\nend ES245\n')
