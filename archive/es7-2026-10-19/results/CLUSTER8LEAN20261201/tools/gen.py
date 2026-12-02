#!/usr/bin/env python3
"""gen.py cnf OUT.cnf | trim CNF LRAT... | data LRAT: the clauses of src/Cluster8/Encode.lean (the same families, numbers and literals).
cnf: write the DIMACS file. trim: print the size of the trimmed proofs. data: trim the LRAT proof (additions only, unit-propagation hints) and write src/Cluster8/Data*.lean:
descriptors and packed clauses of the formula clauses the proof uses, packed learned clauses and hints. Nothing here is trusted: Lean's kernel checks the data."""
import itertools, os, sys
n = 15
pr = lambda i, j: j * (j - 1) // 2 + i
L = lambda i, j, v: 5 * pr(i, j) + v
T = lambda i, j, k: 526 + k * (k - 1) * (k - 2) // 6 + pr(i, j)
U = lambda i, j, l: 978 + 6 * pr(i, j) + l
A = lambda i, j, l: 1608 + 6 * pr(i, j) + l
G = lambda x, a: 2232 + 7 * x + a
H = lambda x, a: 2281 + 7 * x + a
def clause(d):
    f, i, j, k, v = d
    if f == 1: return [-L(i, j, v), L(i, j, v + 1)]
    if f == 2: return [-L(i, j, v), L(j, k, v), T(i, j, k)]
    if f == 3: return [-L(j, k, v), L(i, j, v), -T(i, j, k)]
    if f == 4: return [L(i, j, v), L(j, k, v), -L(i, k, v)]
    if f == 5: return [-L(i, j, v), -L(j, k, v), L(i, k, v)]
    if f == 6: return [-T(i, j, k), U(j, k, 3)]
    if f == 7: return [T(i, j, k), A(j, k, 3)]
    if f == 8: return [-U(i, j, v), -T(i, j, k), U(j, k, v + 1)]
    if f == 9: return [-A(i, j, v), T(i, j, k), A(j, k, v + 1)]
    if f == 10: return [-L(i, j, v), G(v + 1, 2)]
    if f == 11: return [L(i, j, v), H(7 - v, 2)]
    if f == 12: return [G(7, 2)]
    if f == 13: return [H(7, 2)]
    if f == 14: return [-U(i, j, k), -L(i, j, v), G(v + 1, k)]
    if f == 15: return [-A(i, j, k), L(i, j, v), H(7 - v, k)]
    if f == 16: return [-U(i, j, k), G(7, k)]
    if f == 17: return [-A(i, j, k), H(7, k)]
    if f == 18: return [-G(i, j + 1), G(i, j)]
    if f == 19: return [-H(i, j + 1), H(i, j)]
    if f == 20: return [-G(i, j)]
    if f == 21: return [-H(i, j)]
    if f == 22: return [-G(i, j), -H(i, k)]
P = [(i, j) for j in range(n) for i in range(j)]; Q = [(i, j, k) for k in range(n) for j in range(k) for i in range(j)]
D = [(1, i, j, 0, v) for i, j in P for v in range(1, 5)]
D += [(f, i, j, k, v) for f in (2, 3, 4, 5) for i, j, k in Q for v in range(1, 6)]
D += [(f, i, j, k, 0) for f in (6, 7) for i, j, k in Q] + [(f, i, j, k, l) for f in (8, 9) for i, j, k in Q for l in range(3, 8)]
D += [(f, i, j, 0, v) for f in (10, 11) for i, j in P for v in range(1, 6)] + [(12, 0, 0, 0, 0), (13, 0, 0, 0, 0)]
D += [(f, i, j, a, v) for f in (14, 15) for i, j in P for a in range(3, 9) for v in range(1, 6)] + [(f, i, j, a, 0) for f in (16, 17) for i, j in P for a in range(3, 9)]
D += [(f, x, a, 0, 0) for f in (18, 19) for x in range(1, 8) for a in range(2, 8)] + [(f, x, a, 0, 0) for f in (20, 21) for x in range(1, 8) for a in range(2, 9) if a > x]
D += [(22, x, a, b, 0) for x in range(1, 8) for a in range(2, 9) for b in range(2, 9) if a + b > x + 1]
F = [clause(d) for d in D]; NV = 2338
assert max(abs(l) for c in F for l in c) == NV
def read(lrat):
    nc = len(F); steps = {}; order = []
    for l in open(lrat):
        w = l.split()
        if w[1] == 'd': continue
        i = int(w[0]); z = w.index('0'); steps[i] = (list(map(int, w[1:z])), list(map(int, w[z + 1:-1]))); order.append(i)
        if z == 1: break
    last = order[-1]; assert not steps[last][0]; need = {last}
    for i in reversed(order):
        if i in need:
            for h in steps[i][1]:
                assert h > 0
                if h > nc: need.add(h)
    kept = [i for i in order if i in need]
    # shorten the hints: propagate and keep only the hints that are used for the conflict
    clause_of = lambda i: F[i - 1] if i <= nc else steps[i][0]
    out = []
    for i in kept:
        c, hs = steps[i]; true = {-l for l in c}; why = {}; seq = []; conf = None
        for h in hs:
            un = [l for l in clause_of(h) if -l not in true]
            if not un: conf = h; break
            assert len(set(un)) == 1, (i, h, un)
            if un[0] in true: continue
            true.add(un[0]); why[un[0]] = h; seq.append((un[0], h))
        assert conf is not None
        used = {conf}; todo = [conf]
        while todo:
            h = todo.pop()
            for l in clause_of(h):
                w = why.get(-l)
                if w is not None and w not in used: used.add(w); todo.append(w)
        out.append((i, c, [h for l, h in seq if h in used] + [conf]))
    # trim again after the shortening
    need = {kept[-1]}; st = {i: (c, hs) for i, c, hs in out}
    for i in reversed(kept):
        if i in need: need |= {h for h in st[i][1] if h > nc}
    kept = [i for i in kept if i in need]
    return nc, kept, st
