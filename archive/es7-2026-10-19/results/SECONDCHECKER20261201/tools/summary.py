"""summary.py EXPORT NAMES: read a lean4export file (format 3.1.0) without any proof checker.

Prints the header, the number of names, levels, expressions and declarations, every axiom line of the file and,
for every target name, its kind, the number of declarations it depends on and the axioms among them
(dependencies are read off the expressions, not taken from Lean).
"""
import hashlib, json, sys
from array import array

path, targets = sys.argv[1], open(sys.argv[2]).read().split()
h = hashlib.sha256()
names = ['']                                    # names[i] as dotted string
K, A, B = array('b'), array('I'), array('I')    # expression: kind 0 leaf, 1 const, 2 two children, 3 one child, 4 let
L = {}                                          # let expressions: index -> (type, value, body)
kinds, info, decls = {}, {}, {}                 # declaration -> kind; block representative; roots
axioms, lines, levels, nbytes = [], 0, 0, 0
natlits = strlits = 0

def add(k, a=0, b=0):
    K.append(k); A.append(a); B.append(b)

with open(path, 'rb') as f:
    for raw in f:
        h.update(raw); lines += 1; nbytes += len(raw)
        d = json.loads(raw)
        if 'ie' in d:
            assert d['ie'] == len(K)
            if 'app' in d: add(2, d['app']['fn'], d['app']['arg'])
            elif 'const' in d: add(1, d['const']['name'])
            elif 'lam' in d: add(2, d['lam']['type'], d['lam']['body'])
            elif 'forallE' in d: add(2, d['forallE']['type'], d['forallE']['body'])
            elif 'letE' in d:
                L[len(K)] = (d['letE']['type'], d['letE']['value'], d['letE']['body']); add(4)
            elif 'proj' in d: add(3, d['proj']['struct'], d['proj']['typeName'])
            elif 'natVal' in d: natlits += 1; add(0)
            elif 'strVal' in d: strlits += 1; add(0)
            elif 'bvar' in d or 'sort' in d: add(0)
            else: sys.exit(f'unknown expression on line {lines}: {raw[:80]!r}')
        elif 'in' in d:
            assert d['in'] == len(names)
            p = d['str'] if 'str' in d else d['num']
            s = p['str'] if 'str' in d else str(p['i'])
            names.append((names[p['pre']] + '.' + s) if p['pre'] else s)
        elif 'il' in d: levels += 1
        elif 'meta' in d: meta = d['meta']
        elif 'inductive' in d:
            v = d['inductive']; block = []
            roots = [x['type'] for k in ('types', 'ctors', 'recs') for x in v[k]] + [r['rhs'] for x in v['recs'] for r in x['rules']]
            for k, kind in (('types', 'inductive'), ('ctors', 'constructor'), ('recs', 'recursor')):
                for x in v[k]:
                    assert x['name'] not in kinds; kinds[x['name']] = kind; block.append(x['name'])
            for n in block: info[n] = block[0]
            decls[block[0]] = (roots, block)
        else:
            (kind, v), = d.items()
            assert kind in ('def', 'thm', 'opaque', 'axiom', 'quot'), kind
            n = v['name']; assert n not in kinds
            kinds[n] = kind; info[n] = n
            decls[n] = ([v['type']] + ([v['value']] if 'value' in v else []), [n])
            if kind == 'axiom': axioms.append(names[n])

index = {}
for n in kinds: index.setdefault(names[n], n)
stamp = array('I', bytes(4 * len(K))); mark = 0
direct = {}

def uses(n):
    """Constants that occur in the declaration (block) of n."""
    global mark
    r = info[n]
    if r in direct: return direct[r]
    mark += 1; out = set(); st = list(decls[r][0])
    while st:
        e = st.pop()
        if stamp[e] == mark: continue
        stamp[e] = mark; k = K[e]
        if k == 2: st.append(A[e]); st.append(B[e])
        elif k == 1: out.add(A[e])
        elif k == 3: st.append(A[e]); out.add(B[e])
        elif k == 4: st.extend(L[e])
    direct[r] = out
    return out

def closure(n):
    seen, st = set(), [n]
    while st:
        x = info.get(st.pop())
        if x is None or x in seen: continue
        seen.add(x); st.extend(uses(x))
    return seen

count = {}
for k in kinds.values(): count[k] = count.get(k, 0) + 1
print(json.dumps({'header': meta, 'sha256': h.hexdigest(), 'bytes': nbytes, 'lines': lines, 'names': len(names) - 1, 'levels': levels,
                  'expressions': len(K), 'natural-number literals': natlits, 'string literals': strlits,
                  'declarations': len(kinds), 'by kind': count, 'axioms in the file': axioms}, indent=1))
undeclared = sorted({names[c] for n in decls for c in uses(n) if c not in kinds})
print('constants used but not declared in the file:', undeclared)
allc = set()
for t in targets:
    n = index.get(t)
    if n is None: print(t, 'MISSING', sep='\t'); continue
    c = closure(n); allc |= c
    size = sum(len(decls[x][1]) for x in c)
    ax = sorted(names[x] for x in c if kinds[x] == 'axiom')
    print(t, kinds[n], size, '[' + ', '.join(ax) + ']', sep='\t')
print('declarations reachable from the targets:', sum(len(decls[x][1]) for x in allc), 'of', len(kinds))
