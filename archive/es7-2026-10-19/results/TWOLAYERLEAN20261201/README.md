# TWOLAYERLEAN20261201: the two-layer threshold (RESULTS row D10, Lemma 2) in Lean

1 Dec 2026, KST. Work directory `~/research/data/formalize-20261201/twolayer`. Not refereed; not reviewed by anyone.

## 1. Headline and label

**Lean-checked** (Lean 4.24.0, Mathlib `f897ebcf`, axioms `[propext, Classical.choice, Quot.sound]`, no hypotheses), for every `m ≥ 4`:

```
TwoLayer.threshold (hm : 4 ≤ m) (hD0 : 0 < D) (hD : D < 2 * (π / m)) (hρ0 : 0 < ρ) (hρ1 : ρ ≤ 1) :
  HasConvexNGon (m + 1) (twoLayer m ρ D) ↔ cos (π / m + min D (2 * (π / m) - D)) / cos (π / m) < ρ
```

`twoLayer m ρ D` is the set of the points `e^{2πik/m}` and `ρ e^{i(D + 2πk/m)}`, `k < m`. This is Lemma 2 of [ALGAN20261112](../ALGAN20261112/README.md) §5
with the reduced offset `δ = min(D, 2π/m − D)` (the correction of 25 November). The theorem is about the outer radius 1; radii `R` and `ρR` follow by scaling
(not stated in Lean).

## 2. Proof

- **Above the threshold** (`polygon`): the outer polygon without one vertex, plus the two inner vertices of its cap. Every outer point is the only
  highest point in its own direction; both inner points are highest in the direction of the normal of their edge (`notMem_hull_of_dir`).
- **At or below it** (`no_polygon`, for `ρ cos a ≤ cos(a + D)`, `a = π/m`; the other case by reflection): among `m + 1` points some pair `v_k, w_k` is followed
  by a point `z ∈ {v_{k+1}, w_{k+1}}` of the set (`exists_pair`), and `w_k` is a combination of `v_k` and `z` with weights of sum at most one. So the
  origin is outside the hull of the other points, and all `m + 1` points lie in an open half-plane through the origin. Such a half-plane holds at
  most `⌈m/2⌉` consecutive vertices of each polygon (`run`); so `m` is odd, both runs are full, and the set contains five consecutive points
  `w, v, w, v, w`, which are not in convex position (`five`).
- This argument is shorter than the written one (no separate case of the half-plane for even and odd `m`, no near chain); the two agree in the pairing step.

## 3. What is not covered

Row D10 also says that an abstract 4-fold 56-point model is not realizable (EXACT, final polynomials): not in Lean.

## 4. Checks

- Compiled from source with `THMA20261201/tools/build.py` (13 modules, `logs/build.tsv`).
- `controls/run.sh` (4 of 4 as expected, `logs/controls.out`). `Ctl` computes the threshold of two squares at 30° (`(√3 − 1)/2`) and proves that at `ρ = 0.3`
  there is no convex pentagon and at `ρ = 0.4` there is one. Must fail, and do: `Bad1` (`m = 3`, where the lemma is false), `Bad2` (the raw offset `D`).

## 5. Reproduce

```bash
R=archive/es7-2026-10-19/results      # from the repository root
python3 $R/THMA20261201/tools/build.py /tmp/two-olean TwoLayer.Main --src $R/TWOLAYERLEAN20261201/src
$R/TWOLAYERLEAN20261201/controls/run.sh /tmp/two-olean /tmp/two-ctl
```
