# CENTRALLEAN20261201: centrally symmetric sets for every k (RESULTS row C10) in Lean

1 Dec 2026, KST. Work directory `~/research/data/formalize-20261201/central`. Not refereed; not reviewed by anyone.

## 1. Headline and label

**Lean-checked** (Lean 4.24.0, Mathlib `f897ebcf`, axioms `[propext, Classical.choice, Quot.sound]`, no hypotheses, no SAT input):

- `Central.central_iff`: for every `k ≥ 3`, there are `2^(k−2)` points in general position, symmetric about the origin, with no `k` points in convex position **if and only if**
  `k ≠ 4`. (`Central.central` is the existence for `k ≠ 4`; `Central.four` says that four points in general position that are symmetric about a point are in convex position.)
- `Central.sets`: explicit sets for `k = 3, 5, 6, 7, 8` (kernel evaluation): `k = 7, 8`: `LeanLB.halfturn32`, `LeanLB.halfturn64`; `k = 6`: the 16 points of `SYMEVEN/k6_points.txt`;
  `k = 5`: two squares; `k = 3`: two points.

## 2. Proof

The proof in `src/Central/General.lean` is **not** the one of SYMEVEN `PROOF.md` (no cubic base, no blow-up lemma); it uses the repository's Erdős–Szekeres construction
(`ErdosSzekeres/LowerBound`, blocks stacked downward).

- `exists_place`: a copy `A` of a set `R` is moved to the left and far up. Then `A`, a thin block `M` around the origin, and `−A` are pairwise stacked; for `a ≠ b` in `A` the line through `a`
  and `−b` has all of `M` on one side; the line through `a` and `−a` avoids `M`.
- Odd `k = 2j − 1`: `A ∪ −A`, where `R` is the first `j − 1` blocks of the construction (`Σ_{i<j−1} C(k−2, i) = 2^(k−3)` points, no `j`-cap). A convex subset that meets both halves has at most
  `j − 1` points in each.
- Even `k = 2j ≥ 6`: `A ∪ M ∪ −A` with the first `j − 1` blocks again and a symmetric block `M` of `C(2j−2, j−1)` points with caps and cups of at most `j` points (`exists_middle`: `X ∪ −X`
  for a set `X` without `j`-cap and `(j+1)`-cup). A convex subset `P` that meets `A` and `−A` and has two points `p, q` of `M`: the line `pq` separates `P ∩ A` from `P ∩ −A`, so the line
  through `a ∈ P ∩ A` and `s ∈ P ∩ −A` separates `p` from `q`, which is possible only for `s = −a`; then `P = {a, p, q, −a}`. In all other cases `P` has at most `2j − 1` points.

## 3. What is not covered

The sets `S_ε` of SYMEVEN and their integer instances for `k = 10` (256 points), and Valtr's construction, are not in Lean (the row's statement does not need them).

## 4. Checks

Links under `src/` (sources of other records) are not in `SHA256SUMS`; `logs/build.tsv` gives the SHA-256 of every source that was compiled. Compiled from source with
`THMA20261201/tools/build.py` (61 modules, `logs/build.tsv`; modules shared with MIRRORVALUES20261201 were taken from that build, same sources and hashes).
`controls/run.sh` (5 of 5 as expected, `logs/controls.out`). `Ctl.lean`: no set for `k = 4`; the symmetry is `p ↦ −p`; 1,024 points for `k = 12` and 2,048 for `k = 13`. Must fail, and do:
`Bad1`, `Bad3` (`k = 4`), `Bad2` (no convex pentagon in the 16 points).

## 5. Reproduce

```bash
R=archive/es7-2026-10-19/results      # from the repository root
python3 $R/THMA20261201/tools/build.py /tmp/cen-olean Central.General --src $R/CENTRALLEAN20261201/src -j 2
$R/CENTRALLEAN20261201/controls/run.sh /tmp/cen-olean /tmp/cen-ctl
```
