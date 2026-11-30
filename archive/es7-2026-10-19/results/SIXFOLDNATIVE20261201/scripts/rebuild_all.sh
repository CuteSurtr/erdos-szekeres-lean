#!/bin/sh
# Rebuild everything on the headline path, stage by stage. Every stage can be repeated; finished leaves are reused.
#
#   LEAN=/path/to/lean PACKAGES=/path/to/packages CADICAL=... LRAT_TRIM=... CAKE_LPR=... \
#       sh scripts/rebuild_all.sh WORK DATA [cores.py options, for example --traces TRACES.tsv]
#
# LEAN      lean executable of the toolchain leanprover/lean4:v4.24.0
# PACKAGES  .lake/packages of a project with compiled Mathlib f897ebcf (lake exe cache get)
# CADICAL   CaDiCaL 3.0.1      LRAT_TRIM  lrat-trim      CAKE_LPR  cake_lpr
# Also needed: Python 3.11 or later, zstd, a C++17 compiler (macOS: set SDKROOT if linking fails).
# Without --traces or --objects pass --solve: CaDiCaL then runs 24 times (about half an hour to an hour each), and
# --allow-new-traces if the solver build does not reproduce the recorded traces byte for byte.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$1
data=$2
shift 2
mkdir -p "$work" "$data"
run() { name=$1; shift; echo "== $name"; python3 -B "$here/$name" "$@"; }
run build_library.py --lean "$LEAN" --packages "$PACKAGES" --work "$work/build"
[ -f "$data/formulas/B.cnf" ] || run formulas.py --out "$data/formulas"
run formulas.py --out "$data/formulas" --check
run check_public_hashes.py
run shared_modules.py --lean "$LEAN" --packages "$PACKAGES" --work "$work/build" --formulas "$data/formulas" \
    --cadical "$CADICAL" --lrat-trim "$LRAT_TRIM"
run geometry.py --lean "$LEAN" --packages "$PACKAGES" --work "$work/build" --formulas "$data/formulas"
"${CXX:-c++}" -std=c++17 -O2 -o "$work/select_core" "$here/select_core.cpp"
run cores.py --formulas "$data/formulas" --out "$data/cores" --scratch "$work/scratch" --cadical "$CADICAL" \
    --lrat-trim "$LRAT_TRIM" --select-core "$work/select_core" --cake-lpr "$CAKE_LPR" "$@"
"${CXX:-c++}" -std=c++17 -O2 -o "$work/expand_core" "$here/expand_core.cpp"
run full_formulas.py --cores "$data/cores" --formulas "$data/formulas" --scratch "$work/scratch" --expand-core "$work/expand_core" \
    --cake-lpr "$CAKE_LPR" --out "$work/full"
run negative_controls.py --core "$data/cores/Ac10000" --scratch "$work/scratch" --cake-lpr "$CAKE_LPR" --heap 2800 \
    --formulas "$data/formulas" --expand-core "$work/expand_core" --out "$work/build/receipts/stage4-negative-controls.json"
run leaves.py --lean "$LEAN" --packages "$PACKAGES" --work "$work/build" --cores "$data/cores"
run conclude.py --lean "$LEAN" --packages "$PACKAGES" --work "$work/build"
run public_bridge.py --lean "$LEAN" --packages "$PACKAGES" --work "$work/build" --theorem
run print_statements.py --lean "$LEAN" --packages "$PACKAGES" --work "$work/build"
run collect_axioms.py --logs "$work/build/logs/axioms" --check "$here/../receipts/2026-12-01/axioms.tsv"
run record_environment.py --lean "$LEAN" --packages "$PACKAGES" --work "$work/build" --cadical "$CADICAL" \
    --lrat-trim "$LRAT_TRIM" --cake-lpr "$CAKE_LPR" --out "$work/build/receipts/environment.json"
