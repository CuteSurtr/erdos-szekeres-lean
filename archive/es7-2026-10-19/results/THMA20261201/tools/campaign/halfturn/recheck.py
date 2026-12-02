#!/usr/bin/env python3
"""recheck.py: re-check the rows of run/results.jsonl whose cake_lpr run failed because the printed text had been deleted while the job
ran (30 Nov 2026, 19:36:58: another process removed /dev/shm/htv_*). The text is printed again and must have the recorded SHA-256, the
kept proof must have the recorded SHA-256; cake_lpr then decides. A new row (with "recheck": true) is appended; nothing is overwritten."""
import fcntl, hashlib, json, os, re, subprocess, time
W = '/home/jay/research/data/formalize-20261122/halfturn'; R = W + '/run'; CAKE = os.path.expanduser('~/.local/bin/cake_lpr')
rows = [json.loads(re.sub(r':\.(\d)', r':0.\1', l)) for l in open(R + '/results.jsonl')]
ok = {r['tag'] for r in rows if r['verdict'] == 's VERIFIED UNSAT'}
def sha(p): return hashlib.sha256(open(p, 'rb').read()).hexdigest()
for r in rows:
    if r['verdict'] != 'REJECTED' or r['tag'] in ok: continue
    tag = r['tag']; cnf, lr = f'/dev/shm/rck_{tag}.cnf', f'/dev/shm/rck_{tag}.lrat'
    log = open(f'{R}/logs/{tag}.cake.out').read()
    try:
        subprocess.run([W + '/bin/ht34'] + r['args'].split() + [cnf], check=True)
        subprocess.run(['zstd', '-q', '-d', '-f', f'{R}/proofs/{tag}.lrat.zst', '-o', lr], check=True)
        tsame, psame = sha(cnf) == r['cnf_sha256'], sha(lr) == r['lrat_sha256']
        t0 = time.time(); p = subprocess.run([CAKE, f'--CML_HEAP_SIZE={r["heap_mb"]}', cnf, lr], capture_output=True, text=True)
        v = 's VERIFIED UNSAT' if re.search(r'^s VERIFIED UNSAT', p.stdout, re.M) and tsame and psame else 'REJECTED'
        n = dict(r); n.update(verdict=v, cake_s=round(time.time() - t0, 2), recheck=True, text_equal=tsame, proof_equal=psame,
                              first_run_output=log.strip()[:120], time=time.strftime('%F %T'))
        with open(R + '/lock', 'w') as lk:
            fcntl.flock(lk, fcntl.LOCK_EX); open(R + '/results.jsonl', 'a').write(json.dumps(n) + '\n')
        if v == 's VERIFIED UNSAT': open(f'{R}/done/{tag}', 'w').close()
        print(tag, v, 'text equal', tsame, 'proof equal', psame, '| first run:', log.strip()[:70])
    finally:
        for f in (cnf, lr):
            if os.path.exists(f): os.remove(f)
