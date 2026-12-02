#!/usr/bin/env python3
"""extras_w7.py TRACKB_DIR CADICAL CAKE_LPR [P...]: rebuild the 33 one-point-extension formulas of data/w7.sig with the public generators
(TRACKB_DIR = archive/es7-2026-10-19/tools/trackB of a checkout), compare each SHA-256 with extras.tsv, solve each with CaDiCaL (LRAT proof, under a second)
and let cake_lpr check it.  Only the exact line "s VERIFIED UNSAT" counts."""
import csv, hashlib, subprocess, sys, tempfile
from pathlib import Path
HERE = Path(__file__).resolve().parent.parent; B, S, C = sys.argv[1:4]
T = {r['name']: r for r in csv.DictReader(open(HERE / 'extras.tsv'), delimiter='\t') if r['group'] == 'w7'}; bad = n = 0
with tempfile.TemporaryDirectory() as td:
    d = Path(td); base = d / 'n33k7.cnf'
    subprocess.run([sys.executable, '-B', f'{B}/gen_cnf.py', '33', '7', '-o', str(base)], check=True, stdout=subprocess.DEVNULL)
    for p in sys.argv[4:] or [str(i) for i in range(1, 34)]:
        f, l = d / 'f.cnf', d / 'f.lrat'
        subprocess.run([sys.executable, '-B', f'{B}/ext_cnf.py', str(HERE / 'data/w7.sig'), '32', p, str(base), str(f)], check=True)
        h = hashlib.sha256(f.read_bytes()).hexdigest(); r = subprocess.run([S, '-q', '--lrat', '--binary=false', str(f), str(l)], capture_output=True, text=True)
        q = subprocess.run([C, '--CML_HEAP_SIZE=550', '--CML_STACK_SIZE=200', str(f), str(l)], capture_output=True, text=True)
        ok = h == T['p' + p]['cnf_sha256'] and r.returncode == 20 and 's VERIFIED UNSAT' in q.stdout.splitlines(); n += 1; bad += not ok
        print('p' + p, h, 'formula equals the table' if h == T['p' + p]['cnf_sha256'] else 'FORMULA DIFFERS', 'solver', r.returncode, '|', q.stdout.strip() or q.stderr.strip()[-120:], flush=True)
print(n, 'formulas,', bad, 'failures'); sys.exit(1 if bad else 0)
