# CLUSTER8LEAN20261201: one orbit of tiny clusters cannot give k = 9 (RESULTS row D6, negative part) in Lean

1 Dec 2026, KST. Work directory `~/research/data/formalize-20261201/cluster8`. Not refereed; not reviewed by anyone.

## 1. Headline and label

**Lean-checked** (Lean 4.24.0, Mathlib `f897ebcf`, axioms `[propext, Classical.choice, Quot.sound]`, kernel evaluation, **no hypotheses and no SAT verdict**): `Cluster8.cluster8`.

Let `C` be a finite set of at least 15 points in general position with distinct `x`-coordinates, none of whose segments is parallel to a chord of the regular octagon (`c' 1 − c 1 ≠ ct 8 e · (c' 0 − c 0)`,
`ct 8 e = −cot(eπ/8)`, `e = 1, …, 7`; the eighth direction, that of the tangent at the vertex, is the `x`-condition). For all sufficiently small `κ > 0`, every set that contains the points
`bp 8 κ j c` (`j < 8`, `c ∈ C`: the copy of `κ C` at the vertex `(−1, 0)` of the regular octagon, turned by `2πj/8`) contains 9 points in convex position.

With 16 points these are 128 points: one orbit of rotated tiny generic clusters does not give a set of 128 points without a convex 9-gon (k = 9). This is the upper bound `N(8) ≤ 14` of Theorem E of
[PRIMEFOLD](../PRIMEFOLD/README.md) `cluster/PROOFS.md` (there: CERTIFIED on written proofs).

## 2. Proof

- `Blow.lean`: for small `κ` all orientation signs of the copies are determined (as in [CATALANLEAN20261201](../CATALANLEAN20261201/README.md), for every `m` and without the centre).
- `Polygon.lean` (necessity of condition (i) of Proposition C): a cap `W` of the cluster with slopes above `ct m (m − x)`, one point at each of `m − x − 1` vertices and a cup `Z` with slopes below `ct m x` are
  in convex position; so without a convex `(m+1)`-gon `|W| + |Z| ≤ x + 1`.
- `Encode.lean`: 2,338 variables and the 22 clause families of `clsat2.py` for `(m, n) = (8, 15)` (slopes below the thresholds, turns, cups and caps by their last edge, longest cups and caps by threshold);
  `clause_true`: a real cluster without a convex 9-gon makes every clause true.
- `Rup.lean`: a unit-propagation checker, evaluated by the kernel, with its soundness proof (`refute`). The refutation has 3,626 clauses of the formula (given by descriptors, each compared with its packed
  form), 7,626 learned clauses and 241,186 hints (`DataF`, `DataL`, `DataH`); it comes from CaDiCaL 2.1.3 (`--seed=6`, LRAT, trimmed by `tools/gen.py`). Nothing about the solver or the tools is trusted.
- `Main.lean`: the theorem.

## 3. What is not covered

Clusters with a segment exactly parallel to a chord (not generic), several orbits of clusters, clusters of 128 points with another structure, the values `N(4), …, N(7)` and the lower bound 14 for the
relaxation. Whether a set of 128 points exists is open.

## 4. Checks

Links under `src/` (sources of other records) are not in `SHA256SUMS`; `logs/build.tsv` gives the SHA-256 of every source that was compiled. Compiled from source with
`THMA20261201/tools/build.py` (33 modules; the five `Check*` modules take about 4.5 CPU-minutes and at most 6 GB). `tools/gen_check.py --check` compares the generated check files. `controls/run.sh`
(6 of 6 as expected, `logs/controls.out`). `Ctl.lean`: the statement for the 128 points themselves, the meaning of `bp`, the numbering. Must fail, and do: `Bad1` (14 points), `Bad2` (a hint left out), `Bad3`
(a formula clause with another descriptor), `Bad4` (a step that may not use the learned clauses before it).

## 5. Reproduce

```bash
R=archive/es7-2026-10-19/results      # from the repository root
PYTHONDONTWRITEBYTECODE=1 python3 $R/CLUSTER8LEAN20261201/tools/gen_check.py --check
python3 $R/THMA20261201/tools/build.py /tmp/c8-olean Cluster8.Main --src $R/CLUSTER8LEAN20261201/src -j 2
$R/CLUSTER8LEAN20261201/controls/run.sh /tmp/c8-olean /tmp/c8-ctl
```

The data again from scratch: `tools/gen.py cnf c8.cnf`, `cadical --lrat --no-binary --seed=6 c8.cnf c8.lrat`, `tools/gen.py data c8.lrat` (CNF `c8lean.cnf` and LRAT proof `used.lrat` are in the work directory).
