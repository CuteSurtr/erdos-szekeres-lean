#!/usr/bin/env python3
"""archive_one.py FOLDER [--base BASE] [--remote REMOTE:PATH] : archive one folder of ~/research/data.
tar (sorted, posix) | zstd -3 | parts of PART bytes; every part is written to stage/, hashed (SHA-256, MD5), uploaded, its remote
MD5 and size compared, then the local part is removed. While the tar stream is produced, the SHA-256 of every regular file is
computed FROM THE STREAM and written to manifests/FOLDER.stream.sha256; it must equal the SHA-256 of the files on disk
(manifests/FOLDER.disk.sha256, computed afterwards). A part that is already recorded with equal hashes is not uploaded again.
Nothing is ever deleted from the source folder. Without --remote the parts are only counted and hashed (dry run)."""
import argparse, fcntl, hashlib, json, os, subprocess, sys, tarfile, threading, time, traceback
ap = argparse.ArgumentParser(); ap.add_argument('folder'); ap.add_argument('--base', default=os.path.expanduser('~/research/data'))
ap.add_argument('--remote', default=''); ap.add_argument('--part', type=int, default=2 << 30); ap.add_argument('--workers', type=int, default=3); ap.add_argument('--level', default='3')
ap.add_argument('--threads', default='2')
a = ap.parse_args(); W = os.path.expanduser('~/research/data/drive-archive-20261130'); name = a.folder.replace('/', '__')
def die(t, v, tb): traceback.print_exception(t, v, tb); sys.stderr.flush(); os._exit(1)   # an uncaught error must not hang on the other threads
sys.excepthook = die; threading.excepthook = lambda x: die(x.exc_type, x.exc_value, x.exc_traceback)
lk = open(f'{W}/logs/{name}.lock', 'w'); fcntl.flock(lk, fcntl.LOCK_EX | fcntl.LOCK_NB)   # one run per folder
rec = f'{W}/parts/{name}.jsonl'; done = {}; sent = {}
if os.path.exists(rec):
    for l in open(rec):
        try: r = json.loads(l)
        except ValueError: continue   # a line cut by a crash: that part is uploaded again
        if r.get('uploaded'): done[r['part']] = r
    if not open(rec, 'rb').read().endswith(b'\n'): open(rec, 'a').write('\n')
def remote():   # file name -> MD5 of everything in the remote folder of this archive
    o = subprocess.run(['rclone', 'md5sum', f'{a.remote}/{name}'], capture_output=True).stdout.decode(errors='replace')
    return {x.split('  ', 1)[1]: x.split()[0] for x in o.splitlines() if '  ' in x}
if a.remote: here = remote(); done = {k: r for k, r in done.items() if here.get(r['file']) == r['md5']}
def append(p, o):   # fsync: the power loss of 1 Dec 2026 left NUL bytes in place of an unsynced line
    with open(p, 'a') as f: f.write(json.dumps(o) + '\n'); f.flush(); os.fsync(f.fileno())
def log(m): open(f'{W}/logs/{name}.log', 'a').write(time.strftime('%F %T ') + m + '\n')
src = os.path.join(a.base, a.folder); assert os.path.isdir(src), src
tar = subprocess.Popen(['tar', '--sort=name', '--format=posix', '--pax-option=delete=atime,delete=ctime', '-C', a.base, '-cf', '-', a.folder], stdout=subprocess.PIPE)
z = subprocess.Popen(['zstd', '-q', f'-{a.level}', f'-T{a.threads}', '-c'], stdin=subprocess.PIPE, stdout=subprocess.PIPE)
# tee: tar -> zstd and -> a tar reader that hashes every member of the stream
r_fd, w_fd = os.pipe(); stream = {}
errors = []
def reader():
    f = os.fdopen(r_fd, 'rb')
    try: read_members(f)
    except Exception as e: errors.append(repr(e)); log('stream reader: ' + repr(e))
    finally:
        while f.read(1 << 20): pass
        f.close()
def read_members(f):
    with tarfile.open(fileobj=f, mode='r|') as t:
        for m in t:
            if m.isfile():
                h = hashlib.sha256(); g = t.extractfile(m)
                while b := g.read(1 << 20): h.update(b)
                stream[m.name] = h.hexdigest()
            elif m.islnk(): stream[m.name] = 'HARDLINK ' + m.linkname
            elif m.issym(): stream[m.name] = 'SYMLINK ' + m.linkname
def tee():
    with os.fdopen(w_fd, 'wb') as w:
        while b := tar.stdout.read(1 << 20):
            z.stdin.write(b); w.write(b)
    z.stdin.close()
