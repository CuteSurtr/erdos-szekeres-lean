# Archived refutations, checked again on the full formulas (1 December 2026, KST)

**Result.** 92 of 92 archived SAT refutations are **CERTIFIED** again on the full formula: cake_lpr printed the exact line
`s VERIFIED UNSAT` on the complete formula, whose SHA-256 equals the recorded one, with an LRAT proof made from the stored
certificate. 90 rows were checked by the run of this record. The two mirror-heptagon rows were checked on the full formula by the
independent check of 1 December 2026 (below and section 10); the run of this record accepted only their cores. The complete traces had
been accepted by cake_lpr when they were made, except `L2`, for which no earlier cake_lpr check is recorded (SYM5, REPLAY and
WRITEUP/CERTIFICATES.md name none; absence is not proved). The archive later kept compact certificates or a lossless encoding instead,
and the only formal receipt of these was a Lean check with native evaluation (`Lean.ofReduceBool`, `Lean.trustCompiler`), which is not
called Lean-checked; the archive also keeps lrat-trim and drat-trim checks of the compact proofs and lrat-check replays (23 November) of
the complete traces. `verdicts.tsv` has one row per refutation.

**42 of the 92 rows are superseded or already public: they are a re-check log, not results.** 39 are superseded (10 by RESULTS rows
C4, C5, C6, D2 and D3; the 29 rows of case B of rung 36 by ETV7SAT20261113 section 6.2), and 3 are already public (the two
threefold-hexagon formulas and the scout piece). They are kept, marked `re-check only` in column `role_in_this_record` of
`verdicts.tsv` and in the table below, and are not to be published again as results. Only the 50 case-A leaves of rung 36 are new to
the main branch.

**Labels.** CERTIFIED is a statement about a formula in conjunctive normal form (unsatisfiable), nothing more: cake_lpr accepted an LRAT
proof on the complete formula. The checker is one binary, the macOS arm64 cake_lpr build `2fee767a…` (full hash in section 2), for the
run of this record and for the independent check alike. The public record RECERT20261125 says that this build was never reproduced from
source, and FORMAL20261122/sevenfold says that its verdicts were "never CERTIFIED" in the wording of the Linux records. CERTIFIED here
means: accepted by that build. Linux re-certifications (RECERT20261125) exist only for `c4_n32L_cuts`, `c5_n35L` and `B_m7K8t10`; the
uncut case-B formula `c36_tle22` is certified on Linux with another proof (ETV7SAT20261113 section 6.2). CORE ONLY, the label of the two
mirror-heptagon rows after the run of this record, is weaker and is not counted as CERTIFIED: cake_lpr accepted the core formula, and
that its clauses are clauses of the complete formula (SHA-256 = record) was checked by a script, not by a verified program. The step
from a formula to points in the plane is in each case a written argument of an earlier record (section 3). It is not refereed, it is
not machine-checked here, and nothing of this record has been reviewed by a person. Nothing here is Lean-checked: no Lean was compiled
and no axiom audit was run, neither by the run of this record nor by the independent check. No statement about ES(7), ES(8) or M(5; 7)
becomes better by this record.

| family | formulas | checked here | role here; status in the public main branch (commit c397989e9) |
|---|---|---|---|
| threefold, hexagon (15 points; 16 points with centre) | 2 | 2 of 2 | **re-check only**: already public (SYMMAX section k = 6, WRITEUP/CERTIFICATES.md); no RESULTS row |
| fourfold, heptagon, six cuts | 1 | 1 of 1 | **re-check only**: superseded by RESULTS row C5 |
| fivefold, heptagon (three proofs, two formulas) | 2 | 3 of 3 | **re-check only**: superseded by RESULTS row C4; the angle form `c5_n35` had proofs only in this archive |
| mirror, heptagon (33 and 34 points) | 2 | 2 of 2, by the independent check (the run of this record: cores only) | **re-check only**: superseded by RESULTS row C6, Lean-checked without SAT |
| mirror, octagon (two encodings of the 23-point formula) | 2 | 2 of 2 | **re-check only**: superseded by RESULTS row D3, Lean-checked without SAT |
| sevenfold, octagon (encoders A and B) | 2 | 2 of 2 | **re-check only**: superseded by RESULTS row D2; encoder A still has verdicts of only one checker build (C7UPPER, C6C7REVIEW and this record all used cake_lpr `2fee767a…`) |
| rung 36 of the M(5; 7) owner model, case A leaves | 50 | 50 of 50 | **new**: not in the main branch (record on branch es-mac-2026-11-21); case A is **open** |
| rung 36, case B (28 leaves and the uncut formula) | 29 | 29 of 29 | **re-check only**: superseded; ETV7SAT20261113 section 6.2 certifies the uncut case B with another proof |
| one threefold heptagon piece (scout run of 1 November) | 1 | 1 of 1 | **re-check only**: already public, verdict in C3W7/Q16/out.jsonl; its proof was not kept there |

