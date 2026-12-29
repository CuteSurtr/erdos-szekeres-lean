#!/bin/bash
# encchk.sh: compiles November's certificate encoder sources (Gen, DataT*, DataC*, RowMain) again into build/enc and compares
# olean and C file with November's; then links an own printer build/bin/r15rowprint_own from the own C files.
set -eu; source /home/jay/research/data/es8-cap53-20261228/lean/tools/env.sh
D=/home/jay/research/data/formalize-20261122/n66-l15-rows; O=$L/build/enc; mkdir -p $O/N66R15Enc $O/ir $O/obj; W=$L/log/encchk.log; : > $W
lim() { systemd-run --user --scope -q --slice=es53.slice -p MemoryMax=9G -p MemorySwapMax=0 timeout 900 taskset -c 30,31 nice -n 10 /usr/bin/time -a -o $W -f "TIME %e s wall %U user %S sys %M KB" "$@"; }
M="Gen DataT0 DataT1 DataT2 DataT3 DataT DataC0 DataC1 DataC2 DataC3 DataC RowMain"
export LEAN_PATH="${LEAN_PATH%:$L/build/olean}"; cd $D/lean
for m in $M; do
  lim $TC/bin/lean -j1 -R . -o $O/N66R15Enc/$m.olean -i $O/N66R15Enc/$m.ilean -c $O/ir/$m.c N66R15Enc/$m.lean
  a=DIFF; cmp -s $O/N66R15Enc/$m.olean $D/build/olean/N66R15Enc/$m.olean && a=same; c=DIFF; cmp -s $O/ir/$m.c $D/build/ir/N66R15Enc/$m.c && c=same
  echo "$m olean $a C $c" >> $W
done
for m in $M; do lim $TC/bin/leanc -c -O0 -DNDEBUG -o $O/obj/N66R15Enc_$m.o $O/ir/$m.c; done  # -O0: the data files take 2 min each with -O1
# EncB and N66E15.States objects: November's (their C comes from read-only builds outside this package)
lim $TC/bin/leanc -Wl,--threads=1 -o $L/build/bin/r15rowprint_own $D/build/obj/EncB_*.o $D/build/obj/N66E15_States.o $O/obj/N66R15Enc_Gen.o $O/obj/N66R15Enc_Data*.o $O/obj/N66R15Enc_RowMain.o
sha256sum $L/build/bin/r15rowprint_own $D/build/bin/r15rowprint >> $W; echo DONE >> $W
