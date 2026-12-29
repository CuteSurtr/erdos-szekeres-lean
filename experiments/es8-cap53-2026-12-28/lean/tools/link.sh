#!/bin/bash
# link.sh: C files of the printer -> build/bin/l16print; November's objects (n66-level15/build/obj) are only read
set -euo pipefail; source /home/jay/research/data/es8-cap53-20261228/lean/tools/env.sh
O=$L/build/obj; N=/home/jay/research/data/formalize-20261122/n66-level15/build
for m in DecodeA DecodeB; do $TC/bin/leanc -c -O1 -DNDEBUG -o $O/N66E15_$m.o $N/ir/N66E15/$m.c; done
for m in Atoms Tail Tree RowsD0 RowsD1 RowsD2 RowsD3 RowList Formula Main; do $TC/bin/leanc -c -O1 -DNDEBUG -o $O/N66L16_$m.o $L/build/ir/N66L16/$m.c; done
$TC/bin/leanc -o $L/build/bin/l16print $N/obj/EncB_*.o $N/obj/N66E15_{States,Atoms,Clauses,Alloc,Cover}.o $O/N66E15_*.o $O/N66L16_*.o
sha256sum $L/build/bin/l16print
