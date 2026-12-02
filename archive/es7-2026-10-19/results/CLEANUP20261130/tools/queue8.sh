#!/bin/bash
# queue8.sh (2 Dec 2026): the work folders of 1 Dec that are final (formalize-20261201 without d11 and d11second, which are on Drive, and without d11lean, replay
# and repro6, which follow when the D11 record is final) and oldsecond2-20261201; each with manifest, part list and audit, then a read-back of each.
W=/home/jay/research/data/drive-archive-20261130; R=gdrive:erdos-szekeres-archive
one() { # BASE FOLDER
  n=${2//\//__}; grep -F "\"folder\": \"$2\", \"remote\": \"$R\"" $W/summary.jsonl | grep -q '"differing_files": 0' && return
  python3 -B $W/tools/archive_one.py "$2" --base "$1" --remote $R >> $W/logs/run.log 2>&1 || { echo "$(date '+%F %T') $2 FAILED" >> $W/logs/run.log; return; }
  rclone copy --low-level-retries 50 $W/manifests/$n.stream.sha256 $R/_manifests/ && rclone copy --low-level-retries 50 $W/parts/$n.jsonl $R/_manifests/ && echo "$(date '+%F %T') $2 done" >> $W/logs/run.log || echo "$(date '+%F %T') $2 MANIFEST UPLOAD FAILED" >> $W/logs/run.log
  BASE=$1 python3 -B $W/tools/audit.py "$2" >> $W/logs/auto_audit.log 2>&1
}
L=""; for s in catalan central chord cluster8 d11fam five kernel min12 mirrorgen mirrorvalues model56 oct9 repro repro2 repro3 repro4 repro5 rowc7 sizerule split sym16 thma twolayer; do L="$L formalize-20261201/$s"; done
L="$L oldsecond2-20261201"
for f in $L; do one /home/jay/research/data $f; done
for f in $L; do
  grep -F "\"folder\": \"$f\"" $W/readback.jsonl | grep -q '"READ BACK OK"' || python3 -B $W/tools/stream_check.py "$f" >> $W/logs/readback2.log 2>&1 || echo "$(date '+%F %T') $f READ BACK FAILED" >> $W/logs/readback2.log
done
echo "$(date '+%F %T') queue8 finished" >> $W/logs/run.log
