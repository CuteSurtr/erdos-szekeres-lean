# THMA20261201: Theorem A (RESULTS C1), threefold (C2) and half-turn (C3) in Lean, modulo 2,733 cake_lpr verdicts

1 Dec 2026, KST. Work directories `~/research/data/formalize-20261122/{halfturn,threefold,theoremA}` (campaigns of 30 Nov) and
`~/research/data/formalize-20261201/thma` (this record's build). Not refereed. No person has reviewed it; two AI models (not
persons) reviewed the Lean statements, the encoders and samples of the proofs on 30 Nov (`review/`).

**Later on 1 Dec:** the fivefold verdict (`five35`, `6ebec820…`) is no longer needed: [FIVELEAN20261201](../FIVELEAN20261201/README.md) checks its refutation in the kernel and states Theorem A modulo 2,732 verdicts
(`Five.theoremA`, `Five.theoremA_affine`). This record is unchanged.

## 1. Headline and label

**Lean-checked (Lean 4.24.0, Mathlib `f897ebcf`, axioms `[propext, Classical.choice, Quot.sound]`) modulo 2,733 CERTIFIED
verdicts** (2,345 half-turn, 387 threefold, 1 fivefold) and the trust items E1–E6 of §5. Each verdict is an LRAT proof by
CaDiCaL 2.1.3 that cake_lpr accepted (`s VERIFIED UNSAT`), hashes recorded, proof kept; each was also accepted by a second,
independent checker (Lean core's `Std.Tactic.BVDecide.LRAT.check`, run natively).

```
rowC1_isometry {d} (V : ThmA.Verdicts d) (S : Finset (EuclideanSpace ℝ (Fin 2)))
  (hgp : ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, a ≠ b → a ≠ c → b ≠ c → ¬Collinear ℝ {a, b, c}) (h33 : 33 ≤ S.card)
  (g) (hg : Isometry g) (hne : g ≠ id) (hinv : ∀ p ∈ S, g p ∈ S) :
  ∃ T ⊆ S, T.card = 7 ∧ ConvexIndependent ℝ (fun p : T => (p : EuclideanSpace ℝ (Fin 2)))
```

Every set of at least 33 points in general position that a Euclidean isometry other than the identity maps into itself contains a
convex 7-gon. Also:
- `rowC1_affine`: the same for an affine bijection other than the identity. Both forms mention only Mathlib's definitions, apart
  from the hypothesis `V`; they follow from `ThmA.theoremA` and `ThmA.theoremA_affine`, stated with the repository's definitions.
- **C2, threefold:** `rowC2` (any rotation of order 3, any centre, at least **32** points) and `rowC2_iso` (any isometry `g ≠ id`
  with `g^[3] = id`), from the 387 threefold texts only; `Tri.Geo.symThreefold33_of_texts` is the class `Threefold33` of SYMLEAN.
- **C3, half-turn:** `Ang.Geo.halfTurn_heptagon_of_verdicts` (any set of at least **33** points in general position invariant
  under a half-turn, centre allowed in the set) and `symHalfTurn34_of_verdicts` (the class `HalfTurn34` of SYMLEAN), from the
  2,345 half-turn texts only.
- **Fivefold:** `rowC4` (any rotation of order 5, at least 32 points) from one text. This text is not the one of row C4: it comes
  from the angular encoder of this record (`five35`, `6ebec820…`); row C4 rests on `twin-base 5 7 7` (`326758c6…`).

`ThmA.Verdicts 1` is the conjunction of `TextUnsat` statements over the lists of the theorem: "every formula that
`EncB.parseDimacs` reads from this text is unsatisfiable" (`controls/AuditRows.lean` prints the definitions).

Sharp: 32-point sets with a half-turn and with a reflection exist (C7, Lean-checked).

## 2. What the proof uses

1. **The reduction** (`SymAll/ReductionThreeClasses.lean`, a verbatim copy of `SYMLEAN/mirror`): Theorem A from the classes
   `HalfTurn34`, `Threefold33` and `Fivefold35`. The mirror classes are proved there without SAT input, from Baek's theorem.
2. **Half-turn** (`Ang`, `GeoAng`, `GeoHT`): the 34 points sorted by angle about the centre; the signs of the brackets
   `[p q] = det(P_p, P_q)` are constants of the formula, the triples' orientations, chains and hull edges are variables.
   `GeoAng.Exists` proves that a counterexample has such a labelling, `GeoAng.SemOf`/`SemOf2` that every clause is true in it.
   `Ang.Compose` and `Ang.Checks` reduce to 2,345 cases: the outer layer (top cover), the second layer (8 covers, 8 × 287
   canonical pieces) and 40 hexagonal hulls; the finite checks are kernel evaluations.
3. **Threefold and fivefold** (`Tri`, `GeoTri`): the same encoder with unknown bracket signs. `GeoTri.Perturb` (`PerturbM` for
   any odd order) replaces the set by one with the same orientations in which no two points are collinear with the centre, so
   no genericity hypothesis remains. 387 texts: a top cover and the 386 jobs of `triJobs 1` (nested triangles are split one layer
   further); one text for the fivefold case.
4. A text is the DIMACS file of the clause list (literals deduplicated, tautologies dropped, variables numbered in order of
   appearance, `HT/Text.lean`); `HT.satisfiable_text` proves that a model of the clauses satisfies the parsed text.

## 3. The verdicts

| campaign | texts | accepted by cake_lpr | second checker | CaDiCaL | kept proofs |
|---|---|---|---|---|---|
| half-turn (30 Nov 17:39–23:35) | 2,345 | 2,345 | 2,345 | 94.1 h | 32.14 GB zstd (122.0 GB raw) |
| threefold (30 Nov 17:00–20:01) | 387 | 387 | 387 | 5.2 h | 0.97 GB |
| fivefold (30 Nov 17:09) | 1 | 1 | 1 | 33 s | 1.1 MB |

`tools/join.py` (0 problems, `logs/join.out`) ties the lists printed by the executables to the rows of `data/`: every text has an
accepted row with the list's arguments, every row of a tag has the same text, every REJECTED (14) and UNKNOWN (12) row is followed
by an accepted row for the same text, no row is satisfiable, every accepted row has a complete second check, and no row lies
outside the lists. With `--proofs` it hashes the kept proof files: all 2,733 equal the rows (`logs/join_proofs.log`, 1 Dec). Four
negative controls (a changed verdict, a missing second check, a changed text hash, an added SAT row) are reported as problems.

- The proofs are trimmed by an untrusted tool (`lrat_trim`) before cake_lpr reads them; what is kept is what cake_lpr accepted.
- **Second check** (`tools/campaign/halfturn/second.py`): the text is printed again and its SHA-256 compared; cake_lpr's own
  reading of the text is compared with the text line by line (E3); the kept proof is decompressed and its SHA-256 compared; the
  proof with consecutive clause numbers (`lrat_renum`, untrusted) is accepted by `leanlrat` (record LEANLRAT20261125). The last 18
  half-turn pieces (proofs of 0.8 to 1.6 GB) were done on 1 Dec, after the memory guard had stopped that job on 30 Nov.
- **Incident (30 Nov, 19:36:58):** an AI reviewer deleted the temporary texts of running jobs; 14 rows say REJECTED because
  cake_lpr found no file. Each was printed again, hash-compared and accepted. The re-check kept only the verdict, so on 1 Dec cake_lpr was run once more on
  these 14 and its outputs are kept (`data/halfturn/cake14`, `tools/cake14.py`). Details: `data/halfturn/PLAN.md`, Amendment 2.
- **Exact line:** `tools/cake_outputs.py`: for all 2,733 rows the stored cake_lpr output is exactly the line `s VERIFIED UNSAT` (the campaign scripts
  only searched for it; `logs/cake_outputs.out`).
- **Timeouts:** 12 half-turn pieces reached the 3,600 s cap (10 of them while the unit's CPU quota was lowered) and were accepted
  with a cap of 14,400 s. No piece had to be split.
- **Not pre-registered:** the plans were written after the first runs had started (`data/*/PLAN.md`, with their amendments). A first
  half-turn pass (86 verdicts) with a larger chain family was stopped for speed and does not count.

## 4. Checks of 1 Dec (this record)

Links under `src/` (sources of other records) are not in `SHA256SUMS`; `logs/build.tsv` gives the SHA-256 of every source that was compiled. 1. **Build from empty:** `tools/build.py` compiled the whole import closure (144 modules: EncB, the library modules of this repository
   and this record's sources) with only the toolchain and Mathlib taken as given: 144 of 144, 350 s of CPU, peak 5.2 GB
   (`logs/build.tsv`: SHA-256 of every source and olean). The 134 modules that had been compiled on 30 Nov are byte-identical.
2. **Axioms and statements:** `controls/AuditRows.lean`, `AuditRows2.lean` (pinned with `#guard_msgs`).
3. **Kernel replay** of all 144 modules (`tools/ReplayMod.lean`, as lean4checker does): 144 accepted, no axiom declared
   (`logs/replay.out`).
4. **Executables** rebuilt from `src/` with `lake build`: byte-identical to those of the second checks (`ht34` `30036472…`, `tri33`
   `66fbd7a0…`, `five35` `eac836c2…`). All 2,733 texts were printed again with them (`tools/reprint.py`, `logs/reprint.json`).
5. **Controls** (`tools/controls.sh`, 12 of 12 as expected, `logs/controls.out`): five files that must fail (32 points instead of 33;
   the identity allowed; 32 points for the half-turn class; 30 for the threefold class; a wrong reflection of a second layer) and
   the definition controls `CtlEnc`, `CtlTri`.
6. **Real sets** (`controls/realset.py`, `logs/realset_*.out`): the signs of the 32-point centrally symmetric heptagon-free set (SYM2)
   and of a 27-point threefold one (SYMMAX) satisfy the control formulas of the same encoders; with one orbit's sign flipped they
   are unsatisfiable (5 of 5 each). So the encoders are not trivially unsatisfiable.

## 5. Trust items

- **E1** the executables print the texts of the theorem: checked by §4.4, by the reviewers' own generators, which give the same
  SHA-256, size and header for all 2,345 half-turn and 387 threefold texts (`review/halfturn_own_texts.tsv`,
  `threefold_own_texts.json`, compared in `join.py`), and by evaluating seven texts in Lean's interpreter (`review/REPORT_halfturn.md`).
- **E2** the verdicts of cake_lpr (`c14ff498…`), and the second checker's.
- **E3** cake_lpr reads a file as `EncB.parseDimacs` does: tested on all 2,733 texts, not proved.
- **E4** the Lean compiler and runtime of the executables. **E5** kernel, Mathlib `f897ebcf`, the definitions. **E6** SHA-256.

## 6. Relation to other records

- RESULTS C2 and C3 rested on other encoders: C3FINAL (116,883 SAT pieces, proofs deleted) and C2FINAL (2,385 records). They
  stay valid as earlier evidence and are not used here. The encoders, texts and proofs of this record are new.
- C4 has its own Lean check (FORMAL20261122/fivefold) from a different formula; Theorem A here uses `five35`.
- The geometric statements are older: Theorem A, the threefold and the half-turn case are the project's (WRITEUP/SYMMETRIC.md); the
  fivefold bound was reported first by B. C. Dumitru (arXiv:2512.24061).

## 7. Reviews (by AI models, not persons), 30 Nov

`review/REPORT_halfturn.md` and `review/REPORT_threefold.md`, saved as received. They found no error in the Lean statements, the
coverage or the encoders. What they asked for is done: the second checks, the re-check of the REJECTED rows, the pieces that timed
out, the saved controls, a source and binary manifest, the wording of C2 (the reviewer's bridge `ThmA/RowC2.lean` is part of this
record, with `RowC1.lean` and `RowC4.lean`). Their own checks include 57 distinct threefold
proofs re-run with cake_lpr; for the half-turn 5 random proofs and the 13 REJECTED rows known then (cake_lpr) and 40 proofs (an own
LRAT checker); 853 random symmetric 34-point sets against every clause; and both import closures rebuilt byte for byte.

## 8. Files

- `src/`: `Ang`, `GeoAng`, `GeoHT`, `HT`, `SymRed` (half-turn), `Tri`, `GeoTri` (threefold, fivefold), `SymAll`, `ThmA`; `EncB` and
  `LratS` are links to the records ENCBLEAN and LEANLRAT20261125/stream; `lakefile.toml` builds the executables.
- `tools/`: `build.py`, `controls.sh`, `replay.sh`, `ReplayMod.lean`, `reprint.py`, `join.py`; `campaign/` (scripts of the campaigns,
  `lrat_trim.cpp`, `lrat_renum.cpp`). `data/`: lists, result rows, second checks, plans. `logs/`, `controls/`, `review/`.
- Not copied: oleans, executables, the proofs (`formalize-20261122/{halfturn,threefold}/run/proofs`, also in the Drive archive of
  CLEANUP20261130) and the texts (printed by the executables).

## 9. What remains

- E3 is tested, not proved. No person has reviewed anything here.
- The second checker runs outside the kernel (native code of verified Lean definitions).

## 10. Reproduce

```bash
R=archive/es7-2026-10-19/results/THMA20261201; O=/tmp/thma-olean          # from the repository root
python3 $R/tools/build.py $O ThmA.Main ThmA.RowC1 ThmA.RowC2 ThmA.RowC4 GeoAng.HalfSym GeoTri.SymLink -j 4   # about 2 minutes
$R/tools/controls.sh $O /tmp/thma-ctl
python3 $R/tools/join.py                                                  # data only
cp -aL $R/src /tmp/thma-exe && (cd /tmp/thma-exe && lake build ht34 tri33 five35)
python3 $R/tools/reprint.py /tmp/thma-exe/.lake/build/bin /tmp/reprint.json -j 8
# one verdict again: print, solve, check
/tmp/thma-exe/.lake/build/bin/ht34 hex 3 /tmp/x.cnf && cadical --lrat=true --binary=false /tmp/x.cnf /tmp/x.lrat; cake_lpr /tmp/x.cnf /tmp/x.lrat
```
