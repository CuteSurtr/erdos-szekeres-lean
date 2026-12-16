# RES116LEAN20261216: Lean 4 kernel-checked `ResidualBound 116` (521,403 leaves, zero residual coupled row SAT verdicts) and `ES(8) ≤ 300` bridge

16 Dec 2026. Not refereed.

## 1. Headline and label

**Lean-checked** (Lean 4.24.0, Mathlib `f897ebcf`, axioms `[propext, Classical.choice, Quot.sound]`, kernel evaluation via `CompactChecker.Fast2`, **zero residual coupled row SAT verdicts, zero tree hypotheses**):

- **`Res116.root` & `Res116.excludes_2656_zero`** (unconditional, zero hypotheses): kernel-checks all **521,403 leaves** (361 chunks `C000..C360`, max 2,496 leaves/chunk, 360 top `CompactChecker.split_pm` joins in `Res116.Root`) of the budget-37 exclusion tree over the 154-state residual catalog using ONLY the 2,650 base residual rows (`OmissionResidual32Bridge2650.support2650`/`demand2650`) plus the 6 elementary capacity rows `Lo(16), Lo*(16), F(20), R5a(14), R5b(14), R5c(14)` (**zero residual coupled rows**, zero `ETV5N` dependency).
- **`Res116.f_row_42`**: instantiates `Res117.f_row_of_n857` at `N857Bound 42` to prove the `F = {f_0 ≥ 5}` capacity row `20 ≤ (F \ c.residualOccupied ...).card` (`84 - (42 + 22) = 20`).
- **`Res116.residual_bound_116 : Res117.Base2650Valid → ES301Rows.N66Bound 54 → ES301Rows.N857Bound 42 → Partition.ResidualBound 116`**
- **`Res116.forces_300 : Partition.BalancedBound 182 → Res117.Base2650Valid → ES301Rows.N66Bound 54 → ES301Rows.N857Bound 42 → ForcesConvexNGon 300 8`**
- **`Res116.avoiding_299 : Partition.BalancedBound 182 → Res117.Base2650Valid → ES301Rows.N66Bound 54 → ES301Rows.N857Bound 42 → ∀ S, GeneralPosition S → ¬HasConvexNGon 8 S → S.card ≤ 299`**
- **`Res116.forces_300_of_verdicts`**: composes `Res116.forces_300` directly with `N857Geo.n857_bound_of_verdicts 13` (from `N857LEAN20261216`) so any `L = 13` (`N(8, 5, 7) ≤ 42`) SAT verdict campaign immediately yields `ForcesConvexNGon 300 8` modulo its explicit SAT verdict hypotheses.

*Scope note:* `Res116.root` and `Res116.excludes_2656_zero` are unconditional (zero hypotheses). `Base2650Valid` is definitionally the exact type of the repository's already Lean-checked `OmissionResidual32Bridge2650.all_rows_2650` (kept explicit to avoid rebuilding the 42-minute legacy `ResidualCoverCutsV2.lean` module). `BalancedBound 182`, `N66Bound 54`, and `N857Bound 42` remain explicit hypotheses (matching `RES117LEAN20261216`; `N857Bound 42` is discharged modulo SAT verdicts via `Res116.forces_300_of_verdicts`).

## 2. Build, controls, and kernel replay

- **Build (`logs/build.tsv`):** 365/365 modules (`Res116.Cat`, `Res116.C000..C360`, `Res116.Root`, `Res116.Bridge`, `Res116.Main`) compiled sequentially (`-j 1`, `MemoryMax=10G`, peak RSS `< 4.0 GiB`, total `4,624.43s`, max chunk `22.35s`), zero `sorry`/`admit`/`axiom`/`native_decide`/`unsafe`/`partial` across `src/`.
- **Controls (`logs/controls.out`):** 4/4 `AS_EXPECTED`:
  - `Audit` (`rc=0`): all 6 headline theorems (`root`, `excludes_2656_zero`, `residual_bound_116`, `forces_300`, `avoiding_299`, `forces_300_of_verdicts`) depend only on `[propext, Classical.choice, Quot.sound]`.
  - `Ctl` (`rc=0`): canonical type checks.
  - `Bad1` (`rc=1`, negative control): rejects `Partition.ResidualBound 115`.
  - `Bad2` (`rc=1`, negative control): rejects `ForcesConvexNGon 299 8`.
- **Kernel replay (`logs/replay.out`):** all 365 `Res116.*` modules replayed at `trustLevel := 0` via `THMA20261201/tools/ReplayMod.lean` (`axioms #[]`, `not-added(safe) []`, `unsafe/partial []`).

## 3. Reproduce

```bash
R=archive/es7-2026-10-19/results      # from the repository root
# 1. Sequential build (-j 1, peak RSS < 4 GiB) against prebuilt RES117 + N857 oleans:
$R/RES116LEAN20261216/tools/build_res116.sh /tmp/res116-olean /tmp/n857-olean /tmp/res117-olean /tmp/res116-logs
# 2. Positive & negative controls + axiom audit:
$R/RES116LEAN20261216/controls/run.sh /tmp/res116-olean /tmp/n857-olean /tmp/res117-olean /tmp/res116-logs
# 3. trustLevel := 0 kernel replay of all 365 modules:
$R/RES116LEAN20261216/tools/replay_res116.sh /tmp/res116-olean /tmp/n857-olean /tmp/res117-olean /tmp/res116-logs
```
