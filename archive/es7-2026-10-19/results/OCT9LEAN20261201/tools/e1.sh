#!/bin/bash
# e1.sh LO HI R: print the text of a cube with Lean's interpreter and compare its SHA-256 with results.jsonl
D=/home/jay/research/data/formalize-20261201/d11lean/e1; TC=$HOME/.elan/toolchains/leanprover--lean4---v4.24.0; PK=/home/jay/research/lean/erdos-szekeres-lean/.lake/packages
MP=""; for p in aesop batteries importGraph LeanSearchClient mathlib plausible proofwidgets Qq; do MP="$MP:$PK/$p/.lake/build/lib/lean"; done
export LEAN_PATH="/home/jay/research/data/formalize-20261201/repro6/OCT9LEAN20261201/olean:$TC/lib/lean$MP"
n=w$1_$2_r$3; t=$(date +%s)
/usr/bin/time -o $D/$n.time -f '%e s %M KB' $TC/bin/lean --run $D/E1run.lean $1 $2 $3 > $D/$n.cnf 2> $D/$n.err; rc=$?
h=$(sha256sum $D/$n.cnf | cut -d' ' -f1); want=$(grep "\"id\": \"$n\"" $D/../run/results.jsonl | python3 -c 'import json,sys; print(json.loads(sys.stdin.read())["cnf_sha256"])')
echo "$n rc $rc interpreter_sha256 $h ledger_sha256 $want same $([ "$h" = "$want" ] && echo yes || echo NO) seconds $(( $(date +%s) - t )) $(cat $D/$n.time | tail -1)" >> $D/e1.out
rm -f $D/$n.cnf
