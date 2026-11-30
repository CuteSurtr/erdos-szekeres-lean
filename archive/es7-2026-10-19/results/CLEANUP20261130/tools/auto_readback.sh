#!/bin/bash
# auto_readback.sh NAME...: read every named folder back from Drive (stream_check.py) as soon as it is uploaded and has an audit line OK
cd /home/jay/research/data/drive-archive-20261130
while :; do
  left=0
  for f in "$@"; do
    grep -F "\"folder\": \"$f\"" readback.jsonl 2>/dev/null | grep -q '"READ BACK OK"' && continue
    left=1
    grep -F "\"folder\": \"$f\"" audit.jsonl 2>/dev/null | grep -q '"OK": true' || continue
    n=${f//\//__}; rclone lsf gdrive:erdos-szekeres-archive/_manifests 2>/dev/null | grep -qF "$n.stream.sha256" || continue
    python3 tools/stream_check.py "$f" >> logs/readback2.log 2>&1 || echo "$(date '+%F %T') $f READ BACK FAILED" >> logs/readback2.log
  done
  [ $left = 0 ] && break
  sleep 240
done
echo "$(date '+%F %T') auto_readback finished" >> logs/readback2.log
