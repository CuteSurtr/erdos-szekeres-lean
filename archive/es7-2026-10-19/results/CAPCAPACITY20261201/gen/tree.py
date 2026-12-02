#!/usr/bin/env python3
"""Case trees: run the C search on a sign problem, trim the logged derivations and print a Lean theorem for `HullGeo`."""
import sys, subprocess, os, itertools
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from emit import Lem, pt
DPLL = os.environ.get('DPLL', os.path.join(os.path.dirname(os.path.abspath(__file__)), 'dpll'))

def parse_tree(lines):
    pos = 0
    def facts():
        nonlocal pos
        out = []
        while True:
            w = lines[pos].split(); pos += 1
            if w[0] == 'F':
                tr = tuple(map(int, w[1:4]))
                if w[4] == 'D': r = ('D',)
                elif w[4] == 'T': r = ('T', tuple(map(int, w[5:8])))
                else: r = ('R',) + tuple(map(int, w[5:10]))
                out.append((tr, r))
            elif w[0] == 'E': return out, None
            elif w[0] in ('H', 'CT', 'CR'):
                c = (w[0],) + tuple(map(int, w[1:])); assert lines[pos].strip() == 'E'; pos += 1
                return out, c
            else: raise ValueError(lines[pos - 1])
    def leaf():
        nonlocal pos
        assert lines[pos].strip() == 'LEAF', lines[pos]; pos += 1
        return facts()
    def step():
        nonlocal pos
        assert lines[pos].strip() == 'STEP', lines[pos]; pos += 1
        f, c = facts(); assert c is None
        return f
    def node():
        nonlocal pos
        out = []
        while True:
            w = lines[pos].split()
            if w[0] in 'PM':
                pos += 1; tr = tuple(map(int, w[1:4])); lf = leaf(); st = step()
                out.append((w[0], tr, lf, st))
            elif w[0] == 'B':
                pos += 1; tr = tuple(map(int, w[1:4]))
                subs = []
                for _ in range(2):
                    if lines[pos].strip() == 'LEAF': subs.append(('L', leaf()))
                    else:
                        st = step(); subs.append(('N', st, node()))
                out.append(('B', tr, subs)); return out
            elif w[0] == 'OPEN': raise SystemExit('open node')
            else: raise ValueError(lines[pos])
    assert lines[pos].strip() == 'BASE'; pos += 1
    base, _ = facts()
    if lines[pos].strip() == 'LEAF': return base, [('L', leaf())]
    return base, node()

