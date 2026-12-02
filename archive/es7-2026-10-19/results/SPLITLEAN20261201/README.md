# SPLITLEAN20261201: splits of heptagon-free sets (RESULTS row C9) in Lean

1 Dec 2026, KST. Work directory `~/research/data/formalize-20261201/split`. Not refereed; not reviewed by anyone.

## 1. Headline and label

**Lean-checked** (Lean 4.24.0, Mathlib `f897ebcf`, axioms `[propext, Classical.choice, Quot.sound]`, no hypotheses, no SAT input):

- `Split.split_theorem` (Theorem 5 of [ES7SPLIT](../ES7SPLIT/README.md)): a set `S` of at least 33 points in general position without a convex 7-gon and a split
  `S = A ∪ B` seen from a point outside the convex hull or from a direction, with at least two points in each part. Then `(cap_z(A), cup_z(B))` is `(4, 2)` or `(2, 4)`. In case
  `(4, 2)`: `B` is a `z`-cap of at most 6 points in convex position without a `z`-3-cup, `|A| ≥ |S| − 6`, and `A` has a `z`-4-cap and no `z`-5-cap. Case `(2, 4)` is the mirror image.
- `Split.no_split` (its last sentence): if `N(7,5,7) ≤ 26`, there is no such split.
- `Split.split_iff_etv : SplitExists ↔ Etv757` (Theorem 6): some heptagon-free set of 33 points in general position has such a split if and only if
  `N(7,5,7) ≥ 27` (some 27 points in general position with distinct `x`-coordinates have no 5-cap and no convex 7-gon).

`Far` is a point of the plane or a direction; `Far.orientH`, `ZSplit`, `ZCap`, `ZCup` are the definitions of ES7SPLIT §1 and `proofs/split_theorem.md` §1 written with
orientation determinants (`controls/Audit.lean` prints them; `controls/Ctl.lean` shows that seen from below `z`-caps are the usual caps, and that splits exist).

## 2. Proof

- `exists_frame` (Lemma 0): a map that keeps all orientation signs and turns the order seen from `z` into the `x`-order (a rotation, or a projective map of a half-plane).
  Orientation signs decide convex position (`hasConvexNGon_of_image`), so the rest happens in the standard frame.
- `convex_of_cap_cup` (Lemma 3): a cap of the upper part and a cup of the lower part are together in convex position. With Baek's bound at `n = 7`
  (`MirrorOdd.capacity16`, from the repository's adaptation of Baek's Lean theorem; for real points: no 4-cap and no convex 7-gon, at most 16 points) this
  gives Theorem 5. Lemma 0′ of the written proof is not needed: the parts have distinct `x`-coordinates in the frame by the definition of a split.
- The gluing (Theorem 6, from right to left): six points of a cap far below the 27 points (`exists_low`); `cap_of_convex`, `cup_of_convex` (Lemma 2) and `no_seven_union`
  (Corollary 4) exclude a convex 7-gon.

## 3. What is not covered

Corollary 7 (general `k`), Proposition 8 (hull vertices and hexagons), the hexagon chord lemma and the computations of ES7SPLIT (witness of 27 points, split counts of
the example sets) are not in Lean. Row C9 states Theorems 5 and 6.

## 4. Checks

Links under `src/` (sources of other records) are not in `SHA256SUMS`; `logs/build.tsv` gives the SHA-256 of every source that was compiled. Compiled from source with `THMA20261201/tools/build.py` (66 modules, `logs/build.tsv`). `controls/run.sh` (4 of 4 as expected, `logs/controls.out`). Must fail, and do:
`Bad1` (32 points: the classical 32-point set has a split into 16 and 16 points), `Bad2` (the existence of the 27 points without the hypothesis).

## 5. Reproduce

```bash
R=archive/es7-2026-10-19/results      # from the repository root
python3 $R/THMA20261201/tools/build.py /tmp/split-olean Split.Theorems --src $R/SPLITLEAN20261201/src -j 2
$R/SPLITLEAN20261201/controls/run.sh /tmp/split-olean /tmp/split-ctl
```