def stats(nc, kept, st):
    uf = sorted({h for i in kept for h in st[i][1] if h <= nc})
    return f'steps {len(kept)} hints {sum(len(st[i][1]) for i in kept)} literals {sum(len(st[i][0]) for i in kept)} max clause {max(len(st[i][0]) for i in kept)} max hints {max(len(st[i][1]) for i in kept)} formula clauses {len(uf)}', uf
cmd = sys.argv[1]
if cmd == 'cnf':
    with open(sys.argv[2], 'w') as f:
        f.write(f'p cnf {NV} {len(F)}\n'); f.writelines(' '.join(map(str, c)) + ' 0\n' for c in F)
    print(NV, 'variables', len(F), 'clauses')
elif cmd == 'trim':
    for l in sys.argv[2:]: print(l, stats(*read(l))[0])
elif cmd == 'data':
    nc, kept, st = read(sys.argv[2]); s, uf = stats(nc, kept, st); print(s)
    U_ = len(uf); S_ = len(kept); idx = {h: k for k, h in enumerate(uf)}; idx.update({i: U_ + k for k, i in enumerate(kept)})
    lit = lambda l: 2 * l if l > 0 else 2 * -l + 1
    def pack(ds, b): return sum(x << (b * k) for k, x in enumerate(ds))
    descs = [((((d[0] * 16 + d[1]) * 16 + d[2]) * 16 + d[3]) * 16 + d[4]) for d in (D[h - 1] for h in uf)]
    fcs = [pack(map(lit, F[h - 1]), 13) for h in uf]; lcs = [pack(map(lit, st[i][0]), 13) for i in kept]; hcs = [pack([idx[h] + 1 for h in st[i][1]], 14) for i in kept]
    H_ = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'src', 'Cluster8')
    def table(name, vals, size):
        ch = [vals[k:k + size] for k in range(0, len(vals), size)]
        o = [f'def {name}{k} : List Nat := [' + ', '.join(f'nat_lit 0x{x:x}' for x in c) + ']' for k, c in enumerate(ch)]
        def tree(a, b): return f'{name}{a}' if b - a == 1 else f'(bif Nat.ble (Nat.succ i) (nat_lit {(a + b) // 2}) then {tree(a, (a + b) // 2)} else {tree((a + b) // 2, b)})'
        o.append(f'def {name}C (i : Nat) : List Nat := {tree(0, len(ch))}'); return '\n'.join(o) + '\n'
    head = lambda t: f'/-!\n# {t} (generated by tools/gen.py)\n-/\n\nnamespace Cluster8\n\n'
    files = {'DataF.lean': head('The formula clauses that the proof uses') + table('ds', descs, 32) + table('fc', fcs, 32) + '\nend Cluster8\n',
             'DataL.lean': head('The learned clauses') + table('lc', lcs, 32) + '\nend Cluster8\n',
             'DataH.lean': head('The hints') + table('hc', hcs, 16) + f'\n/-- The numbers of formula clauses and of steps. -/\ndef nF : Nat := {U_}\ndef nS : Nat := {S_}\n\nend Cluster8\n'}
    for f, t in files.items(): open(os.path.join(H_, f), 'w').write(t); print(f, len(t))
