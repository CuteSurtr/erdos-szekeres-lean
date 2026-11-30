#!/bin/bash
# queue5.sh (1 Dec 2026): after queue 4, the folders that were in no queue; the half-turn and threefold campaigns last, after their second
# checks (unit esr-ht-sec4), so that nothing writes into them while they are archived. Held for the owner (they hold the computer's name
# or an e-mail address): es8-b64-pilot-20261105, zenodo-310-20261114, session-scratch-20261113, cleanup-20261123.
W=/home/jay/research/data/drive-archive-20261130
while systemctl --user is-active --quiet esr-vfy-arch4.service; do sleep 30; done
$W/tools/run_archive.sh paper302-20261125 c2-three-20261130 c3-half-20261130 wrapup-20261126 ledger-20261122 cleanup-20261116 cleanup-20261118 \
  cleanup-20261119 cleanup-20261122 cleanup-20261124 cleanup-20261125 cleanup-20261126 reorg-20261113 upload-trees-20261126 \
  gh-archive-scan-20261125 audit-20261125 agents-20261121 memguard-20261113 six10-linux-20261105
while systemctl --user is-active --quiet esr-ht-sec4.service; do sleep 30; done
$W/tools/run_archive.sh formalize-20261122/threefold formalize-20261122/halfturn
echo "$(date '+%F %T') queue5 finished" >> $W/logs/run.log
