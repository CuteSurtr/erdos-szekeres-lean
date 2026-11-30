#!/bin/bash
# run_archive.sh FOLDER...: archive the folders in order; after each one its manifest and part list go to _manifests/
W=/home/jay/research/data/drive-archive-20261130; R=gdrive:erdos-szekeres-archive
for f in "$@"; do
  n=${f//\//__}
  grep -F "\"folder\": \"$f\", \"remote\": \"$R\"" $W/summary.jsonl 2>/dev/null | grep -q '"differing_files": 0' && continue
  python3 $W/tools/archive_one.py $f --remote $R >> $W/logs/run.log 2>&1 || { echo "$(date '+%F %T') $f FAILED" >> $W/logs/run.log; continue; }
  { rclone copy --low-level-retries 50 $W/manifests/$n.stream.sha256 $R/_manifests/ && rclone copy --low-level-retries 50 $W/parts/$n.jsonl $R/_manifests/; } \
    && echo "$(date '+%F %T') $f done" >> $W/logs/run.log || echo "$(date '+%F %T') $f MANIFEST UPLOAD FAILED" >> $W/logs/run.log
done
