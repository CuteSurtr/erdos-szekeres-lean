"""digest.py EXPORT DIGESTS: compare an export file with the lines that Digest.lean wrote from the compiled objects.

Every declaration of the export whose name occurs in DIGESTS must have the same kind, universe parameters, type digest
and value digest (the proof term, for a theorem; the rules, for a recursor)."""
import json, sys
from array import array

if hasattr(sys, 'set_int_max_str_digits'): sys.set_int_max_str_digits(0)
M = (1 << 64) - 1


def mix(h, x):
    y = ((h ^ x) * 0x9E3779B97F4A7C15) & M
    return y ^ (y >> 29)


def text(s):
    h = 0xCBF29CE484222325
    for b in s.encode(): h = mix(h, b)
    return h


want = {}
for l in open(sys.argv[2], encoding='utf-8'):
    n, kind, ps, t, v = l.rstrip('\n').split('\t'); want[n] = (kind, ps, int(t), int(v))
names, nh, lh, eh = [''], [0], [1], array('Q')
same, bad, seen = {}, [], set()


def compare(n, kind, ps, t, v):
    name = names[n]
    if name not in want: return
    seen.add(name); got = (kind, ','.join(names[p] for p in ps), t, v)
    if got == want[name]: same[kind] = same.get(kind, 0) + 1
    else: bad.append((name, got, want[name]))


for raw in open(sys.argv[1], 'rb'):
    d = json.loads(raw)
    if 'ie' in d:
        if 'app' in d: x = d['app']; h = mix(mix(17, eh[x['fn']]), eh[x['arg']])
        elif 'const' in d:
            x = d['const']; h = mix(13, nh[x['name']])
            for u in x['us']: h = mix(h, lh[u])
        elif 'lam' in d: x = d['lam']; h = mix(mix(18, eh[x['type']]), eh[x['body']])
        elif 'forallE' in d: x = d['forallE']; h = mix(mix(19, eh[x['type']]), eh[x['body']])
        elif 'letE' in d: x = d['letE']; h = mix(mix(mix(20, eh[x['type']]), eh[x['value']]), eh[x['body']])
        elif 'proj' in d: x = d['proj']; h = mix(mix(mix(21, nh[x['typeName']]), x['idx']), eh[x['struct']])
        elif 'bvar' in d: h = mix(11, d['bvar'])
        elif 'sort' in d: h = mix(12, lh[d['sort']])
        elif 'natVal' in d: k = int(d['natVal']); h = mix(mix(14, k % 18446744073709551557), k % 2305843009213693951)
        else: h = mix(15, text(d['strVal']))
        eh.append(h)
    elif 'in' in d:
        p = d['str'] if 'str' in d else d['num']; s = p['str'] if 'str' in d else str(p['i'])
        names.append((names[p['pre']] + '.' + s) if p['pre'] else s); nh.append(text(names[-1]))
    elif 'il' in d:
        if 'succ' in d: lh.append(mix(2, lh[d['succ']]))
        elif 'max' in d: lh.append(mix(mix(3, lh[d['max'][0]]), lh[d['max'][1]]))
        elif 'imax' in d: lh.append(mix(mix(4, lh[d['imax'][0]]), lh[d['imax'][1]]))
        else: lh.append(mix(5, nh[d['param']]))
    elif 'meta' in d: pass
    elif 'inductive' in d:
        v = d['inductive']
        for x in v['types']: compare(x['name'], 'inductive', x['levelParams'], eh[x['type']], 0)
        for x in v['ctors']: compare(x['name'], 'constructor', x['levelParams'], eh[x['type']], 0)
        for x in v['recs']:
            h = 7
            for r in x['rules']: h = mix(mix(h, nh[r['ctor']]), eh[r['rhs']])
            compare(x['name'], 'recursor', x['levelParams'], eh[x['type']], h)
    else:
        (kind, v), = d.items()
        compare(v['name'], kind, v['levelParams'], eh[v['type']], eh[v['value']] if 'value' in v else 0)
print('identical:', sum(same.values()), same)
print('different:', len(bad))
for b in bad[:20]: print(' ', *b)
print('constants of the modules that are not in the export:', len(want) - len(seen))
if bad: sys.exit(1)
