# MIRRORVALUES20261201: the values N_mirror(3), …, N_mirror(8) (RESULTS row C8, the values) in Lean

1 Dec 2026, KST. Work directory `~/research/data/formalize-20261201/mirrorvalues`. Not refereed; not reviewed by anyone.

## 1. Headline and label

**Lean-checked** (Lean 4.24.0, Mathlib `f897ebcf`, axioms `[propext, Classical.choice, Quot.sound]`, no hypotheses, no SAT input):

```
MirrorValues.values : MirrorMax 3 2 ∧ MirrorMax 4 4 ∧ MirrorMax 5 8 ∧ MirrorMax 6 12 ∧ MirrorMax 7 32 ∧ MirrorMax 8 46
```

`MirrorMax k v`: every finite set in general position that is symmetric in some line and has no convex `k`-gon has at most `v` points, and there is
such a set of `v` points (symmetric in the line `x = 0`). The definition determines `v` (`controls/Ctl.lean`).

## 2. Proof

- Upper bounds: `MirrorOdd.mirror_four_line`, …, `mirror_eight_line` ([SYMLEAN/mirror](../SYMLEAN/mirror/README.md), from Baek's theorem); `k = 3` is elementary.
- Lower bounds: `k = 7, 8`: `LeanLB.mirror32`, `LeanLB.mirror46` (LEANLB7_20261126, LEANLB20261111). `k = 4, 5, 6`: the sets of
  `MIRRORETV/sets/mirror_S_k*.txt` (4, 8, 12 points) with the coordinates exchanged, checked in the kernel by the checker of LEANLB20261111.

## 3. What is not covered

The general identities of row C8 (`N_mirror(2j) = 2N(2j, j, 2j) + 2`, `N_mirror(2j − 1) = 2N(2j − 1, j, 2j − 1)` for every `j ≥ 2`): their upper halves are Lean-checked
(SYMLEAN/mirror), their lower halves (Theorem B of MIRRORETV) are a written proof with Lean-checked orientation estimates.

## 4. Checks

Links under `src/` (sources of other records) are not in `SHA256SUMS`; `logs/build.tsv` gives the SHA-256 of every source that was compiled. Compiled from source with `THMA20261201/tools/build.py` (102 modules, `logs/build.tsv`). `controls/run.sh` (4 of 4 as expected, `logs/controls.out`). Must fail, and do:
`Bad1` (the value 11 for `k = 6`), `Bad2` (no convex pentagon in the 12-point set).

## 5. Reproduce

```bash
R=archive/es7-2026-10-19/results      # from the repository root
python3 $R/THMA20261201/tools/build.py /tmp/mv-olean MirrorValues.Main --src $R/MIRRORVALUES20261201/src -j 2   # about 20 CPU-minutes
$R/MIRRORVALUES20261201/controls/run.sh /tmp/mv-olean /tmp/mv-ctl
```
