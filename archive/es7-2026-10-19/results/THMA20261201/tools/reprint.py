#!/usr/bin/env python3
"""reprint.py BIN_DIR OUT [-j N]: print every text of the verdict hypotheses with the executables in BIN_DIR (built from src/ with lake) and
compare its SHA-256, size and header with the accepted row of data/. Also: the lists printed by the executables equal the recorded ones."""
import argparse, concurrent.futures as cf, hashlib, json, os, re, subprocess, sys, tempfile
HERE = os.path.dirname(os.path.abspath(__file__)); ap = argparse.ArgumentParser(); ap.add_argument('bin'); ap.add_argument('out'); ap.add_argument('-j', type=int, default=4); ap.add_argument('--tmp', default=None); a = ap.parse_args(); D = HERE + '/../data'
def rows(p): return [json.loads(re.sub(r':\.(\d)', r':0.\1', l)) for l in open(p)]
def acc(p): return {r['tag']: r for r in rows(p) if r['verdict'] == 's VERIFIED UNSAT'}
jobs = [('ht34', r) for r in acc(D + '/halfturn/results.jsonl').values()] + [('tri33', r) for r in acc(D + '/threefold/results.jsonl').values()] + [('five35', r) for r in acc(D + '/threefold/results_five.jsonl').values()]
def one(j):
    exe, r = j
    with tempfile.TemporaryDirectory(dir=a.tmp) as t:
        p = t + '/x.cnf'; subprocess.run([f'{a.bin}/{exe}'] + r['args'].split() + [p], check=True); h = hashlib.sha256()
        with open(p, 'rb') as f:
            head = f.readline().decode().rstrip('\n'); h.update((head + '\n').encode())
            while b := f.read(1 << 20): h.update(b)
        return exe, r['tag'], h.hexdigest() == r['cnf_sha256'] and os.path.getsize(p) == r['cnf_bytes'] and head == r['header']
done = {}   # OUT.rows: one line per text, so that a stopped run can be started again
if os.path.exists(a.out + '.rows'): done = {tuple(l.split()[:2]): l.split()[2] for l in open(a.out + '.rows') if len(l.split()) == 3}
with cf.ThreadPoolExecutor(a.j) as ex, open(a.out + '.rows', 'a') as led:
    for exe, tag, ok in ex.map(one, [j for j in jobs if (j[0], j[1]['tag']) not in done]):
        done[exe, tag] = 'equal' if ok else 'DIFFERENT'; led.write(f'{exe} {tag} {done[exe, tag]}\n'); led.flush()
n = {e: sum(k[0] == e for k in done) for e in ('ht34', 'tri33', 'five35')}; bad = [k for k in done if done[k] != 'equal']; assert len(done) == len(jobs)
l1 = subprocess.run([a.bin + '/ht34', 'list'], capture_output=True, text=True).stdout == open(D + '/halfturn/list.txt').read()
l2 = subprocess.run([a.bin + '/tri33', 'list', '1'], capture_output=True, text=True).stdout == open(D + '/threefold/list1.txt').read()
res = {'texts': n, 'different': bad, 'half-turn list equal': l1, 'threefold list equal': l2, 'executables': {e: hashlib.sha256(open(f'{a.bin}/{e}', 'rb').read()).hexdigest() for e in ('ht34', 'tri33', 'five35')}}
open(a.out, 'w').write(json.dumps(res, indent=1) + '\n'); print(json.dumps(res)); sys.exit(1 if bad or not (l1 and l2) else 0)
