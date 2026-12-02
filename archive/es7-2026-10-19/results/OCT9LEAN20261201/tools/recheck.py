#!/usr/bin/env python3
"""recheck.py (2 Dec): re-check the 38 OCT9 verdicts from what is stored. Per cube: print the text again with the executable (SHA-256 must equal the ledger's);
E3 test on it (cake_lpr c14ff498 with one argument prints the formula it parsed: every clause line must equal the text's byte for byte, same clause count, largest
variable not above the header's; compared while streaming); decompress the stored proof (SHA-256 must equal the ledger's LRAT hash); cake_lpr on both (exact
line 's VERIFIED UNSAT'). One fsync'd line per cube in recheck.jsonl; cubes with a line are skipped."""
import hashlib, json, multiprocessing as mp, os, subprocess, time
W = os.path.dirname(os.path.abspath(__file__)); RUN = os.path.dirname(W) + '/run'; EXE = RUN + '/oct9'; CAKE = os.path.expanduser('~/.local/bin/cake_lpr'); OUT = W + '/recheck.jsonl'
CK9 = ['--CML_HEAP_SIZE=9000', '--CML_STACK_SIZE=1000']
def sha(p):
    h = hashlib.sha256()
    with open(p, 'rb') as f:
        while b := f.read(1 << 22): h.update(b)
    return h.hexdigest()
def e3(cnf, errf):
    p = subprocess.Popen([CAKE] + CK9 + [cnf], stdout=subprocess.PIPE, stderr=open(errf, 'wb'), bufsize=1 << 20)
    eq, n = True, 0
    with open(cnf, 'rb') as f:
        th, ch = f.readline().split(), p.stdout.readline().split()
        for a in f:
            n += 1
            if p.stdout.readline() != a: eq = False; break
        if eq and p.stdout.read(1): eq = False   # cake printed more than the text has
    if not eq: p.kill()
    p.stdout.close(); p.wait()
    ok = eq and th[:2] == [b'p', b'cnf'] and len(ch) == 4 and int(th[3]) == int(ch[3]) == n and int(ch[2]) <= int(th[2]) and os.path.getsize(errf) == 0
    return {'e3_ok': ok, 'e3_lines': n, 'header_file': b' '.join(th).decode(), 'header_cake': b' '.join(ch).decode()}
def init(a, b): global PR, CK; PR, CK = a, b
def one(r):
    i = r['id']; t = f'{W}/tmp/{i}'; o = {'id': i}
    try:
        with PR:
            with open(t + '.cnf', 'wb') as f: rc = subprocess.run([EXE] + [str(x) for x in r['args']], stdout=f).returncode
        o['print_rc'] = rc; o['cnf_same'] = sha(t + '.cnf') == r['cnf_sha256']
        with CK: o.update(e3(t + '.cnf', t + '.e3err'))
        with open(t + '.lrat', 'wb') as f: subprocess.run(['zstd', '-dcq', f"{RUN}/out/{i}/proof.lrat.zst"], stdout=f, check=True)
        o['lrat_same'] = sha(t + '.lrat') == r['lrat_sha256']
        with CK: c = subprocess.run([CAKE] + CK9 + [t + '.cnf', t + '.lrat'], capture_output=True, text=True)
        o['cake_line'] = 's VERIFIED UNSAT' in c.stdout.split('\n'); o['cake_tail'] = c.stdout.strip().split('\n')[-1][:120]
        o['ok'] = rc == 0 and o['cnf_same'] and o['e3_ok'] and o['lrat_same'] and o['cake_line']
    except Exception as e: o['error'] = repr(e)[:300]; o['ok'] = False
    finally:
        for s in ('.cnf', '.lrat', '.e3err'):
            if os.path.exists(t + s): os.remove(t + s)
    o['time'] = time.strftime('%F %T')
    with open(OUT, 'a') as f: f.write(json.dumps(o) + '\n'); f.flush(); os.fsync(f.fileno())
if __name__ == '__main__':
    os.makedirs(W + '/tmp', exist_ok=True)
    done = {json.loads(l)['id'] for l in open(OUT)} if os.path.exists(OUT) else set()
    L = [json.loads(l) for l in open(RUN + '/results.jsonl')]; L = [r for r in L if r.get('accepted') and r['id'] not in done]
    with mp.Pool(3, initializer=init, initargs=(mp.Semaphore(1), mp.Semaphore(2))) as p: p.map(one, L, chunksize=1)
    R = [json.loads(l) for l in open(OUT)]; print('finished', sum(x['ok'] for x in R), 'of', len(R), 'ok', time.strftime('%F %T'), flush=True)
