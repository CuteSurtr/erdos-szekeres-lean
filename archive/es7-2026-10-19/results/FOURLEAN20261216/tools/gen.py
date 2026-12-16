#!/usr/bin/env python3
"""gen.py FULL_CNF DESC CORE_CNF LRAT: write the data and check modules of the fourfold kernel check.

FULL_CNF: cut478.cnf (all 156,166 clauses of encCut).
DESC: output of tools/Dump4.lean (7-field descriptor + code literals for every clause of cut478.cnf).
CORE_CNF: subset CNF (or FULL_CNF itself) that LRAT refutes.
LRAT: pure-RUP LRAT proof refuting CORE_CNF.

Nothing here is trusted: Lean's kernel checks every formula clause against `Four.descCl` and every proof step
against `KRup4.stepOk`.
"""
import os, sys

full_cnf, desc_path, core_cnf, lrat_path = sys.argv[1:5]

F_full = []
with open(full_cnf) as f:
    h = f.readline().split()
    nv, nc_full = int(h[2]), int(h[3])
    for l in f:
        F_full.append(tuple(map(int, l.split()[:-1])))
assert len(F_full) == nc_full

D_full = []
code = {}
with open(desc_path) as f:
    for k, l in enumerate(f):
        w = list(map(int, l.split()))
        d = w[:7]
        assert all(0 <= x < 64 for x in d), (k, d)
        c = w[7:]
        assert len(c) == len(F_full[k]), (k, len(c), len(F_full[k]))
        for x, y in zip(c, F_full[k]):
            assert (x > 0) == (y > 0)
            assert code.setdefault(abs(y), abs(x)) == abs(x)
        D_full.append(d)
assert len(D_full) == nc_full

cl_to_orig = {}
for idx, cl in enumerate(F_full):
    cl_to_orig.setdefault(cl, idx)

F_core = []
with open(core_cnf) as f:
    h = f.readline().split()
    _, nc = int(h[2]), int(h[3])
    for l in f:
        F_core.append(tuple(map(int, l.split()[:-1])))
assert len(F_core) == nc
core_to_orig = [cl_to_orig[cl] for cl in F_core]

steps = {}
order = []
with open(lrat_path) as f:
    for l in f:
        w = l.split()
        if len(w) < 2 or w[1] == 'd':
            continue
        i = int(w[0])
        z = w.index('0')
        steps[i] = (tuple(map(int, w[1:z])), list(map(int, w[z + 1:-1])))
        order.append(i)
        if z == 1:
            break

last = order[-1]
assert not steps[last][0]

def needed(ord_list):
    need = {last}
    out = []
    for i in reversed(ord_list):
        if i in need:
            out.append(i)
            for h in steps[i][1]:
                assert h > 0, f"negative hint {h} in step {i}"
                if h > nc:
                    need.add(h)
    return out[::-1]

order = needed(order)
clause_of = lambda i: F_core[i - 1] if i <= nc else steps[i][0]
for i in order:
    c, hs = steps[i]
    true = {-l for l in c}
    why = {}
    seq = []
    conf = None
    for h in hs:
        assert h > 0
        un = {l for l in clause_of(h) if -l not in true}
        if not un:
            conf = h
            break
        assert len(un) == 1, (i, h)
        l = un.pop()
        if l in true:
            continue
        true.add(l)
        why[l] = h
        seq.append((l, h))
    assert conf is not None
    used = {conf}
    todo = [conf]
    while todo:
        for l in clause_of(todo.pop()):
            w = why.get(-l)
            if w is not None and w not in used:
                used.add(w)
                todo.append(w)
    steps[i] = (c, [h for l, h in seq if h in used] + [conf])

order = needed(order)
uf = sorted({h for i in order for h in steps[i][1] if h <= nc})
nF, nS = len(uf), len(order)

cnt = {}
for i in uf:
    for l in F_core[i - 1]:
        cnt[abs(l)] = cnt.get(abs(l), 0) + 1
for i in order:
    for l in steps[i][0]:
        cnt[abs(l)] = cnt.get(abs(l), 0) + 1
