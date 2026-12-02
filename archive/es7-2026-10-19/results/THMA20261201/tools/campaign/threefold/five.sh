#!/bin/bash
# five.sh: the single verdict of the fivefold case (text printed by bin/five35)
set -u
W=/home/jay/research/data/formalize-20261122/threefold; R=$W/run; HT=/home/jay/research/data/formalize-20261122/halfturn
tag=five35; cnf=/dev/shm/$tag.cnf; lrat=$R/tmp/$tag.lrat; tr=$R/tmp/$tag.trim.lrat
$W/bin/five35 five $cnf; csha=$(sha256sum $cnf | cut -d' ' -f1); cbytes=$(stat -c %s $cnf); hdr=$(head -1 $cnf)
t0=$(date +%s.%N); cadical --lrat=true --binary=false $cnf $lrat > $R/logs/$tag.cadical.log 2>&1; rc=$?; t1=$(date +%s.%N)
conf=$(grep -E '^c conflicts:' $R/logs/$tag.cadical.log | awk '{print $3}')
[ $rc -eq 20 ] || { echo "rc $rc"; exit 1; }
$HT/tools/lrat_trim $lrat $tr 2> $R/logs/$tag.trim.log; raw=$(stat -c %s $lrat); rm -f $lrat
lsha=$(sha256sum $tr | cut -d' ' -f1); lb=$(stat -c %s $tr)
~/.local/bin/cake_lpr --CML_HEAP_SIZE=1200 $cnf $tr > $R/logs/$tag.cake.out 2>&1
v=REJECTED; grep -q "^s VERIFIED UNSAT" $R/logs/$tag.cake.out && v="s VERIFIED UNSAT"
zstd -q -10 -f $tr -o $R/proofs/$tag.lrat.zst; zsha=$(sha256sum $R/proofs/$tag.lrat.zst | cut -d' ' -f1); zb=$(stat -c %s $R/proofs/$tag.lrat.zst)
echo "{\"tag\":\"$tag\",\"args\":\"five\",\"cnf_sha256\":\"$csha\",\"cnf_bytes\":$cbytes,\"header\":\"$hdr\",\"lrat_sha256\":\"$lsha\",\"lrat_bytes\":$lb,\"untrimmed_bytes\":$raw,\"zst_sha256\":\"$zsha\",\"zst_bytes\":$zb,\"cadical_s\":$(awk "BEGIN{printf \"%.2f\", $t1-$t0}"),\"conflicts\":${conf:-0},\"verdict\":\"$v\",\"time\":\"$(date '+%F %T')\"}" >> $R/results_five.jsonl
rm -f $cnf $tr
