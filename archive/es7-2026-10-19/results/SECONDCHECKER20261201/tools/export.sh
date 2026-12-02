#!/bin/sh
# export.sh NAME: writes exp/NAME.ndjson. Environment: EXPORT (the lean4export program), LEAN_PATH (compiled objects and Mathlib),
# LEAN_SYSROOT (the Lean 4.24.0 toolchain). Run it in the folder that contains targets/.
set -e
mkdir -p exp
"$EXPORT" $(cat "targets/$1.modules") -- $(cat "targets/$1.txt") > "exp/$1.ndjson"
head -1 "exp/$1.ndjson"; wc "exp/$1.ndjson"; shasum -a 256 "exp/$1.ndjson"
