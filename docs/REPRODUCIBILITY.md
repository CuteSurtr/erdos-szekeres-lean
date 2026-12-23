# Reproducing the public checks

Use Linux, Python 3, Git, Lean **4.24.0** and Mathlib **v4.24.0**, pinned at `f897ebcf72cd16f89ab4577d0c826cd14afaafc7`. Run the blocks below from the repository root at `0d024270334410545274e3fdae8dd0e118a047e2`. The standalone module driver and the historical control scripts need GNU `/usr/bin/time`. Those scripts assume the pinned toolchain in elan’s default location. The full library build, the theorem-specific builds and the external SAT checks have different inputs. [Toolchain](../lean-toolchain), [package manifest](../lake-manifest.json), [public build instructions](../README.md), [standalone driver](../archive/es7-2026-10-19/results/THMA20261201/tools/build.py).

## Library and audit

```bash
set -eu
git rev-parse HEAD
cat lean-toolchain
lake exe cache get
lake build --wfail
lake env python3 scripts/check_axioms.py
python3 -m unittest discover -s scripts -v
lake env python3 scripts/check_residual32_continuation.py
```

The expected outcomes are successful exits from the build, tests and continuation check, and an audit listing only allowed axioms. The recorded maintained-library checkpoint counted **3,308 build jobs and 587 theorem roots**. Its Python suite recorded 99 passes and 26 optional skips out of 125 tests. On 23 December 2026 the initial CI discovery on the publication branch ran 129 tests: 102 passed and 27 were skipped (12 optional Z3 cases, one optional HiGHS case and 14 controls that a later Lean-enabled invocation runs; build record held by the author). The residual continuation gate checks 41 modules and 87 roots. The hosted library workflow does not build the campaign-sized 310 or 300 endpoints. [Library verification](../README.md), [dated validation record](VALIDATION.md), [audited roots](../scripts/AxiomAudit.lean).

## Small checks possible directly from Git

```bash
set -eu
(cd experiments/es8-287-lean-2026-12-21 && sha256sum -c evidence/sources.sha256)
(cd experiments/omission-compact-checker-2026-11-05 &&
    sed 's/ (after filling the pins)$//' logs/es310/frozen-shas.txt | sha256sum -c -)
python3 -B experiments/l13-formal-2026-12-17/tools/n66_records.py
```

The two manifests should report seven and nine successful checks respectively. The nine frozen files comprise six Python scripts, two shell scripts and one Lean source. The `sed` command strips the human annotation after the final filename in the frozen manifest before passing the names to `sha256sum`. The N66 script reports **105 cube records, 98 distinct cube texts, 421 template rows and 208 core rows**. Template 208 uses the recorded trimmed sub-CNF. The other 628 rows use their full CNFs. [287 source hashes](../experiments/es8-287-lean-2026-12-21/evidence/sources.sha256), [310 script hashes](../experiments/omission-compact-checker-2026-11-05/logs/es310/frozen-shas.txt), [N66 comparison script](../experiments/l13-formal-2026-12-17/tools/n66_records.py).

The following recount verifies the ledger schema, instance counts, hash multiplicities and the family containing the repeated text. It also matches the level-13 fingerprints by cube identifier or row index against the two print manifests. [Verdict ledger](../experiments/l13-formal-2026-12-17/evidence/verdicts.tsv), [cube manifest](../experiments/l13-formal-2026-12-17/evidence/cubes.tsv), [row manifest](../experiments/l13-formal-2026-12-17/evidence/rows.tsv).