vs = sorted(cnt, key=lambda v: (-cnt[v], v))
num = {v: k + 1 for k, v in enumerate(vs)}
V = len(vs)
Bb = (2 * V + 2).bit_length()
Db = (nF + nS + 1).bit_length()
idx = {h: k for k, h in enumerate(uf)}
idx.update({i: nF + k for k, i in enumerate(order)})
lit = lambda l: 2 * num[l] if l > 0 else 2 * num[-l] + 1
pack = lambda ds, b: sum(x << (b * k) for k, x in enumerate(ds))

def pd(d):
    x = 0
    for y in d:
        x = (x << 6) | y
    return x

# Chunk sizes (powers of 2 for shiftRight/land indexing!)
T = {
    'ds': ([pd(D_full[core_to_orig[h - 1]]) for h in uf], 32),
    'fc': ([pack([lit(l) for l in F_core[h - 1]], Bb) for h in uf], 16),
    'vc': ([0] + [code[v] for v in vs], 32),
    'lc': ([pack([lit(l) for l in steps[i][0]], Bb) for i in order], 16),
    'hc': ([pack([idx[h] + 1 for h in steps[i][1]], Db) for i in order], 16),
}

H = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'src', 'Four')

def table(name):
    vals, size = T[name]
    sb = size.bit_length() - 1
    assert (1 << sb) == size
    ch = [vals[k:k + size] for k in range(0, len(vals), size)]
    o = [f'def {name}{k} : List Nat := [' + ', '.join(f'nat_lit 0x{x:x}' for x in c) + ']' for k, c in enumerate(ch)]
    def tree(a, b):
        return f'{name}{a}' if b - a == 1 else f'(bif Nat.ble (Nat.succ i) (nat_lit {(a + b) // 2}) then {tree(a, (a + b) // 2)} else {tree((a + b) // 2, b)})'
    P = 256
    pieces = [(a, min(a + P, len(ch))) for a in range(0, len(ch), P)]
    for q, (a, b) in enumerate(pieces):
        o.append(f'def {name}T{q} (i : Nat) : List Nat := {tree(a, b)}')
    def top(x, y):
        return f'{name}T{x} i' if y - x == 1 else f'(bif Nat.ble (Nat.succ i) (nat_lit {pieces[(x + y) // 2][0]}) then {top(x, (x + y) // 2)} else {top((x + y) // 2, y)})'
    o.append(f'def {name}C (i : Nat) : List Nat := {top(0, len(pieces))}')
    return '\n'.join(o) + f'\n\n/-- Entry `i` of the table. -/\n@[reducible] noncomputable def {name}At (i : Nat) : Nat := KRup4.nth ({name}C (Nat.shiftRight i {sb})) (Nat.land i {size - 1})\n'

names = {
    'ds': 'Descriptors of the formula clauses that the proof uses',
    'fc': 'These clauses, packed',
    'vc': 'The codes of the variables',
    'lc': 'The learned clauses',
    'hc': 'The hints',
}

for n, t in names.items():
    extra = (
        f'\ndef nF : Nat := {nF}\ndef nS : Nat := {nS}\n'
        f'def bb : Nat := {Bb}\ndef bmask : Nat := {(1 << Bb) - 1}\n'
        f'def db : Nat := {Db}\ndef dmask : Nat := {(1 << Db) - 1}\n'
    ) if n == 'hc' else ''
    with open(os.path.join(H, f'Data_{n}.lean'), 'w') as out:
        out.write(f'import KRup4.Core\n\n/-!\n# {t} (generated by tools/gen.py)\n-/\n\nnamespace Four\n\n' + table(n) + extra + '\nend Four\n')

max_cl = max(len(steps[i][0]) for i in order)
max_hs = max(len(steps[i][1]) for i in order)
tot_hs = sum(len(steps[i][1]) for i in order)
tot_ls = sum(len(steps[i][0]) for i in order)
assert max_cl < 512 and max_hs < 1024
print(f'variables {V} of {nv}; formula clauses {nF} of {nc_full}; steps {nS}; hints {tot_hs}; literals {tot_ls}; max clause {max_cl}; max hints {max_hs}; bits {Bb}, {Db}')

