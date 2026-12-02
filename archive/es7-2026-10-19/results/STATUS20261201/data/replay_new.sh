#!/bin/bash
# replay_new.sh: kernel replay (THMA20261201/tools/ReplayMod.lean, as lean4checker does) of the new modules of 1 Dec 2026, from the stores that were built from empty (repro*, five).
W=/home/jay/research/data/formalize-20261201; RES=/home/jay/research/lean/erdos-szekeres-lean/archive/es7-2026-10-19/results; HERE=$RES/THMA20261201/tools
TC=$HOME/.elan/toolchains/leanprover--lean4---v4.24.0; PK=/home/jay/research/lean/erdos-szekeres-lean/.lake/packages
MP=""; for p in aesop batteries importGraph LeanSearchClient mathlib plausible proofwidgets Qq; do MP="$MP:$PK/$p/.lake/build/lib/lean"; done
run() { # STORE PREFIX
  export LEAN_PATH="$1:$TC/lib/lean$MP"
  awk -F'\t' '$6=="0"{print $1}' $1/build.tsv | sort -u | grep -E "^($2)(\.|$)" | while read m; do
    grep -qF "$m " $W/replay/done.txt 2>/dev/null && continue
    o=$($TC/bin/lean --run $HERE/ReplayMod.lean $m 2>&1 | tail -1); echo "$m | $o" >> $W/replay/replay.out; case "$o" in *'axioms #[] not-added(safe) []'*) echo "$m ok" >> $W/replay/done.txt;; esac
  done; }
run $W/repro/MIN12LEAN20261201/olean Minimal12
run $W/repro/CHORDLEAN20261201/olean ChordLean
run $W/repro/TWOLAYERLEAN20261201/olean TwoLayer
run $W/repro/SPLITLEAN20261201/olean Split
run $W/repro/MIRRORGEN20261201/olean MirrorGen
run $W/repro/MIRRORVALUES20261201/olean MirrorValues
run $W/repro/SYMSETSLEAN20261201/olean SymSets
run $W/repro2/CENTRALLEAN20261201/olean Central
run $W/repro2/CATALANLEAN20261201/olean CatalanSets
run $W/repro2/MODEL56LEAN20261201/olean Model56
run $W/repro3/CLUSTER8LEAN20261201/olean Cluster8
run $W/repro3/SIZERULELEAN20261201/olean SizeRule
run $W/repro3/ROWC7LEAN20261201/olean 'RowC7|LeanLB'
echo "finished $(date '+%F %T')" >> $W/replay/replay.out
