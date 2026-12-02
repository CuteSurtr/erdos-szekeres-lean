# MIRRORGEN20261201: mirror sets and the Erdős–Tuza–Valtr function, every j (RESULTS row C8) in Lean

1 Dec 2026, KST. Work directory `~/research/data/formalize-20261201/mirrorgen`. Not refereed; not reviewed by anyone.

## 1. Headline and label

**Lean-checked** (Lean 4.24.0, Mathlib `f897ebcf`, axioms `[propext, Classical.choice, Quot.sound]`, no hypotheses, no SAT input), for every `j ≥ 2`:

- `MirrorGen.mirror_even`: both maxima exist and `N_mirror(2j) = 2 N(2j, j, 2j) + 2`;
- `MirrorGen.mirror_odd`: both maxima exist and `N_mirror(2j − 1) = 2 N(2j − 1, j, 2j − 1)`.

`N(n, a, b)` is the greatest element of `etvSizes n a b`: the sizes of the sets in general position with distinct `x`-coordinates, without a convex `n`-gon, an
`a`-cap and a `b`-cup. `N_mirror(k)` is the greatest element of `mirrorSizes k`: the sizes of the sets in general position that are symmetric in some line and have no convex
`k`-gon. The statements have the form "there is `v` with `IsGreatest (etvSizes …) v` and `IsGreatest (mirrorSizes …) (2v + 2)`"; a greatest element is unique, so this is the
identity (`controls/Ctl.lean` states it as an equation). `Cap` and `Cup` ask for the orientation sign of every triple, not only of consecutive ones; for points with increasing `x`
the two are the same (standard; not stated in Lean here).

## 2. Proof

- Upper bounds: `MirrorOdd.mirror_even_general_line` and `mirror_odd_general_line` (SYMLEAN/MIRRORETV, Theorem A) with the maximum as their hypothesis, which holds because an
  `x`-sorted configuration is a set of `etvSizes` (`cfg_etv`). The case `k = 3` is direct.
- The maximum of `etvSizes` exists by the theorem of Erdős and Szekeres (`Suk.classical_upper_bound`).
- Lower bounds (Theorem B of [MIRRORETV](../MIRRORETV/README.md) §3, the far-flat construction): `R` is the set `X`, moved up by a large `H`; the symmetric set is `R ∪ μ(R)`, with
  two points of the axis to the right for even `k`. `exists_height`: for large `H` the upper copy and the rest are a split, so a convex subset that meets both meets the upper copy in
  a cap and the lower copy in a cup (`Split.cap_of_convex`, `Split.cup_of_convex` of [SPLITLEAN20261201](../SPLITLEAN20261201/README.md)); `even_noGon`, `odd_noGon` count. With both
  copies met at most one axis point can be in the convex subset.

## 3. What is not covered

The explicit sets and the values for `k ≥ 9`, the equivalences with the Erdős–Tuza–Valtr conjecture (MIRRORETV §6) and the bounds for `k = 9, 10` are not part of this record. The
values for `k = 3, …, 8` are in [MIRRORVALUES20261201](../MIRRORVALUES20261201/README.md).

## 4. Checks

Links under `src/` (sources of other records) are not in `SHA256SUMS`; `logs/build.tsv` gives the SHA-256 of every source that was compiled. Compiled from source with `THMA20261201/tools/build.py` (66 modules, `logs/build.tsv`). `controls/run.sh` (4 of 4 as expected, `logs/controls.out`). `Ctl.lean`: the identities as
equations; `N(4, 2, 4) = 1` and therefore `N_mirror(4) = 4`; the statement of `Bad1` is false for every `j`. Must fail, and do: `Bad1` (no `+ 2`), `Bad2` (`j = 1`).

## 5. Reproduce

```bash
R=archive/es7-2026-10-19/results      # from the repository root
python3 $R/THMA20261201/tools/build.py /tmp/mg-olean MirrorGen.Theorem --src $R/MIRRORGEN20261201/src -j 2
$R/MIRRORGEN20261201/controls/run.sh /tmp/mg-olean /tmp/mg-ctl
```
