#!/bin/sh
# Sends every declaration of the compiled modules through the kernel once more (module Lean.Replay of the Lean distribution), one process per
# module.  usage: MATHLIB_LEAN_PATH=... LEAN=/path/to/lean LEAN_SYSROOT=/path/to/toolchain sh tools/replay.sh OUTPUT_DIRECTORY_OF_check.sh
# (for the light build: MATHLIB_LEAN_PATH= and the output directory of check_light.sh)
set -eu
HERE=$(cd "$(dirname "$0")/.." && pwd)
OUT=$(cd "${1:?output directory}" && pwd)
LEAN=${LEAN:-lean}
export LEAN_PATH="${MATHLIB_LEAN_PATH:+$MATHLIB_LEAN_PATH:}$OUT"
cd "$OUT"
for f in InvolutionCenter/*.olean; do
  m=InvolutionCenter.$(basename "$f" .olean)
  "$LEAN" --run "$HERE/tools/Replay.lean" "$m"
done
