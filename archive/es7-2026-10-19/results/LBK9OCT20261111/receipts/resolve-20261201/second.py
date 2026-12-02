#!/usr/bin/env python3
"""second.py [--workers N] [--follow]: a second check of the re-solved D11 proofs (d11/results.jsonl) with lrats, a streaming LRAT checker proved sound in Lean.
Per cube: the CNF is built again (base + units) and its SHA-256 must be the recorded one; the kept proof must decompress to the recorded raw SHA-256; sub (untrusted)
restricts formula and proof to what the empty clause needs; THIS script compares every clause of the restricted formula with the clause of that number in the CNF
(so the restricted formula is a subset of the recorded one); lrats must accept it with its exact line. One fsync'd line per cube in second.jsonl."""
import argparse, fcntl, hashlib, json, multiprocessing as mp, os, subprocess, sys, time
W = os.path.dirname(os.path.abspath(__file__)); D = W + '/../d11'; sys.path.insert(0, D); sys.dont_write_bytecode = True
import run as d11
X = os.path.expanduser('~/research/data/formalize-20261122/lratstream/bin/lrats'); XS = '79f0aa02'
def sha(p):
    h = hashlib.sha256()
    with open(p, 'rb') as f:
        while b := f.read(1 << 22): h.update(b)
    return h.hexdigest()
def rows():
    R = {}
    for l in open(D + '/results.jsonl'):
        try: r = json.loads(l)
        except ValueError: continue
        if r.get('accepted'): R[r['id']] = r
    return R
def done():
    S = set()
    if os.path.exists(W + '/second.jsonl'):
        for l in open(W + '/second.jsonl'):
            try: r = json.loads(l)
            except ValueError: continue
            if r.get('ok'): S.add(r['id'])
    return S
JOBS = {j['id']: j for j in d11.jobs()}
def one(i):
    r = rows()[i]; j = JOBS[i]; n = i.replace('/', '__'); t = f'{W}/tmp/{n}'; o = {'id': i}; t0 = time.time()
    try:
        o['cnf_sha256'] = d11.build(j['base'], j['units'], t + '.cnf'); assert o['cnf_sha256'] == r['cnf_sha256'] == j['cnf'], 'formula differs'
        h = hashlib.sha256(); p = subprocess.Popen(['zstd', '-dcq', f'{D}/out/{n}/proof.lrat.zst'], stdout=subprocess.PIPE)
        with open(t + '.lrat', 'wb') as f:
            while b := p.stdout.read(1 << 22): h.update(b); f.write(b)
        assert p.wait() == 0; o['lrat_sha256'] = h.hexdigest(); assert o['lrat_sha256'] == r['lrat_sha256'], 'proof differs'
        o['sub'] = json.loads(subprocess.run([W + '/sub', t + '.cnf', t + '.lrat', t + '.s.cnf', t + '.s.lrat', t + '.idx'], check=True, capture_output=True, text=True).stdout)
        os.remove(t + '.lrat'); idx = [int(x) for x in open(t + '.idx')]; assert idx == sorted(set(idx)); it = iter(idx); nxt = next(it, None); eq = 0
        with open(t + '.cnf', 'rb') as f, open(t + '.s.cnf', 'rb') as g:
            head = f.readline().split(); sh = g.readline().split(); assert head[:2] == sh[:2] == [b'p', b'cnf'] and head[2] == sh[2] and int(sh[3]) == len(idx)
            for k, l in enumerate(f, 1):
                if k == nxt: assert g.readline() == l, 'clause differs'; eq += 1; nxt = next(it, None)
            assert nxt is None and g.readline() == b'' and eq == len(idx)
        o['subset_clauses'] = eq; o['sub_cnf_sha256'] = sha(t + '.s.cnf'); o['sub_lrat_sha256'] = sha(t + '.s.lrat'); os.remove(t + '.cnf'); assert sha(X).startswith(XS)
        p = subprocess.run(['/usr/bin/time', '-o', t + '.time', '-f', '%e %M', X, t + '.s.cnf'], stdin=open(t + '.s.lrat', 'rb'), capture_output=True, text=True)
        o['line'] = p.stdout.strip().split('\n')[-1]; o['time_s_kb'] = open(t + '.time').read().split('\n')[-2]; o['lrats_sha256'] = sha(X)
        o['ok'] = p.returncode == 0 and o['line'].startswith('s VERIFIED UNSAT (LratS')
    except Exception as e: o['error'] = repr(e); o['ok'] = False
    finally:
        for s in ('.cnf', '.lrat', '.s.cnf', '.s.lrat', '.idx', '.time'):
            if os.path.exists(t + s): os.remove(t + s)
    o['wall_s'] = round(time.time() - t0); o['time'] = time.strftime('%F %T')
    with open(W + '/second.jsonl', 'a') as f: fcntl.flock(f, fcntl.LOCK_EX); f.write(json.dumps(o) + '\n'); f.flush(); os.fsync(f.fileno())
    print(i, o['ok'], o.get('error', ''), flush=True)
if __name__ == '__main__':
    ap = argparse.ArgumentParser(); ap.add_argument('--workers', type=int, default=3); ap.add_argument('--follow', action='store_true'); a = ap.parse_args()
    if not os.path.exists(W + '/tools.sha256'): open(W + '/tools.sha256', 'w').write(''.join(f'{sha(x)}  {x}\n' for x in (os.path.abspath(__file__), W + '/sub.cpp', W + '/sub', X)))
    tried = set()
    while True:
        T = [i for i in sorted(rows()) if i not in done() and i not in tried]
        if not T:
            if a.follow and len(rows()) < len(JOBS): time.sleep(60); continue
            break
        with mp.Pool(a.workers) as p: p.map(one, T, chunksize=1)
        tried |= set(T)
    R = [json.loads(l) for l in open(W + '/second.jsonl')]; print('finished', sum(r['ok'] for r in R), 'of', len(JOBS), flush=True)
