#!/bin/bash
# controls: Bad4 (false bound 28) must NOT compile; CtlCut must show the mutated cuts rejected by the checker.
set -u
. /home/jay/research/data/formalize-20261122/fourfold/tools/env.sh
export LEAN_PATH="$LP_GEO"
cd "$W/controls" && "$LEAN" -j1 -R "$W/controls" Geo4/Bad4.lean > "$W/logs/bad4.out" 2>&1
echo "Bad4 lean_rc=$? (must be nonzero)" >> "$W/logs/bad4.out"
cd "$W/controls" && "$LEAN" -j1 -R "$W/controls" CtlCut.lean > "$W/logs/ctlcut.out" 2>&1
echo "CtlCut lean_rc=$? (must be 0)" >> "$W/logs/ctlcut.out"
