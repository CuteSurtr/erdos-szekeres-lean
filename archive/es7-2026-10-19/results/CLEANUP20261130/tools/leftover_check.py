#!/usr/bin/env python3
"""leftover_check.py OUT FOLDER...: for every file below each FOLDER (relative to ~/research/data), is a file with the same SHA-256 on Drive?
"On Drive" = listed in a manifest of an archived folder (manifests/*.stream.sha256), a part (parts/*.jsonl), a manifest or part list itself
(Drive _manifests/), a file of the _sources lists in sums/ (fetched from Drive), or, for files in a git checkout, a blob of the pushed
repository (on Drive as the bundles of env-20261201 and bundle-20261202). Reads only; writes OUT (one TSV line per file not on Drive)."""
import collections, glob, hashlib, json, os, subprocess, sys
W = os.path.expanduser('~/research/data/drive-archive-20261130'); B = os.path.expanduser('~/research/data')
REPO = os.path.expanduser('~/research/lean/erdos-szekeres-lean')
def sha(p):
    h = hashlib.sha256(); g = hashlib.sha1(b'blob %d\0' % os.path.getsize(p))
    with open(p, 'rb') as f:
        while b := f.read(1 << 22): h.update(b); g.update(b)
    return h.hexdigest(), g.hexdigest()
H = set()
for m in glob.glob(W + '/manifests/*.stream.sha256'):
    H.add(sha(m)[0])
    for l in open(m):
        v = l.split('  ', 1)[0]
        if len(v) == 64: H.add(v)
for p in glob.glob(W + '/parts/*.jsonl'):
    H.add(sha(p)[0])
    for l in open(p):
        r = json.loads(l)
        if r.get('uploaded'): H.add(r['sha256'])
for s in glob.glob(W + '/cleanup/sums/*'):
    H.add(sha(s)[0]); H.update(l.split()[0] for l in open(s) if l.strip())
print(len(H), 'hashes known on Drive', flush=True)
tot = collections.defaultdict(lambda: [0, 0, 0, 0]); miss = []; blobs = {}
for folder in sys.argv[2:]:
    root = os.path.join(B, folder)
    for d, dn, fn in os.walk(root):
        for x in fn:
            p = os.path.join(d, x)
            if os.path.islink(p): continue
            rel = os.path.relpath(p, root); top = folder + '/' + rel.split('/')[0]; n = os.path.getsize(p)
            s, b = sha(p)
            if s in H: tot[top][0] += 1; tot[top][1] += n
            else: miss.append((top, rel, n, s, b))
# files not found by SHA-256: are they blobs reachable from origin/main (the pushed history, which the bundles on Drive hold)?
G = {l.split()[0] for l in subprocess.run(['git', '-C', REPO, 'rev-list', '--objects', 'origin/main'], capture_output=True, text=True, check=True).stdout.splitlines()}
left = []
for m in miss:
    if m[4] in G: tot[m[0]][0] += 1; tot[m[0]][1] += m[2]
    else: left.append(m); tot[m[0]][2] += 1; tot[m[0]][3] += m[2]
with open(sys.argv[1], 'w') as o:
    for top, rel, n, s, b in sorted(left): o.write(f'{top}\t{rel}\t{n}\t{s}\n')
print('subfolder\tfiles on Drive\tbytes on Drive\tfiles NOT on Drive\tbytes NOT on Drive')
for top in sorted(tot): print(top, *tot[top], sep='\t')
print('ALL', *[sum(v[i] for v in tot.values()) for i in range(4)], sep='\t')