class Tree:
    def __init__(self, lem, name, doc, limit=40):
        self.l, self.C, self.name, self.doc, self.limit = lem, lem.C, name, doc, limit
        self.cnt = 0; self.usedh = set(); self.mems = set(); self.dis = set(); self.ncs = set(); self.leaves = 0
    def search(self, tmp):
        C = self.C
        trip = [C.D[s][0] for s in C.order if C.D[s][1][0] == 'base']
        with open(tmp + '.txt', 'w') as f:
            f.write(f'{C.n}\n' + ' '.join(str(C.rot[i]) for i in range(C.n)) + f'\n{C.O} {len(trip)}\n')
            for t in trip: f.write('%d %d %d\n' % t)
        o = subprocess.run([DPLL, tmp + '.txt', str(self.limit), tmp + '.tree'], capture_output=True, text=True).stdout
        print(self.name, o.strip().replace('\n', ' | '), flush=True)
        assert 'result 1' in o or 'closure heptagon' in o, o
        return open(tmp + '.tree').read().split('\n')
    # ---- points
    def P(self, i): return pt(self.C.names[i])
    def T(self, tr): return ' '.join(self.P(i) for i in tr)
    def mem(self, i):
        o, t = self.C.names[i]; self.mems.add(o)
        return [f'm{o}', f'(G.memR m{o})', f'(G.memR (G.memR m{o}))'][t]
    def ne(self, i, j):
        (o, s), (p, t) = self.C.names[i], self.C.names[j]
        if o == p:
            self.ncs.add(o)
            a, b = (s, t) if s < t else (t, s)
            r = f'(rne{a}{b} n{o})'
            return r if s < t else f'(Ne.symm {r})'
        orbs = self.C.orbits
        if orbs.index(o) < orbs.index(p):
            self.dis.add((o, p)); return f'(Dis.n{s}{t} dis{o}{p})'
        self.dis.add((p, o)); return f'(Ne.symm (Dis.n{t}{s} dis{p}{o}))'
    def gp(self, tr):
        i, j, k = tr
        return f'G.gp {self.mem(i)} {self.mem(j)} {self.mem(k)} {self.ne(i, j)} {self.ne(i, k)} {self.ne(j, k)}'
    # ---- signs
    @staticmethod
    def key(tr): return tuple(sorted(tr))
    def sg(self, env, tr):
        k = self.key(tr)
        if k not in env: return None
        st = env[k][0]
        return 1 if tr in (st, (st[1], st[2], st[0]), (st[2], st[0], st[1])) else -1
    def term(self, env, need):
        st, nm = env[self.key(need)][:2]
        if st == need: return nm
        if (st[1], st[2], st[0]) == need: return f'(G.c {nm})'
        if (st[2], st[0], st[1]) == need: return f'(G.d {nm})'
        raise ValueError((st, need))
    def gpstep(self, env, rel, target):
        """labelled step proving the target pair from the relation; returns (conclusion triple, term builder, deps)"""
        x, pts = rel[0], rel[1:]
        def sx(i, j): return self.sg(env, (x, pts[i], pts[j]))
        cands = []
        if target is not None:
            a, b = [pts.index(v) for v in target if v != x]
            cands = [(a, b)]
        else: cands = list(itertools.combinations(range(4), 2))
        for a, b in cands:
            oth = [m for m in range(4) if m not in (a, b)]
            for p, r in ((a, b), (b, a)):
                for q, s in (tuple(oth), tuple(oth[::-1])):
                    prs = [(p, q), (r, s), (p, s), (q, r)]
                    if all(sx(*u) == 1 for u in prs) and sx(q, s) is not None:
                        # (p r)(q s) > 0 : the target pair is p, r
                        if sx(q, s) == 1:
                            if target is None and sx(p, r) != -1: continue
                            return (x, pts[p], pts[r]), 'G.gpp', [(x, pts[i], pts[j]) for i, j in prs + [(q, s)]]
                        if target is None and sx(r, p) != -1: continue
                        return (x, pts[r], pts[p]), 'G.gpn', [(x, pts[i], pts[j]) for i, j in prs + [(s, q)]]
                    # target pair in the role q, s : (q,s) := (p, r), (p, r) := (q, s)
                    prs = [(q, p), (s, r), (q, r), (p, s)]
                    if all(sx(*u) == 1 for u in prs) and sx(q, s) is not None:
                        if sx(q, s) == 1:
                            if target is None and sx(p, r) != -1: continue
                            return (x, pts[p], pts[r]), 'G.gpq', [(x, pts[i], pts[j]) for i, j in prs + [(q, s)]]
                        if target is None and sx(r, p) != -1: continue
                        return (x, pts[r], pts[p]), 'G.gpm', [(x, pts[i], pts[j]) for i, j in prs + [(s, q)]]
        raise ValueError(('gpstep', rel, target))
    # ---- derivations of a block of facts: list of (triple, reason) ; env is extended
    def block(self, facts, env, dec=None):
        """returns list of entries (key, oriented, name, text or None, deps) and the new env"""
        env = dict(env); ents = []
        for tr, r in facts:
            k = self.key(tr)
            if r[0] == 'D':
                assert dec is not None, 'unexpected decision'
                ents.append((k, tr, dec, None, [])); env[k] = (tr, dec); continue
            nm = f'f{self.cnt}'; self.cnt += 1
            if r[0] == 'T':
                st, sn = env[self.key(r[1])][:2]
                es = []
                for i in st:
                    o, t = self.C.names[i]
                    es.append('G.RO.symm' if o == 'O' else (f'(G.cube {o}).symm' if t == 2 else 'rfl'))
                con = tuple(self.C.rot[i] for i in st)
                text = (con, f'G.rotP {es[0]} {es[1]} {es[2]} {{0}}', [st])
            else:
                con, fn, deps = self.gpstep(env, r[1:], tr)
                text = (con, fn + ' ' + ' '.join('{%d}' % q for q in range(5)), deps)
            con = text[0]
            assert self.key(con) == k and self.sg({k: (tr, '')}, con) == 1, (con, tr, r)
            ents.append((k, con, nm, text, [self.key(d) for d in text[2]])); env[k] = (con, nm)
        return ents, env
    def emit_block(self, ents, env, needs, ind):
        """needs: set of keys needed later; returns lines and the external needs"""
        own = {e[0]: e for e in ents}; need = set(needs); lines = []
        for k, con, nm, text, deps in reversed(ents):
            if k not in need: continue
            need.discard(k)
            if text is None: need.add(('dec', k)); continue
            need.update(deps)
            args = [self.term(env, d) for d in text[2]]
            lines.append(' ' * ind + f'have {nm} : G.Pos {self.T(con)} := ' + text[1].format(*args))
        lines.reverse()
        return lines, need
    def conflict(self, c, env):
        """lines (without indent) closing the goal False and needed keys"""
        if c[0] == 'H':
            hv = list(c[1:])
            # order counterclockwise as given
            trips = list(itertools.combinations(hv, 3))
            for t in trips: assert self.sg(env, t) == 1, (t, self.sg(env, t))
            needs = {self.key(t) for t in trips}
            args = [self.term(env, t) for t in trips]
            txt = ['exact G.no7 ' + ' '.join(self.mem(i) for i in hv), '  ⟨' + ', '.join(args) + '⟩']
            return txt, needs
        if c[0] == 'CT':
            st, sn = env[self.key(c[1:])][:2]
            es = []
            for i in st:
                o, t = self.C.names[i]
                es.append('G.RO.symm' if o == 'O' else (f'(G.cube {o}).symm' if t == 2 else 'rfl'))
            con = tuple(self.C.rot[i] for i in st)
            txt = [f'have fx : G.Pos {self.T(con)} := G.rotP {es[0]} {es[1]} {es[2]} {sn}']
            op = (con[0], con[2], con[1])
            txt.append(f'exact G.absurd fx {self.term(env, op)}')
            return txt, {self.key(st), self.key(op)}
        con, fn, deps = self.gpstep(env, c[1:], None)
        txt = [f'have fx : G.Pos {self.T(con)} := {fn} ' + ' '.join(self.term(env, d) for d in deps)]
        op = (con[0], con[2], con[1])
        txt.append(f'exact G.absurd fx {self.term(env, op)}')
        return txt, {self.key(d) for d in deps} | {self.key(op)}
    def leaf(self, lf, env, dec, ind):
        self.leaves += 1
        facts, c = lf
        ents, env2 = self.block(facts, env, dec)
        txt, needs = self.conflict(c, env2)
        lines, need = self.emit_block(ents, env2, needs, ind)
        return lines + [' ' * ind + t for t in txt], {k for k in need if k[0] != 'dec'}
    def node(self, steps, env, ind):
        st = steps[0]
        sp = ' ' * ind
        if st[0] == 'L':
            return self.leaf(st[1], env, None, ind)
        if st[0] in 'PM':
            _, tr, lf, sfacts = st
            good = tr if st[0] == 'P' else (tr[0], tr[2], tr[1])
            dn = f'g{self.cnt}'; self.cnt += 1
            ents, env2 = self.block(sfacts, env, dn)
            # the decision is stated with the orientation of the general position alternative
            k = self.key(tr); env2[k] = (good, dn); ents[0] = (k, good, dn, None, [])
            rest, rneeds = self.node(steps[1:], env2, ind)
            slines, need = self.emit_block(ents, env2, rneeds, ind)
            if not any(q[0] == 'dec' for q in need):
                return slines + rest, need       # step not used (its facts are not needed)
            need = {q for q in need if q[0] != 'dec'}
            bad = (tr[0], tr[2], tr[1]) if st[0] == 'P' else tr
            lfl, lneeds = self.leaf_with(lf, env, bad, 'h', ind + 4)
            out = [sp + f'have {dn} : G.Pos {self.T(good)} := by', sp + f'  rcases {self.gp(tr)} with h | h']
            if st[0] == 'P': out += [sp + '  · exact h', sp + '  · exfalso'] + lfl
            else: out += [sp + '  · exfalso'] + lfl + [sp + '  · exact h']
            return out + slines + rest, need | lneeds
        _, tr, subs = st
        out = [sp + f'rcases {self.gp(tr)} with h | h']
        needs = set()
        for idx, sub in enumerate(subs):
            o = tr if idx == 0 else (tr[0], tr[2], tr[1])
            hn = f'h{self.cnt}'; self.cnt += 1
            if sub[0] == 'L':
                l, n_ = self.leaf_with(sub[1], env, o, 'h', ind + 2)
                out += [sp + '· ' + l[0].strip()] + l[1:]
            else:
                ents, env2 = self.block(sub[1], env, hn)
                k = self.key(tr); env2[k] = (o, hn); ents[0] = (k, o, hn, None, [])
                rest, rneeds = self.node(sub[2], env2, ind + 2)
                slines, need = self.emit_block(ents, env2, rneeds, ind + 2)
                n_ = {q for q in need if q[0] != 'dec'}
                out += [sp + f'· have {hn} := h'] + slines + rest
            needs |= n_
        return out, needs
    def leaf_with(self, lf, env, orient, dec, ind):
        facts, c = lf
        self.leaves += 1
        ents, env2 = self.block(facts, env, dec)
        k = self.key(orient); env2[k] = (orient, dec); ents[0] = (k, orient, dec, None, [])
        txt, needs = self.conflict(c, env2)
        lines, need = self.emit_block(ents, env2, needs, ind)
        need = {q for q in need if q[0] != 'dec'}
        return lines + [' ' * ind + t for t in txt], need
    def lean(self, tmp):
        base, nd = parse_tree(self.search(tmp))
        C = self.C
        env = {}
        ents = []
        for tr, r in base:
            k = self.key(tr)
            if r[0] == 'D':
                why = C.D[k][1][1]; st = C.D[k][0]
                env[k] = (st, why); ents.append((k, st, why, None, []))
            else:
                e, env = self.block([(tr, r)], env); ents += e
        body, needs = self.node(nd, env, 2)
        lines, need = self.emit_block(ents, env, needs, 2)
        for q in need:
            if q[0] == 'dec': self.usedh.add(env[q[1]][1].split('.')[0])
        rest = {q for q in need if q[0] != 'dec'}
        assert not rest, rest
        l = self.l
        hs = [h for h in l.hyps if h in self.usedh or (len(h) == 2 and h[0] == 'n' and h[1] in self.ncs)]
        self.hs = hs
        orbs = C.orbits
        mems = [o for o in orbs if o in self.mems]; self.memso = mems
        diss = [d for d in itertools.combinations(orbs, 2) if d in self.dis]; self.disl = diss
        sig = f'/-- {self.doc} Case tree with {self.leaves} leaves. -/\ntheorem {self.name} (G : HullGeo Pt) {{{" ".join(orbs)} : Pt}}\n    ' + ' '.join(f'(m{o} : G.mem {o})' for o in mems)
        sig += '\n    ' + ' '.join(f'(dis{o}{p} : Dis G.toGeo {o} {p})' for o, p in diss)
        for h in hs:
            ty = l.hn[h][0]
            for kw in ('Hx', 'Ccap', 'Dcap', 'Sup', 'Tri'): ty = ty.replace(f'{kw} G ', f'{kw} G.toGeo ')
            sig += f'\n    ({h} : {ty})'
        return sig + ' : False := by\n' + '\n'.join(lines + body) + '\n'
