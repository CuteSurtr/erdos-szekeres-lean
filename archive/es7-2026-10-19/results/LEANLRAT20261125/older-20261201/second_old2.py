#!/usr/bin/env python3
"""second_old2.py [--workers N] [--budget MB]: second_old.py with (1) a memory budget (lrats needs about 40 bytes of RAM per byte of formula; jobs wait until the sum of the estimates
fits), (2) a header written as 'p cnf NV NC' when the kept one has other blanks ("header" in the line), (3) formulas that contain the empty clause reported as 'trivial: empty clause in the
formula' without a checker run. Results are appended to second.jsonl ("v": 2); proofs with an accepted line are skipped. Reads only."""
import argparse, fcntl, hashlib, json, os, re, subprocess, sys, threading, time
from concurrent.futures import ThreadPoolExecutor
W = os.path.dirname(os.path.abspath(__file__)); sys.dont_write_bytecode = True; sys.path.insert(0, W)
import second_old as so
B, X = so.B, so.X; CV = threading.Condition(); USED = [0]; LK = threading.Lock()
def one(a, budget):
    prf, cnf = a; o = {'proof': prf[len(B) + 1:], 'cnf': cnf[len(B) + 1:], 'v': 2}; t = f'{W}/tmp/{os.getpid()}-{threading.get_ident()}'; t0 = time.time(); need = 0
    try:
        if os.path.getsize(cnf) > (60 << 20 if cnf.endswith('.zst') else 400 << 20): o['status'] = 'skipped: formula too large'; return o
        raw = subprocess.run(so.opener(cnf), capture_output=True, check=True).stdout; o['cnf_sha256'] = hashlib.sha256(raw).hexdigest(); L = [l for l in raw.split(b'\n') if l and not l.startswith(b'c')]
        o['comments'] = sum(1 for l in raw.split(b'\n') if l.startswith(b'c')); del raw
        h = L[0].split()
        if len(h) != 4 or h[:2] != [b'p', b'cnf']: o['status'] = 'skipped: first line is not a header'; return o
        n = b' '.join(h); o['header'] = 'normalised' if n != L[0] else 'as kept'; L[0] = n
        if any(l.split() == [b'0'] for l in L[1:]): o['status'] = 'trivial: empty clause in the formula'; return o
        txt = b'\n'.join(L) + b'\n'; del L; open(t + '.cnf', 'wb').write(txt); o['checked_sha256'] = hashlib.sha256(txt).hexdigest(); mb = len(txt) / 1e6; del txt
        need = int(200 + 45 * mb)
        if need > budget: need = 0; o['status'] = f'skipped: formula too large ({mb:.0f} MB)'; return o
        with CV:
            while USED[0] + need > budget: CV.wait()
            USED[0] += need
        hs = hashlib.sha256(); z = subprocess.Popen(so.opener(prf), stdout=subprocess.PIPE); c = subprocess.Popen(['/usr/bin/time', '-o', t + '.time', '-f', '%e %M', X, t + '.cnf'], stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
        try:
            while b := z.stdout.read(1 << 20):
                hs.update(b)
                try: c.stdin.write(b)
                except BrokenPipeError: pass
        finally:
            try: c.stdin.close()
            except BrokenPipeError: pass
        out = c.stdout.read().decode(errors='replace').strip().split('\n')[-1]; rc = c.wait(); o['lrat_sha256'] = hs.hexdigest(); o['line'] = out[:160]; o['rc'] = rc; o['zstd_rc'] = z.wait()
        o['time_s_kb'] = open(t + '.time').read().split('\n')[-2]; o['status'] = 'accepted' if rc == 0 and out.startswith('s VERIFIED UNSAT (LratS') else 'not accepted'
    except Exception as e: o['status'] = 'error ' + repr(e)[:200]
    finally:
        with CV: USED[0] -= need; CV.notify_all()
        for s in ('.cnf', '.time'):
            if os.path.exists(t + s): os.remove(t + s)
    o['wall_s'] = round(time.time() - t0, 1); return o
def run(a, budget):
    o = one(a, budget)
    with LK, open(W + '/second.jsonl', 'a') as f: fcntl.flock(f, fcntl.LOCK_EX); f.write(json.dumps(o) + '\n'); f.flush(); os.fsync(f.fileno())
if __name__ == '__main__':
    ap = argparse.ArgumentParser(); ap.add_argument('--workers', type=int, default=8); ap.add_argument('--budget', type=int, default=13000); a = ap.parse_args(); D = set()
    for l in open(W + '/second.jsonl'):
        try: r = json.loads(l)
        except ValueError: continue
        if r['status'] == 'accepted' or r.get('v') == 2: D.add(r['proof'])
    P = [x for x in so.pairs() if x[0][len(B) + 1:] not in D]; print(len(P), 'pairs to check,', len(D), 'done', flush=True)
    open(W + '/tools2.sha256', 'w').write(''.join(f'{hashlib.sha256(open(x, "rb").read()).hexdigest()}  {x}\n' for x in (os.path.abspath(__file__), W + '/second_old.py', X)))
    with ThreadPoolExecutor(a.workers) as p: list(p.map(lambda x: run(x, a.budget), P))
    print('finished', flush=True)
