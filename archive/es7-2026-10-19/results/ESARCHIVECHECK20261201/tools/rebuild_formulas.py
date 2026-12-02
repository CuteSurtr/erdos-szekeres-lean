#!/usr/bin/env python3
"""rebuild_formulas.py RESULTS_DIR OUT_DIR [GROUP...]: rebuild the formulas of verdicts.tsv with the generators of the public repository and compare
their SHA-256 with the table.  RESULTS_DIR = archive/es7-2026-10-19/results of a checkout.  Groups: c3hex mirror8 c4 c5L c5 sevenA sevenB rung36 mirror34 mirror33 scout
(up to 0.6 GB per formula; the rung-36 group also rebuilds the 79 leaf formulas from the unit clauses of verdicts.tsv and compares each hash).  Files stay in OUT_DIR
only with --keep."""
import csv, hashlib, json, os, subprocess, sys, tempfile, time
from pathlib import Path
HERE = Path(__file__).resolve().parent.parent
def sha(p):
    h = hashlib.sha256()
    with open(p, 'rb') as f:
        while b := f.read(1 << 22): h.update(b)
    return h.hexdigest()
args = [a for a in sys.argv[1:] if a != '--keep']; keep = '--keep' in sys.argv
if len(args) < 2: sys.exit(__doc__)
R, O = Path(args[0]).resolve(), Path(args[1]).resolve(); O.mkdir(parents=True, exist_ok=True); T = list(csv.DictReader(open(HERE / 'verdicts.tsv'), delimiter='\t'))
def cuts(W):   # the assembly of C4CUT/c4final.sh
    cs = [json.loads(l)['clause'] for l in open(R / 'C4CUT/cuts.jsonl')]
    with open(W / 'c4_n32L.cnf', 'rb') as f, open(W / 'c4_n32L_cuts.cnf', 'wb') as g:
        while not (h := f.readline()).startswith(b'p cnf'): g.write(h)
        _, _, nv, nc = h.split(); g.write(f'p cnf {int(nv)} {int(nc) + len(cs)}\n'.encode())
        while b := f.read(1 << 24): g.write(b)
        g.write(''.join(' '.join(map(str, c)) + ' 0\n' for c in cs).encode())
def leaves(W):
    n = bad = 0
    for base, fam in (('c36_rle13.cnf', 'rung36-A'), ('c36_tle22.cnf', 'rung36-B')):
        L = [(r['case'], r['units'].split(), r['cnf_sha256']) for r in T if r['family'] == fam]; pre = {}
        for k in sorted({len(u) for _, u, _ in L}):
            h = hashlib.sha256()
            with open(W / base, 'rb') as f:
                for l in f:
                    if l.startswith(b'p cnf '): _, _, v, c = l.split(); h.update(b'p cnf %d %d\n' % (int(v), int(c) + k) if k else l); break
                    h.update(l)
                while b := f.read(1 << 22): h.update(b)
            pre[k] = h
        for c, u, want in L:
            h = pre[len(u)].copy(); h.update(''.join(x + ' 0\n' for x in u).encode()); n += 1
            if h.hexdigest() != want: bad += 1; print('MISMATCH', c)
    print('rung 36:', n, 'leaf formulas (case formula + unit clauses), mismatches', bad); return bad == 0
def scout(W):   # C3PIECES base (C3PIECES/tools/make_base.py with C3a/c3cnf.py) + the 186 unit clauses of the piece
    subprocess.run([sys.executable, '-I', '-B', str(R / 'C3PIECES/tools/make_base.py'), str(R), str(W / 'c3-base.cnf')], cwd=W, check=True, stdout=subprocess.DEVNULL)
    u = (HERE / 'data/scout_units.txt').read_bytes()
    with open(W / 'c3-base.cnf', 'rb') as f, open(W / 'scout.cnf', 'wb') as g:
        for l in f:
            if l.startswith(b'p cnf '): _, _, v, c = l.split(); g.write(b'p cnf %d %d\n' % (int(v), int(c) + u.count(b'\n'))); break
            g.write(l)
        while b := f.read(1 << 22): g.write(b)
        g.write(u)