**Mirror heptagon: the full formulas were checked by the independent check of 1 December 2026, not by the run of this record.** The
run of this record accepted only the cores of `es7-symmetry/mirror33/m33_def` (`m_t16k7a1`, 14,080,656 clauses) and
`es7-symmetry/mirror34/mr34_def` (`m_t17k7`, 16,642,456 clauses), column `core_only_check`; it did not get the memory for the full checks
in time. The independent check accepted both full formulas with the same cake_lpr build, exact line `s VERIFIED UNSAT`:
- `m_t16k7a1` `e45464edd52e06a31de4bbb664f444789540bad19039989679d76f7173739d02` with the LRAT file
  `9e854e842155e1d78ca30ad86bcc7ede3a1cb5e9e97585967367064ffd1b9892` (674,538,706 bytes, lrat-trim of the stored trace; the same
  SHA-256 as the trimmed proof of the run of this record), heap 7000 MB, stack 1600 MB, 34 s, 8.3 GB resident;
- `m_t17k7` `b175eac0e7c000f533506ea6931774f4969a0e0415011ba0c4fb47e7f09a6c5b` with the LRAT file
  `7933eabe598fb70c431f3a7b184aaab85da25d6dd230dd58dbf6cacb1b183ccb` (265,020,332 bytes, the stored core renumbered by the check's own
  program; 618,387 steps, 617 merged copies), heap 8200 MB, stack 1800 MB, 32 s, 8.6 GB resident.

At heap 7000 MB the check of `m_t16k7a1` first stopped with stack 600 MB (`CakeML stack space exhausted.`) and passed with stack
1600 MB: the stack, not the heap, was the limit. 4 of 4 controls on the two full pairs were refused. The log lines are copied, without
directory names, to `logs/mirror_heptagon_full.log`. Both rows stay superseded by RESULTS row C6.

## 1. What is claimed and what is not

Claimed: for every row (all 92 have verdict CERTIFIED), the formula with the stated SHA-256 is unsatisfiable according to the cake_lpr
build `2fee767a…` on the files whose SHA-256 values are in the row; column `full_check_by` says which run made the check (the independent
check for the two mirror-heptagon rows). The formulas of 92 of the 92 rows (91 distinct formulas; `L1` and `L2` are two proofs of one)
were also rebuilt from the generators of the public repository, byte for byte (column `cnf_rebuilt_from_public_generator`).

Not claimed:
- no new bound, no novelty, no priority; 42 rows repeat a check that is already public or superseded (columns `role_in_this_record` and
  `status_in_public_main`) and are not to be published again as results;
- M(5; 7) <= 35 is **not** established: 65/256 of case A of rung 36 is uncovered (34 open cubes, `data/open_cubes_A.tsv`);
- nothing about the 204 threefold pieces, the sixfold cubes and the half-turn formulas of the same archive, which are handled elsewhere;
- the Lean receipts are not repeated here, and none of these refutations is Lean-checked; column `lean_receipt_axioms` is copied from
  the stored receipt files.

## 2. How each row was checked

1. The complete formula was restored with the reader of the archive (the function behind its documented `--check` command); for a cube the
   base formula was followed by the unit clauses of the row. SHA-256 compared with the record.
