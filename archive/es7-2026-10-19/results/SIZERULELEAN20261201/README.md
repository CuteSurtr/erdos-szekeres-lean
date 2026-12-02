# SIZERULELEAN20261201: the sizes of m-fold symmetric sets (RESULTS row D6, size rule) in Lean

1 Dec 2026, KST. Work directory `~/research/data/formalize-20261201/sizerule`. Not refereed; not reviewed by anyone.

## 1. Headline and label

**Lean-checked** (Lean 4.24.0, Mathlib `f897ebcf`, axioms `[propext, Classical.choice, Quot.sound]`, no hypotheses): `SizeRule.size_rule`. For every `m ≥ 2` there is a set of `2^(m−1)` points of the plane that
is invariant under the rotation by `2π/m` about some point **if and only if** `m` is a power of two, an odd prime or an odd base-2 Fermat pseudoprime (Mathlib's `Nat.FermatPsp m 2`). With `m = k − 1`
this is the size rule of row D6 (PRIMEFOLD §1). General position is not asked for (as in the row).

## 2. Proof

The points other than the centre lie in orbits of exactly `m` points (`dvd_erase`), so `m` divides `2^(m−1)` or `2^(m−1) − 1`; Fermat's little theorem for the converse; the sets are concentric regular
`m`-gons with radii 1, 2, …, with or without the centre (`exists_set`). Earlier Lean files (`PRIMEFOLD/compat/lean/`) have the orbit lemma and the classification.

## 3. What is not covered

That generic radii and phases give such sets in general position (PRIMEFOLD §1, paper argument).

## 4. Checks

Links under `src/` (sources of other records) are not in `SHA256SUMS`; `logs/build.tsv` gives the SHA-256 of every source that was compiled (68 modules, `THMA20261201/tools/build.py`). `controls/run.sh` (3
of 3 as expected, `logs/controls.out`). `Ctl.lean`: `m = 8`, `m = 11`, 341 is a pseudoprime, `m = 6` is impossible. Must fail, and does: `Bad1` (`m = 6`).

## 5. Reproduce

```bash
R=archive/es7-2026-10-19/results      # from the repository root
python3 $R/THMA20261201/tools/build.py /tmp/sr-olean SizeRule.Main --src $R/SIZERULELEAN20261201/src -j 2
$R/SIZERULELEAN20261201/controls/run.sh /tmp/sr-olean /tmp/sr-ctl
```
