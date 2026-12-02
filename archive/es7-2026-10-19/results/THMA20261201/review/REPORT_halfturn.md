# Hand-back of the half-turn reviewer (an AI model, not a person), 30 Nov 2026, saved by the main session

HALF-TURN REVIEW, SUMMARY (the reviewer is an AI model, not a person). NOTE: the harness refused writing the final REPORT.md ("Subagents should return findings as text, not write report files"), and I did not bypass it through the shell. /home/jay/research/data/review-20261130/halfturn/REPORT.md is only my 19:18 stub ("in progress", stale): overwrite it with the full text below. All scripts and outputs are in .../halfturn/work/.
1. Statement, definitions, axioms, oleans: CONFIRMED. Verbatim copy (SHA 6d5ec90a4215…); both HalfTurn34 equal the spelled-out statement by rfl; axioms propext, Classical.choice, Quot.sound only; my rebuild from source: 116/116 oleans byte-identical; kernel replay 116/116.
2. Coverage: CONFIRMED. 2,345 texts; list.txt equals my list line by line, order.txt is a permutation; canonSecond/canonHex/hullShapes/secondLayers kernel-checked equal to my Python lists; canon_shift and canon_refl hold.
3. Encoder semantics: CONFIRMED within the tests (no bug found). My generator: byte-identical texts, 314/314 recorded rows, 0 mismatch. 853 random 34-point sets: every violated clause has an exactly checked convex 7-gon or 8-gon. The 32-point heptagon-free set satisfies all 676,190 clauses of the base32 text.
4. Results: CONFIRMED for the 5 random lines (seed 20261130). Also 13/13 rows logged REJECTED, and 40 proofs accepted by my own LRAT checker.
5. Label "Lean-checked modulo N CERTIFIED verdicts": NOT CONFIRMED yet (301 of 2,345 at 20:23:09).
TO ACT ON (P1, P2, P4 first):
P1. 13 first-run REJECTED rows: the texts /dev/shm/htv_* vanished mid-run (19:36:58 per tools/recheck.py). Reproduce: `grep REJECTED run/results.jsonl`; `cat run/logs/piece_8_2-14.cake.out`. I verified all 13 (accepted). 3 of them (piece_7_8-14, 8_4-12, 5_7-15) had no accepted row at 20:23. Every job in flight at that moment will log REJECTED, so 13 is not final. I did not identify who deleted the files; none of my scripts touched /dev/shm. Acceptance item 1 ("0 rejected") needs an amendment. job.sh hashes the text at print time, but cake_lpr reads it up to an hour later from a fixed shared path, so a REPLACED file would go unnoticed: re-hash before and after cake_lpr.
P2. 5 UNKNOWN at the 3,600 s cap: piece_8_1-7, 7_1-10, 6_7-15, 8_1-11, 8_2-9. PLAN says split in Lean; tools/run2.sh (20:07) re-runs them at 14,400 s with no amendment. A split changes HalfVerdicts and the count: redo sections 1-3 for the changed parts.
P3. Campaign incomplete. P4. No unit runs the half-turn second checks (check2.jsonl has 1 line, `top`; esr-vfy-second3 reads the threefold list). My table own_sha_table.tsv already covers all 2,345 texts for item 2.
P5. I found no log of a SAT run of the 32-point control (my explicit model replaces it). P6. PLAN dates contradict the files. P7. ht34_final (30036472…), recheck.py, run2.sh and a source manifest are in no hash list. P8. No trust list E1-E4 or record for this row. P9. RESULTS C3 lacks "in general position" and still describes the C2FINAL route.
NOT CHECKED: Lean, Mathlib, cake_lpr and CaDiCaL are trusted; LratS/ht34check sources (only run); 2,044 texts without a verdict; about 250 accepted verdicts beyond hashes and logs; satisfiability of the UNKNOWN pieces; a solver run of the 32-point control; native recompilation of the printer.

=== FULL REPORT TEXT (for REPORT.md) ===
Times are KST, 30 Nov 2026. Snapshots: 19:18 (204 rows), 20:07 (284), 20:23:09 (314 rows, 304 tags, 301 accepted, 0 SAT, no run/STOP). Confirmations hold for the sources and texts of this evening.