2. The stored certificate was read and hashed. Columns `stored_object_sha256` and `stored_object_bytes` give the object as the archive
   holds it. Three forms occur:
   - *LRAT core*: numbers of selected clauses and an LRAT proof of the selected formula (checked by lrat-trim by the same command);
   - *binary DRAT core*: the same with a DRAT proof; drat-trim made an LRAT proof from it, equal to the one of the record;
   - *complete LRAT trace* (5 rows): the historical trace, kept in a lossless encoding, restored with the archive's own reader (SHA-256
     equal to the record, column `raw_lrat_sha256_of_record`) and trimmed with lrat-trim. For `L2`, `m33_def` and
     `A_o44o39h26o21o15h33` the first version of this table named an intermediate container that the archive no longer holds. The
     independent check found this; these three rows now give the XZ re-encodings that the archive holds (`47e32b09…`, 199,554,292 bytes;
     `06614f53…`, 532,713,728 bytes; `6786abd8…`, 99,644,444 bytes). The independent check found the other 89 stored objects with
     exactly the recorded SHA-256 and size.
3. Core proofs were renumbered to the complete formula (`tools/lrat_remap.c`; for `mr34_def` the independent check used its own program).
   A core clause that repeats a literal first gets a copy without the repetition, because the checker does not merge equal literals.
   Renumbering is not trusted: a wrong one can only be rejected.
4. cake_lpr (heap and time in the row) checked the LRAT file against the complete formula. Only the exact line counts; the exit code and
   every other message are ignored. For the two mirror-heptagon rows this step was made by the independent check (column `full_check_by`).
5. Core-only checks (column `core_only_check`: 31 rows, and the two mirror-heptagon rows of the run of this record): the selected clauses
   were taken from the restored full formula at the recorded positions (the resulting file has the recorded SHA-256). For a complete
   trace the core was matched clause by clause, in order, with the core that lrat-trim wrote (`L2`, `P1`), or taken at the positions of
   the clauses that the trimmed proof cites (`m33_def`, and `tools/recheck.py --core-only` with a `.lrat` certificate). cake_lpr then
   checked the core formula with the stored proof (for a complete trace: the trimmed proof, renumbered to the core).

Programs (SHA-256): CaDiCaL 3.0.1 `e12ecc8ce8a489394a2b7411e3fa264f037e4ceb2e615bab534158e19d04ac01` (wrote the historical traces),
cake_lpr `2fee767af4478ed817f8bdf6feea5866e5e59f1f67c2a4477e98ee961612881d` (the only checker, see Labels), lrat-trim
`fcb4fef7d7572ee3e1e9907efc3c471919845f0718637f59cc8d556534cb3b5a`, drat-trim `f58f63b0f76945d4c4c9ff6e87afaf870f579e67c0f7cca589492df8fc7ebd47`.
All are macOS arm64 builds. The renumbered core proofs contain no RAT step (column `rat_hints` is 0): every step is reverse unit propagation.

## 3. What the formulas say and which written argument they rest on

Paths are those of the public repository below `archive/es7-2026-10-19/results`.

- **Threefold, hexagon.** `c3_n15k6`: no 15 points in general position, invariant under a rotation of order 3, centre not in the set,
  without a convex hexagon. `c3_n16k6c`: the same for 16 points with the centre. Encoder `SYM5/symcnf.py`; argument: SYM5/README.md sections 1 and 2.
- **Fourfold, heptagon.** `c4_n32L_cuts`: no 32 points in general position, invariant under a rotation of order 4, without a convex
  heptagon. Layer normal form (`SYM5/symcnf_layers.py`) and six cuts, each with an exact rational certificate (C4CUT/README.md).
- **Fivefold, heptagon.** `c5_n35` (angle normal form) and `c5_n35L` (layer normal form): no 35 points in general position, invariant
  under a rotation of order 5, centre not in the set, without a convex heptagon. SYM5/README.md; the layer lemma is Lean-checked (RESULTS D5).
- **Mirror, heptagon.** `m_t16k7a1`: 33 points with one axis point; `m_t17k7`: 34 points with none. SYMZ/README.md section 1.
- **Mirror, octagon.** `r23` and `es_n23_K8`: no 23 points with distinct x-coordinates in general position, no 4-cap and no convex octagon.
  Two separately written encoders; ES8SYM/README.md section 4.
- **Sevenfold, octagon.** `m7K8t10_H1` (encoder A, with the unit H(1)) and `B_m7K8t10` (encoder B): no ten nested regular heptagons about one
  centre in general position without a convex octagon. C7UPPER/README.md and the docstring of `gen.py`.
