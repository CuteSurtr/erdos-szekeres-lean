#!/bin/bash
# run2.sh: after the first pass, re-check rows hit by the deletion of 19:36:58, then run whatever has no accepted verdict with a longer cap
cd /home/jay/research/data/formalize-20261122/halfturn
while systemctl --user is-active --quiet esr-ht-run.service; do sleep 30; done
python3 tools/recheck.py >> run/recheck.log 2>&1
CAP=14400 xargs -a run/order.txt -P 20 -L 1 tools/job.sh
python3 tools/recheck.py >> run/recheck.log 2>&1