```bash
python3 -B - <<'PY'
import csv
import re
from collections import Counter, defaultdict
from pathlib import Path

ledger = Path("experiments/l13-formal-2026-12-17/evidence/verdicts.tsv")
with ledger.open(newline="") as f:
    rows = list(csv.DictReader(f, delimiter="\t"))
families = defaultdict(list)
for row in rows:
    assert all(re.fullmatch("[0-9a-f]{64}", row[k]) for k in ("cnf_sha256", "lrat_sha256"))
    families[row["family"]].append(row)
expected = {"N66 cube": (105, 98), "N66 row": (629, 629),
            "N857 cube": (416, 416), "N857 row": (4035, 4035)}
assert set(families) == set(expected)
for family, counts in expected.items():
    entries = families[family]
    observed = len(entries), len({r["cnf_sha256"] for r in entries})
    assert observed == counts
    print(f"{family}: {observed[0]} entries, {observed[1]} distinct CNFs")
hashes = Counter(r["cnf_sha256"] for r in rows)
proofs = Counter(r["lrat_sha256"] for r in rows)
assert len(rows) == 5185 and len(hashes) == len(proofs) == 5178
assert Counter(hashes.values()) == Counter(proofs.values()) == {1: 5177, 8: 1}
repeated = next(h for h, n in hashes.items() if n == 8)
duplicates = [r for r in rows if r["cnf_sha256"] == repeated]
assert {r["family"] for r in duplicates} == {"N66 cube"}
assert len({r["id"] for r in duplicates}) == 8
assert len({r["lrat_sha256"] for r in duplicates}) == 1
for family, filename in (("N857 cube", "cubes.tsv"), ("N857 row", "rows.tsv")):
    expected_hash = {r["id"]: r["cnf_sha256"] for r in families[family]}
    with (ledger.parent / filename).open(newline="") as f:
        printed = list(csv.DictReader(f, delimiter="\t"))
    if family == "N857 cube":
        assert len({item["descriptor_sha256"] for item in printed}) == 314
    observed_hash = {}
    for item in printed:
        key = item["id"] if family == "N857 cube" else "L13-{:04d}".format(int(item["index"]))
        assert key not in observed_hash
        observed_hash[key] = item["cnf_sha256"]
    assert observed_hash == expected_hash
    print(f"{family}: {len(observed_hash)} matching printed inputs")
print(f"{len(rows)} entries, {len(hashes)} distinct CNFs, {len(proofs)} distinct proof hashes")
PY
```

| Family | Entries | Distinct CNFs | Public evidence for acceptance |
| --- | ---: | ---: | --- |
| N66 cubes | 105 | 98 | `cake_lpr` in the recovery receipts, `lrats` in the per-job streaming logs. [Recovery](../archive/es7-2026-10-19/results/N66N20261113/receipts/resolve-20261126/README.md), [second checks](../archive/es7-2026-10-19/results/LEANLRAT20261125/stream/README.md). |
| N66 rows | 629 | 629 | `cake_lpr` and the Lean-core `leanlrat`/`leanlrat2` checks, including template 208. [First-check table](../archive/es7-2026-10-19/results/FORMAL20261122/n66-rowsvalid/logs/cake.tsv), [second-check record](../archive/es7-2026-10-19/results/LEANLRAT20261125/README.md). |
| Level-13 cubes | 416 | 416 | The release reports `cake_lpr` and a streaming checker proved sound in Lean. It supplies per-input hashes and a cube print manifest. [Release record](../experiments/l13-formal-2026-12-17/README.md), [cube manifest](../experiments/l13-formal-2026-12-17/evidence/cubes.tsv). |
| Level-13 rows | 4,035 | 4,035 | The same report covers the rows. The released row manifest binds each generated text to its fingerprint. [Release record](../experiments/l13-formal-2026-12-17/README.md), [row manifest](../experiments/l13-formal-2026-12-17/evidence/rows.tsv). |

The expected final line is `5185 entries, 5178 distinct CNFs, 5178 distinct proof hashes`. Agreement establishes consistency of recorded identifiers. An independent LRAT check also needs the actual CNF and proof payloads. The level-13 print manifests record approximately 25.89 GB of cube text and 14.13 GB of row text. The raw second-check logs for these 4,451 jobs are held by the author; the receipt table in the paper supplement gives each job's second-checker verdict, date and executable digest. [Ledger and evidence](../experiments/l13-formal-2026-12-17/README.md).

## Reconstruct a public row and recover a shared cube

The first level-13 row is generated by the public C++20 encoder from the eight selector indices in the committed mask table. The check below prints only a formula and checks its digest. It takes no SAT solver. The expected final line ends in `L13-0000.cnf: OK`. [Generator](../archive/es7-2026-10-19/results/ES301N20261216/sub_diag.cpp), [mask inputs](../experiments/l13-formal-2026-12-17/L13/Masks.lean), [ledger](../experiments/l13-formal-2026-12-17/evidence/verdicts.tsv).

