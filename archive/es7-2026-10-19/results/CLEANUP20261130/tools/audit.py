#!/usr/bin/env python3
"""audit.py FOLDER...: after an upload: the part list is complete, the remote holds exactly these parts (names, sizes, MD5), nothing is
left in stage/, the names on disk equal the manifest, the stream manifest equals the disk manifest."""
import json, os, subprocess, sys
W = os.path.expanduser('~/research/data/drive-archive-20261130'); R = 'gdrive:erdos-szekeres-archive'; base = os.environ.get('BASE') or os.path.expanduser('~/research/data')
for f in sys.argv[1:]:
    n = f.replace('/', '__'); s = [json.loads(l) for l in open(W + '/summary.jsonl') if json.loads(l)['folder'] == f][-1]
    P = {}
    for l in open(f'{W}/parts/{n}.jsonl'):
        r = json.loads(l)
        if r['uploaded']: P[r['part']] = r
    rem = {x['Name']: (x['Size'], x['Hashes'].get('md5') or x['Hashes'].get('MD5')) for x in json.loads(subprocess.run(['rclone', 'lsjson', '--hash', f'{R}/{n}'], capture_output=True, text=True).stdout)}
    want = {r['file']: (r['bytes'], r['md5']) for r in P.values()}
    man = [l.rstrip('\n').split('  ', 1)[1] for l in open(f'{W}/manifests/{n}.stream.sha256')]
    disk = sorted(os.path.relpath(os.path.join(d, x), base) for d, dn, fn in os.walk(os.path.join(base, f)) for x in fn + [y for y in dn if os.path.islink(os.path.join(d, y))]
                  if os.path.islink(os.path.join(d, x)) or os.path.isfile(os.path.join(d, x)))
    res = {'folder': f, 'parts': s['parts'], 'part_lines': len(P), 'consecutive': sorted(P) == list(range(s['parts'])), 'remote_equals_record': rem == want,
           'bytes': sum(r['bytes'] for r in P.values()), 'bytes_equal_summary': sum(r['bytes'] for r in P.values()) == s['bytes'],
           'stage_empty': not [x for x in os.listdir(W + '/stage') if x.startswith(n + '.tar')], 'names_equal': sorted(man) == disk, 'files': len(disk),
           'stream_equals_disk': open(f'{W}/manifests/{n}.stream.sha256').read() == open(f'{W}/manifests/{n}.disk.sha256').read(), 'differing': s['differing_files']}
    res['OK'] = res['consecutive'] and res['remote_equals_record'] and res['bytes_equal_summary'] and res['stage_empty'] and res['names_equal'] and res['stream_equals_disk'] and res['differing'] == 0
    open(W + '/audit.jsonl', 'a').write(json.dumps(res) + '\n'); print(json.dumps(res))
