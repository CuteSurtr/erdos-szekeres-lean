#!/bin/bash
# again.sh K N: every N-th of November's 629 stored row refutations is checked again: sha256 of formula and proof = the values of the list of 22 Nov, then cake_lpr (exact verdict line).
K=$1; N=$2; C=/home/jay/research/data/es8-cap53-20261228; J=/home/jay/research/data/n66-20261113/vfy15/rows/jobs; O=$C/rows/again.$K.tsv; T=$C/rows/tmp.$K; mkdir -p $T; touch $O
awk -F'\t' -v k=$K -v n=$N 'NR>1&&(NR-2)%n==k{print ($3~/^C_/?$3:$1"_"$3),$4,$5}' /home/jay/research/data/formalize-20261122/n66-rowsvalid/logs/cake.tsv | while read key hc hl; do
  grep -q "^$key	.*ACCEPT$" $O && continue
  x=; [ -e $J/$key.trimmed.cnf.zst ] && x=.trimmed   # T_849f...: November certified (and Lean printed) the trimmed pair of this one row
  zstd -dcq $J/$key$x.cnf.zst > $T/c.cnf && zstd -dcq $J/$key$x.lrat.zst > $T/c.lrat || { echo -e "$key\tMISSING\tFAIL" >> $O; continue; }
  a=$(sha256sum < $T/c.cnf | cut -c1-64); b=$(sha256sum < $T/c.lrat | cut -c1-64)
  for h in 1500 2800; do $C/freeze/tool/cake_lpr --CML_HEAP_SIZE=$h --CML_STACK_SIZE=512 $T/c.cnf $T/c.lrat > $T/out 2>&1; grep -q 'heap space exhausted' $T/out || break; done
  v=$(grep -cx 's VERIFIED UNSAT' $T/out); [ "$a" = "$hc" ] && [ "$b" = "$hl" ] && [ "$v" = 1 ] && r=ACCEPT || r=FAIL
  echo -e "$key\t$a\t$b\t$v\t$r" >> $O
done
rm -f $T/c.cnf $T/c.lrat $T/out; echo done > $C/rows/end.$K
