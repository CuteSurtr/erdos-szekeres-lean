#!/bin/bash
# replay_oct9b.sh (2 Dec): kernel replay of the 8 Oct9 modules from the store of repro6 (after Oct9.oct9_order8 was added to Main.lean)
W=/home/jay/research/data/formalize-20261201; RES=/home/jay/research/lean/erdos-szekeres-lean/archive/es7-2026-10-19/results; HERE=$RES/THMA20261201/tools
TC=$HOME/.elan/toolchains/leanprover--lean4---v4.24.0; PK=/home/jay/research/lean/erdos-szekeres-lean/.lake/packages
MP=""; for p in aesop batteries importGraph LeanSearchClient mathlib plausible proofwidgets Qq; do MP="$MP:$PK/$p/.lake/build/lib/lean"; done
export LEAN_PATH="$W/repro6/OCT9LEAN20261201/olean:$TC/lib/lean$MP"
cut -f1 $RES/OCT9LEAN20261201/logs/build.tsv | LC_ALL=C sort -u | grep -E '^(Oct9)\.' | while read m; do
  grep -qF "$m " $W/replay/done8.txt 2>/dev/null && continue
  o=$($TC/bin/lean --run $HERE/ReplayMod.lean $m 2>&1 | tail -1); echo "$m | $o" >> $W/replay/replay_oct9b.out; case "$o" in *'axioms #[] not-added(safe) []'*) echo "$m ok" >> $W/replay/done8.txt;; esac
done
echo "finished $(date '+%F %T')" >> $W/replay/replay_oct9b.out
