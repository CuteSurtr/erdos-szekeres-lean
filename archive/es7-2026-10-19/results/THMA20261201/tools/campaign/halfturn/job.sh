#!/bin/bash
# job.sh KIND [a] [i] [NAME]: one verdict text of HalfVerdicts. print -> CaDiCaL 2.1.3 (LRAT) -> trim -> cake_lpr -> zstd.
# The verdict counts only on cake_lpr's line "s VERIFIED UNSAT". A SAT answer creates run/STOP. Results: run/results.jsonl
set -u
W=/home/jay/research/data/formalize-20261122/halfturn; R=$W/run
CAP=${CAP:-3600}
[ -f $R/STOP ] && exit 0
kind=$1; shift
case $kind in
  top) tag=top; args="top";;
  cover) tag=cover_$1; args="cover $1";;
  piece) tag=piece_$1_$3; args="piece $1 $2";;
  hex) tag=hex_$2; args="hex $1";;
  *) exit 1;;
esac
[ -f $R/done/$tag ] && exit 0
cnf=$R/tmp/$tag.cnf; lrat=$R/tmp/$tag.lrat; tr=$R/tmp/$tag.trim.lrat
trap 'rm -f $cnf $lrat $tr' EXIT
$W/bin/ht34 $args $cnf || { echo "$tag print failed" >> $R/errors.txt; exit 1; }
csha=$(sha256sum $cnf | cut -d' ' -f1); cbytes=$(stat -c %s $cnf); hdr=$(head -1 $cnf)
t0=$(date +%s.%N)
cadical -t $CAP --lrat=true --binary=false $cnf $lrat > $R/logs/$tag.cadical.log 2>&1; rc=$?
t1=$(date +%s.%N)
conf=$(grep -E '^c conflicts:' $R/logs/$tag.cadical.log | awk '{print $3}')
if [ $rc -eq 10 ]; then echo "$tag SAT" >> $R/STOP; echo "{\"tag\":\"$tag\",\"verdict\":\"SATISFIABLE\",\"cnf_sha256\":\"$csha\"}" >> $R/results.jsonl; exit 1; fi
if [ $rc -ne 20 ]; then
  ( flock 9; echo "{\"tag\":\"$tag\",\"args\":\"$args\",\"verdict\":\"UNKNOWN\",\"cnf_sha256\":\"$csha\",\"cadical_exit\":$rc,\"cadical_s\":$(awk "BEGIN{printf \"%.2f\", $t1-$t0}"),\"conflicts\":${conf:-0},\"time\":\"$(date '+%F %T')\"}" >> $R/unknown.jsonl ) 9> $R/lock
  exit 2
fi
$W/tools/lrat_trim $lrat $tr 2> $R/logs/$tag.trim.log || { echo "$tag trim failed" >> $R/errors.txt; exit 1; }
raw=$(stat -c %s $lrat); rm -f $lrat
lsha=$(sha256sum $tr | cut -d' ' -f1); lb=$(stat -c %s $tr)
heap=1200; [ $lb -gt 150000000 ] && heap=3000; [ $lb -gt 600000000 ] && heap=6000
t2=$(date +%s.%N)
~/.local/bin/cake_lpr --CML_HEAP_SIZE=$heap $cnf $tr > $R/logs/$tag.cake.out 2>&1
t3=$(date +%s.%N)
if grep -q "^s VERIFIED UNSAT$" $R/logs/$tag.cake.out; then v="s VERIFIED UNSAT"; else v="REJECTED"; fi
# the text on disk must still be the printed one after cake_lpr has read it (review of 30 Nov 2026)
[ "$(sha256sum $cnf 2>/dev/null | cut -d' ' -f1)" = "$csha" ] || v="REJECTED"
zstd -q -10 -f $tr -o $R/proofs/$tag.lrat.zst; zsha=$(sha256sum $R/proofs/$tag.lrat.zst | cut -d' ' -f1); zb=$(stat -c %s $R/proofs/$tag.lrat.zst)
( flock 9; echo "{\"tag\":\"$tag\",\"args\":\"$args\",\"cnf_sha256\":\"$csha\",\"cnf_bytes\":$cbytes,\"header\":\"$hdr\",\"lrat_sha256\":\"$lsha\",\"lrat_bytes\":$lb,\"untrimmed_bytes\":$raw,\"zst_sha256\":\"$zsha\",\"zst_bytes\":$zb,\"cadical_s\":$(awk "BEGIN{printf \"%.2f\", $t1-$t0}"),\"conflicts\":${conf:-0},\"cake_s\":$(awk "BEGIN{printf \"%.2f\", $t3-$t2}"),\"heap_mb\":$heap,\"verdict\":\"$v\",\"time\":\"$(date '+%F %T')\"}" >> $R/results.jsonl ) 9> $R/lock
[ "$v" = "s VERIFIED UNSAT" ] && touch $R/done/$tag || echo "$tag cake rejected" >> $R/errors.txt
