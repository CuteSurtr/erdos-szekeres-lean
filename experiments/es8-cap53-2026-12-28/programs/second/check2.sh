#!/bin/bash
# check2.sh DIR/ : second check of a stored certificate. Unpacks the stored files again, compares both SHA-256 values with cert.txt (the text cake_lpr accepted) and gives formula and proof to lrats, a checker proved in Lean (another program than cake_lpr).
set -o pipefail; d=$1; F=/home/jay/research/data/es8-cap53-20261228; w=$(mktemp -d $F/second/t/XXXXXX); trap 'rm -rf $w' EXIT
L=$(grep '^s VERIFIED UNSAT | trim.cnf ' $d/cert.txt); [ "$(echo "$L" | wc -l)" = 1 ] && [ "$(tail -1 $d/cert.txt)" = CERT_OK ] || { echo "REFUSED no cake_lpr verdict"; exit 1; }
hc=$(echo $L | sed 's/.*trim.cnf \([0-9a-f]*\) .*/\1/'); hp=$(echo $L | sed 's/.*canon.lrat \([0-9a-f]*\) .*/\1/')
zstd -dcq $d/trim.cnf.zst > $w/a.cnf && [ "$(sha256sum < $w/a.cnf | cut -c1-64)" = "$hc" ] || { echo "REFUSED formula hash"; exit 1; }
mkfifo $w/p; sha256sum < $w/p > $w/h & $F/freeze/tool/rpack d $w/a.cnf $d/proof.rp 2>$w/e | tee $w/p | $F/second/lrats $w/a.cnf > $w/v 2>>$w/e; wait
[ "$(cut -c1-64 $w/h)" = "$hp" ] || { echo "REFUSED proof hash"; exit 1; }
grep -q '^s VERIFIED UNSAT (LratS, ' $w/v || { echo "REFUSED lrats: $(head -c 200 $w/v)"; exit 1; }
echo "SECOND_OK $hc $hp $(head -c 200 $w/v)"
