# Budget-64 sample check: how to run it again (1 December 2026, KST)

`REPO` is a clone of this repository with the tag `history-2026-11-14` (see `archive/README.md`), `T` an empty folder,
`REC` = `REPO/archive/es7-2026-10-19/results`. Public files are meant as in commit `c397989e9`.

## The context table

Not in this folder; SHA-256 `c16cc3da2171b3baf867bfdb968d81b920a48b90ff60fa0e41810d43f06aec6b`. It is not a file of the
public tree, but the public tool `REC/ES8UPPER20261105/tools/extract_contexts.py` writes it byte for byte from the eight
parts of the budget-63 tree that the tag keeps (their hashes are in `archive/DROPPED.tsv`): in 17 s in the separate
check, in 14 s (0.8 GB) when these instructions were tested, both times with the parts taken from a local clone. That
the tag is public is stated in `archive/README.md`; it was not checked over the network.

    cd REPO && for p in aa ab ac ad ae af ag ah; do git show history-2026-11-14:experiments/omission-final311-2026-10-14/certificate/tree-63.json.xz.part-$p > T/part-$p; done
    cd T && python3 -B -I REC/ES8UPPER20261105/tools/extract_contexts.py contexts.jsonl summary.json 12 part-aa part-ab part-ac part-ad part-ae part-af part-ag part-ah

## One tree

From this folder, with `CATALOG` = `REPO/experiments/omission-cover-certificates-2026-10-10/balanced-v2-source.json`.
Both programs print the line of context 840 in `results/all-trees.tsv` without its first and last column
(`example/ctx-840-b64.json.gz` is the pilot tree of context 840):

    python3 -B -I programs/treecheck.py CATALOG T/contexts.jsonl 64 example/list.tsv
    cc -O2 -std=c11 -o treecheck programs/treecheck.c -lz && ./treecheck CATALOG T/contexts.jsonl 64 example/list.tsv

## Everything

Needs Python 3, a C compiler with zlib, and node; on macOS set SDKROOT to a working SDK if the link step fails.
`WORK/inputs` must hold the 583 files of `results/inputs.sha256` (`run_all.sh` checks them first). They come from:

| in `WORK/inputs` | source |
|---|---|
| `contexts.jsonl` | `T/contexts.jsonl` above |
| `balanced-v2-source.json`, `balanced-v2-cuts.json` (each also as `public-…`), `BalancedCoverCutsV2.lean` | `experiments/omission-cover-certificates-2026-10-10/` |
| `final312-export.json` | `experiments/omission-final312-2026-10-13/certificate/export.json` |
| `public-export-full.err` | `experiments/omission-compact-checker-2026-11-05/logs/es310/export-full.err` |
| `public-scripts/` (4) | `scripts/omission_fused_export.py`, `omission_lean_export.py`, `omission_row_probe.py`, `omission_tree.py` |
| `public-bundle-SHA256SUMS` | `REC/ES8B64MAC20261110/logs/bundle-SHA256SUMS` |
| `public-mac_bundle_duplicates.tsv` | `REC/ES8B64MAC20261110/receipts/mac_bundle_duplicates_20261125.tsv` |
| `public-witnesses.json`, `public-witness_solutions.jsonl` | `REC/ES8SLACK/witnesses.json`, `REC/ES8UPPER20261105/pilot/witness_solutions.jsonl` |
| `OmissionReplay.lean` | `ErdosSzekeres/OmissionReplay.lean` (branch `mac-finish-2026-12-01`; not in `c397989e9`) |
| `bundle-SHA256SUMS`, `bundle-contexts.txt` | local: `SHA256SUMS` and `contexts.txt` of the Mac bundle `es8-b64-mac-bundle-20261110` (the first has the same bytes as `public-bundle-SHA256SUMS`) |
| `pilot-trees/` (4) | local: the test folder of the Mac campaign (`ctx-840-b64.json.gz` is also in `example/`) |
| `Lean groups/` (534), `Pilot groups/` (1), `Context coverage.json`, `Two pilot contexts.json`, `scripts/Check local budget 64.py` | local: the receipt folder `Budget 64 contexts` |
| `Budget64Partition.lean`, `OriginalBudget64.lean`, `Verified historical partition.json`, `Catalog symmetries/` (8), `Proved prefixes/` (6), `scripts/Check original partition.py`, `scripts/Check remaining contexts.py` | local: its subfolder `Complete partition` |
| `Orbit cover/` (3) | local: `Complete partition/310-point geometry/Catalog orbit cover` |

