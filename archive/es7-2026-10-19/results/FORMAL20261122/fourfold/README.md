# FORMAL20261122/fourfold: the fourfold heptagon theorem (RESULTS row C5) in Lean, modulo one cake_lpr verdict

30 Nov 2026, KST. Work directory `~/research/data/formalize-20261122/fourfold` (sources, olean, logs, kept proof);
the cut search is in `~/research/data/c5-cuts-20261130`. Not refereed; built and checked inside the project only. No
person has reviewed it; an AI model (not a person) was consulted on the label and on this README's claims on 30 Nov, and
the corrections of that day follow its findings.

## 1. Headline and label

**Lean-checked (Lean 4.24.0, Mathlib `f897ebcf`, axioms `[propext, Classical.choice, Quot.sound]`) modulo one verdict**,
which is CERTIFIED in es-research §2's sense: CaDiCaL 2.1.3 LRAT proof, cake_lpr `c14ff498…` printed `s VERIFIED UNSAT`,
hashes recorded, proof kept. A second, independent checker (Lean core's verified `LRAT.check`, run natively) accepted the
same proof.

```
EncB.Cut4.fourfold_heptagon_of_text
  (h : ∀ (nv : ℕ) (G : List (List ℤ)), EncB.parseDimacs EncB.Cut4.cutText = some (nv, G) → ¬EncB.DimacsSatisfiable G)
  (S : Finset ErdosSzekeres.Point) (c : ErdosSzekeres.Point) (hgp : ErdosSzekeres.GeneralPosition S)
  (hinv : ErdosSzekeres.LayerLemma.Invariant (ErdosSzekeres.LayerLemma.rotAbout c (2 * Real.pi / 4)) S)
  (hcard : 29 ≤ S.card) : ErdosSzekeres.HasConvexNGon 7 S
```

Every set of at least 29 points in general position that is invariant under the rotation by `π/2` about some point
contains a convex 7-gon. Since fourfold sets have a multiple of 4 points, this is RESULTS row C5's "every set of 32
points" in the stronger form "at least 29" (`Fourfold32` is the 32-point statement); C7 has a 28-point fourfold set with
no convex 7-gon, so 29 is sharp. Also pinned (`src/Geo4/Main4.lean`, `#guard_msgs` on the axioms):
- `fourfold32_of_text` (the 32-point form, centre not in the set);
- `fourfold_heptagon_order4_of_text` (invariance under any rotation of order 4: by `π/2` or by `3π/2`);
- `text478_iff` (the hypothesis is equivalent to `¬ DimacsSatisfiable` of the clause list, so it is not vacuous).

## 2. What the proof uses

Encoder B (ENCBLEAN; `encB 4 7 8`) alone does **not** decide this case: its formula is satisfiable (base `22a67719…`,
`out/certify.jsonl` of `c5-encb-20261125`), because it has few chirotope axioms. The formula here is encoder B's base
**plus the clauses of 1,479 valid cuts** (a cut is a set of signed orientation triples that no real configuration
realizes; its clause says "not all of these signs"). Each cut is one of two kinds, and its validity is kernel-checked:
- 1,473 `Cut.gp`: a three-term Grassmann–Plücker relation `[abc][ade] − [abd][ace] + [abe][acd] = 0` whose three
  products have one common sign;
- 6 `Cut.bq`: a biquadratic final polynomial (Bokowski–Richter): rows `log|T_mi| > log|T_o|` with positive integer
  weights whose bracket exponents cancel (880 rows in all; 143–152 per cut; largest weight 346,124).

Everything else is existing library Lean (the sixfold/sevenfold development; nothing new in encoder B or its geometry):
1. `labelling_of_counterexample`, `modelOfLabelling` (ENCBLEAN geo, even `m`): a fourfold counterexample with 32 points and
   no convex 7-gon has a polar labelling, hence a `Model 4 7 8` whose signs are the real orientation signs.
2. `genCoded_sound` (ENCBLEAN): encoder B's base is true in that model.
3. `cut_clause_holds` (this record, `Geo4/CutSound.lean`): **every clause of a valid cut has a true literal in that
   model**. Proof: if all its literals were false, the model would have every sign of the cut (`chi_of_clause_false`);
   then the three-term relation (real identity `oc_gp`) contradicts a `gp` cut, and for a `bq` cut the row inequalities
   (`row_log_lt`: a minority product is larger in absolute value) add up to `0 > 0` (`bq_false`).
4. `genCut_satisfiable`: hence the printed formula (base + cut clauses) is satisfiable; with the text hypothesis this
   is a contradiction.

`cuts_ok : cuts.all Cut.ok = true := by decide +kernel` (`EncB4/CutOk.lean`, 24 s in the kernel, axioms `[propext]`): all
1,479 cuts pass the Lean checker (labels valid and distinct, equal signs, minority rows, exponent cancellation).

## 3. The formula and the certificate

- Text: printed by the executable `out/cut478.exe` (SHA-256 `28cc3878…`, built from these sources with `lake build
  cut478`, Std-only) as `cnfText encCut []`: `p cnf 10749 156166`, 3,325,748 bytes, SHA-256
  **`254f068643b407002f76237e880adae411ad3ae89702763c15828707947f8e2c`** (`out/cut478.cnf`, not copied).
- Base: 155,199 encoder-B clauses (byte-identical to `gen_b2.py 4 7 8`, as before) and 1,479 cut clauses, then
  normalized: literals deduplicated, 512 tautologies dropped, nothing else. The numbers of the variables are those of
  the unnormalized list (`allCodesOf 4 7 8 genCut`). Why normalized: the unnormalized text (128 repeated-literal clauses
  and 512 tautologies) has an LRAT proof that cake_lpr accepts but Lean core's checker `leanlrat` rejects. Measured on 30
  Nov on variants of the same clause list: deduplication alone is still rejected, dropping the 512 tautologies alone is
  accepted, so the tautologies cause the rejection, not the repeated literals (the fivefold text `encB_577.cnf` has 33 of
  those and was accepted). The cause inside `LRAT.check` was not investigated; dropping clauses or repeated literals only
  weakens the formula. As a cross-check, the printed file equals an independent Python normalization of the unnormalized
  text byte for byte.
- `out/certify.jsonl`: CaDiCaL 2.1.3 `--lrat` UNSAT (exit 20) in 2 s, LRAT 25,845,967 bytes, SHA-256 `1b92068d…`;
  cake_lpr (`~/.local/bin/cake_lpr`, SHA-256 `c14ff49853e8…`, hashed today) `s VERIFIED UNSAT` in 1 s (heap 4000 MiB). Proof kept: `out/cut478.lrat.zst` (7,732,698 bytes,
  `95349557…`).
- Second check (30 Nov): Lean core's `Std.Tactic.BVDecide.LRAT.check` (native `leanlrat`, `c92230f0…`, sound by
  `LRAT.check_sound`) on the same LRAT and text: `s VERIFIED UNSAT`, 292,414 actions, byte round trip of the parsed text
  through core's `Std.Sat.CNF.dimacs`, 1 s, 0.2 GB (`out/cut478.leanlrat.out`). The proof of the earlier unnormalized
  text (`f280074a…`) was accepted by cake_lpr but not by that checker (tautologies); it is not used.
