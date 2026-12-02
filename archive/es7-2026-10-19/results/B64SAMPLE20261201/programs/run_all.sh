#!/bin/sh
# Runs the whole sample check.  Usage: sh run_all.sh WORK BUNDLE_RUNS ADDITIONAL_ZIPS RETAINED_ZIPS
# WORK/inputs holds the files listed in results/inputs.sha256.  Needs Python 3, a C compiler with zlib, and node.  About 8 minutes of one core, below 1 GB.
set -eu
W=$1; RUNS=$2; ADD=$3; RET=$4; S=$(cd "$(dirname "$0")" && pwd)
mkdir -p "$W/out" "$W/data"
(cd "$W/inputs" && shasum -a 256 -c "$S/../results/inputs.sha256" > "$W/out/inputs-check.log" 2>&1) || { echo "an input file differs"; exit 1; }
cc -O2 -std=c11 -Wall -Wextra -o "$W/out/treecheck" "$S/treecheck.c" -lz
rm -f "$W/out/sample-again.json"; python3 -B -I "$S/select_sample.py" "$W/inputs" "$ADD" "$RET" "$W/out/sample-again.json" > "$W/out/select.log"
if [ -f "$W/out/sample.json" ]; then cmp "$W/out/sample.json" "$W/out/sample-again.json"; else mv "$W/out/sample-again.json" "$W/out/sample.json"; fi
python3 -B -I "$S/copy_sample.py" "$W" "$RUNS" "$ADD" "$RET"
python3 -B -I "$S/prepare.py" "$W" > "$W/out/prepare.log"
: > "$W/out/times.txt"; : > "$W/out/sample-A.tsv"; : > "$W/out/sample-B.tsv"
CAT=$W/inputs/balanced-v2-source.json; CTX=$W/inputs/contexts.jsonl
for s in bundle recomputed pilots covering reflected-direct; do
  { echo "program A, stratum $s"; /usr/bin/time -p python3 -B -I "$S/treecheck.py" "$CAT" "$CTX" 64 "$W/out/list-$s.tsv" >> "$W/out/sample-A.tsv"; } 2>> "$W/out/times.txt" >> "$W/out/times.txt"
  { echo "program B, stratum $s"; /usr/bin/time -p "$W/out/treecheck" "$CAT" "$CTX" 64 "$W/out/list-$s.tsv" >> "$W/out/sample-B.tsv"; } 2>> "$W/out/times.txt" >> "$W/out/times.txt"
done
cmp "$W/out/sample-A.tsv" "$W/out/sample-B.tsv"
step() { echo "$1" >> "$W/out/times.txt"; shift; /usr/bin/time -p "$@" > "$W/out/step.log" 2>> "$W/out/times.txt"; }
step "program C (Lean sources rebuilt, tapes decoded)" python3 -B "$S/tapecheck.py" "$W" "$W/out/tapes.json"
step "comparison with receipts and tapes" python3 -B -I "$S/compare.py" "$W"
step "symmetry, first program" python3 -B -I "$S/symcheck.py" "$W" "$W/out/symmetry.json"
step "recount, first program" python3 -B -I "$S/recount.py" "$W" "$ADD" "$RET" "$W/out/recount.json" "$RUNS"
step "symmetry and recount, second program" node "$S/second_symcheck.mjs" "$W" "$ADD" "$RET"
step "control with true solutions" python3 -B "$S/feasible.py" "$W" "$W/out/feasible.json"
step "brute-force toy test" python3 -B "$S/toycheck.py" "$W" 1500 "$W/out/toy.json"
step "control files written" python3 -B "$S/make_controls.py" "$W"
for b in 64 65; do
  step "program A on the control files, budget $b" python3 -B -I "$S/treecheck.py" "$CAT" "$CTX" $b "$W/out/list-controls-$b.tsv" || true
  mv "$W/out/step.log" "$W/out/controls-A-$b.tsv"
  step "program B on the control files, budget $b" "$W/out/treecheck" "$CAT" "$CTX" $b "$W/out/list-controls-$b.tsv" || true
  mv "$W/out/step.log" "$W/out/controls-B-$b.tsv"
done
step "verdicts on the control files" python3 -B -I "$S/summarize_controls.py" "$W"
step "controls on catalog, table and tapes" python3 -B "$S/more_controls.py" "$W" "$W/out/more-controls.json"
mkdir -p "$W/data/catalog/BalancedCover62Proof"
step "Lean catalog source" python3 -B "$S/catalogcheck.py" "$W" "$W/inputs/public-scripts" "$W/data/catalog/BalancedCover62Proof/Catalog.lean" "$W/out/catalog.json"
python3 -B -I "$S/verdict.py" "$W"
