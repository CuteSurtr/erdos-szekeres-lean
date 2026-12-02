#!/usr/bin/env python3
"""second.py WORKDIR EXE TAG ARGS...: the second check of one verdict of run/results.jsonl.
1. print the text again with EXE (built from the final sources): its SHA-256 must be the recorded one;
2. E3: cake_lpr c14ff498 with one argument parses and prints the file; the clause lines must be equal byte for byte;
3. the kept proof (zstd) must have the recorded SHA-256 of the trimmed LRAT proof;
4. the proof with consecutive clause numbers (lrat_renum, untrusted) is checked by Lean core's LRAT checker (leanlrat).
One JSON line in run/check2.jsonl; run/check2/TAG marks a full success."""
import fcntl, hashlib, json, os, re, subprocess, sys, time
W, EXE, TAG, ARGS = sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4:]
R = W + '/run'; HT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CAKE = os.path.expanduser('~/.local/bin/cake_lpr'); LL = os.path.expanduser('~/research/data/lrat-lean-20261125/leanlrat')
os.makedirs(R + '/check2', exist_ok=True)
if os.path.exists(f'{R}/check2/{TAG}'): sys.exit(0)
rec = None
for f in ('results.jsonl', 'results_five.jsonl'):
    if not os.path.exists(f'{R}/{f}'): continue
    for l in open(f'{R}/{f}'):
        try: r = json.loads(re.sub(r':\.(\d)', r':0.\1', l))
        except ValueError: continue
        if r['tag'] == TAG and r.get('verdict') == 's VERIFIED UNSAT': rec = r
if rec is None: sys.exit(0)
base = f'/dev/shm/sec_{os.path.basename(W)}_{TAG}'; cnf, lr, rn = base + '.cnf', base + '.lrat', base + '.ren'
def sha(b): return hashlib.sha256(b).hexdigest()
def fsha(p):
    h = hashlib.sha256()
    with open(p, 'rb') as f:
        while b := f.read(1 << 22): h.update(b)
    return h.hexdigest()
out = {'tag': TAG}
try:
    subprocess.run([EXE] + ARGS + [cnf], check=True)
    text = open(cnf, 'rb').read(); out['text_equal'] = sha(text) == rec['cnf_sha256']
    c = subprocess.run([CAKE, cnf], capture_output=True); t, k = text.split(b'\n'), c.stdout.split(b'\n')
    th, kh = t[0].split(), k[0].split()
    out['e3'] = (not c.stderr.strip() and th[:2] == [b'p', b'cnf'] and t[1:] == k[1:] and int(th[3]) == int(kh[3])
                 and int(kh[2]) <= int(th[2]))
    del t, k, c, text
    subprocess.run(['zstd', '-q', '-d', '-f', f'{R}/proofs/{TAG}.lrat.zst', '-o', lr], check=True)
    out['proof_equal'] = fsha(lr) == rec['lrat_sha256']
    subprocess.run([HT + '/tools/lrat_renum', lr, rn, th[3].decode()], check=True)
    out['renumbered_sha256'] = fsha(rn); os.remove(lr)
    t0 = time.time(); p = subprocess.run([LL, cnf, rn], capture_output=True, text=True)
    last = p.stdout.strip().split('\n')[-1]
    out['leanlrat'] = last
    out['accepted'] = p.returncode == 0 and last.startswith('s VERIFIED UNSAT (Std.Tactic.BVDecide.LRAT.check')
    out['leanlrat_s'] = round(time.time() - t0, 2)
finally:
    for f in (cnf, lr, rn):
        if os.path.exists(f): os.remove(f)
out['time'] = time.strftime('%F %T')
with open(R + '/check2.lock', 'w') as lk:
    fcntl.flock(lk, fcntl.LOCK_EX)
    with open(R + '/check2.jsonl', 'a') as f: f.write(json.dumps(out) + '\n')
if out['text_equal'] and out['e3'] and out['proof_equal'] and out['accepted']: open(f'{R}/check2/{TAG}', 'w').close()
