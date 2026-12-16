#!/usr/bin/env bash
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
E3DIR="$(cd "$HERE/.." && pwd)"
ROOT="$(cd "$E3DIR/../../../.." && pwd)"
OLEAN="${1:-$ROOT/work_e3/olean}"
N857_OLEAN="${2:-$ROOT/work_n857/olean}"
LOGS="${3:-$E3DIR/logs}"
LEAN="$HOME/.elan/toolchains/leanprover--lean4---v4.24.0/bin/lean"
REPLAY="$ROOT/archive/es7-2026-10-19/results/THMA20261201/tools/ReplayMod.lean"

export LEAN_PATH="$OLEAN:$N857_OLEAN"
mkdir -p "$LOGS"
OUT="$LOGS/replay.out"
: > "$OUT"

for m in E3.Bridge E3.LeanLrat2Bridge E3.N857Bridge E3.Main; do
  "$LEAN" --run "$REPLAY" "$m" | tee -a "$OUT"
done
echo "ALL 4 E3 MODULES REPLAYED CLEANLY"
