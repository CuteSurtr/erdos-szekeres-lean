#!/usr/bin/env python3
"""run.py [--only ID ...] [--workers N]: solve the 68 cubes of RESULTS D11 (LBK9OCT20261111, Theorems 1-4) again and keep the proofs.
Jobs: receipts/k9lb_recheck_20261124.tsv (base + unit file, recorded SHA-256 of formula and proof). For each cube: build the CNF and require the
recorded SHA-256; CaDiCaL 2.1.3 --lrat (exit 20); SHA-256 of the raw proof (compared with the recorded one, reported); cake_lpr on exactly
these files, accepted only with the exact line 's VERIFIED UNSAT'; proof kept as zstd, read back and hashed again. One fsync'd ledger line per
cube; finished cubes are skipped, so the run can be started again at any time. Exit code 10 of the solver (SAT) stops everything."""
import argparse, csv, fcntl, hashlib, json, multiprocessing as mp, os, subprocess, sys, time
W = os.path.dirname(os.path.abspath(__file__)); REC = os.path.expanduser('~/research/lean/erdos-szekeres-lean/archive/es7-2026-10-19/results/LBK9OCT20261111')
CAKE = os.path.expanduser('~/.local/bin/cake_lpr'); LED = W + '/results.jsonl'
def sha(p):
    h = hashlib.sha256()
    with open(p, 'rb') as f:
        while b := f.read(1 << 22): h.update(b)
    return h.hexdigest()
def build(base, units, out):   # as tools/withunits.sh: header with the units counted, base clauses, unit clauses
    u = open(units, 'rb').read(); h = hashlib.sha256()
    with open(base, 'rb') as f, open(out, 'wb') as w:
        head = f.readline().split(); assert head[:2] == [b'p', b'cnf']
        x = b'p cnf %d %d\n' % (int(head[2]), int(head[3]) + u.count(b'\n')); w.write(x); h.update(x)
        while b := f.read(1 << 22): w.write(b); h.update(b)
        w.write(u); h.update(u)
    return h.hexdigest()
def jobs():
    J = []
    for r in csv.DictReader(open(REC + '/receipts/k9lb_recheck_20261124.tsv'), delimiter='\t'):
        d = dict(x.split('=', 1) for x in r['cnf_kept'].split()); J.append({'id': r['id'], 'base': d['base'], 'units': d['units'], 'cnf': r['cnf_sha256'], 'lrat': r['lrat_sha256_recorded']})
    return J
def done():
    D = {}
    if os.path.exists(LED):
        for l in open(LED):
            try: r = json.loads(l)
            except ValueError: continue
            if r.get('accepted'): D[r['id']] = r
    return D
def ledger(r):
    with open(LED, 'a') as f: fcntl.flock(f, fcntl.LOCK_EX); f.write(json.dumps(r) + '\n'); f.flush(); os.fsync(f.fileno())
def timed(cmd, out, err):   # exit code, seconds, peak MB
    t = time.time(); tf = out + '.time'
    p = subprocess.run(['/usr/bin/time', '-o', tf, '-f', '%M'] + cmd, stdout=open(out, 'w'), stderr=open(err, 'w'))
    return p.returncode, round(time.time() - t, 1), int(open(tf).read().split()[-1]) // 1024
SEM = None
def init(s): global SEM; SEM = s
def one(j):
    if os.path.exists(W + '/STOP'): return
    d = f"{W}/out/{j['id'].replace('/', '__')}"; t = f"{W}/tmp/{j['id'].replace('/', '__')}"; os.makedirs(d, exist_ok=True); r = {'id': j['id']}
    try:
        r['cnf_sha256'] = build(j['base'], j['units'], t + '.cnf'); assert r['cnf_sha256'] == j['cnf'], 'formula differs from the record'
        rc, r['cadical_s'], r['cadical_mb'] = timed(['cadical', '--lrat', '--binary=false', t + '.cnf', t + '.lrat'], d + '/cadical.out', d + '/cadical.err')
        if rc == 10: open(W + '/STOP', 'w').write(f"SAT: {j['id']}\n")
        assert rc == 20, f'cadical exit {rc}'
        r['lrat_bytes'] = os.path.getsize(t + '.lrat'); r['lrat_sha256'] = sha(t + '.lrat'); r['lrat_equals_record'] = r['lrat_sha256'] == j['lrat']
        with SEM: rc, r['cake_s'], r['cake_mb'] = timed([CAKE, '--CML_HEAP_SIZE=11000', '--CML_STACK_SIZE=1000', t + '.cnf', t + '.lrat'], d + '/cake.out', d + '/cake.err')
        r['verdict'] = 's VERIFIED UNSAT' if 's VERIFIED UNSAT' in open(d + '/cake.out').read().split('\n') else open(d + '/cake.out').read()[:200]
        subprocess.run(['zstd', '-q', '-f', '-3', '-T1', t + '.lrat', '-o', d + '/proof.lrat.zst'], check=True)
        p = subprocess.Popen(['zstd', '-dcq', d + '/proof.lrat.zst'], stdout=subprocess.PIPE); h = hashlib.sha256()
        while b := p.stdout.read(1 << 22): h.update(b)
        assert p.wait() == 0 and h.hexdigest() == r['lrat_sha256'], 'stored proof differs'
        with open(d + '/proof.lrat.zst', 'rb') as f: os.fsync(f.fileno())
        r['zst_bytes'] = os.path.getsize(d + '/proof.lrat.zst'); r['zst_sha256'] = sha(d + '/proof.lrat.zst'); r['accepted'] = r['verdict'] == 's VERIFIED UNSAT' and sha(t + '.cnf') == j['cnf'] and sha(t + '.lrat') == r['lrat_sha256']
    except Exception as e: r['error'] = repr(e)
    finally:
        for x in ('.cnf', '.lrat'):
            if os.path.exists(t + x): os.remove(t + x)
    r['time'] = time.strftime('%F %T'); ledger(r); print(r['id'], r.get('verdict'), r.get('error', ''), flush=True)
if __name__ == '__main__':
    ap = argparse.ArgumentParser(); ap.add_argument('--only', nargs='*'); ap.add_argument('--workers', type=int, default=6); a = ap.parse_args()
    D = done(); J = [j for j in jobs() if j['id'] not in D and (not a.only or j['id'] in a.only)]; print(len(J), 'cubes to solve', flush=True)
    if not os.path.exists(W + '/tools.sha256'): open(W + '/tools.sha256', 'w').write(''.join(f'{sha(x)}  {x}\n' for x in (os.path.abspath(__file__), CAKE, '/usr/bin/cadical')))
    with mp.Pool(a.workers, init, (mp.Semaphore(1),)) as p:
        for _ in p.imap_unordered(one, J, 1): pass
    print('finished', len(done()), 'of', len(jobs()), 'accepted')