```bash
R=archive/es7-2026-10-19/results
P=experiments/l13-formal-2026-12-17
T=$(mktemp -d)
g++ -O2 -std=c++20 "$R/ES301N20261216/sub_diag.cpp" -o "$T/sub_diag" || exit 1
"$T/sub_diag" 3 5 "$T/L13-0000.cnf" 20,24,27,29,40,44,45,53 || exit 1
want=$(awk -F '\t' '$1=="N857 row" && $2=="L13-0000" {print $3}' "$P/evidence/verdicts.tsv")
test -n "$want" && printf '%s  %s\n' "$want" "$T/L13-0000.cnf" | sha256sum -c -
```

One historical proof is public. Commit `1f084cc62`, on the public November 21 ref, retains the 112-byte six-clause CNF and 68-byte LRAT shared by eight distinct N66 cube leaves. Use the commit and path directly. The following Bash block also checks both historical bytestrings against the current verdict ledger. [Duplicate-leaf comparison](../experiments/l13-formal-2026-12-17/tools/n66_records.py), [public ledger](../experiments/l13-formal-2026-12-17/evidence/verdicts.tsv).

```bash
set -eu
prefix=archive/es7-2026-10-19/results/ES8CHECK20261121/logs/n66-mac/hhhohh/it1
shared=$(mktemp -d)
git show "1f084cc62:$prefix/trim.cnf" > "$shared/shared.cnf"
git show "1f084cc62:$prefix/trim.lrat" > "$shared/shared.lrat"
python3 -B - "$shared" <<'PY'
import csv
import hashlib
import sys
from pathlib import Path
p = Path(sys.argv[1])
cnf, proof = ((p / n).read_bytes() for n in ("shared.cnf", "shared.lrat"))
assert (len(cnf), len(proof)) == (112, 68)
digests = tuple(hashlib.sha256(x).hexdigest() for x in (cnf, proof))
with open("experiments/l13-formal-2026-12-17/evidence/verdicts.tsv", newline="") as f:
    count = sum(row["family"] == "N66 cube" and
                (row["cnf_sha256"], row["lrat_sha256"]) == digests
                for row in csv.DictReader(f, delimiter="\t"))
assert count == 8
print("112 CNF bytes and 68 proof bytes match 8 N66 ledger entries")
PY
```

## Building the 287 implication from public source roots

After the pinned Mathlib packages and their cached objects are available, use a fresh output directory. The following Bash block supplies the namespaces expected by the public single-source-root driver. It resolves namespace symlinks to each real root so that relative `include_str` inputs are read in the correct directory. The driver compiles into one object root and `Audit287.lean` checks the declared endpoint signatures and axiom lists separately. [Standalone driver](../archive/es7-2026-10-19/results/THMA20261201/tools/build.py), [287 end module](../experiments/es8-287-lean-2026-12-21/ES8H3/Verdicts287.lean), [included level-15 input](../archive/es7-2026-10-19/results/FORMAL20261122/n66-level15/lean/N66E15/data/rows_used15.txt).

```bash
set -eu
base=$PWD
rec="$base/archive/es7-2026-10-19/results"
formal="$rec/FORMAL20261122"
stage=$(mktemp -d)
mkdir "$stage/src"
link_names() {
    local root=$1 name
    shift
    for name do
        test -e "$root/$name"
        ln -s "$root/$name" "$stage/src/$name"
    done
}
link_names "$base/experiments/es8-287-lean-2026-12-21" ES8H3
link_names "$base/experiments/l13-formal-2026-12-17" L13
link_names "$base/experiments/omission-compact-checker-2026-11-05" CompactChecker
link_names "$rec/ENCBLEAN" EncB
link_names "$rec/E3LEAN20261216/src" E3
link_names "$rec/ES301ROWS20261216/src" ES301Rows
link_names "$rec/RES117LEAN20261216/src" Res117 Residual32Bridge2650 ZeroState.lean
link_names "$rec/RES116LEAN20261216/src" Res116
link_names "$rec/N857LEAN20261216/src" N857Enc N857Geo
link_names "$formal/comp-audit/src" LemmaZ.lean
link_names "$formal/n66-level15/lean" N66E15 N66G15
link_names "$formal/n66-l15-rows/lean" N66R15Chk N66R15Enc N66R15Geo

build_roots() {
    python3 "$rec/THMA20261201/tools/build.py" "$stage/olean" "$@" \
        --repo "$base" --src "$stage/src" --toolchain "$(lean --print-prefix)" -j 1
}
export LEAN_PATH="$stage/olean:$(lake env printenv LEAN_PATH)"
build_roots ES8H3.Verdicts287
h="$base/experiments/es8-287-lean-2026-12-21"
lean -j1 -R "$h" "$h/Audit287.lean"
```

