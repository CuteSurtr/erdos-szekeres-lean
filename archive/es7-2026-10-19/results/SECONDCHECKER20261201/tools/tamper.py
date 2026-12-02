"""tamper.py EXPORT CONTROL ARGS...: write a damaged copy of a lean4export file (format 3.1.0) to standard output.

The damaged copy is well formed: indices stay consecutive and no expression occurs twice, so that a checker can only
reject it in the type-checking phase (or because of the list of permitted axioms). A one-line description goes to
standard error. Controls:

  none                           unchanged copy (positive control of this tool)
  axiom T                        theorem T becomes an axiom with the same statement
  false T                        theorem T gets the statement False, the proof is unchanged
  swapproof T U                  theorem T gets the proof of theorem U
  self T                         theorem T is proved by itself
  number T OLD NEW [type|value|both] [K]   the K-th use (default 1, 0: every use) of the literal OLD in the statement or value
                                      of T (or in both) becomes NEW; a numeral with its instance is one use
  drop U                         the declaration U is removed
  rule R I J                     recursor R: rules I and J exchange their right-hand sides
"""
import json, mmap, os, re, sys
from array import array

path, control, args = sys.argv[1], sys.argv[2], sys.argv[3:]
f = open(path, 'rb'); data = mmap.mmap(f.fileno(), 0, access=mmap.ACCESS_READ)
exprs, names, decl = array('Q'), [''], {}     # offsets of expression lines; names; first name of a declaration line -> (start, end)
out = sys.stdout.buffer
pos, size = 0, len(data)
false_const = None
DECL = (b'{"axiom"', b'{"def"', b'{"thm"', b'{"opaque"', b'{"quot"', b'{"inductive"')
owner = {}

while pos < size:
    end = data.find(b'\n', pos) + 1
    head = data[pos:pos + 12]
    if head.startswith(b'{"in":'):
        d = json.loads(data[pos:end]); p = d['str'] if 'str' in d else d['num']
        s = p['str'] if 'str' in d else str(p['i'])
        names.append((names[p['pre']] + '.' + s) if p['pre'] else s)
    elif head.startswith(b'{"il":') or head.startswith(b'{"meta"'): pass
    elif head.startswith(DECL):
        d = json.loads(data[pos:end]); (kind, v), = d.items()
        ns = [x['name'] for k in ('types', 'ctors', 'recs') for x in v[k]] if kind == 'inductive' else [v['name']]
        for n in ns: owner[names[n]] = (pos, end)
    else:
        if false_const is None and head.startswith(b'{"const"'):
            d = json.loads(data[pos:end])
            if names[d['const']['name']] == 'False' and not d['const']['us']: false_const = len(exprs)
        exprs.append(pos)
    pos = end


def expr(i):
    o = exprs[i]
    return json.loads(data[o:data.find(b'\n', o)])


def declaration(name):
    if name not in owner: sys.exit(f'{name} is not declared in the file')
    a, b = owner[name]
    return a, b, json.loads(data[a:b])


def dumps(d):
    return (json.dumps(d, sort_keys=True, separators=(',', ':'), ensure_ascii=False) + '\n').encode()


# fields that hold expression indices, per kind of expression
REFS = {'app': ('fn', 'arg'), 'lam': ('type', 'body'), 'forallE': ('type', 'body'), 'letE': ('type', 'value', 'body'), 'proj': ('struct',)}


def key(d):
    return json.dumps({k: v for k, v in d.items() if k != 'ie'}, sort_keys=True)


