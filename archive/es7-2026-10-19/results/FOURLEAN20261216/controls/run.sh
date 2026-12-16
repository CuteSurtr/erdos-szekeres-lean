#!/bin/bash
# run.sh OLEAN_DIR LOG_DIR: audit and definition controls must compile, the Bad files must fail (from any directory)
H=$(cd "$(dirname "$0")" && pwd)
R=${REPO:-$(cd "$H/../../../../.." && pwd)}
O=$(cd "$1" && pwd)
mkdir -p "$2"
L=$(cd "$2" && pwd)
TC=${TOOLCHAIN:-$HOME/.elan/toolchains/leanprover--lean4---v4.24.0}
bad=0
export LEAN_PATH="$O:$TC/lib/lean"
for p in aesop batteries importGraph LeanSearchClient mathlib plausible proofwidgets Qq; do
  LEAN_PATH="$LEAN_PATH:${MATHLIB:-$R/.lake/packages}/$p/.lake/build/lib/lean"
done
for c in "Audit ok" "Ctl ok" "Bad1 fail" "Bad2 fail" "Bad3 fail" "Bad4 fail"; do
  set -- $c
  (cd "$H" && "$TC/bin/lean" -j1 $1.lean) > "$L/ctl_$1.out" 2>&1
  rc=$?
  if { [ $2 = ok ] && [ $rc -eq 0 ]; } || { [ $2 = fail ] && [ $rc -ne 0 ]; }; then
    r=AS_EXPECTED
  else
    r=UNEXPECTED
    bad=1
  fi
  echo "$1 rc=$rc expected=$2 $r"
done
exit $bad
