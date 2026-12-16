# ES301ROWS20261216: Lean 4 geometric proofs of ten new elementary omission rows and `ES(8) ≤ 301` composition

16 Dec 2026. Not refereed.

## 1. Headline and label

**Lean-checked** (Lean 4.24.0, Mathlib `f897ebcf`, axioms `[propext, Classical.choice, Quot.sound]`, zero SAT verdicts):

1. **Four new elementary omission rows on the 154-state Residual catalog (`ES301Rows/Residual.lean`):**
   - `ES301Rows.loStar_row` (`Lo* = {f_0 ≤ 5 ∧ f_3 ≥ 1}`, 70 states): `N66Bound B → 70 - B ≤ (LoStar \ c.residualOccupied ...).card` (`loStar_row_54`: `16 ≤ ...`).
   - `ES301Rows.r5a_row` (`R5a = {f_0 = 5}`, 56 states): `N857Bound C → 56 - C ≤ (R5a \ c.residualOccupied ...).card` (`r5a_row_43`: `13 ≤ ...`).
   - `ES301Rows.r5b_row` (`R5b = {f_0 ≤ 5 ∧ f_3 = 0}`, 56 states): `N857Bound C → 56 - C ≤ (R5b \ c.residualOccupied ...).card` (`r5b_row_43`: `13 ≤ ...`).
   - `ES301Rows.r5c_row` (`R5c = {f_0 ≥ 5 ∧ f_3 ≥ 1}`, 56 states): `N857Bound C → 56 - C ≤ (R5c \ c.residualOccupied ...).card` (`r5c_row_43`: `13 ≤ ...`).
   Each support is pinned by `decide +kernel` (`LoStar_eq`, `R5a_eq`, `R5b_eq`, `R5c_eq`) to the exact sorted index list of `ResidualCatalog.catalog` / `source-2650.json.gz`.

2. **Six new elementary `N(8, 5, 7)`-class omission rows on the 252-state Balanced catalog (`ES301Rows/Balanced.lean`):**
   - `ES301Rows.w1_row` (`W1 = {f_0 = 5 ∧ f_4 = 0}`, 56 states, `N(8, 5, 7)`-class).
   - `ES301Rows.w2_row` (`W2 = {f_0 ≤ 4 ∧ f_4 ≥ 1}`, 56 states, `N(8, 7, 5)`-class via vertical reflection `ES301Rows.n875_of_n857`).
   - `ES301Rows.f1_row` (`F1 = {f_1 ≥ 5}`, 56 states, `N(8, 5, 7)`-class).
   - `ES301Rows.f2_row` (`F2 = {f_3 = 0}`, 56 states, `N(8, 5, 7)`-class).
   - `ES301Rows.f3_row` (`F3 = {f_4 ≥ 2}`, 56 states, `N(8, 7, 5)`-class via `n875_of_n857`).
   - `ES301Rows.f4_row` (`F4 = {f_0 ≤ 3}`, 56 states, `N(8, 7, 5)`-class via `n875_of_n857`).
   - `ES301Rows.univ_partition_ZZsW1W2`: exact 4-way partition `BalZ ⊔ BalZs ⊔ W1 ⊔ W2 = Finset.univ` (`70 + 70 + 56 + 56 = 252`).

3. **Global composition (`ES301Rows/Main.lean`):**
   - `ES301Rows.composition_301 : Partition.BalancedBound 182 → Partition.ResidualBound 117 → ForcesConvexNGon 301 8`
   - `ES301Rows.avoiding_300 : Partition.BalancedBound 182 → Partition.ResidualBound 117 → ∀ S, GeneralPosition S → ¬HasConvexNGon 8 S → S.card ≤ 300`

*Scope note:* This record formalizes the geometric soundness of the 10 new elementary omission rows and the `ES(8) ≤ 301` population composition. It does not by itself prove `N(8, 5, 7) ≤ 43` or `ResidualBound 117`.

## 2. Reproduce

```bash
R=archive/es7-2026-10-19/results      # from the repository root
python3 $R/THMA20261201/tools/build.py /tmp/es301rows-olean ES301Rows.Main --src $R/ES301ROWS20261216/src -j 2
$R/ES301ROWS20261216/controls/run.sh /tmp/es301rows-olean /tmp/es301rows-ctl
```
