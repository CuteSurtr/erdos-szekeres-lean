#!/usr/bin/env python3
"""Check one archived refutation on the FULL formula with cake_lpr.  Standard library only.

  recheck.py --cnf FULL.cnf --cert CERT [--sha256 CNF_SHA256] [--units "u1 u2 ..."] --cake CAKE_LPR [--lrat-trim T] [--drat-trim D]
             [--remap LRAT_REMAP] [--select LRAT_SELECT --used LRAT_USED] [--core-only] [--work DIR] [--heap 3000] [--stack 600]

CERT is one of
  X.zip    with positions.txt and core.lrat     (selected clauses + LRAT proof of the selected formula)
  X.zip    with positions.txt and compact.drat  (selected clauses + binary DRAT proof; needs --drat-trim)
  X.lrat   an LRAT proof of the full formula    (trimmed first if --lrat-trim is given)
Steps: hash FULL.cnf (with --units: first append the unit clauses and correct the header); write the selected formula from the positions
(0-based numbers of clauses of the full formula); for DRAT run drat-trim -L; renumber the proof to the full formula (lrat_remap, not trusted);
run cake_lpr on the full formula.  With --core-only (little memory) cake_lpr checks only the selected formula; that its clauses are clauses of the full
formula is then checked by this script (positions of the zip, or for a .lrat file the clauses that the trimmed proof cites; needs --select and --used).
The only accepted outcome is the exact line "s VERIFIED UNSAT"; exit code 0 then, 1 otherwise."""
import argparse, hashlib, shutil, subprocess, sys, tempfile, zipfile
from pathlib import Path
def sha(p):
    h = hashlib.sha256()
    with open(p, 'rb') as f:
        while b := f.read(1 << 22): h.update(b)
    return h.hexdigest()
def header(p):
    with open(p, 'rb') as f:
        for l in f:
            if l.startswith(b'p cnf '): _, _, v, n = l.split(); return int(v), int(n)
    sys.exit('no DIMACS header')
def append_units(src, dst, units):
    with open(src, 'rb') as f, open(dst, 'wb') as g:
        for l in f:
            if l.startswith(b'p cnf '):
                _, _, v, n = l.split(); g.write(b'p cnf %d %d\n' % (int(v), int(n) + len(units))); break
            g.write(l)
        shutil.copyfileobj(f, g, 1 << 22)
        g.write(''.join(f'{u} 0\n' for u in units).encode())