- Trust items, as ENCBLEAN E1–E6 read for this instance:
  - **E1** the exe printed the text (the hashes above); checked by running the compiled exe.
  - **E2** cake_lpr's verdict on the LRAT proof of exactly this file, plus Lean core's second check.
  - **E3** cake_lpr reads the file as `parseDimacs` does (tested, not proved): `tools/e3_check.py` on this file, cake_lpr
    with one argument parses and prints it; all 156,166 clause lines and the header counts are equal (`out/e3_check.out`).
  - **E4** the Lean compiler and runtime that printed the text; **E5** kernel, Mathlib `f897ebcf` and the definitions;
    **E6** SHA-256.

## 4. Controls

- `controls/Geo4/Bad4.lean`: the main file with the bound weakened from 29 to 28 points (false: a 28-point fourfold set
  without a convex 7-gon exists, LEANLB7 `fourfold28`) must not compile; it fails (`logs/bad4.out`, rc 1).
- `controls/CtlCut.lean`: the real data is accepted; 10 corrupted variants (a flipped sign bit, an invalid or repeated
  label, a changed weight, a rotated minority index, a dropped or an empty row list, …) are all rejected
  (`logs/ctlcut.out`, rc 0).
- Formula control: the base formula without the cuts is satisfiable (recorded 25 Nov, `c5-encb-20261125`), so the
  verdict is not an artefact of an always-unsatisfiable encoding.
- `tools/cuts/realcheck.py`: on 300 random real fourfold integer sets (8 orbits under the 90° rotation, general
  position), the literal `olit` of every ordered triple has the sign of the integer orientation (8,928,000 triples, no
  mismatch) and all 1,479 cut clauses hold; the clause that excludes the set's own sign pattern on a random relation is
  violated each time (negative control, 300 of 300). It reads the clauses of `c5-cuts-20261130/cuts_core.jsonl`, the
  search's list, not the printed file; the last 1,479 clauses of `out/cut478.cnf` equal them as literal sets, in order
  (verified on 30 Nov).

## 5. How the cuts were found (HEURISTIC search; not evidence)