- **Rung 36.** M(5; 7) is the largest size of a planar point set in general position with distinct x-coordinates, with no 5-cap and no
  convex heptagon. The formulas are the owner model of ETV7SAT20261113 (sections 2 and 6.2) without signotope clauses (`--nosig`):
  exactly 36 occupied states, no 5-cap, no convex heptagon, and rows that bound the number of occupied states of a family. The lemma
  rows S1 <= 25 and S2 <= 25 rest on the (5,6) theorem, B1 <= 16 and B2 <= 16 on Baek's theorem for n = 7 (ETV7SAT20261113 sections
  2.3 and 5.1). Case A has S1 <= 25, S2 <= 25, B1 <= 16 and the case row B2 <= 13 (at most 13 points end a 6-cup); case B has
  S2 <= 25, B1 <= 16, B2 <= 16 and the case row S1 <= 22 (at most 22 points end no 6-cup). A row of `verdicts.tsv` is the case formula
  with unit clauses on the occupancy variables (`units`; occ[s] is variable 32759 + s). Without signotope clauses the written argument
  applies also to 2-colourings of the triples of an ordered set (5-cap paths, weak heptagons), so a certified leaf covers these
  colourings as well. What a certified leaf says about points rests on that written model.
- **Threefold piece.** The 33-point threefold base formula of C3PIECES and the 186 unit clauses of the piece
  `0s0_3__1s0-2s0-4s0-5s0-6s0-7s0-8s0-9s0-10s0`; it is one of the 116,883 pieces of row C2 (C3FINAL, C3-S).

## 4. Rung 36: coverage of the certified leaves

`tools/coverage36.py` (exact, standard library), output in `logs/coverage36.out`:

```
case A: 50 certified leaves, pairwise disjoint, split variables [32774, 32780, 32785, 32786, 32792, 32796, 32798, 32803] (states [15, 21, 26, 27, 33, 37, 39, 44]), covered 191/256 = 191/256
case A: the 34 open cubes and the certified leaves partition all 256 sign patterns of 8 variables: 191 covered, 65 open = 65/256
case B: 28 certified leaves, pairwise disjoint, split variables [32775, 32781, 32787, 32790, 32793, 32795] (states [16, 22, 28, 31, 34, 36]), covered 45/64 = 45/64
case B: the uncut case formula 08b8ea9c9c588aa2...: CERTIFIED (covers the whole case by itself)
```

Case A stays open. Case B is CERTIFIED here by the uncut formula `c36_tle22` with the proof of this archive; its 28 leaves alone cover 45/64 and are redundant. ETV7SAT20261113 section 6.2 certifies the same formula with another proof.

The 78 leaves agree with the records M57R36N20261121 and M57R36E20261121 on branch es-mac-2026-11-21 in CNF hash, raw proof hash and
unit clauses, the uncut case formula agrees with that branch's record of it, and the 34 open cubes are the open list of that branch;
the independent check confirmed this. The leaves are not in the main branch, but the numbers 34 open cubes and 65/256 are already quoted
there (STATUS20261121_1930/README.md).

## 5. Negative controls

`controls.tsv`: 59 changed inputs from 15 representatives, 59 refused, none accepted; the 5 unchanged `base` pairs were accepted. The
changes are of two kinds:
- changed formula, same proof: C1 weakens a clause that the proof cites by one literal of a new variable; C4 negates a literal of a cited
  clause; C6 negates the first literal of the highest clause that the proof cites;
- changed proof, same formula: C2 removes the empty clause from the proof; C3 removes a derived clause that the last step cites.

In the two rung-36 C6 rows the highest cited clause is a unit clause of the cube, so the changed formula is the sibling leaf
(`A_o44o39o26o21o15h33`, `B_h34h31h16h28o22`), itself CERTIFIED unsatisfiable in `verdicts.tsv`. These two rows show that the proof is
bound to its unit clause, not that a weakened formula is refused; C1 covers weakening. The unchanged pair of the same run is the positive
control (its own row in `verdicts.tsv`, or a `base` line). For the mirror heptagons the run of this record had controls on the
`mr34_def` core pair only; the independent check refused 4 of 4 changed inputs on the two full pairs (`logs/mirror_heptagon_full.log`).

## 6. Older small proofs outside that archive (not counted above)

