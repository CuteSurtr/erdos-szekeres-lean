#!/bin/bash
# queue2.sh: after the verified proofs, the other important folders (trees, rows, 310 data, keep-set, compiled 302 proof)
while systemctl --user is-active --quiet esr-vfy-arch.service; do sleep 60; done
W=/home/jay/research/data/drive-archive-20261130
# a second pass over the first list for anything that failed (finished folders are skipped)
$W/tools/run_archive.sh n66-resolve-20261125 resolve-queue-20261126 n66-20261113 fastbb-20261113 es308-20261114
$W/tools/run_archive.sh bal186-20261119 c6upper-replay-20261106 c6upper-noty12-20261106 lb-k9oct-20261111 rot45-chord-20261105 \
  gh-c2-20261125 encblean-m9 es8-b64-pilot-20261105 lo33-20261113 verify-LO-20261113 e810-linux-20261121 roadmap-20261115
F=$(cd /home/jay/research/data/formalize-20261122 && ls -d */ | tr -d / | grep -vE '^(halfturn|threefold|theoremA|lratstream|minimal12)$' | sed 's#^#formalize-20261122/#')
$W/tools/run_archive.sh fv302-20261124 fv304-20261120 $F
