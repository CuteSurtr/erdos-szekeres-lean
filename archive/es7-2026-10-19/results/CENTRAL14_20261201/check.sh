#!/bin/sh
# Compile the two modules, import their objects in a new module and audit the axioms of all 26 theorems.
# Run from the repository root:  sh archive/es7-2026-10-19/results/CENTRAL14_20261201/check.sh WORKDIR
set -eu
root=$(pwd)
here=$(cd "$(dirname "$0")" && pwd)
[ $# -eq 1 ] || { echo "usage: check.sh WORKDIR" >&2; exit 2; }
[ -f "$root/lean-toolchain" ] || { echo "run from the repository root" >&2; exit 2; }
mkdir -p "$1"
work=$(cd "$1" && pwd)
lean_path=$(lake env printenv LEAN_PATH)
lean --version
for m in Central14Witness CentralAreaObstructions; do
  cp "$here/$m.lean" "$work/$m.lean"
  echo "== compile $m"
  LEAN_PATH="$lean_path:$work" lean -j1 -R "$work" -o "$work/$m.olean" "$work/$m.lean" > "$work/$m.log" 2>&1 ||
    { cat "$work/$m.log"; exit 1; }
  sed "s#$work/##" "$work/$m.log"
done
echo "== statements (written to statements.txt)"
LEAN_PATH="$lean_path:$work" lean -j1 "$here/Statements.lean" > "$work/statements.txt" 2>&1 ||
  { cat "$work/statements.txt"; exit 1; }
echo "== audit"
LEAN_PATH="$lean_path:$work" lean -j1 "$here/Audit.lean" > "$work/audit.txt" 2>&1 || { cat "$work/audit.txt"; exit 1; }
cat "$work/audit.txt"
python3 -I -B - "$root" "$here/Audit.lean" "$work/audit.txt" <<'PY'
import importlib.util, re, sys
spec = importlib.util.spec_from_file_location("check_axioms", sys.argv[1] + "/scripts/check_axioms.py")
mod = importlib.util.module_from_spec(spec)
spec.loader.exec_module(mod)
names = re.findall(r"^#print axioms (\S+)$", open(sys.argv[2], encoding="utf-8").read(), re.M)
text = open(sys.argv[3], encoding="utf-8").read()
for name in names:
    mod.audit_output(text, name)
print("Axiom audit passed for %d theorems: only standard Lean axioms." % len(names))
PY
