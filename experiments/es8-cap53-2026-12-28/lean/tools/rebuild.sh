#!/bin/bash
# rebuild.sh DIR: compiles every src/N66L16/*.lean in import order into the new folder build/DIR (must not exist); November's oleans
# are read, the oleans of build/olean are not on the path. Log: log/DIR/.
set -u; source /home/jay/research/data/es8-cap53-20261228/lean/tools/env.sh
O=$L/build/$1; G=$L/log/$1; [ -e $O ] && { echo "$O exists"; exit 1; }
mkdir -p $O/N66L16 $G; export LEAN_PATH="${LEAN_PATH%:$L/build/olean}:$O"
case ":$LEAN_PATH:" in *":$L/build/olean:"*) echo "old oleans on the path"; exit 1;; esac
cd $L/src; echo "$LEAN_PATH" > $G/lean_path.txt; sha256sum N66L16/*.lean > $G/sources.sha256
for m in $(for f in N66L16/*.lean; do s=${f%.lean}; echo "$s $s"; sed -n 's/^import N66L16\.\([A-Za-z0-9]*\).*/N66L16\/\1/p' $f | sed "s|\$| $s|"; done | tsort); do
  g=$G/$(basename $m).log
  systemd-run --user --scope -q --slice=es53.slice -p MemoryMax=9G -p MemorySwapMax=0 timeout 600 taskset -c 30,31 nice -n 10 /usr/bin/time -f 'TIME %e s wall %U user %S sys %M KB' $TC/bin/lean -j1 -R . -o $O/$m.olean -i $O/$m.ilean $m.lean > $g 2>&1; rc=$?
  echo "$(date '+%F %T') $m rc=$rc $(grep '^TIME' $g)" >> $G/rebuild.log
  [ $rc = 0 ] || { echo "STOP $m rc=$rc" >> $G/rebuild.log; exit 1; }
done
echo "DONE $(grep -c 'rc=0' $G/rebuild.log) files" >> $G/rebuild.log