A static walk using the driver’s import rules finds **352 project modules** with source under the specified roots, across 12 source roots, including the seven new `ES8H3` modules. `N857Geo.Main` imports `Res117` at file level. The 287 proof term uses neither its residual tree nor Baek. A completed build should print `OK 352 of 352`, followed by its rebuilt count. The endpoint takes the four SAT families and has the standard axioms `propext`, `Classical.choice` and `Quot.sound`. The 23 December seven-module run took 42.30 seconds of summed elapsed time with prebuilt imports, peak 3,706,648 KiB. The 23 December kernel replay checked 845 declarations, including 760 theorems, with zero skipped. That timing excludes the cold 352-module build and the separate `Audit287.lean` signature check. A fresh clone executed that cold build on the same workstation on 23 December 2026. All 352 project modules were rebuilt (107 maintained and 245 experimental). After the eight CI build steps (19 min 22 s), the experimental compilation took 26 min 10 s, including the 41 `Res117` certificate chunks, and its largest compiler process used 16,502,680 KiB RSS (build record held by the author). The seven-module run and replay above used that build, after two conditional corollaries that are not results were removed from `Verdicts287.lean`. [Seven-module build](../experiments/es8-287-lean-2026-12-21/evidence/build.txt), [kernel replay](../experiments/es8-287-lean-2026-12-21/evidence/replay.txt), [endpoint](../experiments/es8-287-lean-2026-12-21/ES8H3/Verdicts287.lean), [driver](../archive/es7-2026-10-19/results/THMA20261201/tools/build.py).

In the same shell, the following commands build the public residual components, exercise their recorded mathematical controls, and replay the budget-37 and DIMACS parser-bridge modules. The 365-module sequential budget-37 log sums to **4,624.37 seconds elapsed** (1.28 hours), with peak RSS under 4 GiB. Its **521,403-leaf arithmetic exclusion** is unconditional. The separate budget-36 tree has 41 chunks, 416,108 nodes within 128 context subtrees and 208,118 leaves. On this checkout the standalone driver finds 100 modules for `L13.ShortResidual`, 158 for `Res117.Main` and 545 for `Res116.Main` when their dependencies are counted. [Budget-37 log](../archive/es7-2026-10-19/results/RES116LEAN20261216/logs/build.tsv), [budget-36 record](../archive/es7-2026-10-19/results/RES117LEAN20261216/README.md), [E3 bridge](../archive/es7-2026-10-19/results/E3LEAN20261216/README.md).

```bash
build_roots E3.Main
bash "$rec/E3LEAN20261216/controls/run.sh" "$stage/olean" "$stage/olean" "$stage/e3-logs"
bash "$rec/E3LEAN20261216/tools/replay_e3.sh" "$stage/olean" "$stage/olean" "$stage/e3-logs"

build_roots Res117.Main
bash "$rec/RES117LEAN20261216/controls/run.sh" "$stage/olean" "$stage/res117-logs"
build_roots Res116.Main
bash "$rec/RES116LEAN20261216/controls/run.sh" \
    "$stage/olean" "$stage/olean" "$stage/olean" "$stage/res116-logs"
bash "$rec/RES116LEAN20261216/tools/replay_res116.sh" \
    "$stage/olean" "$stage/olean" "$stage/olean" "$stage/res116-logs"
build_roots L13.ShortResidual
```

The public streaming checker builds from its `stream/src` directory. The archived run records 16 controls. A positive replay on the historical shared cube above reads LRAT from standard input and should print `s VERIFIED UNSAT`. The identifiable streaming binary in the N66 receipts has SHA-256 prefix `79f0aa02`. [Streaming checker and run record](../archive/es7-2026-10-19/results/LEANLRAT20261125/stream/README.md), [N66 receipts](../archive/es7-2026-10-19/results/LEANLRAT20261125/stream/data/second.jsonl).

```bash
stream="$rec/LEANLRAT20261125/stream/src"
(cd "$stream" && lake build lrats)
"$stream/.lake/build/bin/lrats" "$shared/shared.cnf" < "$shared/shared.lrat"
```

