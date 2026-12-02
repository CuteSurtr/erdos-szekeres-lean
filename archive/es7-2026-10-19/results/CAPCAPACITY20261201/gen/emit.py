#!/usr/bin/env python3
"""Writes CapSigns.lean (explicit sign derivations) and CapPatterns.lean (the polygon exclusions in terms of the two orders)."""
import sys, itertools
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from engine import Closure

def pt(n):
    o, t = n
    if o == 'O': return 'G.O'
    return [o, f'(G.R {o})', f'(G.R (G.R {o}))'][t]

class Lem:
    """one sign lemma: hypothesis packages, closure, conclusion"""
    def __init__(self, name, orbits, doc=''):
        self.name, self.doc = name, doc
        self.C = Closure(orbits)
        self.hyps = []      # (hname, lean type, main-level term)
        self.hn = {}
    def pack(self, hname, typ, term):
        if hname in self.hn: return False
        self.hn[hname] = (typ, term); self.hyps.append(hname); return True
    def nc(self, o):
        h = f'n{o}'
        if self.pack(h, f'G.Pos G.O {o} (G.R {o})', f'(K.npos {o})'): self.C.base('O', o + '0', o + '1', h)
    def hx(self, x, z, h, term='_'):
        if self.pack(h, f'Hx G {x} {z}', term): self.C.hx(x, z, h)
    def ccap(self, x, h, term='_'):
        if self.pack(h, f'Ccap G a b {x}', term): self.C.ccap('a', 'b', x, h)
    def dcap(self, x, h, term='_'):
        if self.pack(h, f'Dcap G a b {x}', term): self.C.dcap('a', 'b', x, h)
    def sup(self, x, z, y, h, term='_'):
        if self.pack(h, f'Sup G {x} {z} {y}', term): self.C.sup(x, z, y, h)
    def tri(self, x, y, h, term='_'):
        if self.pack(h, f'Tri G {x} {y}', term): self.C.tri(x, y, h)
    def posh(self, a, b, c, h, term='_'):
        if self.pack(h, f'G.Pos {self.ptn(a)} {self.ptn(b)} {self.ptn(c)}', term): self.C.base(a, b, c, h)
    def ptn(self, s): return pt(self.C.names[self.C.p(s)])
    def run(self): self.C.run()
    # ---- printing
    def term(self, tr, need):
        """Lean term for Pos of the cyclic rotation `need` of known fact"""
        s = tuple(sorted(need))
        stored = self.C.D[s][0]
        nm = self.fn[s]
        if stored == tuple(need): return nm
        if (stored[1], stored[2], stored[0]) == tuple(need): return f'(G.c {nm})'
        if (stored[2], stored[0], stored[1]) == tuple(need): return f'(G.d {nm})'
        raise ValueError((stored, need))
    def collect(self, targets):
        seen, out = set(), []
        def deps(s):
            trip, d = self.C.D[s]
            return self.deps_of(d)
        def visit(s):
            stack = [(s, iter(deps(s)))]
            if s in seen: return
            seen.add(s)
            while stack:
                cur, it = stack[-1]
                for x in it:
                    if x not in seen:
                        seen.add(x); stack.append((x, iter(deps(x)))); break
                else:
                    out.append(cur); stack.pop()
        for t in targets: visit(tuple(sorted(t)))
        return out
    @staticmethod
    def deps_of(d):
        if d[0] == 'base': return []
        if d[0] == 'rot': return [d[1]]
        _, x, p, q, r, s = d
        if d[0] == 'gp': prs = [(p, q), (r, s), (p, s), (q, r), (q, s)]
        else: prs = [(p, q), (r, s), (p, s), (q, r), (p, r)]
        return [tuple(sorted((x, i, j))) for i, j in prs]
    def deriv_term(self, trip, d):
        if d[0] == 'base': return d[1]
        if d[0] == 'rot':
            st = self.C.D[d[1]][0]
            es = []
            for i in st:
                o, t = self.C.names[i]
                if o == 'O': es.append('G.RO.symm')
                elif t == 2: es.append(f'(G.cube {o}).symm')
                else: es.append('rfl')
            return f'G.rotP {es[0]} {es[1]} {es[2]} {self.fn[d[1]]}'
        _, x, p, q, r, s = d
        if d[0] == 'gp':
            prs = [(p, q), (r, s), (p, s), (q, r), (q, s)]; fn = 'G.gpp'
        else:
            prs = [(p, q), (r, s), (p, s), (q, r), (p, r)]; fn = 'G.gpq'
        return fn + ' ' + ' '.join(self.term(None, (x, i, j)) for i, j in prs)
    def body(self, targets, extra=None):
        order = self.collect(targets)
        if extra is not None:
            for s in self.deps_of(extra[1]) + [tuple(sorted(extra[0]))]:
                for o in self.collect([s]):
                    if o not in order: order.append(o)
        self.fn = {}; lines = []; used = set(); n = 0
        for s in order:
            trip, d = self.C.D[s]
            if d[0] == 'base':
                self.fn[s] = d[1]; used.add(d[1].split('.')[0])
            else:
                self.fn[s] = f'f{n}'; n += 1
                t = ' '.join(pt(self.C.names[i]) for i in trip)
                lines.append(f'  have {self.fn[s]} : G.Pos {t} := {self.deriv_term(trip, d)}')
        if extra is not None:
            trip, d = extra
            t = ' '.join(pt(self.C.names[i]) for i in trip)
            if d[0] == 'base': used.add(d[1].split('.')[0])
            lines.append(f'  have fx : G.Pos {t} := {self.deriv_term(trip, d)}')
            s = tuple(sorted(trip)); stored = self.C.D[s][0]; nm = self.fn[s]
            # stored has the opposite orientation: trip=(x,y,z), need Pos x z y
            need = (trip[0], trip[2], trip[1])
            lines.append(f'  exact G.absurd fx {self.term(None, need)}')
        return lines, used
    def signature(self, used, points, concl):
        hs = [h for h in self.hyps if h in used]
        out = f'theorem {self.name} (G : Geo Pt)' + (f' {{{" ".join(points)} : Pt}}' if points else '')
        for h in hs: out += f'\n    ({h} : {self.hn[h][0]})'
        return out + f' :\n    {concl} := by', hs
    def emit_hept(self, hept):
        self.run()
        assert self.C.contradiction is None, self.name
        ids = [self.C.p(v) for v in hept]
        trips = list(itertools.combinations(ids, 3))
        for t in trips:
            assert self.C.sgn(*t) == 1, (self.name, [self.C.names[i] for i in t], self.C.sgn(*t))
        lines, used = self.body(trips)
        orbs = self.C.orbits
        concl = 'Hept G ' + ' '.join(pt(self.C.names[i]) for i in ids)
        sig, hs = self.signature(used, orbs, concl)
        self.mem_orbs = [o for o in orbs if any(v[:-1] == o for v in hept)]
        self.hept = hept
        args = [self.term(None, t) for t in trips]
        call = '  exact ⟨' + ', '.join(args) + '⟩'
        self.used = hs
        doc = f'/-- {self.doc} Heptagon: {", ".join(hept)}. -/\n' if self.doc else ''
        return doc + sig + '\n' + '\n'.join(lines) + ('\n' if lines else '') + call + '\n'
    def emit_false(self):
        self.run()
        assert self.C.contradiction is not None, self.name
        lines, used = self.body([], extra=self.C.contradiction)
        sig, hs = self.signature(used, self.C.orbits, 'False')
        self.used = hs
        doc = f'/-- {self.doc} -/\n' if self.doc else ''
        return doc + sig + '\n' + '\n'.join(lines) + '\n'
    def emit_facts(self, concl, targets, build):
        """conclusion `concl`, proved by `build(list of terms)`; targets = list of name triples"""
        self.run()
        assert self.C.contradiction is None, self.name
        ids = [tuple(self.C.p(v) for v in t) for t in targets]
        for t in ids: assert self.C.sgn(*t) == 1, (self.name, [self.C.names[i] for i in t], self.C.sgn(*t))
        lines, used = self.body(ids)
        sig, hs = self.signature(used, self.C.orbits, concl)
        self.used = hs
        terms = [self.term(None, t) for t in ids]
        doc = f'/-- {self.doc} -/\n' if self.doc else ''
        return doc + sig + '\n' + '\n'.join(lines) + ('\n' if lines else '') + '  exact ' + build(terms) + '\n'

