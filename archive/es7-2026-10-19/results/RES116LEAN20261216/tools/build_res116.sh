#!/usr/bin/env bash
set -euo pipefail
# Sequential (-j 1) builder for RES116LEAN20261216.
# Run inside: systemd-run --user --scope -p MemoryMax=10G -p MemorySwapMax=0 -- bash .../build_res116.sh
HERE="$(cd "$(dirname "$0")" && pwd)"
RES116="$(cd "$HERE/.." && pwd)"
ROOT="$(cd "$RES116/../../../.." && pwd)"
OLEAN="${1:-$ROOT/work_res116/olean}"
N857_OLEAN="${2:-$ROOT/work_n857/olean}"
RES117_OLEAN="${3:-$ROOT/work_res117/olean}"
LOGS="${4:-$RES116/logs}"
LEAN="$HOME/.elan/toolchains/leanprover--lean4---v4.24.0/bin/lean"

export LEAN_PATH="$OLEAN:$N857_OLEAN:$RES117_OLEAN:$ROOT/.lake/packages/mathlib/.lake/build/lib/lean:$ROOT/.lake/packages/batteries/.lake/build/lib/lean:$ROOT/.lake/packages/Qq/.lake/build/lib/lean:$ROOT/.lake/packages/aesop/.lake/build/lib/lean:$ROOT/.lake/packages/proofwidgets/.lake/build/lib/lean:$ROOT/.lake/packages/importGraph/.lake/build/lib/lean:$ROOT/.lake/packages/LeanSearchClient/.lake/build/lib/lean:$ROOT/.lake/packages/plausible/.lake/build/lib/lean"

mkdir -p "$OLEAN/Res116" "$LOGS"
TSV="$LOGS/build.tsv"
printf "module\trc\tsrc_sha256\tolean_sha256\telapsed_s\n" > "$TSV"

compile_one() {
  local mod="$1"
  local rel="${mod//./\/}"
  local src="$RES116/src/${rel}.lean"
  local out="$OLEAN/${rel}.olean"
  local t0 t1 elapsed rc ssha osha
  t0="$(date +%s.%N)"
  set +e
  "$LEAN" -R "$RES116/src" -o "$out" "$src" > "$LOGS/build_${mod}.log" 2>&1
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

compile_one Res116.Cat
for f in $(ls "$RES116/src/Res116"/C[0-9]*.lean | sort); do
  base="$(basename "$f" .lean)"
  compile_one "Res116.$base"
done
compile_one Res116.Root
compile_one Res116.Bridge
compile_one Res116.Main
echo "ALL RES116 MODULES BUILT SUCCESSFULLY"
