# ROWC7LEAN20261201: the largest symmetric sets without a convex heptagon (RESULTS row C7) as one Lean theorem

1 Dec 2026, KST. Work directory `~/research/data/formalize-20261201/rowc7`. Not refereed; not reviewed by anyone.

**Later on 1 Dec:** [FIVELEAN20261201](../FIVELEAN20261201/README.md) has the same theorem modulo 2,733 verdicts (`Five.rowC7`, without the fivefold one).

## 1. Headline and label

**Lean-checked** (Lean 4.24.0, Mathlib `f897ebcf`, axioms `[propext, Classical.choice, Quot.sound]`) **modulo 2,734 CERTIFIED verdicts**: the 2,733 of [THMA20261201](../THMA20261201/README.md) and the one of
[FORMAL20261122/fourfold](../FORMAL20261122/fourfold/README.md) (text `254f0686…`), with the trust items E1–E6 of those records. `RowC7.rowC7`: the largest sets in general position without a convex 7-gon
that are invariant

| symmetry | size |
|---|---|
| rotation by 2π/3 about some point | 31 |
| rotation by 2π/4 | 28 |
| rotation by 2π/5 | 31 |
| rotation by 2π/6 | 30 |
| half-turn | 32 |
| reflection in some line | 32 |

(each stated as `IsGreatest (sizes …) v`: such a set exists and none is larger), and a set invariant under the rotation by `2π/n`, `n ≥ 7`, without a convex 7-gon has no point but the centre (`upper_big`,
no general position needed). The mirror value and the statement for `n ≥ 7` need no verdict (`controls/Ctl.lean`).

## 2. Proof

Upper bounds: the classes `HalfTurn34`, `Threefold33`, `Fivefold35` from the verdicts (`ThmA`) and the reduction lemmas of SYMLEAN; the fourfold theorem of FORMAL20261122; the sixfold bound from the
threefold one (a sixfold set is threefold and, since it is also invariant under the half-turn, has a multiple of 6 points); the mirror bound `MirrorOdd.mirror_seven_line` (Baek's theorem). Orders `n ≥ 7`: an
orbit is a regular `n`-gon. Lower bounds: the sets of LEANLB7_20261126 (kernel evaluation).

## 3. What is not covered

The classes "rotation of order n" by other angles `2πj/n` with `j` coprime to `n` are the same sets (a power of the rotation); this is not restated here. The EXACT double checks of SYMMAX stay as they are.

## 4. Checks

Links under `src/` (sources of other records) are not in `SHA256SUMS`; `logs/build.tsv` gives the SHA-256 of every source that was compiled (192 modules; the oleans of THMA20261201 were taken from its build of
1 Dec, same sources; the files of `ES8Geo` are those of FORMAL20261122/fourfold where it has its own, otherwise those of ENCBLEAN/geo). `controls/run.sh` (4 of 4 as expected, `logs/controls.out`). `Ctl.lean`:
the definitions of rotation and reflection of the records agree. Must fail, and do: `Bad1` (30 for the rotation of order 3), `Bad2` (the same bound without the verdicts).

## 5. Reproduce

```bash
R=archive/es7-2026-10-19/results      # from the repository root
python3 $R/THMA20261201/tools/build.py /tmp/rowc7-olean RowC7.Main --src $R/ROWC7LEAN20261201/src -j 2
$R/ROWC7LEAN20261201/controls/run.sh /tmp/rowc7-olean /tmp/rowc7-ctl
```
