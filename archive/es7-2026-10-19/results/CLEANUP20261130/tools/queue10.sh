#!/bin/bash
# queue10.sh (2 Dec 2026): upload leftovers-20261202 (the 588 files of restore-test-20261201, restore-test-20261202 and review-20261201
# that were not on Drive, see its README.txt) like every other folder: parts, manifest, part list, audit, then a read-back.
W=/home/jay/research/data/drive-archive-20261130; R=gdrive:erdos-szekeres-archive; f=leftovers-20261202; n=$f
python3 -B $W/tools/archive_one.py "$f" --base /home/jay/research/data --remote $R >> $W/logs/run.log 2>&1 || { echo "$(date '+%F %T') $f FAILED" >> $W/logs/run.log; exit 1; }
rclone copy --low-level-retries 50 $W/manifests/$n.stream.sha256 $R/_manifests/ && rclone copy --low-level-retries 50 $W/parts/$n.jsonl $R/_manifests/ || { echo "$(date '+%F %T') $f MANIFEST UPLOAD FAILED" >> $W/logs/run.log; exit 1; }
BASE=/home/jay/research/data python3 -B $W/tools/audit.py "$f" >> $W/logs/auto_audit.log 2>&1 || { echo "$(date '+%F %T') $f AUDIT FAILED" >> $W/logs/run.log; exit 1; }
python3 -B $W/tools/stream_check.py "$f" >> $W/logs/readback2.log 2>&1 || { echo "$(date '+%F %T') $f READ BACK FAILED" >> $W/logs/run.log; exit 1; }
echo "$(date '+%F %T') queue10 finished" >> $W/logs/run.log
