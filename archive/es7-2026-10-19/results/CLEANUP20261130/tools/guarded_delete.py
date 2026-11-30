#!/usr/bin/env python3
"""guarded_delete.py FOLDER [--execute]: delete one archived folder of ~/research/data, or only report (default).
It refuses unless ALL of these hold:
 1. FOLDER is a line of approved.txt, the list the owner approved by name (the file quotes the owner's words);
 2. the manifest of the folder is in the pushed record: `git show origin/main:REC/manifests/FOLDER.sha256` equals the local manifest,
    and `git ls-remote origin main` is the commit that origin/main points to;
 3. Drive holds exactly the recorded parts (names, sizes, MD5);
 4. the set of files and links on disk equals the manifest, every link target and every file SHA-256 (read now) equals it, and the
    folder holds no other kind of file;
 5. readback.jsonl has a READ BACK OK line of the whole archive (parts downloaded from Drive, every member hashed) with these counts;
 6. no symbolic link outside the folder (below ~/research, ~/.local, ~/.config, ~/bin) leads into it;
 7. no process has a file of the folder open or its working directory there.
Then (--execute), after size and mtime of every file are checked again before the first removal, the files are unlinked and empty
directories are removed. Symbolic links are unlinked, never followed. Everything is logged to cleanup/delete.log.
`guarded_delete.py --selftest` runs steps 4 and the deletion on a throw-away folder."""
import hashlib, json, os, subprocess, sys, time, tempfile, shutil
W = os.path.expanduser('~/research/data/drive-archive-20261130'); B = os.path.expanduser('~/research/data'); R = 'gdrive:erdos-szekeres-archive'
REPO = os.path.expanduser('~/research/lean/erdos-szekeres-lean'); REC = 'archive/es7-2026-10-19/results/CLEANUP20261130'
class Refuse(Exception): pass
def need(c, m):
    if not c: raise Refuse(m)
def sha(p):
    h = hashlib.sha256()
    with open(p, 'rb') as f:
        while b := f.read(1 << 22): h.update(b)
    return h.hexdigest()
def walk(root, base):   # every name below root that is not a directory (a symbolic link to a directory counts as a link)
    out = {}
    for d, dn, fn in os.walk(root):
        for x in list(fn) + [y for y in dn if os.path.islink(os.path.join(d, y))]:
            p = os.path.join(d, x); out[os.path.relpath(p, base)] = p
    return out
def load_manifest(path):
    m = {}
    for l in open(path):
        v, n = l.rstrip('\n').split('  ', 1); need(n not in m, 'duplicate name in the manifest: ' + n); m[n] = v
    return m
def check_disk(folder, base, man):
    disk = walk(os.path.join(base, folder), base)
    need(set(disk) == set(man), f'names differ: {len(set(disk) - set(man))} only on disk, {len(set(man) - set(disk))} only in the manifest')
    stat = {}; first = {}; n = 0
    for name in sorted(man):
        v = man[name]; p = disk[name]; st = os.lstat(p)
        if v.startswith('SYMLINK '): need(os.path.islink(p) and os.readlink(p) == v[8:], 'link ' + name)
        elif v.startswith('HARDLINK '): need(os.path.samefile(p, os.path.join(base, v[9:])), 'hard link ' + name)
        else:
            need(os.path.isfile(p) and not os.path.islink(p), 'kind of ' + name); need(sha(p) == v, 'content of ' + name); n += 1
        stat[name] = (st.st_size, st.st_mtime_ns)
    return disk, stat, n
def check_special(folder, base):
    for d, dn, fn in os.walk(os.path.join(base, folder)):
        for x in fn:
            p = os.path.join(d, x)
            if not os.path.islink(p): need(os.path.isfile(p), 'special file ' + p)
def check_open(folder, base):
    pre = os.path.realpath(os.path.join(base, folder)) + os.sep; me = str(os.getpid())
    for pid in os.listdir('/proc'):
        if not pid.isdigit() or pid == me: continue
        links = [f'/proc/{pid}/cwd', f'/proc/{pid}/exe']
        try: links += [f'/proc/{pid}/fd/{x}' for x in os.listdir(f'/proc/{pid}/fd')]
        except OSError: pass
        for k in links:
            try: t = os.readlink(k)
            except OSError: continue
            need(not (t + os.sep).startswith(pre), f'process {pid} uses {t}')