HEAD = '''/-!
# Sign derivations (generated)

Every lemma below is a chain of three-term Grassmann-Pluecker steps (`gpp`, `gpq`) and rotations (`rotP`)
written out as explicit terms. The generator only searches; the kernel checks every step.
-/

'''

def hxT(x, z): return [('O', x, z), ]

def main(out):
    L = []
    # ---- Hx consequences
    l = Lem('hx_support', ['x', 'z'], 'All points of both orbits lie on or to the left of the edges of their hexagon.')
    l.nc('x'); l.nc('z'); l.hx('x', 'z', 'h')
    L.append(l.emit_facts('G.Pos x z (G.R z) ∧ G.Pos x z (G.R (G.R x)) ∧ G.Pos x z (G.R (G.R z)) ∧ G.Pos z (G.R x) (G.R (G.R x)) ∧ G.Pos z (G.R x) (G.R (G.R z))',
        [('x0','z0','z1'),('x0','z0','x2'),('x0','z0','z2'),('z0','x1','x2'),('z0','x1','z2')], lambda t: '⟨' + ', '.join(t) + '⟩'))
    l = Lem('hx_support0', ['x', 'z'], 'The centre is strictly inside the hexagon.')
    l.nc('x'); l.nc('z'); l.hx('x', 'z', 'h')
    # ---- cap facts
    def cap(kind, nm, concl, targets, doc):
        l = Lem(nm, ['a', 'b', 'x'], doc)
        l.nc('a'); l.nc('b'); l.hx('a', 'b', 'hab')
        (l.ccap if kind == 'C' else l.dcap)('x', 'hx')
        L.append(l.emit_facts(concl, targets, lambda t: '⟨' + ', '.join(t) + '⟩'))
        print(nm, l.used)
    cap('C', 'ccap_sector', 'G.Pos G.O a x ∧ G.Pos G.O x b', [('O','a0','x0'),('O','x0','b0')], 'Angular position of a point of the first cap.')
    cap('D', 'dcap_sector', 'G.Pos G.O b x ∧ G.Pos G.O x (G.R a)', [('O','b0','x0'),('O','x0','a1')], 'Angular position of a point of the second cap.')
    def cap2(kind, nm, concl, targets, doc):
        l = Lem(nm, ['a', 'b', 'x'], doc)
        l.nc('a'); l.nc('b'); l.nc('x'); l.hx('a', 'b', 'hab')
        (l.ccap if kind == 'C' else l.dcap)('x', 'hx')
        L.append(l.emit_facts(concl, targets, lambda t: '⟨' + ', '.join(t) + '⟩'))
        print(nm, l.used)
    H = lambda x, z, xs, zs: None
    def hxt(x0, z0, x1, z1): return [('O', x0, z0), ('O', z0, x1), (x0, z0, x1), (z0, x1, z1)]
    supt = [('a0','b0','x0'),('a0','b0','x1'),('a0','b0','x2'),('b0','a1','x0'),('b0','a1','x1'),('b0','a1','x2')]
    for kind, nm in (('C', 'ccap'), ('D', 'dcap')):
        cap2(kind, nm + '_hx_a', 'Hx G a x', hxt('a0','x0','a1','x1'), 'Pair hull with the first hull orbit.')
        cap2(kind, nm + '_sup', 'Sup G a b x', supt, 'The whole orbit lies strictly inside the outer hexagon.')
    cap2('C', 'ccap_hx_b', 'Hx G x b', hxt('x0','b0','x1','b1'), 'Pair hull with the second hull orbit.')
    cap2('C', 'ccap_hx_b2', 'Hx G b (G.R x)', hxt('b0','x1','b1','x2'), 'Pair hull with the second hull orbit, shifted.')
    cap2('D', 'dcap_hx_b', 'Hx G b x', hxt('b0','x0','b1','x1'), 'Pair hull with the second hull orbit.')
    # ---- sector lemmas (rank two)
    l = Lem('sector_trans', ['a', 'u', 'v', 'w'], 'Angular order in the sector of a is transitive.')
    l.nc('a')
    for o in 'uvw':
        l.posh('O', 'a0', o + '0', f'{o}1'); l.posh('O', o + '0', 'a1', f'{o}2')
    l.posh('O', 'u0', 'v0', 'huv'); l.posh('O', 'v0', 'w0', 'hvw')
    L.append(l.emit_facts('G.Pos G.O u w', [('O', 'u0', 'w0')], lambda t: t[0])); print('sector_trans', l.used)
    # ---- nine-gon
    l = Lem('nine', ['u', 'v', 'w'], 'Three orbits, none in the hull of the other two, give nine points in convex position.')
    for o in 'uvw': l.nc(o)
    for i, t in enumerate([('O','u0','v0'),('O','v0','w0'),('O','w0','u1'),('O','u0','w0'),('O','v0','u1'),('O','w0','v1'),('u0','v0','w0'),('v0','w0','u1'),('w0','u1','v1')]):
        l.posh(*t, f'h{i}')
    L.append(l.emit_hept(['u0','v0','w0','u1','v1','w1','u2'])); print('nine', l.used)
    # ---- bowtie
    l = Lem('bowtieC', ['a', 'b', 'x', 'y'], 'Hull-intersection lemma, x in the first cap.')
    for o in 'abxy': l.nc(o)
    l.hx('a', 'b', 'hab'); l.ccap('x', 'hx'); l.sup('a', 'x', 'y', 'h1'); l.sup('x', 'b', 'y', 'h2'); l.posh('x1', 'y0', 'x2', 'hr')
    L.append(l.emit_hept(['a0','x0','a1','x1','y0','x2','b2'])); print('bowtieC', l.used, l.mem_orbs)
    l = Lem('bowtieD', ['a', 'b', 'x', 'y'], 'Hull-intersection lemma, x in the second cap.')
    for o in 'abxy': l.nc(o)
    l.hx('a', 'b', 'hab'); l.dcap('x', 'hx'); l.sup('a', 'x', 'y', 'h1'); l.sup('b', 'x', 'y', 'h2'); l.posh('x1', 'y0', 'x2', 'hr')
    L.append(l.emit_hept(['b0','x0','b1','x1','y0','x2','a0'])); print('bowtieD', l.used, l.mem_orbs)
    # ---- angular order
    l = Lem('angC', ['a', 'b', 'x', 'y'], 'In the first cap the hull order agrees with the angular order.')
    for o in 'abxy': l.nc(o)
    l.hx('a', 'b', 'hab'); l.ccap('x', 'hx'); l.ccap('y', 'hy'); l.sup('a', 'y', 'x', 'h1'); l.sup('x', 'b', 'y', 'h2'); l.posh('O', 'y0', 'x0', 'ho')
    L.append(l.emit_false()); print('angC', l.used)
    l = Lem('angD', ['a', 'b', 'x', 'y'], 'In the second cap the hull order is opposite to the angular order.')
    for o in 'abxy': l.nc(o)
    l.hx('a', 'b', 'hab'); l.dcap('x', 'hx'); l.dcap('y', 'hy'); l.sup('a', 'y', 'x', 'h1'); l.sup('b', 'x', 'y', 'h2'); l.posh('O', 'x0', 'y0', 'ho')
    L.append(l.emit_false()); print('angD', l.used)
    # ---- ear lemma
    l = Lem('ear', ['a', 'b', 'x'], 'A point beyond the edge a, R a of the first triangle is on the inner side of the opposite edge of the second.')
    for o in 'abx': l.nc(o)
    l.hx('a', 'b', 'hab'); l.sup('a', 'b', 'x', 'hs'); l.posh('a0', 'x0', 'a1', 'hx')
    L.append(l.emit_facts('G.Pos (G.R b) (G.R (G.R b)) x', [('b1', 'b2', 'x0')], lambda t: t[0])); print('ear', l.used)
    # ---- the hull orbits are extreme
    for nm, kind, s in (('noaC', 'C', ('x', 'b', 'a')), ('noaD', 'D', ('b', 'x', 'a')), ('nobC', 'C', ('a', 'x', 'b')), ('nobD', 'D', ('a', 'x', 'b'))):
        l = Lem(nm, ['a', 'b', 'x'], 'A hull orbit is not inside the hull of the other hull orbit and an external orbit.')
        for o in 'abx': l.nc(o)
        l.hx('a', 'b', 'hab')
        (l.ccap if kind == 'C' else l.dcap)('x', 'hx')
        l.sup(*s, 'hs')
        L.append(l.emit_false()); print(nm, l.used)
    # ---- visibility and height
    for col in 'CD':
        cap_ = (lambda l, o: l.ccap(o, 'h' + o)) if col == 'C' else (lambda l, o: l.dcap(o, 'h' + o))
        sh = {'a': ('a', 0), 'b': ('b', 0)} if col == 'C' else {'a': ('b', 0), 'b': ('a', 1)}
        def mp(v):
            o, t = v[:-1], int(v[-1])
            if o in sh: return sh[o][0] + str((t + sh[o][1]) % 3)
            return v
        for sg in (1, -1):
            l = Lem(f'vis{"P" if sg == 1 else "M"}{col}', ['a', 'b', 'c', 'd'], 'Visibility of a nested pair in one cap.')
            for o in 'abcd': l.nc(o)
            l.hx('a', 'b', 'hab'); cap_(l, 'c'); cap_(l, 'd'); l.tri('c', 'd', 'ht')
            if sg == 1:
                l.posh('c0', 'd0', 'd1', 'hv'); hept = ['a0','b0','a1','c1','d1','d2','b2']
            else:
                l.posh('c0', 'd2', 'd0', 'hv'); hept = ['a0','b0','a1','d1','d2','c2','b2']
            L.append(l.emit_hept([mp(v) for v in hept])); print(l.name, l.used, l.mem_orbs)
        for sg in (1, -1):
            l = Lem(f'height{"P" if sg == 1 else "M"}{col}', ['a', 'b', 'c', 'd', 'e'], 'Three nested orbits in one cap.')
            for o in 'abcde': l.nc(o)
            l.hx('a', 'b', 'hab')
            for o in 'cde': cap_(l, o)
            l.tri('c', 'd', 'tcd'); l.tri('d', 'e', 'tde'); l.tri('c', 'e', 'tce')
            for p, q in (('c','d'),('c','e'),('d','e')):
                l.posh(p+'0', q+'1', q+'0', f'v{p}{q}1'); l.posh(p+'0', q+'0', q+'2', f'v{p}{q}2')
            if sg == 1:
                l.posh('c0', 'd0', 'e0', 'hs'); hept = ['a0','c0','d0','e0','e2','c2','b2']
            else:
                l.posh('c0', 'e0', 'd0', 'hs'); hept = ['a0','c0','e0','e2','d2','c2','b2']
            L.append(l.emit_hept([mp(v) for v in hept])); print(l.name, l.used, l.mem_orbs)
    # ---- insertion patterns
    W = []
    def pattern(name, doc, seqs, colors, tris, hept, inherit):
        """seqs: list of strings (each a chain in hull order); colors: orbit -> 'C'/'D'; tris: list (parent, child); inherit: list (child, parent)"""
        orbs = ['a', 'b'] + [o for o in colors]
        l = Lem('sg_' + name, orbs, doc)
        for o in orbs: l.nc(o)
        l.hx('a', 'b', 'hab', 'K.hab')
        for o in colors:
            (l.ccap if colors[o] == 'C' else l.dcap)(o, 'c' + o, f'h{o}.2')
        def ang(x, y):  # x before y angularly, for x < y in hull order
            return colors[x] == 'C'
        def E(o): return f'(K.ext{colors[o]} h{o})'
        def otm(x, z):
            # term for angular order of x,z (x < z in hull order)
            return {'CC': f'(K.angCC h{x} h{z} p{x}{z})', 'CD': f'(K.angCD h{x} h{z})', 'DC': f'(K.angCD h{z} h{x})', 'DD': f'(K.angDD h{x} h{z} p{x}{z})'}[colors[x] + colors[z]]
        pairs = []
        for seq in seqs:
            for i in range(len(seq)):
                for j in range(i + 1, len(seq)):
                    x, z = seq[i], seq[j]
                    if (x, z) not in pairs: pairs.append((x, z))
                    l.sup('a', z, x, f'l{x}{z}', f'(K.sup_l {E(x)} {E(z)} p{x}{z})')
                    if colors[x] == 'C': l.sup(x, 'b', z, f'r{x}{z}', f'(K.sup_rC h{x} {E(z)} p{x}{z})')
                    else: l.sup('b', x, z, f'r{x}{z}', f'(K.sup_rD h{x} {E(z)} p{x}{z})')
                    if ang(x, z): l.hx(x, z, f'q{x}{z}', f'(K.hxp {E(x)} {E(z)} p{x}{z} {otm(x, z)})')
                    else: l.hx(z, x, f'q{x}{z}', f'(K.hxp\' {E(x)} {E(z)} p{x}{z} {otm(x, z)})')
                    for k in range(j + 1, len(seq)):
                        y = seq[k]
                        # z between x and y
                        if ang(x, y): l.sup(x, y, z, f'b{x}{z}{y}', f'(K.btw {E(x)} {E(z)} {E(y)} p{x}{z} p{z}{y} {otm(x, y)})')
                        else: l.sup(y, x, z, f'b{x}{z}{y}', f'(K.btw\' {E(x)} {E(z)} {E(y)} p{x}{z} p{z}{y} {otm(x, y)})')
        for p, c in tris: l.tri(p, c, f't{p}{c}', f'(K.tri {E(c)} {E(p)} s{c}{p})')
        L.append(l.emit_hept(hept))
        print(name, len(l.used), 'packages', l.mem_orbs, flush=True)
        # wrapper
        seq0 = seqs[0]
        w = f'theorem {name} (K : Config G a b) {{{" ".join(colors)} : Pt}}'
        for o in colors: w += f'\n    (h{o} : In{colors[o]} G a b {o})'
        hyp = []
        for i in range(len(seq0) - 1): hyp.append((seq0[i], seq0[i+1]))
        for x, z in hyp: w += f'\n    (p{x}{z} : Prec G a b {x} {z})'
        for p, c in tris: w += f'\n    (s{c}{p} : Sub G {c} {p})'
        w += ' : False := by\n'
        have = set(hyp)
        # transitive closure on seq0
        for d in range(2, len(seq0)):
            for i in range(len(seq0) - d):
                x, m, z = seq0[i], seq0[i + 1], seq0[i + d]
                w += f'  have p{x}{z} := K.prec_trans {E(x)} {E(m)} {E(z)} p{x}{m} p{m}{z}\n'; have.add((x, z))
        # inherited relations
        for c, p in inherit:
            for x, z in pairs:
                if (x, z) in have: continue
                if x == c and colors[z] != colors[c] and (p, z) in have:
                    w += f'  have p{c}{z} := K.inherit_l{colors[c]}{colors[z]} h{c} h{p} h{z} s{c}{p} p{p}{z}\n'; have.add((x, z))
                elif z == c and colors[x] != colors[c] and (x, p) in have:
                    w += f'  have p{x}{c} := K.inherit_r{colors[c]}{colors[x]} h{c} h{p} h{x} s{c}{p} p{x}{p}\n'; have.add((x, z))
        rest = [q for q in pairs if q not in have]
        # remaining pairs by transitivity through the opposite orbit
        for x, z in rest:
            for m in colors:
                if (x, m) in have and (m, z) in have:
                    w += f'  have p{x}{z} := K.prec_trans {E(x)} {E(m)} {E(z)} p{x}{m} p{m}{z}\n'; have.add((x, z)); break
            else: raise SystemExit(f'{name}: no derivation for {x}{z}')
        def mt(h):
            if h.startswith('n') and len(h) == 2:
                o = h[1]
                return {'a': 'K.na', 'b': 'K.nb'}[o] if o in 'ab' else f'(K.next {E(o)})'
            return l.hn[h][1]
        def mem(v):
            o, t = v[:-1], int(v[-1])
            m = {'a': 'K.ha', 'b': 'K.hb'}.get(o, f'h{o}.1')
            return [m, f'(G.memR {m})', f'(G.memR (G.memR {m}))'][t]
        w += f'  exact G.no7 ' + ' '.join(mem(v) for v in hept) + f'\n    (sg_{name} G.toGeo ' + ' '.join(mt(h) for h in l.used) + ')\n'
        # unused have removal is not needed
        W.append(w)
    def swap_pattern(name, doc, seqs, colors, tris, hept, inherit):
        pattern(name, doc, seqs, colors, tris, hept, inherit)
        sc = {o: ('D' if c == 'C' else 'C') for o, c in colors.items()}
        def mp(v):
            o, t = v[:-1], int(v[-1])
            if o == 'a': return f'b{t}'
            if o == 'b': return f'a{(t + 1) % 3}'
            if colors[o] == 'C': return v
            return f'{o}{(t + 1) % 3}'
        nm = {'no_CCCCC': 'no_DDDDD', 'no_CCCCD': 'no_CDDDD', 'no_DCCCC': 'no_DDDDC', 'no_CCCDs': 'no_CsDDD', 'no_DsCCC': 'no_DDDCs', 'no_CDDDC': 'no_DCCCD',
              'no_CsDDC': 'no_DCCDs', 'no_CDDCs': 'no_DsCCD', 'no_CsDCs': 'no_DsCDs'}[name]
        pattern(nm, doc + ' Cap families exchanged.', [s[::-1] for s in seqs], sc, tris, [mp(v) for v in hept], inherit)
    swap_pattern('no_CCCCC', 'Width four.', ['uvwxy'], dict.fromkeys('uvwxy', 'C'), [], ['b0','y0','x0','w0','v0','u0','a0'], [])
    cc = dict.fromkeys('uvwx', 'C'); cc['d'] = 'D'
    swap_pattern('no_CCCCD', 'End insertion.', ['uvwxd'], cc, [], ['a0','b0','d0','x0','w0','v0','u0'], [])
    swap_pattern('no_DCCCC', 'End insertion.', ['duvwx'], cc, [], ['a0','b0','x0','w0','v0','u0','d2'], [])
    cc = dict.fromkeys('uvw', 'C'); cc.update(d='D', e='D')
    swap_pattern('no_CCCDs', 'Weighted end insertion.', ['uvwd', 'uvwe'], cc, [('d', 'e')], ['a0','b0','d0','e0','w0','v0','u0'], [('e', 'd')])
    swap_pattern('no_DsCCC', 'Weighted end insertion.', ['duvw', 'euvw'], cc, [('d', 'e')], ['a0','b0','w0','v0','u0','e2','d2'], [('e', 'd')])
    cc = dict(x='C', y='C', d='D', e='D', f='D')
    swap_pattern('no_CDDDC', 'Two-end insertion.', ['xdefy'], cc, [], ['b2','a0','x0','d2','e2','f2','y2'], [])
    cc = dict(x='C', y='C', z='C', d='D', e='D')
    swap_pattern('no_CsDDC', 'Two-end insertion with one child.', ['xdey', 'zdey'], cc, [('x', 'z')], ['b2','a0','x0','z0','d2','e2','y2'], [('z', 'x')])
    swap_pattern('no_CDDCs', 'Two-end insertion with one child.', ['xdey', 'xdez'], cc, [('y', 'z')], ['b2','a0','x0','d2','e2','z2','y2'], [('z', 'y')])
    cc = dict(x='C', y='C', z='C', w='C', d='D')
    swap_pattern('no_CsDCs', 'Nested pairs on both sides of an opposite orbit.', ['xdy', 'zdy', 'xdw', 'zdw'], cc, [('x', 'z'), ('y', 'w')], ['b2','a0','x0','z0','d2','w2','y2'], [('z', 'x'), ('w', 'y')])
    groups = {'CapSignA': [], 'CapSignB': [], 'CapSignC': [], 'CapSignD': [], 'CapSignE': []}
    import re
    for t in L:
        nm = re.search(r'theorem (\w+)', t).group(1)
        if nm.startswith('vis') or nm.startswith('height'): g = 'CapSignB'
        elif nm.startswith('sg_'):
            g = {'no_CCCCC': 'CapSignC', 'no_DDDDD': 'CapSignC', 'no_CCCCD': 'CapSignC', 'no_CDDDD': 'CapSignC', 'no_DCCCC': 'CapSignC', 'no_DDDDC': 'CapSignC',
                 'no_CCCDs': 'CapSignD', 'no_CsDDD': 'CapSignD', 'no_DsCCC': 'CapSignD', 'no_DDDCs': 'CapSignD', 'no_CsDCs': 'CapSignD', 'no_DsCDs': 'CapSignD'}.get(nm[3:], 'CapSignE')
        else: g = 'CapSignA'
        groups[g].append(t)
    for g, ts in groups.items():
        with open(f'{out}/{g}.lean', 'w') as f:
            f.write('import CapSignBase\n\n' + HEAD + 'namespace ErdosSzekeres.CapOrbit\n\nvariable {Pt : Type}\n\n' + '\n'.join(ts) + '\nend ErdosSzekeres.CapOrbit\n')
    with open(out + '/CapPatterns.lean', 'w') as f:
        f.write('import CapOrder\nimport CapSignC\nimport CapSignD\nimport CapSignE\n\n/-!\n# Polygon exclusions in terms of the hull order (generated calls)\n\nEach theorem says that one pattern of external orbits forces a convex heptagon.\n`Prec` is the hull order, `Sub` proper containment of orbit triangles.\n-/\n\nnamespace ErdosSzekeres.CapOrbit\n\nvariable {Pt : Type} {G : HullGeo Pt} {a b : Pt}\n\n' + '\n'.join(W) + '\nend ErdosSzekeres.CapOrbit\n')

if __name__ == '__main__':
    main(sys.argv[1])