`tools/cuts/`: `cegar_gp.py` (CaDiCaL on base + cuts; every three-term relation violated by the model's signs gives a
clause "not these six signs"), then `cegar_bq.py` (biquadratic final polynomials on the inner points found by LP with
HiGHS, made exact with `Fraction` and re-checked from the signs), then `core.py` (drat-trim core extraction, which
shrank 69,778 + 6 cuts to 1,479) and `gendata.py` / `mklean.py` (the Lean data, signs recovered from the clauses and
re-checked). Final iteration counts: 33 GP rounds (60,020 clauses), then 26 solver calls in the BQ phase (25 satisfiable, then
UNSAT; 69,778 GP clauses and 6 BQ cuts by then). HiGHS statuses and drat-trim are never used as evidence; everything that matters is
re-checked by `cuts_ok` and cake_lpr. The number of biquadratic cuts is the same as in C4CUT (six), found by a
different formula.

## 6. Relation to other records

- RESULTS row C5 (CERTIFIED since 25 Nov: formula `c4_n32L_cuts`, C4CUT/RECERT20261125) is a different encoding of the
  same statement with a different cut set (all from the encoder of `symcnf_layers.py`); it has no Lean encoder. The two
  verdicts are independent solver runs on unrelated formulas.
- The `29` in the theorem is the sharp bound: LEANLB7 (C7) has `fourfold28`.
- The statement (with 32 points) is due to Subercaseaux, Mackey, Qian and Heule (arXiv:2506.00224, §6.2); this record
  adds its Lean check. The GP/biquadratic method is C4CUT's, the encoder is ENCBLEAN's.

## 7. Files

- `tools/setup_geo.sh`: prepares the `ES8Geo` part of `olean/` (links to sevenfold's six oleans, sources verified equal;
  compiles ModelBasic, ArcBridge, ModelOfLabelling from the verbatim ENCBLEAN copies). Run it once before `build_all.sh`.
- `src/EncB4/`: `CutDefs` (data types, checkers, clauses), `OlitSome` (a literal exists for distinct labels),
  `CutData` (the numbers), `CutOk` (kernel check), `CutCompose` (extended formula, text, parse), `CutSat` (signs of a
  violated clause), `CutMain` (the exe); `src/Geo4/`: `RealCut` (real-number core), `CutSound` (cut soundness for a
  labelling), `Main4` (the theorem). `src/ES8Geo/{ModelBasic,ArcBridge,ModelOfLabelling}` are verbatim copies of
  ENCBLEAN geo (`logs/es8geo_vendor.sha256`); `src/EncB` is a link to ENCBLEAN's sources.
- `controls/`, `tools/` (`env.sh`, `lc.sh`, `build_all.sh`, `certify.sh`, `ctl4.sh`, `cuts/`), `logs/`, `data/`.
- Not copied here: oleans and build directories (`olean/`, `src/.lake/`), `out/cut478.cnf` and `out/cut478.lrat.zst`
  (work directory; hashes above).

## 8. What remains

- E3 (cake_lpr's DIMACS reading) is tested on this text, not proved, as in ENCBLEAN. Row C5's verdict rests on one formula; the
  formula, proof and the two checkers' outputs are the only non-Lean inputs.
- (Update 1 Dec 2026: rows C2 and C3 have Lean encoders and re-checkable verdicts now, [THMA20261201](../../THMA20261201/README.md); the next sentences describe
  30 Nov.) RESULTS rows C2, C3 (threefold, half-turn) and D11 (k = 9) still have no Lean encoder. Their SAT pieces' proofs were
  deleted or never kept (C2, D11) or kept only for samples (C3), so a Lean statement would have to be modulo verdicts
  that cannot be re-checked; that needs a re-solve campaign (owner decision).

## 9. Reproduce

```bash
cd ~/research/data/formalize-20261122/fourfold
# 1. compile from an empty olean/ (the six ES8Geo links point to sevenfold's store)
rm -rf olean && tools/setup_geo.sh && tools/build_all.sh   # about 46 s; logs/build.log
# 2. print and certify
cd src && lake build cut478 && cd .. && src/.lake/build/bin/cut478 > out/cut478.cnf && tools/certify.sh
sha256sum out/cut478.cnf           # 254f068643b4…
# 3. controls
tools/ctl4.sh && cat logs/bad4.out logs/ctlcut.out
tools/e3_check.py out/cut478.cnf && . tools/env.sh && (export LEAN_PATH="$LP_GEO"; cd controls && "$LEAN" -j1 Audit4.lean)
```
Time and memory were measured on one machine (AMD Ryzen 9 9950X3D): Lean build 35 s, 6.3 GB peak (Mathlib import of
the log module); kernel check 24 s; certification 3.4 s.