J = {'scout': [scout, 'scout.cnf'], 'c3hex': [['SYM5/symcnf.py', 15, 6, 3, '-o', 'c3_n15k6.cnf'], 'c3_n15k6.cnf', ['SYM5/symcnf.py', 16, 6, 3, '--center-in-set', '-o', 'c3_n16k6c.cnf'], 'c3_n16k6c.cnf'],
 'mirror8': [['ES8SYM/mirror/enc_rmax.py', 23, 'r23.cnf'], 'r23.cnf', ['ES8SYM/mirror/encode.py', 23, 8, 'es_n23_K8.cnf', 'full'], 'es_n23_K8.cnf'],
 'c4': [['SYM5/symcnf_layers.py', 32, 7, 4, '-o', 'c4_n32L.cnf', '--map', 'c4_n32L.json'], cuts, 'c4_n32L_cuts.cnf'],
 'c5L': [['SYM5/symcnf_layers.py', 35, 7, 5, '-o', 'c5_n35L.cnf', '--map', 'c5_n35L.json'], 'c5_n35L.cnf'], 'c5': [['SYM5/symcnf.py', 35, 7, 5, '-o', 'c5_n35.cnf', '--map', 'c5_n35.json'], 'c5_n35.cnf'],
 'sevenA': [['C7UPPER/gen.py', 7, 8, 10, 'm7K8t10.cnf'], ['C7UPPER/addunits.py', 'm7K8t10.cnf', 'm7K8t10_H1.cnf', 7857], 'm7K8t10_H1.cnf'], 'sevenB': [['C7UPPER/gen_b.py', 7, 8, 10, 'B_m7K8t10.cnf'], 'B_m7K8t10.cnf'],
 'rung36': [['ETV7SAT20261113/tools/owner.py', 3, 5, 7, 36, 'base36.cnf', '--names', '--nosig'], ['ETV7SAT20261113/tools/addrows.py', 'base36.cnf', 'c36_rle13.cnf', 'S1:25', 'S2:25', 'B1:16', 'B2:13', 'ALL:36'], 'c36_rle13.cnf',
            ['ETV7SAT20261113/tools/addrows.py', 'base36.cnf', 'c36_tle22.cnf', 'S1:22', 'S2:25', 'B1:16', 'B2:16', 'ALL:36'], 'c36_tle22.cnf', leaves],
 'mirror34': [['SYMZ/zcnf_v1.py', 'mirror', 17, 7, '-o', 'm_t17k7.cnf', '--map', 'm_t17k7.json'], 'm_t17k7.cnf'], 'mirror33': [['SYMZ/zcnf.py', 'mirror', 16, 7, '--axis', 1, '-o', 'm_t16k7a1.cnf', '--map', 'm_t16k7a1.json'], 'm_t16k7a1.cnf']}
CASEA = 'aba65111d42151131a55e7596043721bd86fe94d05c8fea0b2750212d2808bbe'; known = {r['cnf_sha256'] for r in T} | {CASEA}; ok = True
for g in args[2:] or list(J):
    with tempfile.TemporaryDirectory(dir=O) as td:
        W = Path(td); t = time.time()
        for s in J[g]:
            if callable(s): r = s(W); ok &= r is not False
            elif isinstance(s, list): subprocess.run([sys.executable, '-B', str(R / s[0]), *map(str, s[1:])], cwd=W, check=True, stdout=subprocess.DEVNULL)
            else:
                h = sha(W / s); m = h in known; ok &= m; print(g, s, h, 'equals the table' if m else 'DIFFERS', f'{time.time() - t:.0f} s', flush=True)
                if keep: (O / s).unlink(missing_ok=True); os.link(W / s, O / s)
sys.exit(0 if ok else 1)
