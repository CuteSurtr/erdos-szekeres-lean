#!/usr/bin/env bash
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
E3DIR="$(cd "$HERE/.." && pwd)"
ROOT="$(cd "$E3DIR/../../../.." && pwd)"
OLEAN="${1:-$ROOT/work_e3/olean}"
N857_OLEAN="${2:-$ROOT/work_n857/olean}"
LOGS="${3:-$E3DIR/logs}"
LEAN="$HOME/.elan/toolchains/leanprover--lean4---v4.24.0/bin/lean"

export LEAN_PATH="$OLEAN:$N857_OLEAN"
mkdir -p "$OLEAN/E3" "$LOGS"
TSV="$LOGS/build.tsv"
printf "module\trc\tsrc_sha256\tolean_sha256\telapsed_s\n" > "$TSV"

compile_one() {
  local mod="$1"
  local rel="${mod//./\/}"
  local src="$E3DIR/src/${rel}.lean"
  local out="$OLEAN/${rel}.olean"
  local t0 t1 elapsed rc ssha osha
  t0="$(date +%s.%N)"
  set +e
  "$LEAN" -R "$E3DIR/src" -o "$out" "$src" > "$LOGS/build_${mod}.log" 2>&1
  rc=$?
  set -e
  t1="$(date +%s.%N)"
  elapsed="$(python3 -c "print(f'{float($t1)-float($t0):.2f}')")"
  ssha="$(sha256sum "$src" | awk '{print $1}')"
  if [ "$rc" -eq 0 ] && [ -f "$out" ]; then
    osha="$(sha256sum "$out" | awk '{print $1}')"
  else
    osha="FAIL"
  fi
  printf "%s\t%d\t%s\t%s\t%s\n" "$mod" "$rc" "$ssha" "$osha" "$elapsed" >> "$TSV"
  echo "[$mod] rc=$rc ${elapsed}s"
  if [ "$rc" -ne 0 ]; then
    cat "$LOGS/build_${mod}.log"
    exit "$rc"
  fi
}

compile_one E3.Bridge
compile_one E3.LeanLrat2Bridge
compile_one E3.N857Bridge
compile_one E3.Main
echo "ALL E3 MODULES BUILT SUCCESSFULLY"