th = [threading.Thread(target=reader), threading.Thread(target=tee)]
for t in th: t.start()
part = 0; total = 0
from concurrent.futures import ThreadPoolExecutor
pool = ThreadPoolExecutor(a.workers); sem = threading.Semaphore(a.workers + 1); lock = threading.Lock(); failed = []
def send(p, r):
    """Upload one part, compare the remote MD5 and size, remove the local part."""
    try:
        dst = f'{a.remote}/{name}/{r["file"]}'
        for tries in range(8):
            u = subprocess.run(['rclone', 'copyto', '--retries', '3', '--low-level-retries', '100', '--drive-chunk-size', '64M', '--contimeout', '60s', '--timeout', '300s', p, dst], capture_output=True, text=True)
            k = subprocess.run(['rclone', 'md5sum', dst], capture_output=True, text=True).stdout.split()
            sz = subprocess.run(['rclone', 'lsjson', dst], capture_output=True, text=True).stdout
            try: size = json.loads(sz)[0]['Size']
            except Exception: size = -1
            if k and k[0] == r['md5'] and size == r['bytes']: r['uploaded'] = True; break
            with lock: log(f'part {r["part"]} try {tries}: rc {u.returncode} {u.stderr[-200:]!r} md5 {k[:1]} size {size}')
            time.sleep(60)
        with lock:
            if r['uploaded']:
                r['time'] = time.strftime('%F %T'); append(rec, r); log(f'part {r["part"]} uploaded {r["bytes"]}')
                sent[r['file']] = r['md5']; os.remove(p)
            else: failed.append(r['part']); log(f'part {r["part"]} FAILED')
    except Exception as e: failed.append(r['part']); log(f'part {r["part"]} EXCEPTION {e!r}')
    finally: sem.release()
while not failed:
    sem.acquire()
    p = f'{W}/stage/{name}.tar.zst.{part:04d}'; s, m, n = hashlib.sha256(), hashlib.md5(), 0
    with open(p, 'wb') as f:
        while n < a.part:
            b = z.stdout.read(min(1 << 20, a.part - n))
            if not b: break
            f.write(b); s.update(b); m.update(b); n += len(b)
    if n == 0: os.remove(p); sem.release(); break
    r = {'part': part, 'file': os.path.basename(p), 'bytes': n, 'sha256': s.hexdigest(), 'md5': m.hexdigest(), 'uploaded': False}
    total += n; part += 1
    if done.get(r['part'], {}).get('sha256') == r['sha256']:   # a part that differs (the folder changed, or a run died in it) is uploaded again
        with lock: log(f'part {r["part"]} already uploaded, equal'); sent[r['file']] = r['md5']
        os.remove(p); sem.release()
    elif a.remote: pool.submit(send, p, r)
    else: open(rec + '.dry', 'a').write(json.dumps(r) + '\n'); os.remove(p); sem.release()
pool.shutdown(wait=True)
if failed: log(f'stopped: parts {failed} failed'); os._exit(1)
for t in th: t.join()
assert tar.wait() == 0 and z.wait() == 0 and not errors, 'tar, zstd or the stream reader failed'
with open(f'{W}/manifests/{name}.stream.sha256', 'w') as f:
    for k in sorted(stream): f.write(f'{stream[k]}  {k}\n')
# the same from the files on disk, read again
bad = 0; nf = 0
with open(f'{W}/manifests/{name}.disk.sha256', 'w') as f:
    for k in sorted(stream):
        if stream[k].startswith(('HARDLINK', 'SYMLINK')): f.write(f'{stream[k]}  {k}\n'); continue
        h = hashlib.sha256()
        with open(os.path.join(a.base, k), 'rb') as g:
            while b := g.read(1 << 20): h.update(b)
        f.write(f'{h.hexdigest()}  {k}\n'); nf += 1
        if h.hexdigest() != stream[k]: bad += 1; log(f'DIFFERS {k}')
if a.remote: assert remote() == sent and len(sent) == part, 'the remote folder does not hold exactly the parts of this stream'
disk = {os.path.relpath(os.path.join(d, x), a.base) for d, dn, fn in os.walk(src) for x in fn + [y for y in dn if os.path.islink(os.path.join(d, y))]
        if os.path.islink(os.path.join(d, x)) or os.path.isfile(os.path.join(d, x))}
for k in disk ^ set(stream): bad += 1; log(f'NAME SETS DIFFER {k}')   # created or removed while the archive was made
out = {'folder': a.folder, 'remote': a.remote, 'parts': part, 'bytes': total, 'files': nf, 'differing_files': bad, 'time': time.strftime('%F %T')}
append(f'{W}/summary.jsonl', out); print(json.dumps(out)); sys.exit(1 if bad else 0)
