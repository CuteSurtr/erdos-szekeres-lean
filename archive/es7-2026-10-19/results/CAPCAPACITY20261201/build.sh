#!/bin/sh
# Rebuilds and re-checks every Lean file of this folder with Lean v4.24.0.
#   LEAN          path of the Lean binary (leanprover/lean4:v4.24.0)
#   LIB_PATH      LEAN_PATH entries for Mathlib v4.24.0 (with its dependencies) and for the compiled main library
#                 (modules ErdosSzekeres.*); only needed for the second list
#   sh build.sh core | plane | all        logs go to logs/<file>.log, results to logs/status.txt
cd "$(dirname "$0")/lean" || exit 1
CORE="CapSignBase CapSignA CapSignB CapSignC CapSignD CapSignE CapOrder CapPatterns CapCount CapSystem CapLevels CapGeneral CapExtra
CapTreeBase CapTreeA CapTreeB CapTreeC CapTreeD CapTreeE CapTreeF CapTreeG CapTreeH CapTreeI CapTreeJ CapTreeK CapTreeL CapTreeM
CapParentCalls CapParent CapCoreA CapCoreB CapCoreC CapCoreD CapCore CapIntervals"
PLANE="CapPlane CapMain CapMore CapParentPlane CapIntervalsPlane CapChains CapSharpData CapSharpCheck CapSharp CapSharp7Data CapSharp7Check CapSharp7 CapAudit"
case "$1" in core) L="$CORE";; plane) L="$PLANE";; all) L="$CORE $PLANE";; *) echo "usage: sh build.sh core|plane|all"; exit 2;; esac
: "${LEAN:=lean}"
for f in $L; do
  case " $PLANE " in *" $f "*) LEAN_PATH="$LIB_PATH:." ;; *) LEAN_PATH=. ;; esac
  export LEAN_PATH
  "$LEAN" -j1 -s 65536 -DElab.async=false -o "$f.olean" "$f.lean" > "../logs/$f.log" 2>&1
  echo "$f exit $?" | tee -a ../logs/status.txt
done
