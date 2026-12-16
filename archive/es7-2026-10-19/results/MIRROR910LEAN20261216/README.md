# MIRROR910LEAN20261216: zero-SAT omission upper bounds for `N_mirror(9)`, `N_mirror(10)`, and open ETV cases in Lean 4

16 Dec 2026. Not refereed.

## 1. Headline and label

**Lean-checked** (Lean 4.24.0, Mathlib `f897ebcf`, axioms `[propext, Classical.choice, Quot.sound]`, kernel evaluation, **no hypotheses, no SAT verdicts**):

| Theorem | Statement | Prior bound in `RESULTS.md` / `MIRRORETV` | Improvement |
|---|---|---|---|
| `Mirror910.etv_9_5_8` | `N(9, 5, 8) ≤ 79` (`∀ X, ETV 9 5 8 X → X.card ≤ 79`) | `84` | **−5** |
| `Mirror910.etv_10_5_9` | `N(10, 5, 9) ≤ 114` (`∀ X, ETV 10 5 9 X → X.card ≤ 114`) | `120` | **−6** |
| `Mirror910.etv_9_5_9` | `N(9, 5, 9) ≤ 103` (`∀ X, ETV 9 5 9 X → X.card ≤ 103`) | `113` | **−10** |
| `Mirror910.etv_10_5_10` | `N(10, 5, 10) ≤ 145` (`∀ X, ETV 10 5 10 X → X.card ≤ 145`) | `157` | **−12** |
| `Mirror910.mirror_9_le_206`, `Mirror910.mirror_9` | **`N_mirror(9) ≤ 206`** (every 207+ point mirror-symmetric set has a convex 9-gon) | `226` | **−20** |
| `Mirror910.mirror_10_le_292`, `Mirror910.mirror_10` | **`N_mirror(10) ≤ 292`** (every 293+ point mirror-symmetric set has a convex 10-gon) | `316` | **−24** |

## 2. Proof

Formalizes the zero-SAT omission certificates of 16 December 2026 end-to-end in Lean 4:

- `Mirror910/Tree.lean` (Std-only): exact integer branch-and-bound omission tree checker `checkTree` and soundness theorem `checkTree_sound`.
- `Mirror910/States.lean`: parametric `CA = 3` incoming-state geometry for arbitrary `(CB, G)`:
  - incoming-state separation (`stateOf_inj`) and leftmost state-0 occupancy (`stateOf_zero`),
  - **Lemma R** (rank attainment refined domain `pair_refined`: `d_1(u, v) ≤ capH(s) + 1`, `d_2(u, v) ≤ cupH(s) + 1`),
  - 6-permutation bounding-box cycle row soundness (`cycleRow_sound`, via `CycleSigns.checked_triple_positive` and `ConvexCycleCuts.hasConvexNGon_of_positive_cycle`),
  - general Baek block row soundness (`baekRow_sound`, via `ErdosSzekeres.Vendor.ETV.Main.Main.main (G - 3)` giving `N(G, 4, G) ≤ C(G - 1, 2) + 1`, i.e. `29` for `G = 9` and `37` for `G = 10`),
  - unified bridge `etv_bound_of_cert` from `checkCert ... = true` to `MirrorGen.ETV G 5 (CB + 2)`.
- `Mirror910/Cert{958,1059,959,10510}.lean`: the 4 exact omission certificates checked in Lean's kernel (`decide +kernel`).
- `Mirror910/Main.lean`: combines the 4 ETV bounds with the Lean-checked identities `MirrorGen.mirror_odd` and `MirrorGen.mirror_even` (`MIRRORGEN20261201`, `j = 5`) to prove `N_mirror(9) ≤ 206` and `N_mirror(10) ≤ 292`.

## 3. Verification & Reproduce

- **Build (`logs/build.tsv`):** `75/75` modules compiled (`rc=0`), including all 7 new `Mirror910.*` modules (`Tree` 0.8s, `States` 4.0s, `Cert958` 5.7s, `Cert1059` 12.3s, `Cert959` 27.9s, `Cert10510` 63.3s / 10.3 GB peak RSS, `Main` 1.3s).
- **Controls (`controls/run.sh`, `logs/ctl_*.out`):** `5/5 AS_EXPECTED`:
  - `Audit` (`rc=0`): `#guard_msgs in #print axioms` confirms exactly `[propext, Classical.choice, Quot.sound]` for all 8 theorems (`etv_9_5_8`, `etv_10_5_9`, `etv_9_5_9`, `etv_10_5_10`, `mirror_9_le_206`, `mirror_10_le_292`, `mirror_9`, `mirror_10`).
  - `Ctl` (`rc=0`): positive control type-checking all 8 theorem signatures.
  - `Bad1`–`Bad3` (`rc=1`): negative controls (budget off by 1, flipped `N_mirror(9)` threshold `205`, corrupted row support) all rejected.
- **Kernel replay (`logs/replay.out`):** `THMA20261201/tools/ReplayMod.lean` (`trustLevel := 0`) passed `7/7` `Mirror910.*` modules (`bad=0`, `axioms #[]`, `not-added(safe) []`, 105.9s total).

```bash
R=archive/es7-2026-10-19/results      # from the repository root
python3 $R/THMA20261201/tools/build.py /tmp/mirror910-olean Mirror910.Main --src $R/MIRROR910LEAN20261216/src -j 2
$R/MIRROR910LEAN20261216/controls/run.sh /tmp/mirror910-olean /tmp/mirror910-ctl
```
*(Use `-j 1` on machines with limited RAM; `Cert10510` peaks at ~10.3 GB RSS.)*
