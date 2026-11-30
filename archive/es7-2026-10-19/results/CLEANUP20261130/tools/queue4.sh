#!/bin/bash
# queue4.sh: after queue 3, the older verified folders (groups "older" and "small" of list.tsv) and the second checks of today.
# Not in any queue: zenodo-310-20261114 and session-scratch-20261113 (personal data, owner decision), the "admin" group, six10-linux (venv).
for u in esr-vfy-arch esr-vfy-arch2 esr-vfy-arch3; do while systemctl --user is-active --quiet $u.service; do sleep 60; done; done
W=/home/jay/research/data/drive-archive-20261130
$W/tools/run_archive.sh delta2-20261113 delta-recert-20261119 verify-E2-20261113 etv7sat-20261113 delta3-codex-20261113 \
  satopen-20261113 verify309-codex-20261113 recheck-cake-20261105 es308-resume-20261114-1104 verify308-20261114 theory310-20261113 \
  res33-20261113 lfr-20261113 erdos810-20261106 verify-D1-20261113 etv5-20261113 verify-N5-20261113 lower-20261121
$W/tools/run_archive.sh lb-k8sym-20261111 verify-G-20261113 verify-D2-20261113 verify-D1b-20261113 verify-20261124 verify-N66-20261113 \
  verify-E-20261113 r36-linux-20261121 c5-encb-20261125 d11-exact-20261125 etvthy-20261113 algan-20261112 e3-20261125 \
  m9-cluster-20261110 symk8-20261113 flayer-20261113 smt-20261120 phase2-20261113 sym-second-20261130 second-v2-20261130
echo "$(date '+%F %T') queue4 finished" >> $W/logs/run.log
