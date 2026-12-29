#!/bin/bash
# units.sh ID: the unit literals of the frozen text of cube ID (sel 0, sel 1, cube)
awk -F'\t' -v i="$1" '$2==i{n=split($3,a,",");s="988541 988542";for(k=1;k<=n;k++){split(a[k],b,":");s=s" "(b[2]?"":"-")(988541+b[1])};print s;f=1} END{exit !f}' "$(dirname "$0")/../cubes.tsv"
