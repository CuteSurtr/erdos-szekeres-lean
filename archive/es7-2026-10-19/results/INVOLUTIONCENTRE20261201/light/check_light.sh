#!/bin/sh
# Checks the main files without Mathlib: the import of Mathlib's SignType is replaced by the stand-in.
# usage: [LEAN=path/to/lean] sh light/check_light.sh OUTPUT_DIRECTORY
set -eu
HERE=$(cd "$(dirname "$0")/.." && pwd)
OUT=${1:?output directory}
LEAN=${LEAN:-lean}
mkdir -p "$OUT/InvolutionCenter"
OUT=$(cd "$OUT" && pwd)
export LEAN_PATH="$OUT"
ulimit -s 65520 2>/dev/null || true
cp "$HERE/light/SignTypeStandIn.lean" "$HERE/light/AuditLight.lean" "$OUT/"
"$LEAN" --version
cd "$OUT"
"$LEAN" -j1 -o SignTypeStandIn.olean SignTypeStandIn.lean
for m in Signs Chirotope Extension Center General Commuting Reorient Covector IntegerForm PlanarInt; do
  sed -e 's/^import Mathlib\.Data\.Sign\.Defs$/import SignTypeStandIn/' "$HERE/lean/InvolutionCenter/$m.lean" > "InvolutionCenter/$m.lean"
  if grep -q '^import Mathlib' "InvolutionCenter/$m.lean"; then echo "unexpected import in $m"; exit 1; fi
  if "$LEAN" -j1 -s 65536 -DElab.async=false -o "InvolutionCenter/$m.olean" "InvolutionCenter/$m.lean"; then echo "ok $m"; else echo "FAILED $m"; exit 1; fi
done
"$LEAN" -j1 AuditLight.lean > audit_light.log
cat audit_light.log
python3 "$HERE/tools/check_audit.py" "$HERE/light/AuditLight.lean" audit_light.log