`BUNDLE_RUNS` is `runs/` of the Mac bundle. `ADDITIONAL_ZIPS` (172 ZIPs) and `RETAINED_ZIPS` (115 ZIPs) are
`Additional contexts` and `310-point geometry/Catalog orbit cover/Retained context proofs` in `Complete partition`.

    sh programs/run_all.sh WORK BUNDLE_RUNS ADDITIONAL_ZIPS RETAINED_ZIPS     # last line: ALL AS EXPECTED
    python3 -B -I programs/supplement.py WORK duplicates                       # 117 of 117
    python3 -B -I programs/list_all.py WORK BUNDLE_RUNS ADDITIONAL_ZIPS RETAINED_ZIPS
    python3 -B -I programs/treecheck.py WORK/inputs/balanced-v2-source.json WORK/inputs/contexts.jsonl 64 WORK/out/list-all.tsv > WORK/out/all-A.tsv
    WORK/out/treecheck WORK/inputs/balanced-v2-source.json WORK/inputs/contexts.jsonl 64 WORK/out/list-all.tsv > WORK/out/all-B.tsv
    python3 -B -I programs/compare_all.py WORK                                 # writes all.json
    python3 -B -I programs/supplement.py WORK all-trees                        # writes all-trees.tsv

`run_all.sh` (checkers, tapes, symmetry, recount, controls) took 508 s of wall time and 481 s of CPU on one core, below
1 GB; programs A and B on all stored trees took 525 s and 33 s. A run of `run_all.sh` from a copy of this folder, in an
empty work directory, reproduced every result file it writes byte for byte (`times.txt` aside); this was repeated on the
corrected folder, with the inputs collected as in the table above.

## Lean spot check

After `run_all.sh`, which writes the catalog source to `WORK/data/catalog`. `LEAN` is Lean 4.24.0, `LIB` the `LEAN_PATH`
of Mathlib v4.24.0, its packages and the compiled library with `ErdosSzekeres.OmissionReplay`; stack limit
`ulimit -s 65520`. The catalog took 78 s and 5.9 GB, each receipt 7 s and 2.7 GB. The two command lines are those of the
run of 1 December 2026, with the paths replaced by these names; they were not run again when this text was corrected.
Compare the printed axioms and the SHA-256 of the objects with `results/catalog-compile.txt` and
`results/lean-spot.txt`.

    python3 -B -I programs/supplement.py WORK sources                          # WORK/data/lean/NAME.lean, hashes = receipts
    cd WORK/data/catalog && LEAN_NUM_THREADS=1 LEAN_PATH=LIB LEAN -j1 -s 32768 -M 7000 --root=WORK/data/catalog -o WORK/data/catalog/BalancedCover62Proof/Catalog.olean WORK/data/catalog/BalancedCover62Proof/Catalog.lean
    cd WORK/data/lean && LEAN_NUM_THREADS=1 LEAN_PATH=WORK/data/catalog:LIB LEAN -j1 -s 65536 -M 8500 -DwarningAsError=true --root=WORK/data/lean -o WORK/data/lean/NAME.olean WORK/data/lean/NAME.lean

with NAME = `Contexts0122To0840` and `Contexts0192To0195`.

## Programs

A `treecheck.py`, B `treecheck.c`, tapes `tapecheck.py`, symmetry `symcheck.py` and `second_symcheck.mjs`, recount
`recount.py`, controls `make_controls.py`, `summarize_controls.py`, `more_controls.py`, `feasible.py`, `toycheck.py`;
sample and receipts `select_sample.py`, `copy_sample.py`, `prepare.py`, `compare.py`; Lean catalog source
`catalogcheck.py`; summary `verdict.py`; additional run `list_all.py`, `compare_all.py`. `supplement.py` was added after
the separate check, without changing any other program: it writes the Lean sources of the spot check, compares the 117
bundle trees with the public list, and writes `all-trees.tsv`.
