#!/bin/sh
# Exports theorems with lean4export and checks the export with nanoda (a second implementation of the kernel).
#   EXPORT   lean4export, release v4.24.0 (f7f95b22), built with Lean 4.24.0
#   NANODA   nanoda_bin 0.4.33 (7aa17cf6)
#   LEAN_PATH  the compiled modules of this folder (the checked theorems need the core library only)
#   LEAN_SYSROOT  the Lean 4.24.0 toolchain
# usage: second_check.sh NAME "Modules" "theorems"     (in an empty work directory)
#   e.g. second_check.sh Rep001 "Es7NearMiss.Data.Rep001" "NearMiss.Rep001.ok NearMiss.Rep001.size NearMiss.Rep001.one"
ulimit -s 65520 2>/dev/null || true
n=$1; mods=$2; decl=$3
"$EXPORT" $mods -- $decl > "$n.ndjson" || { echo "$n export failed"; exit 1; }
python3 -B - "$n" $decl <<'PY'
import json, sys
n, decl = sys.argv[1], sys.argv[2:]
json.dump({"export_file_path": n + ".ndjson", "permitted_axioms": ["propext", "Classical.choice", "Quot.sound"],
  "unpermitted_axiom_hard_error": True, "num_threads": 1, "stack_size_bytes": 4294967296, "nat_extension": True,
  "string_extension": True, "pp_declars": decl, "unknown_pp_declar_hard_error": True, "pp_to_stdout": True,
  "print_axioms": True, "print_success_message": True}, open(n + ".json", "w"), indent=1)
PY
"$NANODA" "$n.json" > "$n.out" 2> "$n.err"
echo "$n exit $? $(tail -1 "$n.out") sha256 $(shasum -a 256 < "$n.ndjson" | cut -d' ' -f1)"
rm -f "$n.ndjson"