class Splice:
    """New expression lines in front of the declaration line at offset `at`; later lines are renumbered."""

    def __init__(self, at):
        self.at = at
        lo, hi = 0, len(exprs)
        while lo < hi:
            mid = (lo + hi) // 2
            if exprs[mid] < at: lo = mid + 1
            else: hi = mid
        self.base = lo                      # number of expressions in front of the splice
        self.new, self.known = [], {}       # new lines; content -> index

    def add(self, d):
        """Index of the expression d: an existing one in front of the splice or a new one."""
        k = key(d)
        if k in self.known: return self.known[k]
        for i in find_existing(d, self.base):
            self.known[k] = i; return i
        i = self.base + len(self.new)
        self.new.append(dict(d, ie=i)); self.known[k] = i
        return i

    def emit(self, line):
        out.write(data[:self.at])
        for d in self.new: out.write(dumps(d))
        out.write(line)
        shift, pos = len(self.new), data.find(b'\n', self.at) + 1
        if not shift: out.write(data[pos:]); return
        fresh = {key(d): d['ie'] for d in self.new}
        move = {}; nexti, old = self.base + shift, self.base
        g = lambda i: i if i < self.base else move[i]
        while pos < size:
            end = data.find(b'\n', pos) + 1; head = data[pos:pos + 12]
            if head.startswith((b'{"in":', b'{"il":', b'{"meta"', b'{"quot"')) and not head.startswith(b'{"quot"'):
                out.write(data[pos:end]); pos = end; continue
            d = json.loads(data[pos:end])
            if 'ie' in d:
                for k, fs in REFS.items():
                    if k in d:
                        for x in fs: d[k][x] = g(d[k][x])
                k = key(d)
                if k in fresh: move[old] = fresh[k]      # this expression was added by the splice
                else: move[old] = nexti; d['ie'] = nexti; nexti += 1; out.write(dumps(d))
                old += 1
            else:
                (kind, v), = d.items()
                if kind == 'inductive':
                    for x in v['types'] + v['ctors'] + v['recs']: x['type'] = g(x['type'])
                    for x in v['recs']:
                        for r in x['rules']: r['rhs'] = g(r['rhs'])
                else:
                    v['type'] = g(v['type'])
                    if 'value' in v: v['value'] = g(v['value'])
                out.write(dumps(d))
            pos = end


def find_existing(d, base):
    """All expression lines in front of the splice with the content of d (exact text search)."""
    if 'natVal' in d: pat = rb'\{"ie":(\d+),"natVal":"%s"\}\n' % d['natVal'].encode()
    elif 'const' in d: pat = rb'\{"const":%s,"ie":(\d+)\}\n' % re.escape(json.dumps(d['const'], sort_keys=True, separators=(',', ':')).encode())
    elif 'app' in d: pat = rb'\{"app":\{"arg":%d,"fn":%d\},"ie":(\d+)\}\n' % (d['app']['arg'], d['app']['fn'])
    elif 'bvar' in d: pat = rb'\{"bvar":%d,"ie":(\d+)\}\n' % d['bvar']
    else:
        (k,) = [k for k in d if k != 'ie']
        body = re.escape(json.dumps(d[k], sort_keys=True, separators=(',', ':'), ensure_ascii=False).encode())
        pat = rb'\{"%s":%s,"ie":(\d+)\}\n' % (k.encode(), body) if k < 'ie' else rb'\{"ie":(\d+),"%s":%s\}\n' % (k.encode(), body)
    for m in re.finditer(pat, data):
        i = int(m.group(1))
        if i < base: yield i
        return


def replace(sp, root, old, new, k):
    """Copy of the expression `root` in which the k-th use of the literal old (0: every use) is new.

    Uses are counted along a walk from left to right. A numeral `OfNat.ofNat A old inst` is one use and is changed
    consistently (literal and instance), any other occurrence of the literal is one use by itself."""
    left = [k]; has = {}; memo = {}

    def kids(d): return [d[c][r] for c, fs in REFS.items() if c in d for r in fs]

    def occurs(i):
        st = [i]
        while st:
            x = st.pop()
            if x in has: continue
            d = expr(x)
            if d.get('natVal') == old: has[x] = True; continue
            ch = kids(d); todo = [y for y in ch if y not in has]
            if todo: st.append(x); st.extend(todo)
            else: has[x] = any(has[y] for y in ch)
        return has[i]

    def numeral(d):
        if 'app' not in d: return False
        e = expr(d['app']['fn'])
        if 'app' not in e or expr(e['app']['arg']).get('natVal') != old: return False
        e = expr(e['app']['fn'])
        if 'app' not in e: return False
        e = expr(e['app']['fn'])
        return 'const' in e and names[e['const']['name']] == 'OfNat.ofNat'

    def every(i):
        if i in memo: return memo[i]
        if not occurs(i): memo[i] = i; return i
        d = expr(i)
        if d.get('natVal') == old: memo[i] = sp.add({'natVal': new}); return memo[i]
        e = {x: v for x, v in d.items() if x != 'ie'}
        for c, fs in REFS.items():
            if c in e:
                e[c] = dict(e[c])
                for r in fs: e[c][r] = every(e[c][r])
        memo[i] = sp.add(e); return memo[i]

    def go(i):
        if left[0] == 0 or not occurs(i): return i
        d = expr(i)
        if d.get('natVal') == old or numeral(d):
            left[0] -= 1
            return every(i) if left[0] == 0 else i
        e = {x: v for x, v in d.items() if x != 'ie'}; changed = False
        for c, fs in REFS.items():
            if c in e:
                e[c] = dict(e[c])
                for r in fs:
                    n = go(e[c][r]); changed |= n != e[c][r]; e[c][r] = n
        return sp.add(e) if changed else i

    sys.setrecursionlimit(100000)
    if k == 0:
        if not occurs(root): sys.exit(f'literal {old} does not occur')
        return every(root)
    r = go(root)
    if left[0]: sys.exit(f'literal {old} is used less than {k} times')
    return r


