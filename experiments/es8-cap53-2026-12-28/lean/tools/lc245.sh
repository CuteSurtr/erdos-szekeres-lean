#!/bin/bash
# lc245.sh DIR Mod ...: like lc.sh, but against the oleans of the public 246 build (verify246-20261227) and build/DIR; logs log/DIR/.
set -u; L=/home/jay/research/data/es8-cap53-20261228/lean; source /home/jay/research/data/verify246-20261227/env.sh
O=$L/build/$1; G=$L/log/$1; shift; export LEAN_PATH=$LEAN_PATH:$O; cd $L/src
for m in "$@"; do
  mkdir -p $O/$(dirname $m) $G; g=$G/$(echo $m | tr / _).log
  systemd-run --user --scope -q --slice=es53.slice -p MemoryMax=9G -p MemorySwapMax=0 timeout ${T:-600} taskset -c 30,31 nice -n 10 /usr/bin/time -f 'TIME %e s wall %U user %S sys %M KB' $(command -v lean) -j1 -R . -o $O/$m.olean -i $O/$m.ilean $m.lean > $g 2>&1; rc=$?
  echo "$(date '+%F %T') $m rc=$rc $(command grep '^TIME' $g)" | tee -a $G/lc.log
  [ $rc = 0 ] || { command grep -v '^TIME' $g | head -${N:-60}; exit 1; }
done