1. STATEMENT (CONFIRMED)
- SymRed/SymmetricReduction.lean vs SYMLEAN: `cmp` identical, SHA 6d5ec90a4215…, equal to the git blob.
- work/Audit.lean, run on the project oleans and on my own rebuild (identical output): symHalfTurn34_of_verdicts : HalfVerdicts → SymReduction.HalfTurn34.
- Ang.Geo.HalfTurn34 = SymReduction.HalfTurn34 = the spelled-out statement, by rfl: Finset (Fin 2 → ℝ), no three collinear, 34 points, c ∉ S, ![2c₀−p₀, 2c₁−p₁] ∈ S for p ∈ S; ∃ t ⊆ S, |t| = 7, ConvexIndependent ℝ.
- Ang.Geo.HalfTurn34 uses HT.Geo.halfTurn and HT.Geo.Invariant, textually the same definitions. GeneralPosition, HasConvexNGon, ConvexPosition, Collinear, convexHull: no surprise. HalfVerdicts, TextUnsat, DimacsSat printed from the environment: as read in the sources.
- Import closure of 117 modules copied (manifest work/rebuild/src.sha256 = ac49b36af3f9…) and compiled by me on the toolchain and Mathlib oleans only. 116 of 116 oleans byte-identical (PrintMain has no project olean). All logs/build.log source hashes match the current sources.
- The 117 sources contain no sorry, axiom, native_decide, implemented_by, unsafe, elab, run_cmd or skipKernelTC.
- Kernel replay (Lean.Environment.replay, per module, ReplayMod.lean, replay_mod.log): 116/116 accepted, no axiom declared. An earlier all-in-one replay panicked on duplicate private auxiliary names (Lean's AsyncConsts bookkeeping); the 116/116 is from the per-module run.

2. COVERAGE (CONFIRMED)
- work/cov.py, own code: 136 hull shapes; 8 × 560 second layers; canonSecond 287 for each a (14 fixed layers, (560+14)/2); canonHex 40; 1 + 8 + 2,296 + 40 = 2,345.
- list.txt equals my list in order. order.txt is a repetition-free permutation (49 + 448 two-line + 1,848 three-line). 2,345 distinct job tags. `list` of ht34 and ht34_final equals list.txt; ht34_v1 too.
- work/Lists.lean (decide +kernel): rng 1 9 = [1..8], canonSecond a, canonHex, hullShapes, secondLayers a equal my lists.
- First principles: each of the 136 shapes has exactly one canonical shift with edges mapping to edges; x ↦ a−x maps second layers and their edges correctly; L or its mirror is canonical for all 8 × 560; layerEdges = polygon edges up to the half-turn.

3. ENCODER (CONFIRMED within tests)
- work/gen.py is my generator. I had read the Lean encoder first, so it is not blind; own data structures and orbit/sign code; the same enumeration order on purpose.
- Byte-identical texts: 314/314 recorded rows (SHA-256, header, size); 119 ht34_final prints (9 cover/top + 110 random); 7 texts evaluated by the Lean interpreter from the theorem's terms on my rebuilt oleans (top, cover 3, hex 3, hex 39, pieces 1/0, 5/48, 8/286). hex 3 = ca6144ce…. Table of all 2,345 SHAs: own_sha_table.tsv (476316505d72…).
- codesOf tables printed by Lean for those 7 texts decode to my variable names number by number.
- Semantic test, exact integers, chain variables by enumeration rather than from the clauses: 853 sets, 0 bugs. 447 sets in semrun/semnear (uniform, ring, layered with 2/3-line hulls, and 137 heptagon-poor sets = the 32-point set + one pair) with about 11.6 million violated clauses, all in win-last, comb, sym or cyc-closing, each with an exactly checked polygon. 406 sets in semcov. gp, acyc, window extension, ends, cyc start and extension were never violated.
- top (406 sets): exactly one notLayer clause fails, the actual hull. cover (155 sets, all a = 1..8): exactly the actual second layer, or none if it has ≥ 4 lines. Units of 5,320 wrong second layers never all held. No set satisfied the whole base (minimum 1 violated clause), as the theorem predicts.
- Constants and orbit literals checked directly on 60 sets: 114,240 constant triples and 244,800 orbit literals, 0 wrong.
- 32-point positive control: SYM2/sym7_32points.txt (exact largest convex polygon 6) satisfies all 676,190 clauses of the htctl base32 text (my generator gives the same bytes, SHA cbf8d5d0…) and all 205,296 clauses of the h = 4 family. base32 uses the larger baseCl (safe direction).
- Power (24-set pool): 29–73 % of single-literal flips/drops per family are noticed.
- E3: cake_lpr with one argument returned exactly my clause list, in order, for 5 texts.

4. RESULTS (sample CONFIRMED)
- Seed 20261130, snapshot rows 194, 35, 149, 14, 85 = piece_4_7-13, hex_0-1-9, piece_1_7-10, hex_0-2-5, piece_7_8-9. All five: text, zst and LRAT SHA and size equal; exact line `s VERIFIED UNSAT` with heap 1200 (including the 321 MB one). Two proofs against a different text: rejected.
- Snapshot 20:23:09: text SHA = mine 314/314; proof file SHA 314/314; CaDiCaL 2.1.3 in every log; every accepted first-run row has a cake_lpr log of exactly that one line. The one extra done marker (piece_1_2-14) was a snapshot race: its accepted row is dated 20:23:15.
- All 13 REJECTED rows re-run by me with ht34_final and cake_lpr (heap 1200): text and proof SHA equal, 13/13 accepted.
- Own LRAT (RUP) checker mylrat.py with clauses from my generator: 40 distinct proofs accepted (top, 8 covers, 5 hexagons, 26 pieces, including the 142, 239 and 321 MB ones), none rejected.
- bin/ht34check (not in PLAN): top, cover 4, hex 14, piece 4 45 accepted. Wrong text, truncated, empty and 3 real corruptions rejected. (My first corruption attempt changed nothing: line 20000 is a deletion line; `cmp` identical.)

5. PROBLEMS AND GAPS
P1. REJECTED rows: piece_8_2-14, 4_5-12, 6_1-5, 4_1-15, 6_2-7, 4_1-10, 8_3-12, 4_6-12, 5_2-9, 6_2-10 (recheck rows 20:04–20:06), then 7_8-14, 8_4-12, 5_7-15. The recheck's cake_lpr output survives only in the verdict field; logs/<tag>.cake.out still holds the failure.
P2. UNKNOWN pieces versus PLAN, see the summary. P3. 301 of 2,345 at 20:23:09. P4. Acceptance items 2 and 3 not run for the half-turn list.
P5. Acceptance item 4: no solver log of the 32-point control found.
P6. Dates: PLAN header "16:50", amendment "about 16:31", but run_v1/list.txt 16:38:21, first result 16:38:23, systemd start 16:39:02. Amendment 1 is stamped 17:43, but PLAN.md was last modified 17:39:54 and the second pass started 17:39:54. Reword "pre-registered".
P7. The Statement cites 995870f9 (now ht34_v1). The campaign printer 60b11837 predates the 17:41:20 edit of HT/Text.lean; the texts agree (section 3). Put ht34_final, scripts and a source manifest in the record.
P8. Write the trust list (cake_lpr soundness and parsing, Lean compiler for the printer, CPU/IO) and the record. P9. RESULTS C3 wording, see the summary.
Minor: job.sh greps the prefix `^s VERIFIED UNSAT`; all accepted logs are exactly that line.

COMPLIANCE: compute jobs one at a time, nice -n 15, ulimit -v 6 GB (8 GB for Lean with Mathlib, peak 6.2 GB in the all-in-one replay), none over 10 minutes, nothing left running. The harness moved the rebuild to the background while I edited files. I deleted only my own temporary files in my folder. No git, network, or lake build.
Skipped / risk: random testing cannot prove the encoder (the Lean proof does that), and the 5 UNKNOWN pieces may still force a new statement.

