#!/usr/bin/env python3
"""Clause proofs: a sign problem is refuted by unit-propagation steps (clauses of the Grassmann-Pluecker relations and of the
absence of heptagons, found lazily with a solver), and the steps are printed as explicit Lean terms. The solver is not trusted."""
import sys, os, itertools, random, subprocess
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from tree import Tree, parse_tree, DPLL
from emit import Lem, pt
import cegar

def lrat(nv, cls, fn, opts):
    with open(fn + '.cnf', 'w') as f:
        f.write(f'p cnf {nv} {len(cls)}\n')
        for c in cls: f.write(' '.join(map(str, c)) + ' 0\n')
    r = subprocess.run([cegar.CAD, '-q', *opts, fn + '.cnf', fn + '.lrat', '--lrat', '--binary=false'], capture_output=True, text=True)
    if r.returncode != 20: return None
    m = len(cls); steps = {}; order = []; rat = False
    for l in open(fn + '.lrat'):
        w = l.split()
        if w[1] == 'd': continue
        i = int(w[0]); z = list(map(int, w[1:])); k = z.index(0)
        steps[i] = (tuple(z[:k]), tuple(z[k + 1:-1])); order.append(i)
        if any(h < 0 for h in steps[i][1]): rat = True
    if rat: return None
    empty = [i for i in order if not steps[i][0]][0]
    need, st = set(), [empty]
    while st:
        i = st.pop()
        if i in need: continue
        need.add(i)
        if i in steps: st += steps[i][1]
    return steps, [i for i in order if i in need], [i for i in need if i <= m]

