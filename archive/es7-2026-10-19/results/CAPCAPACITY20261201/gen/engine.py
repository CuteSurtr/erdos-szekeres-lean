#!/usr/bin/env python3
"""Forward closure of strict orientation signs under three-term Grassmann-Pluecker relations and the rotation of order three.
Every derived sign keeps its derivation, which is later printed as an explicit Lean term. Nothing here is trusted: Lean checks the output."""
import itertools, sys

class Closure:
    def __init__(self, orbits, center=True):
        self.orbits = list(orbits)
        self.names = []
        self.rot = {}
        for o in self.orbits:
            ids = []
            for t in range(3):
                ids.append(len(self.names)); self.names.append((o, t))
            for t in range(3): self.rot[ids[t]] = ids[(t + 1) % 3]
        self.center = center
        if center:
            self.O = len(self.names); self.names.append(('O', 0)); self.rot[self.O] = self.O
        self.id = {n: i for i, n in enumerate(self.names)}
        self.n = len(self.names)
        self.S = {}        # sorted triple -> sign
        self.D = {}        # sorted triple -> derivation
        self.order = []
        self.queue = []
        self.contradiction = None
    def p(self, s):
        if s == 'O': return self.O
        return self.id[(s[:-1], int(s[-1]))]
    @staticmethod
    def perm_sign(t):
        a, b, c = t
        return (1 if a < b else -1) * (1 if a < c else -1) * (1 if b < c else -1)
    def sgn(self, i, j, k):
        t = (i, j, k); s = tuple(sorted(t))
        v = self.S.get(s)
        return None if v is None else v * self.perm_sign(t)
    def add(self, triple, deriv):
        """record Pos triple"""
        s = tuple(sorted(triple)); v = self.perm_sign(triple)
        if len(set(triple)) < 3: raise ValueError(triple)
        if s in self.S:
            if self.S[s] != v and self.contradiction is None: self.contradiction = (triple, deriv)
            return False
        self.S[s] = v; self.D[s] = (triple, deriv); self.order.append(s); self.queue.append(s)
        return True
    def base(self, a, b, c, why):
        self.add((self.p(a), self.p(b), self.p(c)), ('base', why))
    def pos(self, a, b, c):
        return self.sgn(self.p(a), self.p(b), self.p(c))
    def run(self, limit=10**9):
        qi = 0
        n = self.n
        while qi < len(self.queue) and self.contradiction is None:
            s = self.queue[qi]; qi += 1
            trip, der = self.D[s]
            # rotation
            r1 = tuple(self.rot[i] for i in trip)
            self.add(r1, ('rot', s))
            S = self.S
            for x in s:
                u, v = [w for w in s if w != x]
                for i in range(n):
                    if i in s: continue
                    for j in range(i + 1, n):
                        if j in s: continue
                        self.gp(x, u, v, i, j)
                        if self.contradiction: return
    def gp(self, x, u, v, i, j):
        pts = (u, v, i, j)
        pairs = list(itertools.combinations(range(4), 2))
        sg = [self.sgn(x, pts[p], pts[q]) for p, q in pairs]
        unk = [k for k in range(6) if sg[k] is None]
        if len(unk) > 1: return
        # T1=[01][23], T2=[02][13], T3=[03][12], T1-T2+T3=0 ; pairs order 01,02,03,12,13,23
        def prod(a, b): return None if sg[a] is None or sg[b] is None else sg[a] * sg[b]
        T1, T2, T3 = prod(0, 5), prod(1, 4), prod(2, 3)
        mT2 = None if T2 is None else -T2
        terms = [(T1, (0, 5), 1), (mT2, (1, 4), -1), (T3, (2, 3), 1)]
        if not unk:
            vals = [t[0] for t in terms]
            if vals[0] == vals[1] == vals[2]:
                # contradiction: deduce opposite of a known one
                self.force(x, pts, sg, pairs, 0)
            return
        k = unk[0]
        self.force(x, pts, sg, pairs, k)
    def force(self, x, pts, sg, pairs, k):
        """look for labelling p,q,r,s with [pq],[rs],[ps],[qr] >0 and [qs]>0 |- [pr]>0  where {p,r} = pair k (or {q,s})"""
        a, b = pairs[k]
        def sx(i, j):
            if i < j: return sg[pairs.index((i, j))]
            return -sg[pairs.index((j, i))] if sg[pairs.index((j, i))] is not None else None
        oth = [m for m in range(4) if m not in (a, b)]
        for p, r in ((a, b), (b, a)):
            for q, s in (tuple(oth), tuple(oth[::-1])):
                # form 1: [pq]>0,[qr]>0,[rs]>0,[ps]>0,[qs]>0 |- [pr]>0
                if sx(p, q) == 1 and sx(q, r) == 1 and sx(r, s) == 1 and sx(p, s) == 1 and sx(q, s) == 1:
                    self.add((x, pts[p], pts[r]), ('gp', x, pts[p], pts[q], pts[r], pts[s])); return
                # form 2 : with roles: want [q' s']: path p'->q'->r'->s', [p's']>0,[p'r']>0 |- [q's']>0 ; here (p,r)=(q',s'), (q,s)=(p',r')
                # p'=q, q'=p, r'=s, s'=r : [qp]>0,[ps]>0,[sr]>0,[qr]>0,[qs]>0 |- [pr]>0
                if sx(q, p) == 1 and sx(p, s) == 1 and sx(s, r) == 1 and sx(q, r) == 1 and sx(q, s) == 1:
                    self.add((x, pts[p], pts[r]), ('gp2', x, pts[q], pts[p], pts[s], pts[r])); return
    # ---- standard packages
    def noncentral(self, o):
        self.base('O', o + '0', o + '1', f'T.pos {o}')
    def hx(self, x, z, h):
        self.base('O', x + '0', z + '0', f'{h}.o1')
        self.base('O', z + '0', x + '1', f'{h}.o2')
        self.base(x + '0', z + '0', x + '1', f'{h}.t1')
        self.base(z + '0', x + '1', z + '1', f'{h}.t2')
    def ccap(self, a, b, x, h):
        self.base(a + '0', b + '0', x + '0', f'{h}.c1')
        self.base(a + '0', x + '0', a + '1', f'{h}.c2')
        self.base(b + '0', b + '2', x + '0', f'{h}.c3')
    def dcap(self, a, b, x, h):
        self.base(b + '0', a + '1', x + '0', f'{h}.d1')
        self.base(b + '0', x + '0', b + '1', f'{h}.d2')
        self.base(a + '0', x + '0', a + '1', f'{h}.d3')
    def sup(self, x, z, y, h, ysh=0, zsh=0):
        """orbit y strictly inside the hexagon x0 z0 x1 z1 x2 z2 (or with z shifted)"""
        for j in range(3):
            self.base(x + '0', z + str(zsh), y + str(j), f'{h}.u{j}')
            self.base(z + str(zsh), x + '1', y + str(j), f'{h}.v{j}')
    def tri(self, x, y, h):
        for j in range(3):
            self.base(x + '0', x + '1', y + str(j), f'{h}.t{j}')
    def missing(self, hept):
        out = []
        for t in itertools.combinations(hept, 3):
            v = self.pos(*t)
            if v != 1: out.append((t, v))
        return out
