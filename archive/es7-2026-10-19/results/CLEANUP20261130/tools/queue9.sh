#!/bin/bash
# queue9.sh (2 Dec 2026): the last work folders of 1-2 Dec: formalize-20261201/{d11lean (the 38 OCT9 proofs, 20 GB), replay, repro6} (the notes PLAN.md and resume.sh follow last, as formalize-20261201/top); each with manifest,
# part list and audit, then a read-back of each. Waits until the D11 re-check and the interpreter test have ended (they write into d11lean).
W=/home/jay/research/data/drive-archive-20261130; R=gdrive:erdos-szekeres-archive
while systemctl --user is-active --quiet esr-d11-recheck2.service || systemctl --user is-active --quiet esr-lean-e1interp.service || systemctl --user is-active --quiet esr-vfy-arch8.service; do sleep 30; done
one() { # BASE FOLDER
  n=${2//\//__}; grep -F "\"folder\": \"$2\", \"remote\": \"$R\"" $W/summary.jsonl | grep -q '"differing_files": 0' && return
  python3 -B $W/tools/archive_one.py "$2" --base "$1" --remote $R >> $W/logs/run.log 2>&1 || { echo "$(date '+%F %T') $2 FAILED" >> $W/logs/run.log; return; }
  rclone copy --low-level-retries 50 $W/manifests/$n.stream.sha256 $R/_manifests/ && rclone copy --low-level-retries 50 $W/parts/$n.jsonl $R/_manifests/ && echo "$(date '+%F %T') $2 done" >> $W/logs/run.log || echo "$(date '+%F %T') $2 MANIFEST UPLOAD FAILED" >> $W/logs/run.log
  BASE=$1 python3 -B $W/tools/audit.py "$2" >> $W/logs/auto_audit.log 2>&1
}
L="formalize-20261201/d11lean formalize-20261201/replay formalize-20261201/repro6"
for f in $L; do one /home/jay/research/data $f; done
for f in $L; do
  grep -F "\"folder\": \"$f\"" $W/readback.jsonl | grep -q '"READ BACK OK"' || python3 -B $W/tools/stream_check.py "$f" >> $W/logs/readback2.log 2>&1 || echo "$(date '+%F %T') $f READ BACK FAILED" >> $W/logs/readback2.log
done
echo "$(date '+%F %T') queue9 finished" >> $W/logs/run.log
