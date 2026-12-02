# Hand-back of the threefold / Theorem A reviewer (an AI model, not a person), 30 Nov 2026, saved by the main session

SUMMARY (reviewer = an AI model, not a person; state of 30 Nov 20:02 KST)
0. FILE: REPORT.md was NOT written. The Write tool refuses report files for subagents, and I did not go around it. My earlier 2-line skeleton is removed. The full report is below; please save it. Evidence: /home/jay/research/data/review-20261130/threefold/work/.
1. URGENT, other campaign: the half-turn run has 9 REJECTED rows (19:37:51 to 19:50:27). All 9 logs say "Input file: /dev/shm/htv_….cnf no such file", so they are not proof failures. piece_4_1-15: kept proof + re-printed text = `s VERIFIED UNSAT`. Something removed /dev/shm/htv_* around 19:37 (at 19:51 no survivor was older). Not me: I never wrote there. No threefold row was affected. Re-check the 9 rows and find the cause.
2. Claim 1, statements / copies / axioms: CONFIRMED. No refutation found.
3. Claim 1b, row C2 wording = project theorem: PROBLEM (small). Lean has only `Threefold33` (angle 2π/3, |S| = 33, c ∉ S). The row's "rotation of order 3" follows; I proved it: work/audit/RowC2.lean (≥ 32 points, any order-3 rotation or isometry). Fivefold twin: RowC4.lean.
4. Claim 2, perturbation complete, no genericity assumption left: CONFIRMED (kernel + reading).
5. Claim 3, coverage: CONFIRMED. 387 = list1 = order_a + order_b = Lean-evaluated list = my recomputation.
6. Claim 4, encoder semantics on real sets: CONFIRMED on 60 threefold and 24 fivefold sets plus controls.
7. Claim 5, results: CONFIRMED. 5 random + five35, then top, all 11 covers and 40 more (57 distinct threefold proofs). 330 of 387 not re-run.
8. Campaign finished at 20:01:25: 387/387 `s VERIFIED UNSAT`. My own Python encoder reproduces SHA-256, size and header of all 387 texts and of the fivefold text (0 mismatches). All 387 kept proofs have the recorded hash.
9. Claim 6, label C2: for the statement `Threefold33` the 387 verdicts are recorded and CERTIFIED. NOT CONFIRMED for the row's wording (3) and for PLAN's own acceptance list (10).
10. Missing for C2: second checker done on 2 of 388 (top, five35); no recorded full re-print; output of controls/realset.py not recorded; no repository record.
11. Claim 6, label C1: NOT CONFIRMED. Half-turn table at 20:01: 257 verified, 9 REJECTED, 4 UNKNOWN (3,600 s cap), of 2,345. Splitting the UNKNOWNs changes the piece list, hence `Ang.HalfVerdicts` and `ThmA.Verdicts`; N = 2,345 + 387 + 1 = 2,733 is not final.
12. PROBLEM, PLAN.md: "pre-registered 17:15" is wrong. First verdict 17:00:37; 30 verdicts precede the file's mtime 17:09:52 and 42 precede 17:15. Pinned hashes dd716edf…/77fec2c1… are the old binaries; the `_final` ones are 66fbd7a0…/eac836c2…. HT/Text.lean changed 17:41:20, after 147 verdicts (texts unaffected, see 8). runb.sh uses CAP 7200, the plan says 3600 (max run 375 s).
13. Weak control: theoremA/controls/BadA2.lean fails only because `by decide` cannot elaborate; it does not test the statement.
14. Not checked: half-turn encoder, definitions and campaign; mirror proofs beyond compiling and axioms; 330 threefold proofs; Mathlib oleans, cake_lpr, kernel; tri33check/LratS (rebuilt by others at 19:38); novelty.

================ FULL REPORT (text for REPORT.md) ================

All own code is in work/; one thread, nice 15, ulimit -v 6 GB (8 GB for Lean); nothing left running. Sources as hashed in work/closure.txt (re-run 19:59: unchanged).

