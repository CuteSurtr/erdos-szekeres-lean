#!/bin/bash
# queue7.sh (1 Dec 2026, 05:30): the D11 proofs (68 kept LRAT proofs, 20 GB) and the two second checks, then the read-back of these and of the four environment folders.
W=/home/jay/research/data/drive-archive-20261130; R=gdrive:erdos-szekeres-archive
one() { # BASE FOLDER
  n=${2//\//__}; grep -F "\"folder\": \"$2\", \"remote\": \"$R\"" $W/summary.jsonl | grep -q '"differing_files": 0' && return
  python3 -B $W/tools/archive_one.py "$2" --base "$1" --remote $R >> $W/logs/run.log 2>&1 || { echo "$(date '+%F %T') $2 FAILED" >> $W/logs/run.log; return; }
  rclone copy --low-level-retries 50 $W/manifests/$n.stream.sha256 $R/_manifests/ && rclone copy --low-level-retries 50 $W/parts/$n.jsonl $R/_manifests/ && echo "$(date '+%F %T') $2 done" >> $W/logs/run.log || echo "$(date '+%F %T') $2 MANIFEST UPLOAD FAILED" >> $W/logs/run.log
  BASE=$1 python3 -B $W/tools/audit.py "$2" >> $W/logs/auto_audit.log 2>&1
}
one /home/jay/research/data formalize-20261201/d11
one /home/jay/research/data formalize-20261201/d11second
one /home/jay/research/data oldsecond-20261201
for f in env-20261201 leanprover--lean4---v4.24.0 cake_lpr packages formalize-20261201/d11 formalize-20261201/d11second oldsecond-20261201; do
  grep -F "\"folder\": \"$f\"" $W/readback.jsonl | grep -q '"READ BACK OK"' || python3 -B $W/tools/stream_check.py "$f" >> $W/logs/readback2.log 2>&1 || echo "$(date '+%F %T') $f READ BACK FAILED" >> $W/logs/readback2.log
done
echo "$(date '+%F %T') queue7 finished" >> $W/logs/run.log
