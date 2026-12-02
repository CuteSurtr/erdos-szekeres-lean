# OCT9LEAN20261201: 128 points with a rotation of order 8 and no convex 9-gon (RESULTS row D11) in Lean

1 Dec 2026 (Lean record and verdicts), 2 Dec 2026 (re-checks), KST. Work directory `~/research/data/formalize-20261201/d11lean`. Not refereed; not reviewed by anyone.

## 1. Headline and label

**Lean-checked (Lean 4.24.0, Mathlib `f897ebcf`, axioms `[propext, Classical.choice, Quot.sound]`) modulo 38 CERTIFIED verdicts** and the trust items E1–E6 of §7.
`Oct9.oct9` and `Oct9.oct9_order8` assume `Oct9.Verdicts`, the unsatisfiability of **38 printed texts**. Each text has a CaDiCaL 2.1.3 LRAT proof that cake_lpr accepted (`s VERIFIED UNSAT`, 38 of 38,
1 Dec); a second checker proved sound in Lean (`lrats`) accepted each proof restricted to the clauses it uses (38 of 38). On 2 Dec every verdict was checked again from the stored files, 38 of 38 (§5). The proofs are kept
(zstd, 20.0 GB).

The 68 CERTIFIED verdicts of [LBK9OCT20261111](../LBK9OCT20261111/README.md) (solved again on 1 Dec) are for another formula (generated clause families, one step in floating point). They are not used here and are kept.

## 2. Statement

Let `T` be a set of 128 points in general position, invariant under the rotation by 45° about a point `c`, with no convex 9-gon. Then `T` has a *polar labelling*: its sixteen convex layers are regular octagons with radii
`r_i` and phases `ψ_i` (`0 = ψ_0`, `0 < ψ_i < 45°`, distinct), and for every polar labelling the phases are neither weakly increasing nor weakly decreasing

- on the layers 3 to 13, and
- on the twelve layers `a, …, a + 11` for `a = 1, 2, 3, 4`.

These are Theorems 3 and 4 of LBK9OCT20261111 (Theorems 1 and 2 follow, `controls/Ctl.lean`). Whether such a set exists stays open. `Oct9.oct9` is for the rotation by 45° (`2π/8`), `Oct9.oct9_order8` for every
rotation of order 8; both speak of phases through `EncB.Geo.PolarLabelling`, the labelling of ENCBLEAN.

**Same numbering as LBK9OCT** (checked 2 Dec): layer 0 is the outer hull and the radii decrease inwards, `ψ_0 = 0` and `0 < ψ_i < 45°`. In Lean, layer `i` is the vertex set of `peel T i`, with `r_anti`,
`ψ_zero`, `ψ_pos`, `ψ_lt` (`ES8Geo/Interface.lean`, lines 22–33); in LBK9OCT, `tools/gen.py` lines 4 and 10–11 ("0 = outermost, radius r_0 > r_1 > …"; "psi_i = theta_i mod 2pi/m for even m; psi_0 = 0 is
the minimum"). So the windows 3..13, 1..12 and 4..15 here are the windows of Theorems 3 and 4 there.

## 3. Proof

- **Reused, unchanged:** the layer lemma, the polar labelling of a counterexample (`labelling_of_counterexample`) and its combinatorial model (`modelOfLabelling`) of ENCBLEAN `geo`, which are generic in the order `m`, the polygon `K`
  and the number `t` of layers; encoder B's order, nesting and chain families with their soundness (`transCl_sound`, `nestLits_sound`, `chainCl_sound`).
- **New: phase rules.** In units of 45°, with `X_i = 2 ψ_i`, an orientation is a positive multiple of `Σ U(layer) sin(·)`, `U = 1/r` nondecreasing inwards. `cellSg` decides its sign on a cell (an order of the at most
  three layers, with their halves `X ≤ 1`, `X ≥ 1`): every partial sum over the inner layers is a product of sines of linear forms, whose range on the cell is computed exactly (`chainMax`) and compared with the multiples of
  the half period (`sinSg`). Signs are weak on closed cells; general position makes the orientation nonzero, so no perturbation and no exception at 22.5° is needed (`Oct9/Lin.lean`, `Cell.lean`, `Sound.lean`).
- **Cubes.** A window `lo … hi` of increasing phases and the number `r` of its layers below 22.5°: 12 + 13 + 13 = 38 cubes. `clausesOf q`: transitivity, the window's order, the phase rules of every orbit (a unit, or clauses with
  the unknown order literals as premises), nesting, and the chain clauses without those that contain a literal that is false in the cube. `clausesOf_sound`: all hold in the model of a configuration of the cube.
- **Decreasing phases:** the reflection in the axis of the labelling (`Oct9/Reflect.lean`).
- `TextUnsat (textOf 8 9 16 (clausesOf q))`: every clause list that the reference parser `EncB.parseDimacs` reads from the printed text is unsatisfiable (as in THMA20261201).

The generated families of LBK9OCT (chord, cone, threshold-order, cell and bin-order clauses; one step of the threshold-order family used floating point) are not used.

## 4. What an answer would mean

