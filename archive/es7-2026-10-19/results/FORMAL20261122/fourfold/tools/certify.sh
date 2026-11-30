#!/bin/bash
# certify.sh: certify out/cut478.cnf with CaDiCaL 2.1.3 + cake_lpr (house script, proof kept), then run the second,
# independent checker (Lean core's verified LRAT checker, leanlrat c92230f0) on the same LRAT proof.
set -u
W=/home/jay/research/data/formalize-20261122/fourfold
cd "$W"
/home/jay/research/lean/erdos-szekeres-lean/.claude/skills/es-research/scripts/certify_cnf.sh out/cut478.cnf out 4000 --keep
rc=$?
zstd -q -d -k out/cut478.lrat.zst -o out/cut478.lrat && sha256sum out/cut478.lrat
/usr/bin/time -v ~/research/data/lrat-lean-20261125/leanlrat out/cut478.cnf out/cut478.lrat > out/cut478.leanlrat.out 2> out/cut478.leanlrat.time
echo "leanlrat exit $?"
rm -f out/cut478.lrat
exit $rc
