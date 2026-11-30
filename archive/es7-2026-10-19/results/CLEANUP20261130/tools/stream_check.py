#!/usr/bin/env python3
"""stream_check.py FOLDER...: read the whole archive of a folder back from Drive and check it. Only Drive is trusted as the source:
part list and manifest come from REMOTE/_manifests. Every part is downloaded to restore/stream (three at a time), its SHA-256 must
equal the part list, then it goes through zstd -d into a tar reader that hashes every member and is compared with the manifest
(SHA-256 of files, link targets). The temporary part is removed after it was read. Nothing else is written or deleted."""
import concurrent.futures as cf, hashlib, json, os, subprocess, sys, tarfile, threading, time, traceback
W = os.path.expanduser('~/research/data/drive-archive-20261130'); R = 'gdrive:erdos-szekeres-archive'; T = W + '/restore/stream'
os.makedirs(T, exist_ok=True)
def die(t, v, tb): traceback.print_exception(t, v, tb); sys.stderr.flush(); os._exit(1)
sys.excepthook = die; threading.excepthook = lambda x: die(x.exc_type, x.exc_value, x.exc_traceback)
def cat(p): return subprocess.run(['rclone', 'cat', '--low-level-retries', '50', f'{R}/{p}'], capture_output=True, check=True).stdout.decode()
def one(folder):
    n = folder.replace('/', '__'); t0 = time.time(); P = {}; want = {}
    for l in cat(f'_manifests/{n}.jsonl').splitlines():
        r = json.loads(l)
        if r['uploaded']: P[r['part']] = r
    assert sorted(P) == list(range(len(P))) and P
    for l in cat(f'_manifests/{n}.stream.sha256').splitlines():
        v, name = l.split('  ', 1); assert name not in want; want[name] = v
    z = subprocess.Popen(['zstd', '-q', '-d', '-c'], stdin=subprocess.PIPE, stdout=subprocess.PIPE); got = {}; other = []
    def get(k):
        r = P[k]; dst = f'{T}/{r["file"]}'
        subprocess.run(['rclone', 'copyto', '--retries', '5', '--low-level-retries', '100', f'{R}/{n}/{r["file"]}', dst], check=True)
        h = hashlib.sha256()
        with open(dst, 'rb') as f:
            while b := f.read(1 << 22): h.update(b)
        assert h.hexdigest() == r['sha256'] and os.path.getsize(dst) == r['bytes'], f'part {k} differs'
        return dst
    def feed():
        with cf.ThreadPoolExecutor(3) as ex:
            fut = {}
            for k in range(len(P)):
                for j in range(k, min(k + 3, len(P))):
                    if j not in fut: fut[j] = ex.submit(get, j)
                dst = fut.pop(k).result()
                with open(dst, 'rb') as f:
                    while b := f.read(1 << 20): z.stdin.write(b)
                os.remove(dst)
        z.stdin.close()
    th = threading.Thread(target=feed); th.start()
    with tarfile.open(fileobj=z.stdout, mode='r|') as t:
        for m in t:
            if m.isfile():
                h = hashlib.sha256(); g = t.extractfile(m)
                while b := g.read(1 << 20): h.update(b)
                got[m.name] = h.hexdigest()
            elif m.islnk(): got[m.name] = 'HARDLINK ' + m.linkname
            elif m.issym(): got[m.name] = 'SYMLINK ' + m.linkname
            elif not m.isdir(): other.append(m.name)
    while z.stdout.read(1 << 20): pass
    th.join(); assert z.wait() == 0
    diff = [k for k in want if got.get(k) != want[k]]; extra = [k for k in got if k not in want]
    res = {'folder': folder, 'parts': len(P), 'bytes': sum(r['bytes'] for r in P.values()), 'members': len(got), 'manifest': len(want), 'different': len(diff),
           'extra': len(extra), 'special_members': len(other), 'seconds': int(time.time() - t0), 'time': time.strftime('%F %T'),
           'result': 'READ BACK OK' if not diff and not extra and len(got) == len(want) else 'DIFFERS'}
    open(W + '/readback.jsonl', 'a').write(json.dumps(res) + '\n'); print(json.dumps(res), flush=True)
    return res['result'] == 'READ BACK OK'
if __name__ == '__main__':
    ok = [one(f) for f in sys.argv[1:]]; sys.exit(0 if all(ok) else 1)
