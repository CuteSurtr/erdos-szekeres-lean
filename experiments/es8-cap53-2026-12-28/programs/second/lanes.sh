#!/bin/bash
# lanes.sh: two lanes that give every stored certificate (campaign, pilot, symmetry cubes) to check2.sh. Result in second/out/ID; a refusal stops the lanes (file second/REFUSED).
C=/home/jay/research/data/es8-cap53-20261228; O=/home/jay/research/data/es8-4h-20261228; S=$C/second; mkdir -p $S/out $S/t; rm -rf $S/t/*
list() { ls $C/work/*/done.json 2>/dev/null | sed 's|/done.json||; s|.*/\(.*\)|\1 &|'; awk -v o=$O '{print $2, o"/work/"$1}' $C/gate/pilot_cert.txt; }
lane() { while :; do n=0; while read id d; do
    [ -e $S/REFUSED ] && return; [ -e $S/out/$id ] && continue; [ $(( 0x$(echo $id | md5sum | cut -c1-6) % 2 )) = $1 ] || continue; n=1
    r=$(taskset -c $((28+$1)) nice -n 12 $S/check2.sh $d 2>&1); case "$r" in SECOND_OK*) echo "$r" > $S/out/$id.tmp; mv $S/out/$id.tmp $S/out/$id;; *) echo "$id $r" >> $S/REFUSED;; esac
  done < <(list); [ $n = 0 ] && { [ -e $C/end.json ] && return; sleep 60; }; done; }
lane 0 & lane 1 & wait
