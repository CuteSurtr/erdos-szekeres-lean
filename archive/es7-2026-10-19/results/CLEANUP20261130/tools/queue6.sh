#!/bin/bash
# queue6.sh (1 Dec 2026): after the read-back: the environment a restore needs; after the D11 run: the work of 1 Dec. Every folder gets its manifest
# and part list on Drive and an audit (BASE = the folder it lies in).
W=/home/jay/research/data/drive-archive-20261130; R=gdrive:erdos-szekeres-archive
one() { # BASE FOLDER
  n=${2//\//__}; grep -F "\"folder\": \"$2\", \"remote\": \"$R\"" $W/summary.jsonl | grep -q '"differing_files": 0' && return
  python3 $W/tools/archive_one.py "$2" --base "$1" --remote $R >> $W/logs/run.log 2>&1 || { echo "$(date '+%F %T') $2 FAILED" >> $W/logs/run.log; return; }
  rclone copy --low-level-retries 50 $W/manifests/$n.stream.sha256 $R/_manifests/ && rclone copy --low-level-retries 50 $W/parts/$n.jsonl $R/_manifests/ && echo "$(date '+%F %T') $2 done" >> $W/logs/run.log || echo "$(date '+%F %T') $2 MANIFEST UPLOAD FAILED" >> $W/logs/run.log
  BASE=$1 python3 $W/tools/audit.py "$2" >> $W/logs/auto_audit.log 2>&1
}
while systemctl --user is-active --quiet esr-vfy-rb4.service; do sleep 30; done
one /home/jay/research/data env-20261201
one /home/jay/.elan/toolchains leanprover--lean4---v4.24.0
one /home/jay/research/sat/tools cake_lpr
one /home/jay/research/lean/erdos-szekeres-lean/.lake packages
while systemctl --user is-active --quiet esr-d11-run2.service; do sleep 60; done
echo "$(date '+%F %T') queue6: D11 ended, the work folder is archived by hand when it is final" >> $W/logs/run.log