## 1. Statements, copies, axioms: CONFIRMED
- Copies: halfturn/src/SymRed/SymmetricReduction.lean = SYMLEAN/SymmetricReduction.lean (SHA-256 6d5ec90a…, git blob fe29d5ee…). theoremA/src/SymAll/ReductionThreeClasses.lean = SYMLEAN/mirror/ReductionThreeClasses.lean (0cc83994…, blob eab89290…). Both equal the tracked blobs.
- Reduction hypotheses (`#check` of heptagon_of_nontrivial_isometry_3 and …_affineEquiv_3): only HalfTurn34, Threefold33, Fivefold35; then S, g, general position, 33 ≤ card, isometry (or ≃ᵃ), ≠ id, Invariant.
- Own rebuild: the whole source closure (134 modules) copied and compiled with Lean 4.24.0 (797c613e) and Mathlib f897ebcf (tracked files unmodified), LEAN_PATH = toolchain + Mathlib packages + my oleans. All 134 oleans are byte-identical to those on the campaign's LEAN_PATH (same 134, differ 0). This includes the repository build of 4 Nov and the EncB oleans taken from sevenfold/olean.
- The closure has no sorry, axiom, native_decide, implemented_by, unsafe, opaque, macro, elab or run_cmd.
- Axioms on my oleans: [propext, Classical.choice, Quot.sound] for theoremA, theoremA_affine, halfTurn34, fivefold35, symThreefold33_of_texts, threefold33_of_verdicts, fivefold35_of_text, heptagon_of_nontrivial_isometry_3.
- All definitions in the statements printed from my oleans (audit/AuditThmA3.out): as in the sources. RESULTS.md line 22 states the general-position convention, so the hypothesis matches the rows.
- audit/RowC1.lean: row C1 in Mathlib's own terms (EuclideanSpace ℝ (Fin 2), Collinear, Isometry g with g ≠ id, affine ≃ᵃ, ConvexIndependent) follows from theoremA and theoremA_affine; standard axioms.
- audit/AuditTri.lean, AuditFive.lean: the two theorems with all definitions unfolded are accepted as terms.
- audit/RowC2.lean: from `Tri.TextsOk d` alone, every general-position set of ≥ 32 points invariant under crot c w (w any primitive cube root of 1, no c ∉ S), or under any Euclidean isometry g ≠ id with g^[3] = id, has a convex 7-gon. audit/RowC4.lean: the fivefold twin (≥ 32 points) from the single text. Standard axioms. With LEANLB7 `threefold31` this gives N(3-fold) = 31.

## 2. Perturbation: CONFIRMED (kernel + reading of Perturb, PerturbM, Conf, Main and the exists_conf statement)
- Each orbit is rotated by ε times a number that is constant on the orbit and injective on orbits (orb_eq, orbM_eq).
- Nonzero orientations keep their signs for small ε > 0; brackets inside an orbit are constant and nonzero (m odd); brackets of different orbits become nonzero; 7-gons depend on orientations only.
- Threefold33 and Fivefold35 carry no genericity hypothesis.
- HEURISTIC sanity (perturb.py, floats): 6 sets with 12 pairs collinear with the centre. Signs kept, brackets nonzero, all non-polygon clauses hold.

## 3. Coverage: CONFIRMED (coverage.py, audit/Jobs.lean)
- 30 + 5×25 = 155 canonical second layers; 161 jobs at d = 0; 386 at d = 1 = 6 + 5 covers, 150 + 225 nodes; with top 387.
- Recomputed list = list1.txt = `tri33_final list 1` = `tri33 list 1` = list evaluated by Lean (length 386 by decide +kernel). order_a (342) + order_b (45) is the same multiset; no duplicates; names unique.
- canon_shift, canon_refl, hull_refl, free_refl, free_refl_nil recomputed: true. Every second layer, directly or reflected, has its node, or its cover and all third-layer nodes.
- 60 real 33-point sets followed through hull shape, shift, second layer, reflection (22 times), third layer: the job exists, its units hold, and exactly the true layer's notLayer clause fails. Sets with a layer of ≥ 9 vertices end at the 9-gon clause.

