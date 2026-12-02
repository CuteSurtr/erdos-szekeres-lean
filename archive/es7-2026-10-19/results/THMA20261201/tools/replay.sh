#!/bin/bash
# replay.sh OLEAN_DIR OUT_FILE [P]: kernel replay (ReplayMod.lean, as lean4checker does) of every module of a store made by build.py
HERE=$(cd "$(dirname "$0")" && pwd); R=${REPO:-$(cd "$HERE/../../../../.." && pwd)}; O=$(cd "$1" && pwd)
TC=${TOOLCHAIN:-$HOME/.elan/toolchains/leanprover--lean4---v4.24.0}; export LEAN_PATH="$O:$TC/lib/lean"
for p in aesop batteries importGraph LeanSearchClient mathlib plausible proofwidgets Qq; do LEAN_PATH="$LEAN_PATH:${MATHLIB:-$R/.lake/packages}/$p/.lake/build/lib/lean"; done
export TC HERE; : > "$2"
awk -F'\t' '$6=="0"{print $1}' "$O/build.tsv" | sort -u | xargs -P ${3:-4} -I{} sh -c '"$TC/bin/lean" --run "$HERE/ReplayMod.lean" {} 2>&1 | tail -1; ' >> "$2"
echo "modules $(awk -F'\t' '$6=="0"{print $1}' "$O/build.tsv" | sort -u | wc -l), lines $(wc -l < "$2"), accepted $(grep -c 'axioms #\[\] not-added(safe) \[\]' "$2")"
