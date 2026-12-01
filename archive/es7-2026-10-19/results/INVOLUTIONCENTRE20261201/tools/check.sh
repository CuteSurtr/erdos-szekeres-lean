#!/bin/sh
# Full check with Mathlib v4.24.0 (compiled).
# usage: MATHLIB_LEAN_PATH=... [LEAN=path/to/lean] sh tools/check.sh OUTPUT_DIRECTORY
# MATHLIB_LEAN_PATH is the LEAN_PATH of a Lake project with Mathlib v4.24.0, for example the output of
#   lake env printenv LEAN_PATH
set -eu
HERE=$(cd "$(dirname "$0")/.." && pwd)
OUT=${1:?output directory}
LEAN=${LEAN:-lean}
: "${MATHLIB_LEAN_PATH:?set it to the LEAN_PATH of a project with Mathlib v4.24.0}"
mkdir -p "$OUT/InvolutionCenter"
OUT=$(cd "$OUT" && pwd)
export LEAN_PATH="$MATHLIB_LEAN_PATH:$OUT"
ulimit -s 65520 2>/dev/null || true
cp "$HERE"/lean/InvolutionCenter/*.lean "$OUT/InvolutionCenter/"
cp "$HERE/lean/InvolutionCenter.lean" "$OUT/"
"$LEAN" --version
cd "$OUT"
for m in Signs Chirotope Extension Center General Commuting Reorient Main Planar Examples SignCount Group Covector IntegerForm IntegerBridge PlanarInt; do
  if "$LEAN" -j1 -s 65536 -DElab.async=false -o "InvolutionCenter/$m.olean" "InvolutionCenter/$m.lean"; then echo "ok $m"; else echo "FAILED $m"; exit 1; fi
done
"$LEAN" -j1 -o InvolutionCenter.olean InvolutionCenter.lean
"$LEAN" -j1 InvolutionCenter/Audit.lean > axioms.log
cat axioms.log
python3 "$HERE/tools/check_audit.py" "$HERE/lean/InvolutionCenter/Audit.lean" axioms.log
