#!/usr/bin/env python3
"""second_old.py [--workers N]: a second check (lrats, a streaming LRAT checker proved sound in Lean; unit-propagation steps only) of kept LRAT proofs of November that lie next to
their formula (same stem: X.cnf, X.cnf.zst or X.trim.cnf beside X.lrat, X.trim.lrat, .zst). Comment lines of the formula are dropped (the parser refuses them). Reads only; one fsync'd line
per proof in second.jsonl: paths, SHA-256 of formula (as kept and as checked) and of the raw proof, the checker's last line, status (accepted / rejected / skipped ...)."""
import argparse, fcntl, hashlib, json, multiprocessing as mp, os, re, subprocess, time
W = os.path.dirname(os.path.abspath(__file__)); B = '/home/jay/research/data'; X = B + '/formalize-20261122/lratstream/bin/lrats'
F = ['roadmap-20261115', 'six10-linux-20261105', 'rot45-chord-20261105', 'recheck-cake-20261105', 'delta3-codex-20261113', 'delta-recert-20261119', 'etv7sat-20261113', 'satopen-20261113',
     'verify309-codex-20261113', 'es308-20261114', 'n66-20261113', 'verify-E2-20261113', 'e810-linux-20261121']
def pairs():
    for f0 in F:
        for d, ds, fs in os.walk(f'{B}/{f0}'):
            ds.sort(); S = set(fs)
            for f in sorted(fs):
                m = re.match(r'(.*?)(\.trim)?\.lrat(\.zst|\.xz|\.gz)?$', f)
                if not m: continue
                st, tr = m.group(1), m.group(2) or ''
                cand = [c for c in ([st + '.trim.cnf', st + '.trim.cnf.zst'] if tr else []) + [st + '.cnf', st + '.cnf.zst', st + '.trim.cnf'] if c in S]
                if not cand and st in ('proof', 'p', 'lrat', 'out'):
                    c = [c for c in fs if c.endswith(('.cnf', '.cnf.zst'))]; cand = c if len(c) == 1 else []
                if cand: yield f'{d}/{f}', f'{d}/{cand[0]}'
def opener(p):
    return ['zstd', '-dcq', p] if p.endswith('.zst') else ['xz', '-dcq', p] if p.endswith('.xz') else ['gzip', '-dcq', p] if p.endswith('.gz') else ['cat', p]
def one(a):
    prf, cnf = a; o = {'proof': prf[len(B) + 1:], 'cnf': cnf[len(B) + 1:]}; t = f'{W}/tmp/{os.getpid()}'; t0 = time.time()
    try:
        if os.path.getsize(cnf) > (60 << 20 if cnf.endswith('.zst') else 400 << 20): o['status'] = 'skipped: formula too large'; return o
        raw = subprocess.run(opener(cnf), capture_output=True, check=True).stdout; o['cnf_sha256'] = hashlib.sha256(raw).hexdigest()
        txt = b''.join(l + b'\n' for l in raw.split(b'\n') if l and not l.startswith(b'c')); o['comments'] = raw.count(b'\nc') + raw.startswith(b'c'); open(t + '.cnf', 'wb').write(txt); del raw
        o['checked_sha256'] = hashlib.sha256(txt).hexdigest(); del txt
        h = hashlib.sha256(); z = subprocess.Popen(opener(prf), stdout=subprocess.PIPE); c = subprocess.Popen(['/usr/bin/time', '-o', t + '.time', '-f', '%e %M', X, t + '.cnf'], stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
        try:
            while b := z.stdout.read(1 << 20):
                h.update(b)
                try: c.stdin.write(b)
                except BrokenPipeError: pass
        finally:
            try: c.stdin.close()
            except BrokenPipeError: pass
        out = c.stdout.read().decode(errors='replace').strip().split('\n')[-1]; rc = c.wait(); o['lrat_sha256'] = h.hexdigest(); o['line'] = out[:160]; o['rc'] = rc; z.wait()
        o['time_s_kb'] = open(t + '.time').read().split('\n')[-2]
        o['status'] = 'accepted' if rc == 0 and out.startswith('s VERIFIED UNSAT (LratS') else 'not accepted'
    except Exception as e: o['status'] = 'error ' + repr(e)[:200]
    finally:
        for s in ('.cnf', '.time'):
            if os.path.exists(t + s): os.remove(t + s)
    o['wall_s'] = round(time.time() - t0, 1); return o
def run(a):
    o = one(a)
    with open(W + '/second.jsonl', 'a') as f: fcntl.flock(f, fcntl.LOCK_EX); f.write(json.dumps(o) + '\n'); f.flush(); os.fsync(f.fileno())
if __name__ == '__main__':
    ap = argparse.ArgumentParser(); ap.add_argument('--workers', type=int, default=5); a = ap.parse_args(); D = set()
    if os.path.exists(W + '/second.jsonl'):
        for l in open(W + '/second.jsonl'):
            try: D.add(json.loads(l)['proof'])
            except ValueError: pass
    P = [x for x in pairs() if x[0][len(B) + 1:] not in D]; print(len(P), 'pairs to check,', len(D), 'done', flush=True)
    open(W + '/tools.sha256', 'w').write(''.join(f'{hashlib.sha256(open(x, "rb").read()).hexdigest()}  {x}\n' for x in (os.path.abspath(__file__), X)))
    with mp.Pool(a.workers) as p:
        for k, _ in enumerate(p.imap_unordered(run, P, chunksize=1)): pass
    print('finished', flush=True)
