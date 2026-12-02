#!/bin/sh
# Regenerates the generated Lean files into the directory given as argument and compares them with ../lean.
# Needs python3 and a C compiler; CADICAL=<CaDiCaL 3.0.1 binary> also regenerates the common-core files (the result depends on the
# solver version). The generators are not trusted: Lean checks every step of their output.
D="$(cd "$(dirname "$0")" && pwd)"; OUT="${1:?output directory}"; mkdir -p "$OUT/tmp"; OUT="$(cd "$OUT" && pwd)"
cc -O2 -o "$OUT/dpll" "$D/dpll.c" || exit 1
export DPLL="$OUT/dpll"
python3 -B "$D/emit.py" "$OUT" > "$OUT/emit.log" || exit 1
python3 -B "$D/parent.py" "$OUT" "$OUT/tmp" > "$OUT/parent.log" || exit 1
python3 -B "$D/sharp.py" "$OUT/CapSharpData.lean" > "$OUT/sharp.log" || exit 1
python3 -B "$D/sharp.py" "$OUT/CapSharp7Data.lean" seven > "$OUT/sharp7.log" || exit 1
if [ -n "$CADICAL" ]; then python3 -B "$D/core.py" "$OUT" "$OUT/tmp" > "$OUT/core.log" || exit 1; fi
for f in "$OUT"/*.lean; do b=$(basename "$f"); cmp -s "$f" "$D/../lean/$b" && echo "same $b" || echo "DIFFERENT $b"; done