These proofs of 11 and 14 October come from an earlier working directory and are not among the 821 receipts; they are a by-product and can be left out.
`extras.tsv`: 43 of 43 proofs of 11 and 14 October were checked in the same way on formulas rebuilt with the public generators.

- `w7` (33 formulas): `data/w7.sig` is a signotope on 32 elements with no convex 7-subset (brute force over all 3,365,856 subsets: 0 convex,
  0 violated axioms). Its origin is not recorded beyond the working directory of 11 October from which it was taken; nothing here
  depends on how it was obtained. If a signotope on 33 elements without a convex heptagon became this one by deleting its element p, the
  formula for position p would be satisfiable (written argument in the header of the public generator). All 33 formulas are CERTIFIED
  unsatisfiable, with the October proofs and again with fresh ones (`logs/extras_w7.log`). No statement about points in the plane is made
  from this.
- `sym14` (nine formulas): calibration runs of the symmetric encoder. `n16k6m3c` is the formula `c3_n16k6c` of `verdicts.tsv` again (same
  SHA-256) with a second proof. In `n8k5m8`, `n9k5m9`, `n18k6m6`, `n18k6m9`, `n33k7m11` and `n33k7m11_nocenter` one orbit alone is
  already a convex polygon with enough vertices, so these are checks of the encoder only; `n9k5m3` and `n18k6m3` are cases of the known
  values ES(5) = 9 and ES(6) = 17.
- `n17`: the 17-point hexagon formula of the same signotope encoder with the hull and mirror normal form; a known theorem.

## 7. Files

- `verdicts.tsv`: one row per refutation; the last two columns were added after the independent check: `full_check_by` (which run made
  the full-formula check) and `role_in_this_record` (`re-check only (superseded)`, `re-check only (already public)` or
  `new to the main branch`). `extras.tsv`: section 6; `controls.tsv`: the negative controls; `data/formulas.tsv`: the distinct formulas, what they say
  and where the written argument is; `data/receipts.jsonl`: sizes, hashes, checker output and times for the 90 rows checked by the run of
  this record (none for the two mirror-heptagon rows, whose full check is in `logs/mirror_heptagon_full.log`); `data/open_cubes_A.tsv`:
  the 34 open cubes of case A; `data/scout_units.txt`: the 186 unit clauses of the scout piece; `data/w7.sig`: section 6.
- `tools/recheck.py`: checks one certificate on the full formula; `tools/lrat_remap.c` and `tools/lrat_select.c`: the renumbering to the
  full and to the selected formula; `tools/lrat_used.c`: the clauses of the full formula that a trimmed proof cites (needed by
  `recheck.py --core-only` with a `.lrat` certificate); `tools/rebuild_formulas.py`: rebuilds the formulas with the public generators;
  `tools/coverage36.py`: the coverage count; `tools/extras_w7.py`: section 6.
- `certificates/`: the two threefold-hexagon certificates (175 KB). The other certificates (about 4.9 GB) are not in this folder;
  `verdicts.tsv` gives the SHA-256 and the size of each stored object as the archive holds it (three complete-trace rows corrected
  after the independent check, section 2).
- `logs/`: output of the rebuild, coverage and section 6 scripts, and the copied log lines of the independent check's full
  mirror-heptagon run (`mirror_heptagon_full.log`). `SHA256SUMS` lists every file here.

## 8. Rebuild and check again

