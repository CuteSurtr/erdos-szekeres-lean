import sys, subprocess, itertools, os, time
CAD = os.environ.get('CADICAL', 'cadical')
def load(prob):
    L = open(prob + '.txt').read().split()
    n = int(L[0]); rot = list(map(int, L[1:1+n])); cen = int(L[1+n])
    o = subprocess.run([os.environ.get('DPLL', os.path.join(os.path.dirname(os.path.abspath(__file__)), 'dpll')), prob + '.txt', '0.0001', prob + '.base'], capture_output=True, text=True).stdout
    S = {}
    for l in open(prob + '.base'):
        w = l.split()
        if w[0] == 'F':
            t = tuple(map(int, w[1:4])); s = tuple(sorted(t))
            S[s] = 1 if t in (s, (s[1], s[2], s[0]), (s[2], s[0], s[1])) else -1
        elif w[0] == 'E': break
    return n, rot, cen, S, o
def par(i, j, k): return (1 if i < j else -1) * (1 if i < k else -1) * (1 if j < k else -1)
class Prob:
    def __init__(self, prob):
        self.n, self.rot, self.cen, self.S, self.o = load(prob)
        n, rot = self.n, self.rot
        self.cls = {}; self.rep = []      # triple -> (var, sign)
        for t in itertools.combinations(range(n), 3):
            if t in self.S or t in self.cls or self.cen in t: continue
            v = len(self.rep) + 1; self.rep.append(t); cur, sg = t, 1
            for _ in range(3):
                self.cls[cur] = (v, sg)
                u = tuple(rot[i] for i in cur); s = tuple(sorted(u)); sg = sg * par(*u); cur = s
        print('vars', len(self.rep), 'known', len(self.S), self.o.strip().split('|')[0][:80])
    def lit(self, i, j, k):
        """literal (int) or 'T'/'F' for chi(i,j,k)>0, None if unknown centre triple"""
        s = tuple(sorted((i, j, k))); p = par(i, j, k)
        if s in self.S: return 'T' if self.S[s] * p > 0 else 'F'
        if s in self.cls:
            v, sg = self.cls[s]; return v * sg * p
        return None
    def gp_clauses(self):
        out = {}
        n = self.n
        for x in range(n):
            oth = [i for i in range(n) if i != x]
            for p, q, r, s in itertools.combinations(oth, 4):
                L = [self.lit(x, *u) for u in ((p, q), (r, s), (p, r), (q, s), (p, s), (q, r))]
                if None in L: continue
                if all(isinstance(l, str) for l in L): continue
                # forbidden: T1>0,T2<0,T3>0 and T1<0,T2>0,T3<0
                for e in (1, -1):
                    for a in (1, -1):
                        for b in (1, -1):
                            for c in (1, -1):
                                want = [a, a * e, b, -b * e, c, c * e]   # signs making T1=e, T2=-e, T3=e
                                cl = []; ok = True
                                for l, w in zip(L, want):
                                    if l == 'T' or l == 'F':
                                        if (l == 'T') != (w > 0): ok = False; break
                                    else: cl.append(-l * w)
                                if not ok: continue
                                cs = frozenset(cl)
                                if any(-z in cs for z in cs): continue
                                if cs not in out: out[cs] = ('G', x, p, q, r, s)
        return out
    def hept_from(self, val, limit=200):
        """heptagons in a full assignment val: var->bool ; returns list of 7-cycles"""
        n = self.n; pos = [[0] * n for _ in range(n)]
        for t in itertools.combinations(range(n), 3):
            if self.cen in t: continue
            l = self.lit(*t)
            v = (l == 'T') if isinstance(l, str) else (val[abs(l)] == (l > 0))
            i, j, k = t if v else (t[0], t[2], t[1])
            for a, b, c in ((i, j, k), (j, k, i), (k, i, j)): pos[a][b] |= 1 << c
        res = []
        def rec(seq, cand):
            if len(res) >= limit: return
            if len(seq) == 7: res.append(tuple(seq)); return
            c = cand
            while c:
                w = (c & -c).bit_length() - 1; c &= c - 1
                nc = cand
                for u in seq: nc &= pos[u][w]
                if bin(nc).count('1') + len(seq) + 1 >= 7: rec(seq + [w], nc)
        for a in range(n):
            hi = ~((1 << (a + 1)) - 1)
            for b in range(a + 1, n):
                rec([a, b], pos[a][b] & hi)
        return res
    def hept_clause(self, hv):
        cl = set()
        for t in itertools.combinations(hv, 3):
            l = self.lit(*t)
            if l == 'F': return None
            if l != 'T': cl.add(-l)
        if any(-z in cl for z in cl): return None
        return frozenset(cl)
def solve(nv, clauses, fn, proof=None):
    with open(fn, 'w') as f:
        f.write(f'p cnf {nv} {len(clauses)}\n')
        for c in clauses: f.write(' '.join(map(str, c)) + ' 0\n')
    args = [CAD, '-q', fn] + ([proof, '--lrat', '--binary=false'] if proof else [])
    r = subprocess.run(args, capture_output=True, text=True)
    if r.returncode == 20: return None
    val = {}
    for l in r.stdout.split('\n'):
        if l.startswith('v'):
            for z in l.split()[1:]:
                z = int(z)
                if z: val[abs(z)] = z > 0
    return val
def run(prob, tl=60):
    t0 = time.time(); P = Prob(prob); G = P.gp_clauses(); print('gp clauses', len(G), f'{time.time()-t0:.1f}s', flush=True)
    H = {}
    nv = len(P.rep); it = 0
    while True:
        it += 1
        cls = list(G) + list(H)
        val = solve(nv, cls, prob + '.cnf')
        if val is None: break
        for v in range(1, nv + 1): val.setdefault(v, True)
        hs = P.hept_from(val)
        if not hs: print('MODEL without heptagon'); return None
        new = 0
        for h in hs:
            c = P.hept_clause(h)
            if c is not None and c not in H: H[c] = h; new += 1
        if time.time() - t0 > tl: print('timeout', it, len(H)); return None
    print('UNSAT after', it, 'rounds; heptagon clauses', len(H), f'{time.time()-t0:.1f}s', flush=True)
    cls = list(G) + list(H)
    solve(nv, cls, prob + '.cnf', prob + '.lrat')
    nl = sum(1 for _ in open(prob + '.lrat'))
    print('lrat lines', nl, flush=True)
    return P, G, H, cls
if __name__ == '__main__':
    for p in sys.argv[1:]: print(p); run(p)
