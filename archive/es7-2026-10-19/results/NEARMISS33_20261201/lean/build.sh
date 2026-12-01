#!/bin/sh
# Compiles the modules one after another with plain "lean" and stops at the first error, warning or sorry.
#
# Needs: LEAN       the lean binary of leanprover/lean4:v4.24.0
#        LEAN_PATH  compiled Mathlib v4.24.0 (f897ebcf) with its dependencies, and the compiled
#                   ErdosSzekeres library of the repository (the modules in library_files.sha256)
# In the repository:  export LEAN_PATH=$(lake env printenv LEAN_PATH)   (after "lake build")
#
# usage: sh build.sh core | best | controls | reps | sets | keys | members | classes | all
# "core", "controls" and all modules in Data/ use the core library only (no Mathlib, about 0.7 GB or less);
# Geometry, Main, Reps, AllSets, OrderTypes, Classes and the audits import Mathlib (2 to 3 GB).
set -u
cd "$(dirname "$0")" || exit 2
: "${LEAN:=lean}"
LEAN_PATH="${LEAN_PATH:-}:$(pwd)"; export LEAN_PATH
mkdir -p logs
one() {
  f=Es7NearMiss/$1
  "$LEAN" -j1 -s 65536 -DElab.async=false -o "$f.olean" "$f.lean" > "logs/$(echo "$1" | tr / _).log" 2>&1
  rc=$?
  if [ $rc != 0 ] || grep -q -E 'error|warning|sorry' "logs/$(echo "$1" | tr / _).log"; then
    echo "FAILED $1 (exit $rc)"; cat "logs/$(echo "$1" | tr / _).log"; exit 1
  fi
  echo "ok $1"
}
many() { for g in Es7NearMiss/Data/$1*.lean; do one "Data/$(basename "$g" .lean)"; done; }
core() { for m in Check Packed Chain CheckSound OrderCheck OrderSound; do one $m; done; }
best() { one Data/Best001; one Geometry; one Main; one Audit; }
reps() { many Rep; one RepIndex; one Reps; one AuditReps; }
sets() { many Set; one SetIndex; one AllSets; one AuditSets; }
keys() { many Key; one KeyIndex; one OrderControls; }
members() { one MemberList; many Mem; one MemIndex; }
classes() { one OrderTypes; one Classes; one AuditClasses; }
for part in "$@"; do
  case $part in
    core) core ;; best) best ;; controls) one Controls ;; reps) reps ;; sets) sets ;;
    keys) keys ;; members) members ;; classes) classes ;;
    all) core; best; one Controls; reps; sets; keys; members; classes ;;
    *) echo "unknown part $part"; exit 2 ;;
  esac
done