def check_links(root, areas=('~/research', '~/.local', '~/.config', '~/bin')):   # no symbolic link outside the folder may lead into it
    root = os.path.realpath(root); pre = root + os.sep; hits = []
    for a in areas:
        a = os.path.expanduser(a)
        if not os.path.isdir(a): continue
        for d, dn, fn in os.walk(a):
            if (d + os.sep).startswith(pre): dn[:] = []; continue
            for x in dn + fn:
                p = os.path.join(d, x)
                if os.path.islink(p) and not p.startswith(pre):
                    t = os.path.normpath(os.path.join(d, os.readlink(p)))
                    r = os.path.realpath(p)
                    if (t + os.sep).startswith(pre) or (r + os.sep).startswith(pre): hits.append(p)
    need(not hits, f'{len(hits)} symbolic links outside lead into the folder, e.g. {hits[:3]}')
def delete(folder, base, man, disk, stat, log):
    n = 0; b = 0; ok = {}   # every size and mtime is checked before the first name is removed
    for name in sorted(man):
        st = os.lstat(disk[name]); need((st.st_size, st.st_mtime_ns) == stat[name], 'changed since the check: ' + name); ok[name] = st.st_size
    for name in sorted(man):
        os.unlink(disk[name]); n += 1; b += 0 if man[name].startswith(('SYMLINK ', 'HARDLINK ')) else ok[name]
    for d, dn, fn in os.walk(os.path.join(base, folder), topdown=False):
        os.rmdir(d)
    log(f'deleted {folder}: {n} names, {b} bytes of files'); return n, b
def selftest():
    t = tempfile.mkdtemp(prefix='gd_', dir=os.environ.get('GDTMP', W + '/cleanup')); base = t + '/data'; os.makedirs(base + '/F/a/b/empty'); out = t + '/outside.txt'
    open(out, 'w').write('keep'); open(base + '/F/one', 'w').write('1'); open(base + '/F/a/two', 'w').write('22')
    os.link(base + '/F/a/two', base + '/F/a/b/three'); os.symlink(out, base + '/F/a/link'); os.symlink('a', base + '/F/dirlink')
    man = {'F/one': sha(base + '/F/one'), 'F/a/b/three': sha(base + '/F/a/two'), 'F/a/two': 'HARDLINK F/a/b/three', 'F/a/link': 'SYMLINK ' + out, 'F/dirlink': 'SYMLINK a'}
    def refuses(m, word):
        try: check_disk('F', base, m)
        except Refuse as e: assert word in str(e), e; return
        raise AssertionError('not refused: ' + word)
    check_disk('F', base, man)
    m = dict(man); del m['F/one']; refuses(m, 'names differ')
    m = dict(man); m['F/zzz'] = '0' * 64; refuses(m, 'names differ')
    m = dict(man); m['F/one'] = '0' * 64; refuses(m, 'content of F/one')
    m = dict(man); m['F/a/link'] = 'SYMLINK /elsewhere'; refuses(m, 'link F/a/link')
    m = dict(man); m['F/a/two'] = 'HARDLINK F/one'; refuses(m, 'hard link')
    disk, stat, n = check_disk('F', base, man)
    open(base + '/F/one', 'w').write('x')   # changed between check and deletion
    try: delete('F', base, man, disk, stat, lambda s: None); raise AssertionError('deleted a changed file')
    except Refuse as e: assert 'changed since' in str(e)
    assert os.path.exists(base + '/F/one')
    shutil.rmtree(base + '/F'); os.makedirs(base + '/F/a/b/empty'); open(base + '/F/one', 'w').write('1'); open(base + '/F/a/two', 'w').write('22')
    os.link(base + '/F/a/two', base + '/F/a/b/three'); os.symlink(out, base + '/F/a/link'); os.symlink('a', base + '/F/dirlink'); os.mkfifo(base + '/F/pipe')
    try: check_special('F', base); raise AssertionError('special file not refused')
    except Refuse: pass
    os.remove(base + '/F/pipe'); check_special('F', base); check_open('F', base)
    os.makedirs(t + '/else'); check_links(base + '/F', areas=(t,)); os.symlink(base + '/F/a', t + '/else/into')
    try: check_links(base + '/F', areas=(t,)); raise AssertionError('a link from outside was not refused')
    except Refuse: pass
    os.remove(t + '/else/into'); check_links(base + '/F', areas=(t,))
    fd = os.open(base + '/F/one', os.O_RDONLY); p = subprocess.Popen(['sleep', '30'], stdin=open(base + '/F/one'))
    try:
        try: check_open('F', base); raise AssertionError('open file not refused')
        except Refuse: pass
    finally: p.kill(); p.wait(); os.close(fd)
    disk, stat, n = check_disk('F', base, man); delete('F', base, man, disk, stat, lambda s: None)
    assert not os.path.exists(base + '/F') and open(out).read() == 'keep'
    shutil.rmtree(t); print('selftest OK')
