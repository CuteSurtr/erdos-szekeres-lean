# CATALANLEAN20261201: the Catalan rule for every odd m (RESULTS row D7) in Lean

1 Dec 2026, KST. Work directory `~/research/data/formalize-20261201/catalan`. Not refereed; not reviewed by anyone.

## 1. Headline and label

**Lean-checked** (Lean 4.24.0, Mathlib `f897ebcf`, axioms `[propext, Classical.choice, Quot.sound]`, no hypotheses, no SAT input): `CatalanSets.catalan_rule`. For every `h ≥ 1` and `m = 2h + 1`
there is a set of `m·(Cat(h+1) − Cat(h)) + 1` points in general position that is invariant under the rotation by `2π/m` about the origin and has no `m + 1` points in convex position (`catalan` is
Mathlib's Catalan number; the sizes are 4, 16, 64, 253, 991, 3862, … for `m = 3, 5, 7, 9, 11, 13`).

## 2. Proof

The proof of [CATALAN20261110](../CATALAN20261110/README.md), with the parts of `PRIMEFOLD/cluster/PROOFS.md` it needs (Lemma 1, Proposition C) proved directly for this case:

- `Cluster.lean` (Lemmas R1, R2, R4): `exists_good` builds the cluster `T(h, a; c)` for any increasing slopes `s 0 < s 1 < …`: the second part is put far away in a direction whose slope lies between
  `s c` and `s (c+1)` and below all slopes inside the parts (`exists_far`); so the parts are stacked as in the repository's Erdős–Szekeres construction. The bounds for cups with slopes below `s e` and
  caps with slopes above `s t` are the fields of `Good`; a convex subset of a cluster has at most `2h − 1` points.
- `Count.lean` (Lemma R3): `leaves h (h+1) + Cat(h) = Cat(h+1)`.
- `Blowup.lean` (Lemma 1 for this case): copies of the cluster, scaled by `κ`, at the vertices of the regular `m`-gon, and the centre. For small `κ > 0` all orientation signs are determined (`exists_blow`):
  two points of one cluster and a point of the cluster `i` steps further are ordered by whether their slope is below or above `−cot(iπ/m)`.
- `Main.lean` (Proposition C for the tree clusters): a convex subset meets a cluster in a cup with slopes below the next direction and a cap with slopes above the last one (`cup_lemma`, `cap_lemma`,
  `bound_two`; with the centre `bound_centre`). The gaps between the vertices that are met add up to at most `m` (`sum_aft`) and are the same before and after (`sum_bef`).
- `Theorem.lean`: a convex subset has at most `m` points (`total`), general position, the number of points and the symmetry.

## 3. What is not covered

Maximality (open for `h ≥ 4`), the comparison with `2^(m−1)`, Theorem A, B, D, E and the general form of Proposition C of `PRIMEFOLD/cluster/PROOFS.md`, and the EXACT point sets of
CATALAN20261110.

## 4. Checks

Links under `src/` (sources of other records) are not in `SHA256SUMS`; `logs/build.tsv` gives the SHA-256 of every source that was compiled. Compiled from source with
`THMA20261201/tools/build.py` (24 modules). `controls/run.sh` (4 of 4 as expected, `logs/controls.out`). `Ctl.lean`: the sizes for `h ≤ 6`, and the statement in numbers for `h = 3` (64 points, no convex
octagon) and `h = 4` (253 points). Must fail, and do: `Bad1` (no `m` points in convex position: an orbit is a convex `m`-gon), `Bad2` (one point more).

## 5. Reproduce

```bash
R=archive/es7-2026-10-19/results      # from the repository root
python3 $R/THMA20261201/tools/build.py /tmp/cat-olean CatalanSets.Theorem --src $R/CATALANLEAN20261201/src -j 2
$R/CATALANLEAN20261201/controls/run.sh /tmp/cat-olean /tmp/cat-ctl
```