class Rup(Tree):
    def refute(self, tmp, tries=15):
        self.search_base(tmp)
        self.Pb = P = cegar.Prob(tmp)
        G = P.gp_clauses(); H = {}; nv = len(P.rep); it = 0
        while True:
            it += 1
            val = cegar.solve(nv, list(G) + list(H), tmp + '.cnf')
            if val is None: break
            for v in range(1, nv + 1): val.setdefault(v, True)
            hs = P.hept_from(val)
            assert hs, 'model without heptagon'
            for h in hs:
                c = P.hept_clause(h)
                if c is not None and c not in H: H[c] = h
        cls = list(G) + list(H)
        kind = [G[c] if c in G else ('H',) + H[c] for c in cls]
        cur = list(range(len(cls))); bst = None
        for k in range(tries):
            random.seed(k); sel = cur[:]
            if k: random.shuffle(sel)
            for opts in (('--plain',), ()):
                r = lrat(nv, [sorted(cls[i]) for i in sel], tmp + '.t', list(opts) + [f'--seed={k}'])
                if r is None: continue
                steps, used, core = r
                hints = sum(len(steps[i][1]) for i in used)
                if bst is None or hints < bst[0]: bst = (hints, steps, used, sel)
            cur = [bst[3][i - 1] for i in sorted({h for j in bst[2] for h in bst[1][j][1] if h <= len(bst[3])})] if bst else cur
        hints, steps, used, sel = bst
        self.cl = {}
        for i in range(len(sel)): self.cl[i + 1] = (tuple(sorted(cls[sel[i]])), kind[sel[i]])
        self.steps, self.used = steps, used
        print(self.name, 'learned', len(used), 'hints', hints, 'gp clauses', len(G), 'heptagon clauses', len(H), flush=True)
    def search_base(self, tmp):
        C = self.C
        trip = [C.D[s][0] for s in C.order if C.D[s][1][0] == 'base']
        with open(tmp + '.txt', 'w') as f:
            f.write(f'{C.n}\n' + ' '.join(str(C.rot[i]) for i in range(C.n)) + f'\n{C.O} {len(trip)}\n')
            for t in trip: f.write('%d %d %d\n' % t)
        subprocess.run([DPLL, tmp + '.txt', '0.0001', tmp + '.base'], capture_output=True, text=True)
        lines = open(tmp + '.base').read().split('\n')
        # only the base block
        k = lines.index('E'); self.base, _ = parse_base(lines[:k + 1])
    # literals
    def lit_fact(self, l):
        """oriented representative triple of the true literal l"""
        t = self.Pb.rep[abs(l) - 1]
        return t if l > 0 else (t[0], t[2], t[1])
    def have_triple(self, t, env, asg, lines, ind):
        """make the sign of the sorted triple t available in env"""
        k = self.key(t)
        if k in env:
            if k in self.benv and env[k] is self.benv[k]: self.bneed.add(k)
            return
        v, _ = self.Pb.cls[k]
        anchor = asg[v]           # (oriented triple, name)
        cur, nm = anchor
        for _ in range(3):
            if self.key(cur) == k: break
            nx = tuple(self.C.rot[i] for i in cur)
            kn = self.key(nx)
            if kn in env: cur, nm = env[kn][0], env[kn][1]; continue
            es = []
            for i in cur:
                o, tt = self.C.names[i]
                es.append('G.RO.symm' if o == 'O' else (f'(G.cube {o}).symm' if tt == 2 else 'rfl'))
            n2 = f'r{self.cnt}'; self.cnt += 1
            lines.append(' ' * ind + f'have {n2} : G.Pos {self.T(nx)} := G.rotP {es[0]} {es[1]} {es[2]} {nm}')
            env[kn] = (nx, n2); cur, nm = nx, n2
        assert self.key(cur) == k, (t, anchor)
    def set_lit(self, l, name, env, asg):
        f = self.lit_fact(l); asg[abs(l)] = (f, name); env[self.key(f)] = (f, name)
    def rel_triples(self, kd):
        x, p = kd[1], kd[2:]
        return [(x, p[i], p[j]) for i, j in itertools.combinations(range(4), 2)]
    def clause_of(self, i): return self.steps[i][0] if i in self.steps else self.cl[i][0]
    def call(self, i, env, asg, lines, ind):
        """lines proving False from clause i all of whose literals are false"""
        if i in self.steps:
            args = []
            self.lused.add(i)
            for l in self.lorder[i]:
                f = self.lit_fact(-l)
                self.have_triple(f, env, asg, lines, ind); args.append(self.term(env, f))
            return f'l{i} ' + ' '.join(args) if args else f'l{i}'
        kd = self.cl[i][1]
        if kd[0] == 'G':
            for t in self.rel_triples(kd): self.have_triple(t, env, asg, lines, ind)
            con, fn, deps = self.gpstep(env, kd[1:], None)
            op = (con[0], con[2], con[1])
            return f'G.absurd ({fn} ' + ' '.join(self.term(env, d) for d in deps) + f') {self.term(env, op)}'
        hv = list(kd[1:])
        trips = list(itertools.combinations(hv, 3))
        for t in trips: self.have_triple(t, env, asg, lines, ind)
        for t in trips: assert self.sg(env, t) == 1
        return 'G.no7 ' + ' '.join(self.mem(q) for q in hv) + ' ⟨' + ', '.join(self.term(env, t) for t in trips) + '⟩'
    def rup(self, i, ind):
        """lines for the body of learned clause i"""
        lits, hints = self.steps[i]
        env = dict(self.benv); asg = {}; lines = []
        sp = ' ' * ind
        for n, l in enumerate(self.lorder[i]): self.set_lit(-l, f'x{n}', env, asg)
        for hi, h in enumerate(hints):
            c = self.clause_of(h)
            un = [l for l in c if abs(l) not in asg]
            for l in c:
                if abs(l) in asg: assert self.true(l, asg) is False, (i, h, c)
            if hi == len(hints) - 1:
                assert not un
                t = self.call(h, env, asg, lines, ind)
                lines.append(sp + f'exact {t}')
                return lines
            assert len(un) == 1, (i, h, c, un)
            u = un[0]; nm = f'u{self.cnt}'; self.cnt += 1
            kd = None if h in self.steps else self.cl[h][1]
            if kd is not None and kd[0] == 'G':
                unk = [t for t in self.rel_triples(kd) if self.key(t) not in self.benv and self.Pb.cls[self.key(t)][0] == abs(u)]
                if len(unk) == 1:
                    for t in self.rel_triples(kd):
                        if t != unk[0]: self.have_triple(t, env, asg, lines, ind)
                    con, fn, deps = self.gpstep(env, kd[1:], unk[0])
                    lines.append(sp + f'have {nm} : G.Pos {self.T(con)} := {fn} ' + ' '.join(self.term(env, d) for d in deps))
                    asg[abs(u)] = (con, nm); env[self.key(con)] = (con, nm)
                    assert self.true(u, asg) is True
                    continue
            # case distinction on the representative
            rep = self.Pb.rep[abs(u) - 1]; good = self.lit_fact(u); bad = self.lit_fact(-u)
            e2, a2, l2 = dict(env), dict(asg), []
            self.set_lit(-u, 'h', e2, a2)
            t = self.call(h, e2, a2, l2, ind + 4)
            lines.append(sp + f'have {nm} : G.Pos {self.T(good)} := by')
            lines.append(sp + f'  rcases {self.gp(rep)} with h | h')
            badb = [sp + '  · exfalso'] + l2 + [sp + f'    exact {t}']
            lines += ([sp + '  · exact h'] + badb) if u > 0 else (badb + [sp + '  · exact h'])
            self.set_lit(u, nm, env, asg)
        raise AssertionError
    def true(self, l, asg):
        con, _ = asg[abs(l)]
        v, sg = self.Pb.cls[self.key(con)]
        val = sg * cegar.par(*con)       # value of the class variable implied by the oriented fact
        return (val > 0) == (l > 0)
    def lean_rup(self):
        C = self.C
        env, ents = {}, []
        for tr, r in self.base:
            k = self.key(tr)
            if r[0] == 'D':
                why = C.D[k][1][1]; st = C.D[k][0]
                env[k] = (st, why); ents.append((k, st, why, None, []))
            else:
                e, env = self.block([(tr, r)], env); ents += e
        truth = env
        self.benv = {k: (v[0], f'b{n}') for n, (k, v) in enumerate(sorted(env.items()))}
        self.lorder = {i: tuple(sorted(self.steps[i][0], key=abs)) for i in self.used}
        orbs = C.orbits
        thms, body = [], []
        imp = ' '.join(f'({o} := {o})' for o in orbs)
        allb, allm, alld, alln = set(), set(), set(), set()
        for i in self.used:
            self.bneed, self.mems, self.dis, self.ncs, self.lused = set(), set(), set(), set(), set()
            bl = self.rup(i, 2)
            mm = [o for o in orbs if o in self.mems]
            dd = [d for d in itertools.combinations(orbs, 2) if d in self.dis]
            nn = [o for o in orbs if o in self.ncs]
            bb = sorted(self.bneed); ll = sorted(self.lused)
            fty = lambda q: ' → '.join('G.Pos ' + self.T(self.lit_fact(-l)) for l in self.lorder[q]) + ' → False'
            h = f'theorem {self.name}_{i} (G : HullGeo Pt) {{{" ".join(orbs)} : Pt}}\n    '
            h += ' '.join([f'(m{o} : G.mem {o})' for o in mm] + [f'(dis{o}{p} : Dis G.toGeo {o} {p})' for o, p in dd] + [f'(n{o} : G.Pos G.O {o} (G.R {o}))' for o in nn])
            for k in bb: h += f'\n    ({self.benv[k][1]} : G.Pos {self.T(self.benv[k][0])})'
            for q in ll: h += f'\n    (l{q} : {fty(q)})'
            for n, l in enumerate(self.lorder[i]): h += f'\n    (x{n} : G.Pos {self.T(self.lit_fact(-l))})'
            thms.append(h + ' : False := by\n' + '\n'.join(bl) + '\n')
            args = [f'm{o}' for o in mm] + [f'dis{o}{p}' for o, p in dd] + [f'n{o}' for o in nn] + [truth[k][1] for k in bb] + [f'l{q}' for q in ll]
            if self.lorder[i]: body.append(f'  have l{i} : {fty(i)} :=\n    {self.name}_{i} G ' + imp + ' ' + ' '.join(args))
            else: body.append(f'  exact {self.name}_{i} G ' + imp + ' ' + ' '.join(args))
            allb |= self.bneed; allm |= self.mems; alld |= self.dis; alln |= self.ncs
        self.mems, self.dis, self.ncs, self.bneed = allm, alld, alln, allb
        env = truth
        lines, need = self.emit_block(ents, env, self.bneed, 2)
        for q in need:
            if q[0] == 'dec': self.usedh.add(env[q[1]][1].split('.')[0])
        assert not {q for q in need if q[0] != 'dec'}
        l = self.l
        hs = [h for h in l.hyps if h in self.usedh or (len(h) == 2 and h[0] == 'n' and h[1] in self.ncs)]
        self.hs = hs
        orbs = C.orbits
        self.memso = [o for o in orbs if o in self.mems]
        self.disl = [d for d in itertools.combinations(orbs, 2) if d in self.dis]
        sig = f'/-- {self.doc} Clause proof with {len(self.used)} steps. -/\ntheorem {self.name} (G : HullGeo Pt) {{{" ".join(orbs)} : Pt}}\n    ' + ' '.join(f'(m{o} : G.mem {o})' for o in self.memso)
        sig += '\n    ' + ' '.join(f'(dis{o}{p} : Dis G.toGeo {o} {p})' for o, p in self.disl)
        for h in hs:
            ty = l.hn[h][0]
            for kw in ('Hx', 'Ccap', 'Dcap', 'Sup', 'Tri'): ty = ty.replace(f'{kw} G ', f'{kw} G.toGeo ')
            sig += f'\n    ({h} : {ty})'
        return '\n'.join(thms) + '\n' + sig + ' : False := by\n' + '\n'.join(lines + body) + '\n'

def parse_base(lines):
    out = []
    for l in lines[1:]:
        w = l.split()
        if w[0] == 'E': break
        tr = tuple(map(int, w[1:4]))
        if w[4] == 'D': r = ('D',)
        elif w[4] == 'T': r = ('T', tuple(map(int, w[5:8])))
        else: r = ('R',) + tuple(map(int, w[5:10]))
        out.append((tr, r))
    return out, None
