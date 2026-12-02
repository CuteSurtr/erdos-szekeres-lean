#!/usr/bin/env python3
"""run.py [--workers N] [--only lo,hi,r ...]: solve the 38 cubes of Oct9.cubes (OCT9LEAN). Per cube: the executable prints the text (SHA-256 recorded), CaDiCaL 2.1.3 --lrat (text), cake_lpr on exactly these
files (accepted only with the exact line 's VERIFIED UNSAT'), then the second check: sub restricts proof and formula to what the empty clause needs (untrusted), THIS script compares every clause of the restricted
formula with the clause of that number of the text, lrats (proved sound in Lean) must accept it. The full proof is kept as zstd and read back. One fsync'd ledger line per cube; finished cubes are skipped.
Exit code 10 of the solver (SAT) stops everything."""
import argparse, fcntl, hashlib, json, multiprocessing as mp, os, subprocess, sys, time
W = os.path.dirname(os.path.abspath(__file__)); LED = W + '/results.jsonl'; EXE = W + '/oct9'; CAKE = os.path.expanduser('~/.local/bin/cake_lpr'); SUB = W + '/sub'
LRATS = os.path.expanduser('~/research/data/formalize-20261122/lratstream/bin/lrats')
def sha(p):
    h = hashlib.sha256()
    with open(p, 'rb') as f:
        while b := f.read(1 << 22): h.update(b)
    return h.hexdigest()
CUBES = [(lo, hi, r) for lo, hi in ((3, 13), (1, 12), (4, 15)) for r in range(hi - lo + 2)]
def done():
    D = set()
    if os.path.exists(LED):
        for l in open(LED):
            try: r = json.loads(l)
            except ValueError: continue
            if r.get('accepted'): D.add(r['id'])
    return D
def ledger(r):
    with open(LED, 'a') as f: fcntl.flock(f, fcntl.LOCK_EX); f.write(json.dumps(r) + '\n'); f.flush(); os.fsync(f.fileno())
def timed(cmd, out, err, stdin=None):
    t = time.time(); p = subprocess.run(['/usr/bin/time', '-o', out + '.time', '-f', '%M'] + cmd, stdin=stdin, stdout=open(out, 'w'), stderr=open(err, 'w'))
    return p.returncode, round(time.time() - t, 1), int(open(out + '.time').read().split()[-1]) // 1024