UNSAT for all 38 texts gives the statement of §2; that is the case (§5). A SAT answer for a text would only have meant that the formula, which is weaker than the geometry, has a model; it would not have given a point set.

## 5. Verdicts

**Gates** (an AI model consulted as advisor, not a person, 1 Dec 06:07; `tools/driver.sh`, `data/driver.log`): the cubes r = 5, 7, 11 of the window 3..13 solved without a proof first (`tools/pilot_go.sh`,
`data/pilots.txt`: UNSAT in 1,242 s, 1,650 s and 1,865 s), then the cube (3, 13, 0) end to end (accepted 06:22:30); after that `tools/run.py` with 5 workers, 06:22:43 to 10:18:44 on 1 Dec. The advisor had suggested 4 workers;
5 were used because CaDiCaL was measured at about 3.0 GB per cube, so 5 solvers plus one printing (5 GB) and one cake_lpr (9 GB) at a time stay within the 36,000 MB of the memory guard's track (the guard
stopped nothing).

**Per cube** (`tools/run.py`): the executable `oct9` (SHA-256 `961ff1f2…`, `data/oct9.sha256`) prints the text; CaDiCaL 2.1.3 `--lrat` (exit 20); cake_lpr (`c14ff498…`, heap 9,000 MB) on exactly these two
files, accepted only with the exact line `s VERIFIED UNSAT`; the second check: `sub` (untrusted, `tools/sub.cpp`) restricts the formula and the proof to what the empty clause needs, `run.py` compares every clause of the
restricted formula byte for byte with the clause of that number in the text, and `lrats` (`79f0aa02…`, LEANLRAT20261125/stream, proved sound in Lean) must accept the restricted pair; the proof is stored with zstd
and read back (SHA-256). Tool hashes: `data/tools.sha256`.

**Result: 38 of 38 UNSAT, cake_lpr 38 of 38, lrats 38 of 38** (`data/results.jsonl`, one line per cube with the hashes of the executable, the text, the proof, the restricted formula and proof and the stored
file; `data/cube_logs.txt`; `data/run.log`).

| window | cubes | variables, clauses of the texts | CaDiCaL (s, in all; per cube) | proofs (GB; zstd) |
|---|---|---|---|---|
| 3 … 13 | 12 | 434,981–439,121; 19.7–20.3 million | 16,678; 572–2,368 | 24.5; 5.97 |
| 1 … 12 | 13 | 424,267–429,227; 18.1–18.6 million | 25,137; 1,010–3,378 | 31.8; 7.83 |
| 4 … 15 | 13 | 432,882–437,202; 19.4–19.9 million | 17,672; 470–2,239 | 25.7; 6.21 |

CaDiCaL used at most 3.1 GB, cake_lpr at most 102 s and 9.1 GB per cube (2,478 s in all), lrats at most 23.5 s and 1.6 GB; the restricted formulas keep 0.49 to 1.52 million clauses.

**Re-check from the stored files** (2 Dec, 11:06 to 12:00, `tools/recheck.py`, `data/recheck.jsonl`): every text printed again by the executable (same SHA-256), the E3 test on it (§7), the stored proof
decompressed (same SHA-256 as the proof cake_lpr accepted on 1 Dec), and cake_lpr again on both: **38 of 38** (texts 38, E3 38, proofs 38, `s VERIFIED UNSAT` 38). This is a re-check of the stored proofs
with the same checker, not an independent check. (A first version without the E3 test was stopped after one cube to add it; its line is `recheck/recheck_v1_partial.jsonl` in the work directory.)

**Where the proofs are:** `~/research/data/formalize-20261201/d11lean/run/out/<cube>/proof.lrat.zst` (38 files, 20,018,790,448 bytes; 81,975,656,763 bytes decompressed), and in the Google Drive archive of
CLEANUP20261130 as the folder `formalize-20261201__d11lean`. The texts are not stored: the executable prints them again (about 90 s and 5 GB each).

## 6. Checks

- **Controls** (`controls/run.sh`, `logs/controls.out`): 6 of 6 as expected. `Audit` (axioms of `Oct9.oct9`, `Oct9.oct9_order8`, `Oct9.clausesOf_sound`, `Oct9.cellSg_sound`, with `#guard_msgs`) and `Ctl`
  (Theorems 1 and 2) pass; `Bad1` (layers 3 to 12), `Bad2` (without the hypothesis on 9-gons), `Bad3` (the opposite sign) and `Bad4` (37 cubes) must fail, and do.
- **Rebuild from empty** (2 Dec, after `oct9_order8` was added; `tools/repro_all.sh` runs the block of §10 into an empty folder, `logs/repro_summary.tsv`): 43 modules, 0 source and 0 compiled-module differences with
  `logs/build.tsv`, controls 6 of 6 as expected.
- **Kernel replay** (`THMA20261201/tools/ReplayMod.lean`, as lean4checker does; `tools/replay.sh`, `logs/replay.out`): the 8 `Oct9` modules of that rebuild, all accepted, no axiom declared. The other 35 modules of
  the import closure have the same source and the same compiled-module (.olean) SHA-256 as in the `build.tsv` of THMA20261201 or ROWC7LEAN20261201, and were replayed there (26 in THMA20261201
  `logs/replay.out`, 9 in STATUS20261201 `data/replay_rest.out`). So all 43 modules are replayed.