def main():
    a = argparse.ArgumentParser(); a.add_argument('--cnf', required=True); a.add_argument('--cert', required=True); a.add_argument('--sha256'); a.add_argument('--units', default=''); a.add_argument('--cake', required=True)
    a.add_argument('--lrat-trim'); a.add_argument('--drat-trim'); a.add_argument('--remap'); a.add_argument('--select'); a.add_argument('--used'); a.add_argument('--core-only', action='store_true'); a.add_argument('--work', default='.'); a.add_argument('--heap', type=int, default=3000); a.add_argument('--stack', type=int, default=600); a = a.parse_args()
    with tempfile.TemporaryDirectory(dir=a.work) as td:
        d = Path(td); cnf = Path(a.cnf)
        if a.units.split(): append_units(a.cnf, d / 'full.cnf', [int(x) for x in a.units.split()]); cnf = d / 'full.cnf'
        h = sha(cnf); v, n = header(cnf); print('formula', h, 'variables', v, 'clauses', n)
        if a.sha256 and h != a.sha256: sys.exit('formula hash differs from ' + a.sha256)
        print('certificate', sha(a.cert)); proof = Path(a.cert)
        if a.cert.endswith('.zip'):
            with zipfile.ZipFile(a.cert) as z:
                names = sorted(z.namelist()); assert names in (['core.lrat', 'positions.txt'], ['compact.drat', 'positions.txt']), names
                for x in names: (d / x).write_bytes(z.read(x)) if x == 'positions.txt' else shutil.copyfileobj(z.open(x), open(d / x, 'wb'), 1 << 22)
            pos = list(map(int, (d / 'positions.txt').read_text().split())); assert pos == sorted(set(pos)) and pos[0] >= 0 and pos[-1] < n
            it = iter(pos); nx = next(it); k = 0
            with open(cnf, 'rb') as f, open(d / 'core.cnf', 'wb') as g:
                g.write(b'p cnf %d %d\n' % (v, len(pos)))
                for l in f:
                    if l[:1] in b'cp' or not l.strip(): continue
                    if k == nx: g.write(l); nx = next(it, None)
                    k += 1
            assert nx is None and k == n
            lrat = d / 'core.lrat'
            if names[0] == 'compact.drat':
                lrat = d / 'checked.lrat'; q = subprocess.run([a.drat_trim, str(d / 'core.cnf'), str(d / 'compact.drat'), '-i', '-L', str(lrat)], capture_output=True, text=True)
                if 's VERIFIED' not in q.stdout.splitlines(): sys.exit('drat-trim: ' + q.stdout[-300:])
            proof = d / 'full.lrat'; target, tn, ps = cnf, n, d / 'positions.txt'
            if a.core_only: target, tn, ps = d / 'core.cnf', len(pos), d / 'identity.txt'; ps.write_text(''.join(f'{x}\n' for x in range(len(pos)))); print('core formula', sha(target), len(pos), 'clauses')
            with open(lrat, 'rb') as i, open(proof, 'wb') as o: q = subprocess.run([a.remap, str(ps), str(tn), str(d / 'core.cnf')], stdin=i, stdout=o, stderr=subprocess.PIPE, text=True)
            cnf = target
            print('renumbered:', q.stderr.strip())
            if q.returncode: sys.exit(1)
        elif a.core_only:
            q = subprocess.run([a.lrat_trim, '-a', '-f', str(cnf), a.cert, str(d / 'trim.lrat')], capture_output=True, text=True)
            if q.returncode != 20: sys.exit('lrat-trim: ' + (q.stdout + q.stderr)[-300:])
            with open(d / 'trim.lrat', 'rb') as i, open(d / 'positions.txt', 'wb') as o: subprocess.run([a.used, str(n)], stdin=i, stdout=o, check=True)
            pos = list(map(int, (d / 'positions.txt').read_text().split())); it = iter(pos); nx = next(it); k = 0
            with open(cnf, 'rb') as f, open(d / 'core.cnf', 'wb') as g:
                g.write(b'p cnf %d %d\n' % (v, len(pos)))
                for l in f:
                    if l[:1] in b'cp' or not l.strip(): continue
                    if k == nx: g.write(l); nx = next(it, None)
                    k += 1
            assert nx is None and k == n
            proof = d / 'core.lrat'; cnf = d / 'core.cnf'; print('core formula', sha(cnf), len(pos), 'clauses')
            with open(d / 'trim.lrat', 'rb') as i, open(proof, 'wb') as o: q = subprocess.run([a.select, str(d / 'positions.txt'), str(n)], stdin=i, stdout=o, stderr=subprocess.PIPE, text=True)
            if q.returncode: sys.exit('lrat_select: ' + q.stderr)
        elif a.lrat_trim:
            proof = d / 'full.lrat'; q = subprocess.run([a.lrat_trim, '-a', '-f', str(cnf), a.cert, str(proof)], capture_output=True, text=True)
            if q.returncode != 20: sys.exit('lrat-trim: ' + (q.stdout + q.stderr)[-300:])
        print('LRAT given to the checker', sha(proof), proof.stat().st_size, 'bytes')
        q = subprocess.run([a.cake, f'--CML_HEAP_SIZE={a.heap}', f'--CML_STACK_SIZE={a.stack}', str(cnf), str(proof)], capture_output=True, text=True)
        print(q.stdout.strip() or '(no output)', '|', q.stderr.strip()[-200:]); sys.exit(0 if 's VERIFIED UNSAT' in q.stdout.splitlines() else 1)
main()