## Rebuilding the unconditional 310 proof

The 4,096 depth-12 budget-64 context trees, the associated result records and campaign metadata are held by the author. To run a fresh search, recover its depth-12 contexts from the earlier budget-63 tree. The residual-32 tree parts are already tracked: the full file has 437,580 leaves, of which the selected certificate uses 437,579. The 310 kernel check used 7,048,218 balanced and 437,579 residual leaves, 7,485,797 in total. [Public input inventory](../RESULTS.md), [residual tree parts](../experiments/omission-final313-2026-10-11/certificate/), [310 end gate](../experiments/omission-compact-checker-2026-11-05/logs/es310/final310-compact.json).

From the compact-checker experiment, first run `LM_MEM=24G bash lean_make.sh Path Fcat62 Fcat2650 Bridge311Bal Bridge311Res`. The frozen 310 driver checks these five build stamps with building disabled. Export the residual side with `export_es311.py`, compile the 126 chunks and the root, and retain all 127 successful receipts. Prepare the 196-module geometry chain with `build_chain311.py`. The frozen assembly expects the original campaign layout, and the driver checks a Linux/AMD temperature sensor. A relocated run must account for both conditions. [Operator guide, sections A–B](../experiments/omission-compact-checker-2026-11-05/logs/es310/OPERATOR.md), [311 residual and geometry build](../experiments/omission-compact-checker-2026-11-05/README.md).

Once the complete inputs exist, set `C` to the campaign’s absolute directory. Run this block from the repository root. Export the closed contexts before merging, verify coverage and shapes, pass the campaign and log paths to the driver, and then run the dry and real assembly gates. [Frozen operator instructions](../experiments/omission-compact-checker-2026-11-05/logs/es310/OPERATOR.md), [final assembly](../experiments/omission-compact-checker-2026-11-05/assemble_final310.sh).

```bash
cd experiments/omission-compact-checker-2026-11-05
python3 -I export_es310.py --campaign "$C" --source ../omission-cover-certificates-2026-10-10/balanced-v2-source.json \
  --out build/es310/full --all-closed --per-word 16 --chunk-leaves 12000 --block-leaves 64
python3 -I merge_es310.py build/es310/full --complete
python3 -I coverage_es310.py build/es310/full --complete --campaign "$C" --jobs 8 \
  --exporter-sha256 29854a3799db7ebdb29311255c2a089a0f2c9957beaa2d839583d50033920b1f \
  --report logs/es310/coverage-complete.json
python3 -I shapes_es311.py build/es310/full > logs/es310/shapes-full.json
python3 -I drive_es310.py build/es310/full --reuse build/es311/full:E311R --jobs 12 --memory 12G --root-memory 24G \
  --campaign-dir "$C" --campaign-log "$C/campaign/campaign.log"
bash assemble_final310.sh --dry-run
A310_MEM=24G bash assemble_final310.sh
```

| Recorded 310 stage | Time, memory and output |
| --- | --- |
| Reused residual check | The 127 successful receipts total 4,926.77 user CPU-seconds (1.37 h), peak 4,314,444 KiB RSS and 1,290,642,784 bytes of compiled objects. Residual-only export took 115.8 seconds. These figures exclude the geometry chain. [Per-module receipts](../experiments/omission-compact-checker-2026-11-05/logs/es311/full-run-2026-11-06/run.tsv), [compact replay](../experiments/omission-compact-checker-2026-11-05/README.md). |
| Geometry and coverage | The 196 geometry modules took about 2.7 CPU-hours. The heaviest geometry check reached 28.78 GiB RSS (28.68 GiB cgroup peak). The full coverage check took 69.7 seconds at eight jobs. [Geometry and coverage records](../experiments/omission-compact-checker-2026-11-05/README.md). |
| Balanced chunks and assembly | The 36.7 CPU-hours cover the 4,096 balanced chunks, `E310B.Root` and `E310.Final`, including 61 seconds for the root. The separate `Final310Compact` assembly took 34.14 seconds with 20,914,580 KiB peak RSS (19.95 GiB) and a 643.4 MB cgroup peak. Its end gate imported 9,384 modules. [End gate](../experiments/omission-compact-checker-2026-11-05/logs/es310/final310-compact.json), [original record](../experiments/omission-compact-checker-2026-11-05/README.md). |

### Recovering the older public tree without changing the checkout