def say(t): print(t, file=sys.stderr, flush=True)


def main():
    if control == 'none':
        say('unchanged copy'); out.write(data[:])
    elif control == 'drop':
        a, b, d = declaration(args[0]); say(f'declaration {args[0]} removed'); out.write(data[:a]); out.write(data[b:])
    elif control == 'rule':
        a, b, d = declaration(args[0]); i, j = int(args[1]), int(args[2])
        (r,) = [x for x in d['inductive']['recs'] if names[x['name']] == args[0]]
        r['rules'][i]['rhs'], r['rules'][j]['rhs'] = r['rules'][j]['rhs'], r['rules'][i]['rhs']
        say(f'{args[0]}: rules {i} and {j} exchanged'); out.write(data[:a]); out.write(dumps(d)); out.write(data[b:])
    else:
        a, b, d = declaration(args[0]); (kind, v), = d.items()
        if control == 'axiom':
            assert kind == 'thm'
            line = {'axiom': {'name': v['name'], 'levelParams': v['levelParams'], 'type': v['type'], 'isUnsafe': False}}
            say(f'{args[0]} declared as an axiom'); out.write(data[:a]); out.write(dumps(line)); out.write(data[b:])
        elif control == 'false':
            assert kind == 'thm'; sp = Splice(a)
            n = false_const if false_const is not None and false_const < sp.base else sp.add({'const': {'name': names.index('False'), 'us': []}})
            v['type'] = n; say(f'{args[0]} states False'); sp.emit(dumps(d))
        elif control == 'swapproof':
            _, _, e = declaration(args[1]); w = e['thm']
            assert kind == 'thm' and owner[args[1]][0] < a and not w['levelParams'] and not v['levelParams']
            v['value'] = w['value']; say(f'{args[0]} with the proof of {args[1]}'); out.write(data[:a]); out.write(dumps(d)); out.write(data[b:])
        elif control == 'self':
            assert kind == 'thm'; sp = Splice(a)
            us = [int(re.search(rb'\{"il":(\d+),"param":%d\}\n' % n, data).group(1)) for n in v['levelParams']]
            v['value'] = sp.add({'const': {'name': v['name'], 'us': us}}); say(f'{args[0]} proved by itself'); sp.emit(dumps(d))
        elif control == 'number':
            old, new = args[1], args[2]; where = args[3] if len(args) > 3 else 'type'; k = int(args[4]) if len(args) > 4 else 1
            sp = Splice(a)
            for w in (('type', 'value') if where == 'both' else (where,)): v[w] = replace(sp, v[w], old, new, k)
            place = dict(type='statement', value='value', both='statement and the value')[where]
            say(f'{args[0]}: {"every use" if k == 0 else "use " + str(k)} of {old} in the {place} replaced by {new} ({len(sp.new)} new expressions)')
            sp.emit(dumps(d))
        else: sys.exit(__doc__)
    out.flush()


try: main()
except BrokenPipeError:                                  # the reader stopped early
    os.dup2(os.open(os.devnull, os.O_WRONLY), sys.stdout.fileno())