# Chunks of the kernel check
fch = [(a, min(256, nF - a)) for a in range(0, nF, 256)]
sch = [(a, min(64, nS - a)) for a in range(0, nS, 64)]

def groups(ch, weight, cap):
    ps, w = [[]], 0
    for c in ch:
        if ps[-1] and w + weight(c) > cap:
            ps.append([])
            w = 0
        ps[-1].append(c)
        w += weight(c)
    return ps

per = -(-len(fch) // 16)
FP = [fch[q * per:(q + 1) * per] for q in range(16) if fch[q * per:(q + 1) * per]]
SP = groups(sch, lambda c: 200 + sum(len(steps[i][1]) for i in order[c[0]:c[0] + c[1]]), 28000)
KF, KS = len(FP), len(SP)

def mod(pre, ps, fun):
    k0 = 0
    for q, part in enumerate(ps):
        with open(os.path.join(H, f'Check{pre}{q}.lean'), 'w') as out:
            out.write(
                f'import Four.Form\n\n/-!\n# Kernel evaluations ({fun})\n-/\n\nnamespace Four\n\n'
                + ''.join(f'theorem {pre.lower()}_{k0 + k} : KRup4.allOk {fun} {a} {n} = true := by decide +kernel\n'
                          for k, (a, n) in enumerate(part))
                + '\nend Four\n'
            )
        k0 += len(part)

mod('F', FP, 'formOk')
mod('S', SP, 'stOk')

def chain(name, ch, tot, f, pre):
    def tree(x, y):
        if y - x == 1:
            return f'(seg (b := {ch[x][0] + ch[x][1]}) {pre}_{x} rfl)'
        m = (x + y) // 2
        return f'(glue {tree(x, m)} {tree(m, y)})'
    P = 16
    parts = [(x, min(x + P, len(ch))) for x in range(0, len(ch), P)]
    o = ''.join(f'theorem {name}_{q} : Seg {f} {ch[x][0]} {ch[y - 1][0] + ch[y - 1][1]} := {tree(x, y)}\n'
                for q, (x, y) in enumerate(parts))
    def top(x, y):
        return f'{name}_{x}' if y - x == 1 else f'(glue {top(x, (x + y) // 2)} {top((x + y) // 2, y)})'
    return o + f'theorem {name} : ∀ i, i < {tot} → {f} i = true := fun i hi => ({top(0, len(parts))} : Seg {f} 0 {tot}) i (Nat.zero_le i) hi\n'

SEG = '''/-- The check passes on an interval. -/
def Seg (g : Nat → Bool) (a b : Nat) : Prop := ∀ i, a ≤ i → i < b → g i = true

theorem seg {g : Nat → Bool} {a n b : Nat} (h : KRup4.allOk g a n = true) (e : a + n = b) : Seg g a b := by
  intro i h1 h2
  have := KRup4.allOk_sound h (i - a) (by omega)
  rwa [show a + (i - a) = i by omega] at this

theorem glue {g : Nat → Bool} {a b c : Nat} (h1 : Seg g a b) (h2 : Seg g b c) : Seg g a c := fun i ha hc =>
  (Nat.lt_or_ge i b).elim (fun h => h1 i ha h) fun h => h2 i h hc

'''

with open(os.path.join(H, 'Chain.lean'), 'w') as out:
    out.write(
        ''.join(f'import Four.Check{p}{q}\n' for p, K in (('F', KF), ('S', KS)) for q in range(K))
        + '\n/-!\n# All checks\n-/\n\nnamespace Four\n\n'
        + SEG
        + chain('all_forms', fch, nF, 'formOk', 'f')
        + '\n'
        + chain('all_steps', sch, nS, 'stOk', 's')
        + f'\ntheorem last_step : ∃ k, k < {nS} ∧ lcAt k = 0 := ⟨{nS - 1}, by decide, by decide +kernel⟩\n\nend Four\n'
    )

print(f'Generated {KF} CheckF modules ({len(fch)} chunks) and {KS} CheckS modules ({len(sch)} chunks)')
