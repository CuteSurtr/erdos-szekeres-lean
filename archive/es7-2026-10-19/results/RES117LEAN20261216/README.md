# RES117LEAN20261216: Lean 4 kernel-checked `ResidualBound 117` (208,118 leaves, zero residual coupled row SAT verdicts) and `ES(8) ≤ 301` bridge

16 Dec 2026. Not refereed.

## 1. Headline and label

**Lean-checked** (Lean 4.24.0, Mathlib `f897ebcf`, axioms `[propext, Classical.choice, Quot.sound]`, kernel evaluation via `CompactChecker.Fast2`, **zero residual coupled row SAT verdicts, zero tree hypotheses**):

- `Res117.lo_row_54`: `ES301Rows.N66Bound 54 → 16 ≤ (Res117.Lo \ c.residualOccupied ...).card`.
- `Res117.f_row_of_n857` & `Res117.f_row_43`: proves the `F = {f_0 ≥ 5}` capacity row (`rhs = 84 - (C + 22)`, `19` at `C = 43`) from `ES301Rows.N857Bound C` alone by splitting `F = R5a ⊔ {f_0 = 6}` and proving `|{f_0 = 6}| ≤ 22` via `ResidualStates.top_cell_constraint` (`f_0 = 6 ⇒ f_1 = 6` ⇒ no 4-cap) and Baek's Lean-checked theorem `BaekGeometry.geometric_capacity22` (`N(8, 4, 8) ≤ 22`).
- **`Res117.root` & `Res117.excludes_2656_zero`** (unconditional, zero hypotheses): kernel-checks all **208,118 leaves** (41 chunks `C00..C40`, joined by `CompactChecker.split_pm`) of the budget-36 exclusion tree over the 154-state residual catalog using ONLY the 2,650 base residual rows (`OmissionResidual32Bridge2650.support2650`/`demand2650`) plus the 6 elementary capacity rows `Lo(16), Lo*(16), F(19), R5a(13), R5b(13), R5c(13)` (zero residual coupled rows!).
- **`Res117.residual_bound_117 : Res117.Base2650Valid → ES301Rows.N66Bound 54 → ES301Rows.N857Bound 43 → Partition.ResidualBound 117`**
- **`Res117.forces_301 : Partition.BalancedBound 182 → Res117.Base2650Valid → ES301Rows.N66Bound 54 → ES301Rows.N857Bound 43 → ForcesConvexNGon 301 8`**
- **`Res117.avoiding_300 : Partition.BalancedBound 182 → Res117.Base2650Valid → ES301Rows.N66Bound 54 → ES301Rows.N857Bound 43 → ∀ S, GeneralPosition S → ¬HasConvexNGon 8 S → S.card ≤ 300`**

Compared with `FORMAL20261122/combined` (`ResidualBound 118`, which required 2,025 SAT-certified residual coupled rows `H-ROWS` and 135M leaves), this proves the strictly stronger `ResidualBound 117` in Lean with **0 residual coupled rows** and only **208,118 leaves**.

*Scope note:* `Base2650Valid` is definitionally the exact type of the repository's already Lean-checked `OmissionResidual32Bridge2650.all_rows_2650` (kept as an explicit parameter here so `Res117.Main` compiles cleanly without rebuilding the 42-minute legacy `ResidualCoverCutsV2.lean` module). `BalancedBound 182`, `N66Bound 54`, and `N857Bound 43` remain explicit hypotheses (`N66Bound 54` and `BalancedBound 182` are proved in `FORMAL20261122/combined` from `H-N66C`/`H-N66R` + `E302ZZ.Final.excludes_69`).

## 2. Reproduce

```bash
R=archive/es7-2026-10-19/results      # from the repository root
python3 $R/THMA20261201/tools/build.py /tmp/res117-olean Res117.Main --src $R/RES117LEAN20261216/src -j 2
$R/RES117LEAN20261216/controls/run.sh /tmp/res117-olean /tmp/res117-ctl
```