```
shasum -a 256 -c SHA256SUMS
cc -O2 -o lrat_remap tools/lrat_remap.c; cc -O2 -o lrat_select tools/lrat_select.c; cc -O2 -o lrat_used tools/lrat_used.c
#   (on macOS the cc lines may need SDKROOT set to an installed SDK)
# formulas, from a checkout of the public repository (needs up to 3 GB of memory and about 1 GB of disk)
python3 -B tools/rebuild_formulas.py CHECKOUT/archive/es7-2026-10-19/results OUT            # all groups, every hash compared with verdicts.tsv
python3 -B tools/rebuild_formulas.py CHECKOUT/archive/es7-2026-10-19/results OUT rung36 --keep   # keeps OUT/c36_rle13.cnf and OUT/c36_tle22.cnf
# the two small certificates of this folder (a few seconds)
python3 -B tools/rebuild_formulas.py CHECKOUT/archive/es7-2026-10-19/results OUT c3hex --keep
python3 -B tools/recheck.py --cnf OUT/c3_n15k6.cnf --sha256 fc089011c5934f6bf63c581b5630712c83fc344e248325c10f71c62e9e99c811 \
   --cert certificates/c3_n15k6.zip --cake cake_lpr --drat-trim drat-trim --remap ./lrat_remap --heap 400 --stack 200
python3 -B tools/recheck.py --cnf OUT/c3_n16k6c.cnf --sha256 15766b1e6e44f9b8f4dcf222ce8440b454d635521dfa0eda7b4759a92836690e \
   --cert certificates/c3_n16k6c.zip --cake cake_lpr --drat-trim drat-trim --remap ./lrat_remap --heap 400 --stack 200
# one refutation with another stored certificate (3.6 GB of memory); OBJECT.zip is a stored LRAT or binary DRAT core (87 rows)
python3 -B tools/recheck.py --cnf OUT/c36_rle13.cnf --units "UNITS OF THE ROW" --sha256 CNF_SHA256_OF_THE_ROW --cert OBJECT.zip \
   --cake cake_lpr --drat-trim drat-trim --lrat-trim lrat-trim --remap ./lrat_remap
# The five complete traces are kept in an encoding that needs the archive's own decoder (not published): decode first, compare the
# SHA-256 with raw_lrat_sha256_of_record, then pass the .lrat file as --cert with --lrat-trim lrat-trim (with --core-only also
# --select ./lrat_select --used ./lrat_used). The two mirror-heptagon formulas need about 8.6 GB: --heap 7000 --stack 1600 for m_t16k7a1,
# --heap 8200 --stack 1800 for m_t17k7. The LRAT hash of the mr34_def row comes from the independent check's own renumbering program;
# tools/lrat_remap.c may give a different file.
# or without the stored certificate: solve again (seconds to 100 minutes). The threefold piece was solved with --sat and L2 with --unsat
# (SYM5/README.md), so the default command below does not give their recorded trace hashes. With the CaDiCaL build named above the
# recorded trace hash came out again here for the two threefold-hexagon formulas; for the other traces this is only what the archive's
# own records report.
cadical -q --lrat --binary=false LEAF.cnf LEAF.lrat ; shasum -a 256 LEAF.lrat      # compare with raw_lrat_sha256_of_record
python3 -B tools/recheck.py --cnf LEAF.cnf --sha256 CNF_SHA256_OF_THE_ROW --cert LEAF.lrat --lrat-trim lrat-trim --cake cake_lpr
python3 -B tools/coverage36.py
# the 33 formulas of section 6 (about a minute, 0.6 GB)
python3 -B tools/extras_w7.py CHECKOUT/archive/es7-2026-10-19/tools/trackB cadical cake_lpr
```

## 9. What remains

- 34 cubes (65/256) of case A of rung 36.
- The geometry of every row: written arguments, not machine-checked here.
- One solver build (CaDiCaL 3.0.1) and one checker build (the macOS arm64 cake_lpr `2fee767a…`, also used by the independent check) were
  used here; the Lean receipts with native evaluation are a second checker for the same stored cores, not for the geometry.

## 10. Independent check (1 December 2026, 09:05 to 10:10 KST)

An independent check of this record was made on 1 December 2026; it is not a review by a person. It reproduced all 90 rows of the run
of this record: formulas built with its own driver from the generators at c397989e9 (SHA-256 = record), stored objects read directly,
the 86 stored cores renumbered with its own program, the exact line `s VERIFIED UNSAT` 90 of 90 times, and the checked LRAT file with the
SHA-256 of the table 90 of 90 times. It accepted the two mirror-heptagon full formulas (top of this file), recounted the rung-36 coverage
(case A 191/256 with the 34 open cubes as the rest, case B leaves 45/64), rebuilt the formulas of all 92 rows byte for byte, tested the
encoders against real configurations with no mismatch (the step from formula to geometry remains a written argument), reproduced 10 rows
of `controls.tsv` by hash, and refused 83 of 83 changed inputs of its own. Its limit: it used the same cake_lpr build, the same drat-trim
and lrat-trim and the same stored proofs; only formula construction, renumbering, core extraction and controls were its own. It found one
data error (the stored objects of three complete traces, corrected in section 2) and wording errors, which are corrected in this version.