## 4. Encoder semantics: CONFIRMED
- enc.py is my port of Tri/Enc.lean + simpC + numbering + normC + rendering; its texts are byte-identical to the printed ones (section 5), so the checked clauses are the printed ones. meaning.py evaluates codes as Sem.tau with exact integer signs; C, G, W by chain existence; convexity by a separate brute-force test.
- 60 random threefold 33-sets (Eisenstein coordinates; five generators, one = 30-point heptagon-free set + one orbit): 1,654,030 base clauses each. Violated: winCl last step 4,833, combCl 3,801, symCl 317, closing cycCl 335,808. Every one has 7 (symCl: 9) reconstructed points in convex position. No other clause was violated; edge, start and cover clauses hold.
- Controls: tri27 parameters on c3_27points and on the 10 nine-orbit subsets of c3_30points: 662,280 clauses, 0 violated. Flipped orbit of signs: violated 25 of 25; on a 33-point set reported 12 of 12.
- Fivefold (exact in Z[ζ5]): six 25-point heptagon-free sets, 0 violated; 24 sets of 35 points, 1,414,113 clauses each, only polygon clauses violated, each with its 7-gon or 10-gon.

## 5. Results: CONFIRMED
- Final snapshot 20:01:32 (SHA-256 9acbfbf5…): 387 rows, 387 distinct tags, all `s VERIFIED UNSAT`; no STOP, unknown.jsonl or errors.txt; max CaDiCaL time 375 s, 5.23 h in total; CaDiCaL 2.1.3; cake_lpr c14ff498….
- tie.py: SHA-256, bytes, header and args of all 387 texts from my encoder equal the table (0 mismatches, 387 distinct texts). tie5.py: the five35 text 6ebec820… is equal.
- Seeded sample (random.Random(20261130)): node_0_2_6-7, node_0-4_7, node_0_1_5-6, node_0_5_2-10, node_0_5_4-7, five35: re-printed with the _final binaries; text, zst and lrat hashes equal; cake_lpr prints the exact line `s VERIFIED UNSAT`.
- Wider sample: top + 11 covers + 40 random nodes: 52 of 52.
- Negative control: the units of node_0_2_6-7 replaced by copies of clause 1 gives "Checking failed at line: 1144. Reason: clause not empty or singleton after reduction".
- All 387 kept .zst files match their recorded hashes (966 MB).
- E3 test: cake_lpr's echo equals the file for top, jobs 80 and 385, and five (needs --CML_HEAP_SIZE=4500 --CML_STACK_SIZE=1000 under 6 GB; at heap 2500 it prints nothing on stdout).
- leanlrat accepted 3 renumbered threefold proofs (cover_0_1, node_0_2_6-7, node_0_1_5-6).

## 6. Label: see summary lines 3 and 9-13.
A record should also state trust items E1-E6 (E3 tested, not proved) and that cake_lpr accepted the trimmed proofs. work/texts_sha256.json has independent hashes of all 387 texts.

## 7. Disclosures
- One own Lean run aborted (std::bad_alloc under the 8 GB limit, a Nodup check since removed); the kernel reported "core dumped" (apport pipe); /var/crash shows no file for it.
- audit/AuditThmA.lean (unsplit) runs out of the 8 GB limit; AuditThmA1-5 replace it.
- A wildcard clean-up of my own tmp/ was refused by the safety check and not executed; I removed only individual temp files of mine.

Skipped: re-running the other 330 proofs and a kernel replay of the oleans (I rebuilt them from source instead). Main risk to act on: whatever deletes files in /dev/shm during the half-turn run.