- **Cube list:** `tools/Cubes.lean` prints `Oct9.cubes` with Lean (`logs/cubes.out`): the same 38 cubes as the ids of `data/results.jsonl`.
- **Tests of the printed text**, not of the mathematics (which is proved): `tools/realset.py` evaluates the phase rules of a cube (`tools/Facts.lean` prints them) on the exact signs of the two 128-point near misses of
  K9SEARCH (6 cubes, 0 violations; with the rules of a wrong cube 54, `logs/realset.out`); `tools/testfacts.py` does it in floating point on random configurations of two cubes (0 violations, `logs/testfacts.out`).

## 7. Trust items

- **E1** the executable prints the texts of the theorem: `src/Oct9/CubeMain.lean` (13 lines) prints `Oct9.textOf 8 9 16 (Oct9.clausesOf ⟨lo, hi, r⟩)`; the `Oct9`, `EncB` and `ES8Geo` sources use no `implemented_by`,
  `extern` or `native_decide` (grep, 2 Dec: the words occur only in comments; `EncB/Render.lean` explains why core's `Nat.repr` is safe here). Test: the text of the cube (4, 15, 12) printed by Lean's interpreter (`lean --run tools/E1run.lean`, which runs
  the definitions' intermediate code from the .olean files instead of the executable; 1,424 s, 5.3 GB) has the SHA-256 of the ledger, `ab42016c…` (`tools/e1.sh`, `data/e1.out`). Not checked by an independent
  generator.
- **E2** the verdicts of cake_lpr (`c14ff498…`), and the second checker's.
- **E3** cake_lpr reads a file as `EncB.parseDimacs` does: tested on the text (3, 13, 0) on 1 Dec (`data/e3_c_3_13_0.out`, `tools/e3_check.py`) and on all 38 texts on 2 Dec (`tools/recheck.py`: cake_lpr with
  one argument prints the formula it parsed; every clause line must equal the text's byte for byte, the clause count the header's, the largest variable at most the header's), not proved.
- **E4** the Lean compiler and runtime of the executable. Two recursive definitions on the printing path (`Oct9.chainMax`, `Oct9.dedupI`, structural recursion on
  lists) are compiled through auxiliary `_unsafe_rec` definitions, as Lean's compiler does for recursive definitions (`logs/replay.out` lists them; the kernel checks the definitions themselves). **E5** kernel, Mathlib `f897ebcf`, the definitions. **E6** SHA-256.

## 8. Files

- `src/`: `Oct9/{Encode,Defs,Lin,Cell,Sound,Clauses,Reflect,Main,CubeMain}.lean`; `EncB` and `ES8Geo` are links to THMA20261201 and ROWC7LEAN20261201 (not in `SHA256SUMS`; `logs/build.tsv` gives the SHA-256 of
  every compiled source); `lakefile.toml` builds the executable.
- `controls/` (`run.sh`, `Audit`, `Ctl`, `Bad1`–`Bad4`). `logs/`: `build.tsv` (43 modules), controls, `repro_summary.tsv`, `replay.out`, `cubes.out`, `realset.out`, `testfacts.out`.
- `tools/`: `run.py`, `sub.cpp`, `driver.sh`, `pilot_go.sh`, `recheck.py`, `e3_check.py`, `realset.py`, `testfacts.py`, `Facts.lean`, `Cubes.lean`, `repro_all.sh`, `replay.sh`, `E1run.lean`, `e1.sh`.
- `data/`: `results.jsonl`, `recheck.jsonl`, `cube_logs.txt`, `run.log`, `driver.log`, `pilots.txt`, `tools.sha256`, `oct9.sha256`, `e3_c_3_13_0.out`, `e1.out`.
- Not copied: oleans, the executable, the texts and the proofs (§5).

## 9. What remains

- E3 is tested, not proved; E1 is tested on one text, not by an independent generator. No person has reviewed anything here.
- The second checker runs outside the kernel (native code of verified Lean definitions).
- Whether such a set exists is open; the best known has 120 points (K9SEARCH). The window of the layers 0 to 11 is not covered (as in LBK9OCT20261111 since 25 Nov).

## 10. Reproduce

```bash
R=archive/es7-2026-10-19/results      # from the repository root
python3 $R/THMA20261201/tools/build.py /tmp/oct9-olean Oct9.Main --src $R/OCT9LEAN20261201/src -j 2
$R/OCT9LEAN20261201/controls/run.sh /tmp/oct9-olean /tmp/oct9-ctl
```

The executable: copy `src/` with its links resolved into an empty directory and run `lake build oct9` (`data/oct9.sha256`); `oct9 LO HI R` prints the text of a cube. The verdicts: `tools/run.py` (in a folder
that holds `oct9`, `sub` built from `tools/sub.cpp`, and the paths of cake_lpr and lrats named in it); the re-check of stored proofs: `tools/recheck.py` next to a `run/` folder with `results.jsonl` and `out/`.
