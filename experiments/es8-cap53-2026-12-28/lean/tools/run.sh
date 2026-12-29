#!/bin/bash
# run.sh SECONDS cmd...: one command under the owner's limits, CPU time appended to log/run.log
s=$1; shift; systemd-run --user --scope -q --slice=es53.slice -p MemoryMax=${MM:-9G} -p MemorySwapMax=0 timeout $s taskset -c 30,31 nice -n 10 /usr/bin/time -a -o /home/jay/research/data/es8-cap53-20261228/lean/log/run.log -f '%C | %e s wall %U user %S sys %M KB rc=%x' "$@"
