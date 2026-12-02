#!/usr/bin/env python3
"""join.py [--proofs HALFTURN_DIR THREEFOLD_DIR]: tie the lists of the verdict hypotheses (printed by the executables) to the result rows and second checks.
For each text of a list: an accepted row (cake_lpr line 's VERIFIED UNSAT') whose arguments are the list's; every REJECTED or UNKNOWN row of a tag is
followed by an accepted row of the same tag with the same text; no SATISFIABLE row anywhere; a second check whose four parts are all true.
With --proofs the kept files run/proofs/TAG.lrat.zst are hashed and compared with the rows. Reads only data/ otherwise. Exit 0 only with 0 problems."""
import argparse, hashlib, json, os, re, sys
HERE = os.path.dirname(os.path.abspath(__file__)); D = os.environ.get('DATA', HERE + '/../data'); ap = argparse.ArgumentParser(); ap.add_argument('--proofs', nargs=2); a = ap.parse_args()
def rows(p): return [json.loads(re.sub(r':\.(\d)', r':0.\1', l)) for l in open(f'{D}/{p}')]
def half(l):   # list line -> (tag, args) as tools of the campaign
    f = l.split()
    return {'top': ('top', 'top'), 'cover': (f'cover_{f[-1]}', l.strip()), 'piece': (f'piece_{f[1]}_{f[-1]}', ' '.join(f[:3])) if f[0] == 'piece' else 0, 'hex': (f'hex_{f[-1]}', ' '.join(f[:2])) if f[0] == 'hex' else 0}[f[0]]
def tri(l): f = l.split(); return ('top', 'top') if f[0] == 'top' else (f[2], f'job 1 {f[1]}')
bad = []; out = {}
def check(name, want, res, sec, unk, proofs):
    R = {}; A = {}
    for r in res: R.setdefault(r['tag'], []).append(r)
    C = {}
    for c in sec: C.setdefault(c['tag'], []).append(c)
    if len(want) != len(dict(want)): bad.append(f'{name}: a tag occurs twice in the list')
    for t, args in want:
        rs = R.get(t, []); ok = [r for r in rs if r['verdict'] == 's VERIFIED UNSAT']
        if not ok or any(r['args'].strip() != args for r in rs): bad.append(f'{name} {t}: no accepted row, or other arguments'); continue
        A[t] = r = ok[-1]
        if len({x['cnf_sha256'] for x in rs}) != 1: bad.append(f'{name} {t}: rows with different texts')
        if rs[-1]['verdict'] != 's VERIFIED UNSAT': bad.append(f'{name} {t}: the last row is not accepted')
        if not any(c['text_equal'] and c['e3'] and c['proof_equal'] and c['accepted'] for c in C.get(t, [])): bad.append(f'{name} {t}: no complete second check')
        if proofs:
            p = f'{proofs}/run/proofs/{t}.lrat.zst'; h = hashlib.sha256()
            if not os.path.exists(p): bad.append(f'{name} {t}: proof file missing'); continue
            with open(p, 'rb') as f:
                while b := f.read(1 << 22): h.update(b)
            if h.hexdigest() != r['zst_sha256'] or os.path.getsize(p) != r['zst_bytes']: bad.append(f'{name} {t}: proof file differs')
    for t in set(R) - {t for t, _ in want}: bad.append(f'{name} {t}: a row that is not in the list')
    for r in res + unk:
        if r['verdict'] not in ('s VERIFIED UNSAT', 'REJECTED', 'UNKNOWN'): bad.append(f"{name} {r['tag']}: verdict {r['verdict']}")
    for u in unk:
        if u['tag'] not in A or A[u['tag']]['cnf_sha256'] != u['cnf_sha256']: bad.append(f"{name} {u['tag']}: UNKNOWN without an accepted row for the same text")
    out[name] = {'texts': len(want), 'accepted': len(A), 'distinct texts': len({r['cnf_sha256'] for r in A.values()}), 'REJECTED rows (each followed by an accepted one)': sum(r['verdict'] == 'REJECTED' for r in res),
                 'UNKNOWN rows (each followed by an accepted one)': len(unk), 'second checks': sum(t in C for t in A), 'raw proof bytes': sum(r['lrat_bytes'] for r in A.values()), 'kept bytes (zstd)': sum(r['zst_bytes'] for r in A.values()),
                 'CaDiCaL s': round(sum(r['cadical_s'] for r in A.values())), 'proof files hashed': bool(proofs)}
P = a.proofs or (None, None)
check('half-turn', [half(l) for l in open(D + '/halfturn/list.txt')], rows('halfturn/results.jsonl'), rows('halfturn/check2.jsonl'), rows('halfturn/unknown.jsonl'), P[0])
check('threefold', [tri(l) for l in open(D + '/threefold/list1.txt')], rows('threefold/results.jsonl'), rows('threefold/check2.jsonl'), [], P[1])
check('fivefold', [('five35', 'five')], rows('threefold/results_five.jsonl'), rows('threefold/check2.jsonl'), [], P[1])
# the tables made by the reviewers' own generators (Python, written from the Lean definitions): SHA-256, bytes and header of every text
norm = lambda k: ' '.join(t for t in k.split() if not re.fullmatch(r'\d+(-\d+)+', t)); V = HERE + '/../review'
own = {norm(f[0]): (f[1], int(f[3]), f[2]) for f in (l.rstrip('\n').split('\t') for l in open(V + '/halfturn_own_texts.tsv'))}
hr = {r['args'].strip(): (r['cnf_sha256'], r['cnf_bytes'], r['header']) for r in rows('halfturn/results.jsonl') if r['verdict'] == 's VERIFIED UNSAT'}
tr = {r['args'].strip(): (r['cnf_sha256'], r['cnf_bytes'], r['header']) for r in rows('threefold/results.jsonl') if r['verdict'] == 's VERIFIED UNSAT'}
ot = {v[0]: (v[1], v[2], v[3]) for v in json.load(open(V + '/threefold_own_texts.json')).values()}
for n, x, y in (('half-turn', own, hr), ('threefold', ot, tr)):
    if x != y: bad.append(f'{n}: the reviewer table differs in {sum(x.get(k) != y.get(k) for k in set(x) | set(y))} texts')
    out[n]['equal to the reviewer table'] = sum(x.get(k) == v for k, v in y.items())
print(json.dumps({'problems': bad, **out}, indent=1)); print('total texts', sum(x['texts'] for x in out.values()), 'accepted', sum(x['accepted'] for x in out.values()), 'problems', len(bad)); sys.exit(1 if bad else 0)
