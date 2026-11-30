#!/bin/bash
# queue3.sh: after queue 2, the evidence of 30 Nov, the only kept proof of RESULTS C4, and the compiled modules of closure3 that lie
# outside ~/research/data and are not in Git (experiments/.../build)
while systemctl --user is-active --quiet esr-vfy-arch.service || systemctl --user is-active --quiet esr-vfy-arch2.service; do sleep 60; done
W=/home/jay/research/data/drive-archive-20261130; R=gdrive:erdos-szekeres-archive
$W/tools/run_archive.sh c4-encb-20261125 c5-cuts-20261130 n66-second-20261130 d1-second-20261130 integrity-20261130 lrat-lean-20261125 \
  formalize-20261122/theoremA formalize-20261122/lratstream formalize-20261122/minimal12 review-20261130
B=/home/jay/research/lean/erdos-szekeres-lean; F=experiments/omission-compact-checker-2026-11-05/build
grep -F "\"folder\": \"$F\"" $W/summary.jsonl 2>/dev/null | grep -q '"differing_files": 0' || python3 $W/tools/archive_one.py $F --base $B --remote $R >> $W/logs/run.log 2>&1
echo "$(date '+%F %T') queue3 finished" >> $W/logs/run.log
