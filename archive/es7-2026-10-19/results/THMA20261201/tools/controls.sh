#!/bin/bash
# controls.sh OLEAN_DIR LOG_DIR: the Lean controls on a store made by build.py. Audits and definition controls must compile, Bad* files must fail.
HERE=$(cd "$(dirname "$0")" && pwd); R=${REPO:-$(cd "$HERE/../../../../.." && pwd)}; O=$(cd "$1" && pwd); L=$2; mkdir -p "$L"
TC=${TOOLCHAIN:-$HOME/.elan/toolchains/leanprover--lean4---v4.24.0}; export LEAN_PATH="$O:$TC/lib/lean"
for p in aesop batteries importGraph LeanSearchClient mathlib plausible proofwidgets Qq; do LEAN_PATH="$LEAN_PATH:${MATHLIB:-$R/.lake/packages}/$p/.lake/build/lib/lean"; done
bad=0
run() { (cd "$HERE/../controls" && "$TC/bin/lean" -j1 $1.lean) > "$L/ctl_$1.out" 2>&1; rc=$?
  if { [ $2 = ok ] && [ $rc -eq 0 ]; } || { [ $2 = fail ] && [ $rc -ne 0 ]; }; then r=AS_EXPECTED; else r=UNEXPECTED; bad=1; fi; echo "$1 rc=$rc expected=$2 $r"; }
run AuditRows ok; run AuditRows2 ok; run AuditA ok; run AuditHT ok; run AuditTri ok; run CtlEnc ok; run CtlTri ok
run BadA fail; run BadA2 fail; run BadStatement fail; run BadCheck fail; run BadTri fail
exit $bad
