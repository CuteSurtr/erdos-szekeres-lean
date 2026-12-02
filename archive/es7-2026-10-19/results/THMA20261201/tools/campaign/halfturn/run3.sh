#!/bin/bash
# run3.sh: second checks (text re-printed, E3, proof hash, Lean core's leanlrat) of every accepted verdict, after the first pass and again
# after run2; finished tags are skipped
cd /home/jay/research/data/formalize-20261122/halfturn
while systemctl --user is-active --quiet esr-ht-run.service; do sleep 30; done
tools/second_all.sh 8 >> run/second.log 2>&1
while systemctl --user is-active --quiet esr-ht-run2.service; do sleep 60; done
tools/second_all.sh 8 >> run/second.log 2>&1
echo "$(date '+%F %T') run3 finished" >> run/second.log