def main():
    if sys.argv[1:] == ['--selftest']: return selftest()
    folder = sys.argv[1]; execute = sys.argv[2:] == ['--execute']; need(sys.argv[2:] in ([], ['--execute']), 'arguments')
    n = folder.replace('/', '__')
    def log(m): print(m, flush=True); open(W + '/cleanup/delete.log', 'a').write(time.strftime('%F %T ') + m + '\n')
    need(folder not in ('', '.', '..') and '..' not in folder.split('/') and not folder.startswith('/'), 'folder name')
    root = os.path.join(B, folder); need(os.path.isdir(root) and not os.path.islink(root) and os.path.realpath(root) == root, 'folder path')
    need(os.path.exists(W + '/cleanup/approved.txt'), 'no approved.txt: the owner has not named a folder')
    appr = [l.split('#')[0].strip() for l in open(W + '/cleanup/approved.txt')]; need(folder in appr, 'not in approved.txt')
    man = load_manifest(f'{W}/manifests/{n}.stream.sha256'); raw = open(f'{W}/manifests/{n}.stream.sha256', 'rb').read()
    g = lambda *a: subprocess.run(['git', '-C', REPO, *a], capture_output=True, check=True).stdout
    need(g('show', f'origin/main:{REC}/manifests/{n}.sha256') == raw, 'the manifest is not the pushed one')
    need(g('ls-remote', 'origin', 'refs/heads/main').split()[0] == g('rev-parse', 'origin/main').strip(), 'origin/main is not the remote main')
    P = {}
    for l in open(f'{W}/parts/{n}.jsonl'):
        r = json.loads(l)
        if r['uploaded']: P[r['part']] = r
    rem = {x['Name']: (x['Size'], x['Hashes'].get('md5')) for x in json.loads(subprocess.run(['rclone', 'lsjson', '--hash', f'{R}/{n}'], capture_output=True, check=True).stdout)}
    need(sorted(P) == list(range(len(P))) and P and rem == {r['file']: (r['bytes'], r['md5']) for r in P.values()}, 'Drive does not hold the recorded parts')
    need(subprocess.run(['rclone', 'cat', f'{R}/_manifests/{n}.stream.sha256'], capture_output=True, check=True).stdout == raw, 'the manifest on Drive differs')
    rb = [json.loads(l) for l in open(W + '/readback.jsonl')] if os.path.exists(W + '/readback.jsonl') else []
    rb = [r for r in rb if r['folder'] == folder]
    need(rb and rb[-1]['result'] == 'READ BACK OK' and rb[-1]['members'] == rb[-1]['manifest'] == len(man) and rb[-1]['parts'] == len(P)
         and rb[-1]['bytes'] == sum(r['bytes'] for r in P.values()), 'the archive was not read back from Drive with success')
    check_links(root)
    check_special(folder, B); disk, stat, files = check_disk(folder, B, man); check_open(folder, B)
    log(f'{folder}: all checks passed ({len(man)} names, {files} files hashed now, {len(P)} parts on Drive)')
    if not execute: log(f'{folder}: report only'); return
    delete(folder, B, man, disk, stat, log); need(not os.path.exists(root), 'folder still there'); log(f'{folder}: done')
if __name__ == '__main__':
    try: main()
    except Refuse as e: print('REFUSED:', e); sys.exit(1)