The public historical manifest identifies each of its 22 files by path, byte length, SHA-256, Git blob and commit. Their combined size is 530,263,452 bytes. With the public `history-2026-11-14` tag available locally, the following reads the eight budget-63 parts into a fresh directory and checks their recorded hashes and lengths. [Historical manifest](../archive/DROPPED.tsv), [earlier 311 tree](../experiments/omission-final311-2026-10-14/README.md).

```bash
set -eu
git rev-parse --verify 'history-2026-11-14^{commit}' >/dev/null
restore=$(mktemp -d)
while IFS=$'\t' read -r path size digest blob commit note; do
    case "$path" in
        */tree-63.json.xz.part-*)
            dest="$restore/$(basename "$path")"
            git show "history-2026-11-14:$path" > "$dest"
            test "$(wc -c < "$dest")" -eq "$size"
            printf '%s  %s\n' "$digest" "$dest" | sha256sum -c -
            ;;
    esac
done < archive/DROPPED.tsv
parts=("$restore"/tree-63.json.xz.part-*)
test -f "$restore/tree-63.json.xz.part-ah" && test "${#parts[@]}" -eq 8
```

## Rebuilding the 300 endpoint

The budget-69 balanced tree held by the author contains **32,618 context files, 87,902,270 nodes in the context subtrees, 87,934,887 nodes in the whole tree and 43,967,444 leaves**. Its 18-part tar occupies **34,337,781,760 bytes** (34.34 GB), with SHA-256 `4e74e3aa686d1b17146b148597adc3afaf7543bbf9ecfe1dd5b85d614839999e`. The larger four-tar collection has 46 pieces totalling 85.90 GB. These figures measure the restored inputs. [Tree checks](../archive/es7-2026-10-19/results/ES302N20261124/data/balcheck.json), [piece manifest](../archive/es7-2026-10-19/results/CLEANUP20261126/trees-upload/NOTES.md), [recorded digests](../archive/es7-2026-10-19/results/CLEANUP20261126/trees-upload/SHA256SUMS).

After restoring the tree, point the public exporter at it and the checkout’s compact checker. Compare the **32,953** generated sources, **83,819,828,877 bytes** (78.06 GiB), against the receipt manifest. Those generated sources were deleted after acceptance. The public regeneration test matched 137 modules from 83 contexts byte for byte. Rebuild the joins to obtain `E302ZZ.Final.excludes_69` and use the public closure inventory for its imports. Compiled `E302ZZ` objects occupied 98.6 GiB. The original balanced check took 244.70 summed job-hours for the 32,940 chunk entries of the public wall-time ledger (the campaign reported 245 CPU-hours), with median 0.4–0.5 GB and up to 1.5 GB per chunk. [Exporter](../archive/es7-2026-10-19/results/FORMAL20261122/fv302/tools/export302.py), [source receipts](../archive/es7-2026-10-19/results/FORMAL20261122/fv302/receipts/fv302_chunk_sources_20261125.tsv), [sample regeneration](../archive/es7-2026-10-19/results/FORMAL20261122/fv302/regen-test/compare.json), [closure inventory](../archive/es7-2026-10-19/results/FORMAL20261122/fv302/acceptance/data/closure302.tsv), [review and compute record](../REVIEW.md).

The short residual theorem and the conditional numerical bridge can be checked without the external balanced tree. The fully specialized `L13.Final` and `L13.Number` endpoints import its root. `L13.Number` also imports `Res116.Main` transitively, including when checking the short endpoint’s file. Build the prerequisite geometry, encoders and certificate objects first. For a relocated build, set `ES300_IMPORTS` to absolute object-root directories separated by colons, with complete namespaces ahead of partial copies. The historical wrapper initially capped the endpoint lane at 12 GiB, then used 20 GiB for the numerical check. Run this block from the repository root. [Number](../experiments/l13-formal-2026-12-17/L13/Number.lean), [conditional numerical bridge](../experiments/l13-formal-2026-12-17/L13/NumericBridge.lean), [recorded scope](../experiments/l13-formal-2026-12-17/evidence/end-scope.txt), [endpoint driver](../experiments/l13-formal-2026-12-17/tools/check_end).

