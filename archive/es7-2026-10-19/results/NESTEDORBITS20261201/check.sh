#!/bin/sh
# Compiles the files of lean/ from scratch, prints the axioms audit, sends all constants to the
# kernel a second time and runs the controls.
#
#   LEAN=<lean 4.24.0> LEAN_PATH=<Mathlib v4.24.0 and the compiled library> sh check.sh OUTPUT_DIR
#
# LEAN_PATH must contain the compiled Mathlib v4.24.0 and the module
# ErdosSzekeres.Suk.TriangleMembership with its imports (README.md, section 5).
set -eu
here=$(cd "$(dirname "$0")" && pwd)
out=${1:?output directory}
mkdir -p "$out"
cp "$here"/lean/*.lean "$out"/
# relative entries of LEAN_PATH (lake prints some) refer to the directory of the call
abs=""; old_ifs=$IFS; set -f; IFS=:
for e in $LEAN_PATH; do case $e in /*) ;; *) e=$PWD/$e ;; esac; abs="$abs:$e"; done
IFS=$old_ifs; set +f
cd "$out"
LEAN_PATH="$(pwd)$abs"
export LEAN LEAN_PATH
M="NestedOrbitsCore NestedOrbitsBound NestedOrbitsWeak NestedOrbitsSharp NestedOrbitsSpiral NestedOrbitsPerturb NestedOrbitsExtra"
L="ErdosSzekeres.Definitions ErdosSzekeres.Basic ErdosSzekeres.Orientation ErdosSzekeres.OrientationGeometry ErdosSzekeres.Suk.TriangleOrder ErdosSzekeres.Suk.BaseChart ErdosSzekeres.Suk.BaseOrder ErdosSzekeres.Suk.SupportingLines ErdosSzekeres.Suk.TriangleMembership"
"$LEAN" --version | sed 's/(version \([0-9.]*\),.*/version \1/' > build.txt
for m in $M; do
  "$LEAN" -j1 -s 65536 -DElab.async=false -o $m.olean $m.lean > $m.out 2>&1 || { cat $m.out; echo "FAILED $m"; exit 1; }
  cat $m.out >> build.txt
  echo "$m compiled, $(wc -l < $m.out | tr -d ' ') lines of messages" >> build.txt
done
"$LEAN" -j1 -s 65536 -DElab.async=false NestedOrbitsAudit.lean > axioms.txt 2>&1
: > recheck.txt
for m in $M $L; do
  "$LEAN" -s 65536 --run Recheck.lean $m >> recheck.txt 2>&1
done
python3 -I "$here"/tools/controls.py "$out" > controls.txt 2>&1
cat build.txt; tail -1 axioms.txt; cat recheck.txt controls.txt
