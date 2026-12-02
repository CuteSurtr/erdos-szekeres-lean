#!/usr/bin/env python3
"""build_record.py: copy the receipts of the Drive archive into the repository record CLEANUP20261130 (tables, part lists, manifest
hashes; the full manifests only for the folders of cleanup/proposed.txt). Prints the folder table. Writes only inside the record."""
import hashlib, json, os, shutil, sys
W = os.path.expanduser('~/research/data/drive-archive-20261130'); REC = os.path.expanduser('~/research/lean/erdos-szekeres-lean/archive/es7-2026-10-19/results/CLEANUP20261130')
for d in ('data', 'parts', 'manifests', 'tools'): os.makedirs(f'{REC}/{d}', exist_ok=True)
def sha(p): return hashlib.sha256(open(p, 'rb').read()).hexdigest()
S = {}
for l in open(W + '/summary.jsonl'):
    r = json.loads(l)
    if r['remote'] == 'gdrive:erdos-szekeres-archive': S[r['folder']] = r
A = {}
for l in open(W + '/audit.jsonl'): r = json.loads(l); A[r['folder']] = r
RB = {}
for l in open(W + '/readback.jsonl') if os.path.exists(W + '/readback.jsonl') else []:
    r = json.loads(l); RB[r['folder']] = r
prop = [l.split('#')[0].strip() for l in open(W + '/cleanup/proposed.txt') if l.split('#')[0].strip()] if os.path.exists(W + '/cleanup/proposed.txt') else []
appr = [l.split('#')[0].strip() for l in open(W + '/cleanup/approved.txt') if l.split('#')[0].strip()] if os.path.exists(W + '/cleanup/approved.txt') else []
gone = lambda f: f in appr and not os.path.exists(os.path.expanduser('~/research/data/') + f)   # approved by the owner and deleted by guarded_delete.py
rows = []
for f in sorted(S):
    n = f.replace('/', '__'); m = f'{W}/manifests/{n}.stream.sha256'; p = f'{W}/parts/{n}.jsonl'
    P = {}
    for l in open(p):
        r = json.loads(l)
        if r['uploaded']: P[r['part']] = r
    with open(f'{REC}/parts/{n}.tsv', 'w') as o:
        o.write('part\tfile\tbytes\tsha256\tmd5\tuploaded\n')
        for k in sorted(P): r = P[k]; o.write(f"{k}\t{r['file']}\t{r['bytes']}\t{r['sha256']}\t{r['md5']}\t{r['time']}\n")
    if f in prop: shutil.copyfile(m, f'{REC}/manifests/{n}.sha256')
    names = sum(1 for _ in open(m)); files = sum(1 for l in open(m) if not l.startswith(('HARDLINK ', 'SYMLINK ')))
    a = A.get(f); b = RB.get(f)
    rows.append((f, S[f]['parts'], S[f]['bytes'], names, files, sha(m), 'OK' if a and a['OK'] else ('-' if not a else 'PROBLEM'),
                 'OK' if b and b['result'] == 'READ BACK OK' else ('-' if not b else 'DIFFERS'), S[f]['time'], 'deleted' if gone(f) else ('proposed' if f in prop else '')))
with open(f'{REC}/data/folders.tsv', 'w') as o:
    o.write('folder\tparts\tarchive_bytes\tnames\tfile_entries\tmanifest_sha256\taudit\tread_back\tuploaded\tproposal\n')
    for r in rows: o.write('\t'.join(map(str, r)) + '\n')
for x in ('approved.txt', 'delete.log'):   # the owner's approval and the deletion log
    if os.path.exists(f'{W}/cleanup/{x}'): shutil.copyfile(f'{W}/cleanup/{x}', f'{REC}/data/{x}')
if os.path.exists(W + '/../leftovers-20261202/leftover_check.out'): shutil.copyfile(W + '/../leftovers-20261202/leftover_check.out', f'{REC}/data/leftover_check.out')
for x in ('audit.jsonl', 'restore.jsonl', 'readback.jsonl', 'summary.jsonl'):
    if os.path.exists(f'{W}/{x}'): shutil.copyfile(f'{W}/{x}', f'{REC}/data/{x}')
for x in ('archive_one.py', 'run_archive.sh', 'queue2.sh', 'queue3.sh', 'queue4.sh', 'queue5.sh', 'queue6.sh', 'queue7.sh', 'queue8.sh', 'queue9.sh', 'queue10.sh', 'leftover_check.py', 'backup_sources.sh', 'restore_env.sh', 'restore_functional.sh', 'restore_d11.sh', 'auto_readback.sh', 'audit.py', 'restore_test.sh', 'stream_check.py', 'guarded_delete.py', 'build_record.py', 'fill_readme.py', 'auto_audit.sh'):
    if os.path.exists(f'{W}/tools/{x}'): shutil.copyfile(f'{W}/tools/{x}', f'{REC}/tools/{x}')
print(len(rows), 'folders,', sum(r[2] for r in rows), 'bytes,', sum(1 for r in rows if r[6] == 'OK'), 'audited,', sum(1 for r in rows if r[7] == 'OK'), 'read back')
for r in rows: print('\t'.join(map(str, r[:5] + r[6:])))