```bash
: "${ES300_IMPORTS:?set to the compiled prerequisite roots including E302ZZ.Final}"
P=$(cd experiments/l13-formal-2026-12-17 && pwd)
L13_WORK=$(mktemp -d)
mkdir -p "$L13_WORK/olean/L13"
export LEAN_PATH="$L13_WORK/olean:$ES300_IMPORTS:$(lake env printenv LEAN_PATH)"
ulimit -s 65536
for m in Masks Rows Tree Render Verdicts Composition Legacy Ferrers ShortResidual NumericBridge Final; do
  lean -j1 -s65536 -R "$P" -o "$L13_WORK/olean/L13/$m.olean" "$P/L13/$m.lean" || exit 1
done
targets=(L13.esNumber_eight_le_300_short_of_texts L13.esNumber_eight_le_300_short_of_leanLrat
         L13.esNumber_eight_le_300_of_texts L13.esNumber_eight_le_300_of_leanLrat
         L13.forces_300_of_texts L13.forces_300_of_leanLrat)
lean -j1 -s65536 --run "$P/tools/ReplayAudit.lean" L13.Number "$P/L13/Number.lean" \
  "$L13_WORK/olean/L13/Number.olean" L13.Final "${targets[@]}" || exit 1
lean -j1 -s65536 --run "$P/tools/EndpointTypes.lean" Number
```

For the original wrapper layout, export `L13_WORK` (new objects and logs), `L13_PRIOR` (December prerequisite objects), `L13_LEGACY` (earlier assembly), `L13_FV` (budget-69 object tree) and `L13_OLD_PATH_FILE` (the file containing the ordered legacy Lean search path). The wrapper sources its environment itself. With the inputs and compiled prerequisites in place, the corresponding calls are below. [Environment layout](../experiments/l13-formal-2026-12-17/tools/formal-env), [build wrapper](../experiments/l13-formal-2026-12-17/tools/build_formal), [end replay](../experiments/l13-formal-2026-12-17/tools/check_end).

```bash
p="$PWD/experiments/l13-formal-2026-12-17"
"$p/tools/build_formal" Masks Rows Tree Render Verdicts Composition Legacy Ferrers ShortResidual NumericBridge Final
"$p/tools/check_end"
```

The recorded `L13.Final` compile took 3,089.46 seconds wall time and 9,613,372 KiB peak RSS. The numerical endpoint check took 5,440.09 seconds wall time with 20,312,412 KiB peak RSS and zero swap, audited 6,582,118 transitive constants and used 38,753 imports. It completed the replay of 548 declarations in 37 new modules. A separate 19 December audit had individually replayed 38,683 of 38,754 modules in the budget-69 closure. [Final compile](../experiments/l13-formal-2026-12-17/evidence/four-premises.txt), [endpoint replay](../experiments/l13-formal-2026-12-17/evidence/end-replay.txt), [module manifest](../experiments/l13-formal-2026-12-17/evidence/modules.tsv), [release record](../experiments/l13-formal-2026-12-17/README.md).

## Rechecking the four SAT families

**What the public inputs determine.** All 4,664 row entries (629 N66 and 4,035 level 13) can be regenerated from public inputs. Eight N66 cube leaves share the six-clause text and proof recovered above. The other **513 historical cube entries** are 97 N66 cubes and all 416 level-13 cubes. The level-13 table records the row prefix, counts and descriptor digest for each leaf, with 314 distinct descriptor digests among the 416 leaves. The public encoder also needs the **ordered clause-selection descriptors**. Reprinting the historical bytes requires those descriptors, a reconstruction checked against the CNF digests, or the corresponding original CNFs from which to extract them. The public N66 records lack the other 97 ordered descriptors. [Cube print manifest](../experiments/l13-formal-2026-12-17/evidence/cubes.tsv), [level-13 binding procedure](../experiments/l13-formal-2026-12-17/tools/bind_cubes.py), [N66 row and cube comparison](../experiments/l13-formal-2026-12-17/tools/n66_records.py), [verdict ledger](../experiments/l13-formal-2026-12-17/evidence/verdicts.tsv).

