#!/bin/bash
# auto_audit.sh: run audit.py once for every folder that finished uploading (summary.jsonl) and has no audit line yet
cd /home/jay/research/data/drive-archive-20261130
pass() {
  python3 - <<'P' | while IFS= read -r f; do python3 tools/audit.py "$f" >> logs/auto_audit.log 2>&1 || echo "$(date '+%F %T') audit of $f FAILED TO RUN" >> logs/auto_audit.log; done
import json, os
S = [json.loads(l) for l in open('summary.jsonl')]; done = set()
if os.path.exists('audit.jsonl'): done = {json.loads(l)['folder'] for l in open('audit.jsonl')}
seen = set()
for r in S:
    f = r['folder']
    if r['remote'] == 'gdrive:erdos-szekeres-archive' and r['differing_files'] == 0 and f not in done and f not in seen and '/' not in f.replace('formalize-20261122/', '') and os.path.isdir(os.path.expanduser('~/research/data/' + f)): seen.add(f); print(f)
P
}
while for u in esr-vfy-arch esr-vfy-arch2 esr-vfy-arch3 esr-vfy-arch4 esr-vfy-arch5; do systemctl --user is-active --quiet $u.service && break; done; do pass; sleep 180; done
pass; echo "$(date '+%F %T') auto_audit finished" >> logs/auto_audit.log
