#!/bin/bash
# lc.sh [-c] Mod ...: bare lean, one file after the other, output only below lean/build; stops at the first failure. One line per file in log/lc.log (rc, wall, user+sys CPU, RSS).
set -u; source /home/jay/research/data/es8-cap53-20261228/lean/tools/env.sh
X=(); [ "${1:-}" = -c ] && { shift; X=(1); }
cd $L/src
for m in "$@"; do
  mkdir -p $L/build/olean/$(dirname $m) $L/build/ir/$(dirname $m); g=$L/log/$(echo $m | tr / _).log; e=(); [ ${#X[@]} = 1 ] && e=(-c $L/build/ir/$m.c)
  systemd-run --user --scope -q --slice=es53.slice -p MemoryMax=9G -p MemorySwapMax=0 timeout ${T:-600} taskset -c 30,31 nice -n 10 /usr/bin/time -f 'TIME %e s wall %U user %S sys %M KB' $TC/bin/lean -j1 -R . -o $L/build/olean/$m.olean -i $L/build/olean/$m.ilean "${e[@]}" $m.lean > $g 2>&1; rc=$?
  echo "$(date '+%F %T') $m rc=$rc $(grep '^TIME' $g)" | tee -a $L/log/lc.log
  [ $rc = 0 ] || { grep -v '^TIME' $g | head -${N:-60}; exit 1; }
done
