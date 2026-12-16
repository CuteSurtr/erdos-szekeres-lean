#!/usr/bin/env bash
set -euo pipefail
# Sequential trustLevel := 0 kernel replay of all Res116.* modules.
# Run inside: systemd-run --user --scope -p MemoryMax=10G -p MemorySwapMax=0 -- bash .../replay_res116.sh
HERE="$(cd "$(dirname "$0")" && pwd)"
RES116="$(cd "$HERE/.." && pwd)"
ROOT="$(cd "$RES116/../../../.." && pwd)"
OLEAN="${1:-$ROOT/work_res116/olean}"
N857_OLEAN="${2:-$ROOT/work_n857/olean}"
RES117_OLEAN="${3:-$ROOT/work_res117/olean}"
LOGS="${4:-$RES116/logs}"
LEAN="$HOME/.elan/toolchains/leanprover--lean4---v4.24.0/bin/lean"
REPLAY="$ROOT/archive/es7-2026-10-19/results/THMA20261201/tools/ReplayMod.lean"

export LEAN_PATH="$OLEAN:$N857_OLEAN:$RES117_OLEAN:$ROOT/.lake/packages/mathlib/.lake/build/lib/lean:$ROOT/.lake/packages/batteries/.lake/build/lib/lean:$ROOT/.lake/packages/Qq/.lake/build/lib/lean:$ROOT/.lake/packages/aesop/.lake/build/lib/lean:$ROOT/.lake/packages/proofwidgets/.lake/build/lib/lean:$ROOT/.lake/packages/importGraph/.lake/build/lib/lean:$ROOT/.lake/packages/LeanSearchClient/.lake/build/lib/lean:$ROOT/.lake/packages/plausible/.lake/build/lib/lean"

mkdir -p "$LOGS"
OUT="$LOGS/replay.out"
: > "$OUT"

mods=(Res116.Cat)
for f in $(ls "$RES116/src/Res116"/C[0-9]*.lean | sort); do
  mods+=("Res116.$(basename "$f" .lean)")
done
mods+=(Res116.Root Res116.Bridge Res116.Main)

for m in "${mods[@]}"; do
  "$LEAN" --run "$REPLAY" "$m" | tee -a "$OUT"
done
echo "ALL ${#mods[@]} RES116 MODULES REPLAYED CLEANLY"
