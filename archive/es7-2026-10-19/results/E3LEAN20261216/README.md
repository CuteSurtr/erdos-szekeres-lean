# E3LEAN20261216: Closing Trust Item E3 in Lean 4 for Lean Core's Verified LRAT Checker (`Std.Tactic.BVDecide.LRAT.check`)

16 Dec 2026. Not refereed.

## 1. Headline and honest scope

**Lean-checked** (Lean 4.24.0, **Std-only**, zero Mathlib imports, standard axioms `[propext, Quot.sound]` for the parser/printer/semantics bridge and `[propext, Classical.choice, Quot.sound]` when composed with Lean core's `Std.Tactic.BVDecide.LRAT.check_sound`):

In `FORMAL20261122/combined/REMAINS.md`, trust item **E3** states that the external UNSAT checker parses each DIMACS text identically to `EncB.parseDimacs` and uses equivalent satisfiability semantics (`EncB.DimacsSatisfiable`). Previously E3 was tested empirically, not proved.

All 2,759 verdicts behind `Combined.es302_verdicts` have already been second-checked by Lean-verified checkers:
- **105 `H-N66C` verdicts** (`LEANLRAT20261125/stream`, `lrats`): already parse via `EncB.parseDimacs` directly and emit a proof of `HT.TextUnsat text`.
- **2,654 `H-ROWS` (2,025) + `H-N66R` (629) verdicts** (`LEANLRAT20261125`, `LeanLrat.lean` [2,653 strict] and `LeanLrat2.lean` [T208 header-tolerant]): checked by Lean core's `Std.Tactic.BVDecide.LRAT.check` (sound by `LRAT.check_sound : check proof cnf = true → cnf.Unsat`), validated by round-tripping through `Std.Sat.CNF.dimacs`.

`E3LEAN20261216` **formally closes trust item E3** for Lean core's `Std.Tactic.BVDecide.LRAT.check` (both strict `LeanLrat.lean` and header-tolerant `LeanLrat2.lean`, covering all 2,654 `LeanLrat`/`LeanLrat2` verdicts and any future `N857` verdicts checked by `LeanLrat`/`LeanLrat2`):

- **`E3.dimacs_eq_spec`, `E3.dimacs_eq_headerR_append_body`, `E3.dimacs_eq_render`** (`[propext, Quot.sound]`): unpacks Lean core's private `Std.Sat.CNF.dimacs` state monad into a transparent fold and proves byte-for-byte equality with `EncB.headerR` / `EncB.render`.
- **`E3.not_dimacsSatisfiable_cnfToEncB_of_unsat`** (`[propext, Quot.sound]`): exact semantic bridge `cnf.Unsat → ¬ EncB.DimacsSatisfiable (cnfToEncB cnf)`.
- **`E3.parseDimacs_headerR_dimacsBody_some` & `E3.parseDimacs_dimacs_eq`** (`[propext, Quot.sound]`): zero-precondition parser equivalence — whenever `EncB.parseDimacs` accepts `EncB.headerR nv nc ++ dimacsBody cnf` (or `Std.Sat.CNF.dimacs cnf`) as `some (nv', F)`, we must have `nv' = nv`, `nc = cnf.length`, and `F = cnfToEncB cnf`.
- **`E3.textUnsat_of_lrat_strict`** (`[propext, Classical.choice, Quot.sound]`): proves the exact runtime check of `LEANLRAT20261125/tools/LeanLrat.lean` (`Std.Sat.CNF.dimacs cnf = text ∧ LRAT.check proof cnf = true`) implies `E3.TextUnsat text` (definitionally identical to `HT.TextUnsat text` and `N857Enc.TextUnsat text`).
- **`E3.textUnsat_of_leanlrat2`** (`[propext, Classical.choice, Quot.sound]`): proves the exact verbatim runtime check of `LEANLRAT20261125/tools/LeanLrat2.lean` (`lrBody (CNF.dimacs cnf) = lrBody text ∧ lrHead text = s!"p cnf {nv} {nc}" ∧ LRAT.check proof cnf = true`, including `String.posOf` and `String.extract` UTF-8 position proofs) implies `E3.TextUnsat text` (covering T208 and any header declaring unused variables).
- **`E3.unsat_of_lrat_strict_render`, `E3.unsat_of_leanlrat2_render`, `E3.n857_fullUnsat_of_lrat_strict`, `E3.n857_fullUnsat_of_leanlrat2`, `E3.n857_subUnsat_of_lrat_strict`, `E3.n857_subUnsat_of_leanlrat2`**: direct compositions with `EncB.render` and `N857Enc.Bridge`.

*Honest scope note:* This proves E3 for the **Lean-verified LRAT checker path** (`Std.Tactic.BVDecide.LRAT.check` via `LeanLrat`/`LeanLrat2`, together with `LratS` which already uses `EncB.parseDimacs` directly). It does **not** prove anything about the external CakeML/HOL4 `cake_lpr` binary, whose HOL4 parser source is not in this repository. Runtime execution of `LeanLrat`/`LeanLrat2`/`lrats` remains under trust item E4 (Lean compiler and runtime).

## 2. Build, controls, and kernel replay

- **Build (`logs/build.tsv`):** 4/4 Std-only modules (`E3.Bridge`, `E3.LeanLrat2Bridge`, `E3.N857Bridge`, `E3.Main`) compiled in `< 1s` total (`rc=0`), 0 forbidden tokens across `src/`.
- **Controls (`logs/controls.out`):** 4/4 `AS_EXPECTED`:
  - `Audit` (`rc=0`): 16 `#guard_msgs` axiom checks (`[propext, Quot.sound]` on all 6 parser/printer/semantics bridge theorems, `[propext, Classical.choice, Quot.sound]` on all 10 `LRAT.check_sound` bridge theorems).
  - `Ctl` (`rc=0`): concrete kernel-checked strict and header-tolerant (`nv = 10 > maxVar = 2`, T208-style) round-trip proofs and type-pinning checks.
  - `Bad1` (`rc=1`, negative control): rejects `satCnf.Unsat` on satisfiable `[[1, 2]]`.
  - `Bad2` (`rc=1`, negative control): rejects mismatched formula `[[1], [-1]]` vs `[[1], [2]]`.
- **Kernel replay (`logs/replay.out`):** 4/4 modules replayed at `trustLevel := 0` via `THMA20261201/tools/ReplayMod.lean` (`axioms #[]`, `not-added(safe) []`, zero user `unsafe`/`partial`).

## 3. Reproduce

```bash
R=archive/es7-2026-10-19/results      # from the repository root
$R/E3LEAN20261216/tools/build_e3.sh /tmp/e3-olean /tmp/n857-olean /tmp/e3-logs
$R/E3LEAN20261216/controls/run.sh /tmp/e3-olean /tmp/n857-olean /tmp/e3-logs
$R/E3LEAN20261216/tools/replay_e3.sh /tmp/e3-olean /tmp/n857-olean /tmp/e3-logs
```