def init(a, b): global PR, CK; PR, CK = a, b
def one(q):
    if os.path.exists(W + '/STOP'): return
    i = 'w%d_%d_r%d' % q; d = f'{W}/out/{i}'; t = f'{W}/tmp/{i}'; os.makedirs(d, exist_ok=True); r = {'id': i, 'args': list(q), 'exe_sha256': sha(EXE)}
    try:
        with PR: rc, r['print_s'], r['print_mb'] = timed([EXE] + [str(x) for x in q], t + '.cnf', d + '/print.err')
        os.replace(t + '.cnf.time', d + '/print.time'); assert rc == 0, 'print'
        r['cnf_sha256'] = sha(t + '.cnf'); r['cnf_bytes'] = os.path.getsize(t + '.cnf'); r['header'] = open(t + '.cnf').readline().strip()
        rc, r['cadical_s'], r['cadical_mb'] = timed(['cadical', '--lrat', '--binary=false', t + '.cnf', t + '.lrat'], d + '/cadical.out', d + '/cadical.err')
        if rc == 10: open(W + '/STOP', 'w').write(f'SAT: {i}\n')
        assert rc == 20, f'cadical exit {rc}'
        r['lrat_bytes'] = os.path.getsize(t + '.lrat'); r['lrat_sha256'] = sha(t + '.lrat')
        with CK: rc, r['cake_s'], r['cake_mb'] = timed([CAKE, '--CML_HEAP_SIZE=9000', '--CML_STACK_SIZE=1000', t + '.cnf', t + '.lrat'], d + '/cake.out', d + '/cake.err')
        r['verdict'] = 's VERIFIED UNSAT' if 's VERIFIED UNSAT' in open(d + '/cake.out').read().split('\n') else open(d + '/cake.out').read()[:200]
        # second check
        with PR: r['sub'] = json.loads(subprocess.run([SUB, t + '.cnf', t + '.lrat', t + '.s.cnf', t + '.s.lrat', t + '.idx'], check=True, capture_output=True, text=True).stdout)
        idx = [int(x) for x in open(t + '.idx')]; assert idx == sorted(set(idx)); it = iter(idx); nxt = next(it, None); eq = 0
        with open(t + '.cnf', 'rb') as f, open(t + '.s.cnf', 'rb') as g:
            head = f.readline().split(); sh = g.readline().split(); assert head[:2] == sh[:2] == [b'p', b'cnf'] and head[2] == sh[2] and int(sh[3]) == len(idx)
            for k, l in enumerate(f, 1):
                if k == nxt: assert g.readline() == l, 'clause differs'; eq += 1; nxt = next(it, None)
            assert nxt is None and g.readline() == b'' and eq == len(idx)
        r['subset_clauses'] = eq; r['sub_cnf_sha256'] = sha(t + '.s.cnf'); r['sub_lrat_sha256'] = sha(t + '.s.lrat')
        rc, r['lrats_s'], r['lrats_mb'] = timed([LRATS, t + '.s.cnf'], d + '/lrats.out', d + '/lrats.err', stdin=open(t + '.s.lrat', 'rb')); r['lrats_line'] = open(d + '/lrats.out').read().strip().split('\n')[-1]
        r['lrats_sha256'] = sha(LRATS); r['second'] = rc == 0 and r['lrats_line'].startswith('s VERIFIED UNSAT (LratS')
        subprocess.run(['zstd', '-q', '-f', '-3', '-T1', t + '.lrat', '-o', d + '/proof.lrat.zst'], check=True)
        p = subprocess.Popen(['zstd', '-dcq', d + '/proof.lrat.zst'], stdout=subprocess.PIPE); h = hashlib.sha256()
        while b := p.stdout.read(1 << 22): h.update(b)
        assert p.wait() == 0 and h.hexdigest() == r['lrat_sha256'], 'stored proof differs'
        with open(d + '/proof.lrat.zst', 'rb') as f: os.fsync(f.fileno())
        r['zst_bytes'] = os.path.getsize(d + '/proof.lrat.zst'); r['zst_sha256'] = sha(d + '/proof.lrat.zst'); r['accepted'] = r['verdict'] == 's VERIFIED UNSAT' and r['second'] and sha(t + '.cnf') == r['cnf_sha256']
    except Exception as e: r['error'] = repr(e)[:300]; r['accepted'] = False
    finally:
        for s in ('.cnf', '.lrat', '.s.cnf', '.s.lrat', '.idx'):
            if os.path.exists(t + s): os.remove(t + s)
    r['time'] = time.strftime('%F %T'); ledger(r); print(i, r.get('verdict'), r.get('second'), r.get('error', ''), flush=True)
if __name__ == '__main__':
    ap = argparse.ArgumentParser(); ap.add_argument('--workers', type=int, default=6); ap.add_argument('--only', nargs='*', default=[]); a = ap.parse_args()
    open(W + '/tools.sha256', 'w').write(''.join(f'{sha(x)}  {x}\n' for x in (os.path.abspath(__file__), EXE, SUB, CAKE, LRATS, '/usr/bin/cadical')))
    D = done(); T = [q for q in CUBES if 'w%d_%d_r%d' % q not in D and (not a.only or ','.join(map(str, q)) in a.only)]; print(len(T), 'cubes to solve', flush=True)
    with mp.Pool(a.workers, initializer=init, initargs=(mp.Semaphore(1), mp.Semaphore(1))) as p: p.map(one, T, chunksize=1)
    print('finished', len(done()), 'of', len(CUBES), 'accepted', flush=True)
