#!/bin/bash
# bind.sh: l16cert (compiled Lean) for every certified leaf not yet bound: every clause of trim.cnf is a clause of Lean's formula fullCnf16 R16 of that leaf and the bytes are the ones Lean renders. Result: bind.tsv (ID, leaf number, trim.cnf sha256, CERT_BOUND).
C=/home/jay/research/data/es8-cap53-20261228; cd $C; t=$(mktemp -d $C/bindtmp.XXXX); trap 'rm -rf $t' EXIT; ulimit -s 1000000; touch bind.tsv; a=()
while IFS=$'\t' read n id c; do d=work/$id; [ -e $d/done.json ] && ! grep -q "^$id	" bind.tsv || continue; zstd -dcq $d/trim.cnf.zst > $t/$n; a+=($n $t/$n); [ ${#a[@]} -ge 80 ] && break; done < <(awk -F'\t' '{print NR-1"\t"$2"\t"$3}' freeze/cubes.tsv)
[ ${#a[@]} = 0 ] && exit; taskset -c 27 nice -n 12 timeout 280 lean/build/bin/l16cert "${a[@]}" > $t/out 2>&1; echo rc=$?; head -3 $t/out | cut -c1-200
for ((k=0;k<${#a[@]};k+=2)); do n=${a[k]}; if [ "$(grep -c "^$t/$n leaf $n nv 1647530 .* CERT_BOUND$" $t/out)" = 1 ]; then echo -e "$(sed -n $((n+1))p freeze/cubes.tsv | cut -f2)\t$n\t$(sha256sum < $t/$n | cut -c1-64)\tCERT_BOUND" >> bind.tsv; else echo "NOT BOUND $n: $(grep "^$t/$n " $t/out | cut -c1-200)"; fi; done; wc -l < bind.tsv
