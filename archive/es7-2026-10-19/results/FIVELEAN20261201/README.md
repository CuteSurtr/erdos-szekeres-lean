# FIVELEAN20261201: the fivefold heptagon theorem without a SAT verdict (RESULTS row C4) in Lean

1 Dec 2026, KST. Work directory `~/research/data/formalize-20261201/five`. Not refereed; not reviewed by anyone.

## 1. Headline and label

**Lean-checked** (Lean 4.24.0, Mathlib `f897ebcf`, axioms `[propext, Classical.choice, Quot.sound]`, kernel evaluation, **no hypotheses and no SAT verdict**):

- `Five.rowC4`: every set of at least 32 points in general position that is invariant under a rotation of order 5 (any primitive fifth root of unity, any centre) contains a convex 7-gon;
  `Tri.Geo.fivefold35` is the class `Fivefold35` of SYMLEAN (35 points, centre not in the set).
- `Five.theoremA`, `Five.theoremA_affine`: Theorem A (row C1) **modulo 2,732 CERTIFIED verdicts** (2,345 half-turn, 387 threefold); the fivefold verdict of [THMA20261201](../THMA20261201/README.md) is no
  longer needed.
- `Five.rowC7`: row C7 as in [ROWC7LEAN20261201](../ROWC7LEAN20261201/README.md), **modulo 2,733 CERTIFIED verdicts** (the same 2,732 and the fourfold text `254f0686…`).

## 2. Proof

The geometry and the encoder are those of THMA20261201 (`Tri`, `GeoTri`; 35 points, 7 orbits, 862,675 clauses). There the last step was the hypothesis "the printed text is unsatisfiable"; here Lean's kernel
checks a refutation of the clause list itself:

- `KRup/Core.lean`: a generic unit-propagation checker written with recursors and natural-number operations, evaluated by the kernel (`decide +kernel`), and its soundness (`KRup.refute`): if all formula
  clauses of the refutation hold, some learned clause that does not hold is accepted; the empty clause cannot hold.
- `Five/Desc.lean`: descriptors of the clauses (17 families) and `mem_fiveAll`: the clause of a descriptor in range is in `fiveAll`.
- `Five/Form.lean`: each of the 44,273 formula clauses of the refutation is compared with the clause of its descriptor (the packed clause contains all its literals except the negated constant).
- `Data_*.lean`: 14,141 of 90,916 variables with their codes, 44,273 formula clauses, 19,258 learned clauses, 340,927 hints: the kept proof `five35.lrat.zst` of THMA20261201 (raw SHA-256 `fafb6b52…`, CaDiCaL 2.1.3,
  trimmed), renumbered by `tools/gen.py`; `tools/Dump.lean` prints the descriptors in the order of the text. Neither tool is trusted.
- `Five/Main.lean`: `no_model` (no assignment makes all clauses true) and the proof of `fivefold35_of_text` with the verdict replaced by it.

## 3. What is not covered

The half-turn and threefold verdicts (C2, C3) and the fourfold one (C5) stay hypotheses of their theorems: their proofs are too large for the kernel (C5: 2.3 million hints and another encoder). The formulas of
row C4's older records are not used.

## 4. Checks

Links under `src/` (sources of other records) are not in `SHA256SUMS`; `logs/build.tsv` gives the SHA-256 of every source that was compiled. Compiled from source with `THMA20261201/tools/build.py` (230 modules;
the kernel checks are the 25 modules `CheckF0`–`CheckF7` and `CheckS0`–`CheckS16`: 25 CPU-minutes in all, at most 6.3 GB each; some modules of row C7 need up to 7 GB, so use `-j 1` below 16 GB). `controls/run.sh` (6 of 6 as expected, `logs/controls.out`). Must fail, and do: `Bad1` (31 points; a
31-point set without a convex 7-gon exists), `Bad2` (a hint left out), `Bad3` (a formula clause with another descriptor), `Bad4` (the last step without the learned clauses).

Rebuilt from empty with the commands of §5 (1 Dec, `STATUS20261201/data/repro_summary.tsv`): 230 modules, every source and compiled module equal, controls 6 of 6. Kernel replay (`THMA20261201/tools/ReplayMod.lean`) of
the 38 modules `Five.*` and `KRup.*`: all accepted, no axiom declared (`logs/replay.out`); the other modules were replayed in THMA20261201 and STATUS20261201.

## 5. Reproduce

```bash
R=archive/es7-2026-10-19/results      # from the repository root
python3 $R/THMA20261201/tools/build.py /tmp/five-olean Five.RowC7 --src $R/FIVELEAN20261201/src -j 2
$R/FIVELEAN20261201/controls/run.sh /tmp/five-olean /tmp/five-ctl
```

The data again: print the text with `five35` of THMA20261201 (`five five35.cnf`), print the descriptors with `lean --run tools/Dump.lean five.desc` (`LEAN_PATH` = the olean directory), decompress the kept proof
and run `tools/gen.py five35.cnf five.desc five35.lrat`.
