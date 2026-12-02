#!/bin/bash
# replay_rest.sh: kernel replay of the modules of today's records that were in none of the other replays (ES8Geo, EncB4, Geo4 and six ErdosSzekeres modules)
W=/home/jay/research/data/formalize-20261201; RES=/home/jay/research/lean/erdos-szekeres-lean/archive/es7-2026-10-19/results; HERE=$RES/THMA20261201/tools
TC=$HOME/.elan/toolchains/leanprover--lean4---v4.24.0; PK=/home/jay/research/lean/erdos-szekeres-lean/.lake/packages
MP=""; for p in aesop batteries importGraph LeanSearchClient mathlib plausible proofwidgets Qq; do MP="$MP:$PK/$p/.lake/build/lib/lean"; done
grep -vE '^(Five|KRup)\.' $W/replay/todo.txt | while read m; do
  grep -qF "$m " $W/replay/done6.txt 2>/dev/null && continue
  for s in $W/repro3/ROWC7LEAN20261201/olean $W/repro2/CENTRALLEAN20261201/olean $W/repro2/CATALANLEAN20261201/olean $W/repro3/CLUSTER8LEAN20261201/olean; do [ -e $s/${m//.//}.olean ] && break; done
  export LEAN_PATH="$s:$TC/lib/lean$MP"; o=$($TC/bin/lean --run $HERE/ReplayMod.lean $m 2>&1 | tail -1); echo "$m | $o" >> $W/replay/replay_rest.out; case "$o" in *'axioms #[] not-added(safe) []'*) echo "$m ok" >> $W/replay/done6.txt;; esac
done
echo "finished $(date '+%F %T')" >> $W/replay/replay_rest.out