**Historical replay and fresh certification.** Compare the exact CNF and the original *uncompressed* LRAT with the two SHA-256 values in the ledger, then run the checkers on those bytes. For a fresh certification, the cube hypotheses permit a newly found ordered descriptor witness. Print its text, produce a proof with an LRAT-producing solver, check it independently, and report the new digests. The resulting cube text and proof can differ from the historical pair while supplying the same existential cube premise. The recorded solver was CaDiCaL with textual LRAT (`--lrat --no-binary`). The full payloads and detailed level-13 logs are held by the author and have no identified public deposit. The eight shared leaves are the public-history exception. [Cube premises and encoder binding](../experiments/l13-formal-2026-12-17/L13/Verdicts.lean), [level-13 release](../experiments/l13-formal-2026-12-17/README.md), [recorded solver and checker](../archive/es7-2026-10-19/results/RECERT20261125/README.md).

| Family | Time and memory in the records | Size, binding and coverage |
| --- | --- | --- |
| N66 cubes | Across 105 re-solved leaves, 36.5 h for CaDiCaL and 4.9 h for `cake_lpr`, with `heap_mb=4000` for every job. The streaming `lrats` checks sum to 9,215 s elapsed (2.56 h), peaking at 0.97 GiB RSS. Printing leaf 22 took 5.2 s and 2.36 GiB RSS. | The 105 entries total 608,614,567,872 bytes of raw LRAT. The largest raw cube proof is 14.90 GB. Compressed proofs occupied 121 GB. The separate 128,847,054,894-byte cleanup figure covers the whole 429-file working directory. [Re-solve receipts](../archive/es7-2026-10-19/results/N66N20261113/receipts/resolve-20261126/certify_all.jsonl), [retention record](../archive/es7-2026-10-19/results/N66N20261113/receipts/resolve-20261126/README.md), [second-check jobs](../archive/es7-2026-10-19/results/LEANLRAT20261125/stream/data/second.jsonl), [leaf-22 print](../archive/es7-2026-10-19/results/FORMAL20261122/n66-l15-rows/logs/trim22_time.txt). |
| N66 rows | `cake_lpr` checked all 629 in 16 min 02.2 s elapsed, peak 2,870,664 KiB (2.74 GiB). The T208 printer peaked at 2.86 GiB for its certified trimmed text and 3.15 GiB for its full text. The 628 ordinary N66 second checks sum to 2,345.22 s. With the 2,025 historical residual rows the 2,653 timed jobs sum to 4,015.79 s. T208 has a separate acceptance without a reported duration. The 6 GB unit recorded 4.7 GB peak. | The 628 full cases use 17,281,001,203 bytes of CNF and 4,283,148,048 bytes of raw LRAT, plus T208. `leanlrat` handles the ordinary inputs, and `leanlrat2` handles the certified trimmed T208. [First-check timing](../archive/es7-2026-10-19/results/FORMAL20261122/n66-rowsvalid/logs/cake_time.txt), [per-job second checks](../archive/es7-2026-10-19/results/LEANLRAT20261125/data/results.jsonl), [T208 receipt](../archive/es7-2026-10-19/results/LEANLRAT20261125/data/special_t208.json), [checking and printing record](../archive/es7-2026-10-19/results/LEANLRAT20261125/README.md). |
| Level-13 cubes and rows | The public release gives no total solver or checker time, peak memory or total LRAT volume for the 4,451 jobs. Its receipt table gives the streaming checker’s executable digest for each job. Its summary reports acceptance by `cake_lpr` and by a streaming checker proved sound in Lean. | Cube text totals 25.89 GB (510,819,697 clauses), and row text 14.13 GB, about 40.02 GB together. The public record documents direct byte comparisons for all 416 cubes and digest comparisons for all 4,035 rows. The paper describes later direct row comparisons from records held by the author. The level-13 summary names `lrats` but gives no executable digest; the receipt table gives it. Per-job logs are held by the author. [Public check summary](../experiments/l13-formal-2026-12-17/README.md), [cube manifest](../experiments/l13-formal-2026-12-17/evidence/cubes.tsv), [row manifest](../experiments/l13-formal-2026-12-17/evidence/rows.tsv). |

A complete deposit would include the budget-64 context trees and campaign records, the 18-part budget-69 tree, the raw SAT proof payloads, the ordered descriptors or original CNFs for the 513 historical cube entries, and the original level-13 checker logs where available. Package sizes and SHA-256 manifests would identify the bytes needed for replay. [310 input inventory](../RESULTS.md), [budget-69 record](../archive/es7-2026-10-19/results/FORMAL20261122/fv302/README.md), [SAT release boundary](../experiments/l13-formal-2026-12-17/README.md).
