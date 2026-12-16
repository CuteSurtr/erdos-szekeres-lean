#!/usr/bin/env bash
set -euo pipefail
OLEAN="${1:?usage: run.sh RES116_OLEAN N857_OLEAN RES117_OLEAN LOG_DIR}"
N857_OLEAN="${2:?usage: run.sh RES116_OLEAN N857_OLEAN RES117_OLEAN LOG_DIR}"
RES117_OLEAN="${3:?usage: run.sh RES116_OLEAN N857_OLEAN RES117_OLEAN LOG_DIR}"
LOGS="${4:?usage: run.sh RES116_OLEAN N857_OLEAN RES117_OLEAN LOG_DIR}"
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "$HERE/../../../../.." && pwd)"
LEAN="$HOME/.elan/toolchains/leanprover--lean4---v4.24.0/bin/lean"
export LEAN_PATH="$OLEAN:$N857_OLEAN:$RES117_OLEAN:$ROOT/.lake/packages/mathlib/.lake/build/lib/lean:$ROOT/.lake/packages/batteries/.lake/build/lib/lean:$ROOT/.lake/packages/Qq/.lake/build/lib/lean:$ROOT/.lake/packages/aesop/.lake/build/lib/lean:$ROOT/.lake/packages/proofwidgets/.lake/build/lib/lean:$ROOT/.lake/packages/importGraph/.lake/build/lib/lean:$ROOT/.lake/packages/LeanSearchClient/.lake/build/lib/lean:$ROOT/.lake/packages/plausible/.lake/build/lib/lean"
mkdir -p "$LOGS"

fail=0
for spec in "Audit:ok" "Ctl:ok" "Bad1:fail" "Bad2:fail"; do
  name="${spec%%:*}"
  want="${spec##*:}"
  set +e
  "$LEAN" "$HERE/$name.lean" > "$LOGS/ctl_$name.out" 2>&1
  rc=$?
  set -e
  if { [ "$want" = "ok" ] && [ "$rc" -eq 0 ]; } || { [ "$want" = "fail" ] && [ "$rc" -ne 0 ]; }; then
    echo "$name rc=$rc expected=$want AS_EXPECTED"
  else
    echo "$name rc=$rc expected=$want UNEXPECTED"
    fail=1
  fi
done
exit "$fail"
