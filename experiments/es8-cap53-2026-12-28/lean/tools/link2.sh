#!/bin/bash
# link2.sh: build/bin/l16cert
set -euo pipefail; source /home/jay/research/data/es8-cap53-20261228/lean/tools/env.sh
O=$L/build/obj; mkdir -p $O/c; N=/home/jay/research/data/formalize-20261122/n66-level15/build
for m in Print CertMain; do $TC/bin/leanc -c -O1 -DNDEBUG -o $O/c/$m.o $L/build/ir/N66L16/$m.c; done
rm -f $O/c/Bridge.o
$TC/bin/leanc -o $L/build/bin/l16cert $N/obj/EncB_*.o $N/obj/N66E15_{States,Atoms,Clauses,Alloc,Cover}.o $O/N66E15_*.o $O/N66L16_{Atoms,Tail,Tree,RowsD0,RowsD1,RowsD2,RowsD3,RowList,Formula}.o $O/c/*.o
sha256sum $L/build/bin/l16cert
