#!/bin/sh
# Re-check everything in this folder.   usage: CAKE_LPR=/path/to/cake_lpr sh check/recheck.sh WORKDIR
# Needs python3 (standard library only), a C++17 compiler, xz, tar and shasum (or sha256sum).  About 4 minutes.
# Optional: CXX (default c++), CAKE_FLAGS (default "--CML_HEAP_SIZE=4000 --CML_STACK_SIZE=1000"); on macOS an SDKROOT may be needed.
set -eu
# run a program, show its output, stop if it fails or reports a failed result
run_ok() { "$@" > "$W/last.log" 2>&1 || { cat "$W/last.log"; echo "STOP: $*"; exit 1; }; cat "$W/last.log"; if grep -q 'FAILED' "$W/last.log"; then echo "STOP: $*"; exit 1; fi; }
[ $# -eq 1 ] || { echo "usage: CAKE_LPR=... sh check/recheck.sh WORKDIR"; exit 2; }
: "${CAKE_LPR:?set CAKE_LPR to the checker binary}"
HERE=$(cd "$(dirname "$0")/.." && pwd); W=$1; mkdir -p "$W/bin" "$W/cores"; W=$(cd "$W" && pwd); cd "$HERE"
echo "== 1 hashes"
if command -v shasum >/dev/null 2>&1; then shasum -a 256 -c SHA256SUMS > "$W/hashes.log"; else sha256sum -c SHA256SUMS > "$W/hashes.log"; fi
grep -v ': OK$' "$W/hashes.log" || echo "all files match SHA256SUMS"
echo "== 2 specifications"
python3 -I check/make_specs.py "$W/specs" && diff -r specs "$W/specs" && echo "specifications reproduced"
echo "== 3 programs"
CXX=${CXX:-c++}
for p in necessity enc2 lazy2 count_convex; do $CXX -O2 -std=c++17 -o "$W/bin/$p" check/$p.cpp; done
echo "== 4 certificates"
xz -dc cores.tar.xz | tar -xf - -C "$W/cores"
python3 -I check/verify.py verdicts.tsv "$W/cores" "$W"
echo "== 5 clause check on the second-encoder cores (variable maps), controls of the clause check"
python3 -I check/verify_second.py verdicts.tsv "$W/cores" "$W"
run_ok python3 -B check/clause_check_controls.py "$W" "$W/cores"
echo "== 6 auxiliary lemmas and projective planes rebuilt"
python3 -I check/aux_lemmas.py "$W/aux" >/dev/null
for f in "$W"/aux/*.cnf; do b=$(basename "$f"); cmp "$f" "$W/cores/$b" || exit 1; echo "$b reproduced"; done
mkdir -p "$W/rp2"; for i in 00 01 02 03 04 05 06 07 08 09 10 11; do cp "$W/cores/RP2-case$i.cnf" "$W/rp2/case$i.cnf"; done
run_ok python3 -I check/rp2_check.py "$W/rp2"
echo "== 7 constructions (two exact programs) and coordinate controls"
mkdir -p "$W/points"
run_ok python3 -I check/check_points.py points/constructions.json --dump "$W/points"
for f in "$W"/points/*.txt; do (cd "$W/points" && "$W/bin/count_convex" "$(basename "$f")"); done
run_ok python3 -I check/realcheck.py "$W/bin/enc2" specs "$W/rc" points/constructions.json
run_ok python3 -B check/realcheck8.py "$W/bin/lazy2" "$W/rc8" points/constructions.json
echo "== 8 damaged certificates must be rejected"
python3 -I check/damage.py verdicts.tsv "$W/cores" "$W/damage"
if [ -n "${LRATS:-}" ]; then
  echo "== 9 optional: second checker (LRATS = the streaming checker of record LEANLRAT20261125/stream)"
  for f in "$W"/cores/*.cnf; do b=$(basename "$f" .cnf); grep -v '^c' "$f" > "$W/plain.cnf"; printf '%s ' "$b"; "$LRATS" "$W/plain.cnf" < "$W/cores/$b.lrat" 2>&1 | tail -1 | sed 's/ [^ ]*plain.cnf//'; done
fi
echo "== done"
