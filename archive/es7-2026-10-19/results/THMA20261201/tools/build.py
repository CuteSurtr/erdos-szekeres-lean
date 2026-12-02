#!/usr/bin/env python3
"""build.py OUT MODULE... [-j N] [--repo DIR] [--mathlib DIR]: compile the whole import closure of the modules from source into OUT.
Only the Lean toolchain and the Mathlib packages are taken as given; the project's library (ErdosSzekeres, from --repo) and every module of src/
are compiled. Modules run in dependency order, N at a time. One line per module in OUT/build.tsv: module, SHA-256 of source and olean, seconds,
peak MB, return code; modules whose line matches the present source and olean are skipped, so a stopped build can be started again."""
import argparse, concurrent.futures as cf, hashlib, os, re, subprocess, sys, threading, time
HERE = os.path.dirname(os.path.abspath(__file__)); ap = argparse.ArgumentParser()
ap.add_argument('out'); ap.add_argument('mods', nargs='+'); ap.add_argument('-j', type=int, default=4); ap.add_argument('--src', default=os.path.join(HERE, '..', 'src'))
ap.add_argument('--repo', default=os.path.join(HERE, *['..'] * 5)); ap.add_argument('--mathlib', default=''); ap.add_argument('--toolchain', default=os.path.expanduser('~/.elan/toolchains/leanprover--lean4---v4.24.0'))
a = ap.parse_args(); src = os.path.abspath(a.src); repo = os.path.abspath(a.repo); pk = a.mathlib or repo + '/.lake/packages'; out = os.path.abspath(a.out); os.makedirs(out, exist_ok=True)
LP = ':'.join([out, a.toolchain + '/lib/lean'] + [f'{pk}/{p}/.lake/build/lib/lean' for p in ('aesop', 'batteries', 'importGraph', 'LeanSearchClient', 'mathlib', 'plausible', 'proofwidgets', 'Qq')])
def root(m): return repo if m.split('.')[0] == 'ErdosSzekeres' else src
def path(m): return f"{root(m)}/{m.replace('.', '/')}.lean"
def real(m):   # (real root, real file): Lean wants the file inside its root directory, so links (EncB, LratS) are resolved
    r = os.path.realpath(path(m)); rel = m.replace('.', '/') + '.lean'; assert r.endswith('/' + rel), r; return r[:-len(rel) - 1], r
def local(m): return os.path.exists(path(m)) and m.split('.')[0] not in ('Mathlib', 'Std', 'Lean', 'Init', 'Batteries', 'Aesop', 'Qq')
def sha(p): return hashlib.sha256(open(p, 'rb').read()).hexdigest()
dep = {}
def walk(m):
    if m in dep: return
    dep[m] = [x for x in re.findall(r'^(?:public )?import +(?:all )?([\w.]+)', re.sub(r'(?s)/-.*?-/', '', open(path(m)).read()), re.M) if local(x)]
    for x in dep[m]: walk(x)
for m in a.mods: assert local(m), m; walk(m)
old = {}
if os.path.exists(out + '/build.tsv'):
    for l in open(out + '/build.tsv'):
        f = l.rstrip('\n').split('\t')
        if len(f) == 6 and f[5] == '0': old[f[0]] = f
lock = threading.Lock(); ok = set(); bad = []
def one(m):
    (rr, p), o = real(m), f"{out}/{m.replace('.', '/')}.olean"; s = sha(p)
    if m in old and old[m][1] == s and os.path.exists(o) and sha(o) == old[m][2] and not (set(dep[m]) & rebuilt): return m, 0
    os.makedirs(os.path.dirname(o), exist_ok=True); lg = f'{out}/log/{m}.out'; os.makedirs(out + '/log', exist_ok=True); t = time.time()
    r = subprocess.run(['/usr/bin/time', '-o', lg + '.time', '-f', '%M', a.toolchain + '/bin/lean', '-j1', '-R', rr, '-o', o, p], env={**os.environ, 'LEAN_PATH': LP}, stdout=open(lg, 'w'), stderr=subprocess.STDOUT, cwd=rr)
    mb = int(open(lg + '.time').read().split()[-1]) // 1024
    with lock:
        rebuilt.add(m)
        with open(out + '/build.tsv', 'a') as f: f.write(f"{m}\t{s}\t{sha(o) if r.returncode == 0 else '-'}\t{time.time() - t:.1f}\t{mb}\t{r.returncode}\n"); f.flush(); os.fsync(f.fileno())
    return m, r.returncode
rebuilt = set(); todo = set(dep); run = {}
print(len(dep), 'modules', flush=True)
with cf.ThreadPoolExecutor(a.j) as ex:
    while (todo or run) and not bad:
        for m in sorted(x for x in todo if all(d in ok for d in dep[x])): todo.discard(m); run[ex.submit(one, m)] = m
        for f in cf.wait(run, return_when=cf.FIRST_COMPLETED).done:
            m, rc = f.result(); run.pop(f)
            if rc == 0: ok.add(m)
            else: bad.append(m); print('FAILED', m, flush=True)
print('OK' if not bad and len(ok) == len(dep) else 'NOT OK', len(ok), 'of', len(dep), 'rebuilt', len(rebuilt)); sys.exit(1 if bad else 0)
