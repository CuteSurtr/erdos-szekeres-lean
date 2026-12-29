#!/usr/bin/env python3
"""rows629.py EXE OUT: the 629 texts behind N66R15Geo.RowCertsUnsat (certText of templates 0..420 and cores 0..207), hashed as the
Lean printer EXE writes them, and the stored pair with that text. The stored formula is found by its CONTENT: every stored
*.cnf.zst is unpacked and hashed, and the printed hash is looked up; no hash of a record is used. One line per text; the last line
(kind Tsub) is the sub-formula of template 208 that was certified. cake_lpr is not run."""
import hashlib, json, os, subprocess, sys
EXE, OUT = sys.argv[1:3]
J = '/home/jay/research/data/n66-20261113/vfy15/rows/jobs'
IDX = '/home/jay/research/data/formalize-20261122/n66-rowsvalid/data/trim208.idx'

def sha(cmd):
    h, n = hashlib.sha256(), 0
    p = subprocess.Popen(cmd, stdout=subprocess.PIPE)
    while b := p.stdout.read(1 << 20):
        h.update(b); n += len(b)
    if p.wait() != 0: raise SystemExit(f'{cmd} rc={p.returncode}')
    return h.hexdigest(), n

stored = {}
names = sorted(f for f in os.listdir(J) if f.endswith('.cnf.zst'))
for f in names:
    h, _ = sha(['zstd', '-dcq', f'{J}/{f}'])
    if h in stored: raise SystemExit(f'two stored files with hash {h}')
    stored[h] = f[:-len('.cnf.zst')]
print('stored formulas', len(names), flush=True)

jobs = [('T', k, ['t', str(k)]) for k in range(421)] + [('C', k, ['c', str(k)]) for k in range(208)] + [('Tsub', 208, ['st', '208', IDX])]
for kind, k in (('t', '421'), ('c', '208')):  # the lists end there
    if subprocess.run([EXE, kind, k], capture_output=True).returncode != 2: raise SystemExit('list is longer')
bad, used = 0, set()
with open(OUT + '.part', 'w') as o:
    o.write('kind\tindex\ttext_sha256\ttext_bytes\tformula_path\tformula_exists\tformula_has_this_hash\tproof_path\tproof_exists\tproof_sha256_unpacked\tproof_hash_as_recorded\n')
    for kind, k, args in jobs:
        h, n = sha([EXE] + args)
        key = stored.get(h)
        if key is None:
            bad += 1; o.write(f'{kind}\t{k}\t{h}\t{n}\t-\tno\tno\t-\tno\t-\t-\n'); continue
        used.add(key); q = f'{J}/{key}.lrat.zst'; ex = os.path.exists(q); ph = sha(['zstd', '-dcq', q])[0] if ex else '-'
        rec = (open(f'{J}/{key}.sha256').read().split()[2] if key.endswith('.trimmed') else json.load(open(f'{J}/{key}.json'))['lrat_sha256'])
        good = ex and ph == rec; bad += not good
        o.write(f'{kind}\t{k}\t{h}\t{n}\t{J}/{key}.cnf.zst\tyes\tyes\t{q}\t{"yes" if ex else "no"}\t{ph}\t{"yes" if good else "no"}\n'); o.flush()
os.rename(OUT + '.part', OUT)
print('texts', len(jobs) - 1, '+ 1 sub-formula; bad', bad, '; stored files not used', sorted(set(stored.values()) - used), flush=True)
