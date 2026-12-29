# GATE.md: Lean step "54 -> 53" (package N66L16), steps 1 to 3, 28 December 2026
Status words: PROVED = compiled in Lean without `sorry`, axioms only propext, Classical.choice, Quot.sound. OPEN = statement compiled, proof is `sorry`. TESTED = checked on examples, not proved. READ = taken from November's records.
**Step 2: the end theorem is PROVED modulo the verdicts. N1 to N11 are all PROVED; no lemma was false, no fixed statement was changed.** No second reader. Sections 1 to 6 are the text of the gate with the status words brought up to date; section 7 is step 2. The text of step 1 as accepted: log/GATE_step1.md.txt.

## 1. The statement (src/N66L16/Statement.lean, compiles)
```lean
theorem N66L16.n66_bound_53
    (cubes : ∀ c ∈ tree609.leaves, ¬ EncB.DimacsSatisfiable (fullCnf16 R16 c))
    (rows : N66R15Geo.RowCertsUnsat) : OmissionZRow.N66Bound 53
theorem N66L16.n66_bound_53_of_tree (t : SplitTree) (cubes : LeavesUnsat t) (rows : N66R15Geo.RowCertsUnsat) : OmissionZRow.N66Bound 53
```
- `N66Bound 53` is November's constant: for every n and every `Configuration n` without 6-cap, 6-cup and convex octagon, n <= 53 (written out in an `example` in the same file).
- `RowCertsUnsat` is November's constant, unchanged: 421 template formulas and 208 core formulas are unsatisfiable. It is not a bare `RowsValid`.
- `fullCnf16 R16 c` = geometry, units, 15,648 rows, counter, colour-exchange block, mirror block, in the frozen order. All definitions are complete.
- **Completeness of the lemma list:** `n66_bound_53_of_gaps` (Assembly.lean) proves the end theorem for any split tree from the structure `Gaps16` (11 fields = 11 lemmas), the verdicts and November's proved lemmas. That file has no `sorry`; a `#guard_msgs` test in it fixes its axioms to the three standard ones. Lemmas.lean collects the 11 proofs; `n66_bound_53` shows only the three standard axioms (`#guard_msgs` in End.lean).
- Splitting a leaf later needs no new theorem: use `n66_bound_53_of_tree` with the new tree.

## 2. Lemmas
### New, all PROVED in step 2 (the column "verdict" is the plan of step 1; the proofs follow it)
| no. | name | statement in one line | verdict and proof sketch | difficulty |
|---|---|---|---|---|
| N1 | okInner_sound | a clause that passes `okInner` (disjoint facts "at least i of A", "at least j of B" give "at least k of a larger set", k <= i + j) is true in every model | provable: number of states in disjoint masks adds, induction over the literals | small to medium, about 80 lines; the base for N2, N3 |
| N2 | okCount_sound | a closing clause of the counter is true if at most 16 free states are unused | provable: otherwise 17 unused states in disjoint sets of free states | small |
| N3 | okMirror_sound | a closing clause of the mirror block is true if used(D) <= used(C) | provable: i unused in C gives used(C) <= 20 - i, so used(D) < 21 - i | small |
| N4 | unused_le | 54 points leave at most 16 of the 68 free states unused | provable: N9 with the full mask; same count as November's `holes_le` (55 -> 15) | small |
| N5 | reverse_holds | (x,y) -> (-x,y) with the points renumbered from the right stays in the class and keeps the colours of triples | provable: `orient` changes its sign twice (reflection, exchange of first and third point); caps, cups by reversing the index map; octagon by the library's `HasConvexNGon.linearEquiv`. The library has only y -> -y, so the map is new | medium, 120 to 150 lines |
| N6 | ends_reverse | after reversal, v ends both exactly if n-1-v started both, and the other way round | provable: a 5-path is 5 points with 3 colours (`sepath5` exists), written backwards | small to medium |
| N7 | endsBoth_iff_D | v ends a 5-cap and a 5-cup exactly if its state is in D | provable: f1 = 4 means a cup label 4 = a path of 5 points, f4 >= 1 means a cap label 4 (`column_ge_iff`, `rank_attained`); table of 70 states by the kernel | medium, 100 to 120 lines; needs a bridge that November does not have: `SEPath` (5-path with its first point) against `EndingPath` (longest chain) |
| N8 | startsBoth_C (P1 + P2) | a point that starts both has its state in C | provable: with a 5-cap that ends in v and a 5-cup that starts in v, the triple in the middle gives a 6-cap or a 6-cup | medium, about 60 lines, uses the same bridge |
| N9 | cnt_points | used states of a mask = points with their state in the mask | provable: `idxOf_injective`, `idxOf_lt` exist | small |
| N10 | cnt_tau | the colour exchange keeps the numbers of used states in C and in D | provable: `tau_tau` exists, C and D closed under tau by the kernel | small |
| N11 | rowsValid16 | all 15,648 rows are valid, from `RowCertsUnsat` | provable: 4,813 minimal rows by November's `chkRows`/`chkRow_sound`, all others by `rowValid_mono`. All checks already evaluate to true; to do: kernel evaluation (one block of 100 rows and 2,000 of the 15,648 inclusions pass, 9 s together with the import) and the glue | medium, mostly machine time |

Where: N1-N4, N9, N10 Count.lean; N5 Reverse.lean; N6-N8 Ends.lean; N11 RowsValid.lean.
### New and PROVED already
`holds16_tail`, `used_D`, `used_C`, `reverseChoice`, `bothChoices` are proved from the lemma list: they take `Gaps16` as a hypothesis, which `gaps16` (Lemmas.lean) proves. The others are unconditional.
| name | statement |
|---|---|
| dimacsSat_of_holds16, decode16_num | numbering: an assignment by meaning becomes a DIMACS assignment (generic in the allocation list, so no number is trusted) |
| tailChk_true | kernel: each of the 1,214 + 525 counter and mirror clauses passes `okInner`, `okCount` or `okMirror` |
| holds16_lift, holds16_tail, card_rev, used_D, used_C | clauses of November stay true with the new variables; the tail is true; counting |
| reverseChoice, bothChoices | first the reversal gives used(D) <= used(C), then the colour exchange gives the lex condition and keeps the inequality (from N5-N10) |
| no_base_model16 | cover, for any split tree |
| unsat_of_super, leafUnsat_of_text, leavesUnsat_of_texts | binding, section 3; the last one gives the hypothesis `cubes` for any split tree from one bound certificate per leaf |
| leaves609_length | the tree has 609 leaves |
### Inherited unchanged from November (PROVED there, oleans only read)
| name | statement in one line |
|---|---|
| holds_pair | clauses about two states (order, allowed labels) are true |
| holds_pos | clauses that force the colour of a triple are true |
| holds_thresh | "label at least k + 1" gives "label at least k" |
| holds_triple | transitivity, growth of labels, start of chains |
| holds_ceue | 5-chains and their ends; no 5-cap and 5-cup with common ends |
| holds_quad | the 12 clauses of a quadruple (four-point rule, step of a chain) |
| holds_fixed | states 0 and 1 are used |
| holds_sb | the colour-exchange block is true under the lex condition |
| lexChoice | a selection or its image under tau satisfies the lex condition |
| mirror_holds | y -> -y stays in the class and acts as tau on the used states |
| capCup55_holds | a 5-cap and a 5-cup with common ends give a convex octagon |
| gaps_proved | the facts above in one structure |
| idxOf_injective, idxOf_lt | different points have different states; there are 70 |
| covers_leaves | the leaves of any split tree cover every selection |
| chkRow_sound, rowValid_mono, rowValid_tau, rowValid_cycle | a row that passes the certificate check is valid; larger rows, mirrored rows, cyclic orders |
| EncB.parseDimacs_render | reading a printed text gives the clause list back |
### Inherited with a new constant
Only N4 (54 points, 16 unused instead of 55 and 15); it is stated and proved anew. The old sequential counter (`holds_card`) is not used.

**Design choices.** November's atoms are not changed; new variables stand beside them, so all geometry lemmas apply literally. The counter and mirror block are written by a 10-line totalizer in Lean (queue as in pysat), but nothing depends on it: each clause is checked from the meanings of its variables. The reversal is done on point configurations, not on sign maps, because `RowValid` speaks about configurations. The inequality is used as used(D) <= used(C) over all 20 states each, so the fixed states 0 and 1 need no extra hypothesis.

## 3. Binding: is the hypothesis about the frozen formula?
| check | result |
|---|---|
| rows + tail printed from the Lean definitions against freeze/tail_L16.txt | equal, all 17,466 lines, sha256 d2053d0e6375... |
| 609 leaves of `tree609` against freeze/cubes.tsv | equal, same order |
| whole text (header, 39,017,853 geometry clauses, units, tail) of leaves 0, 300, 608 | sha256 equal to texts_L16.sha256 (77253714..., 0128fbda..., 80467aca...); about 25 s CPU and 2.4 GB each |
| other 606 leaves | not printed whole; they differ only in header count and units, and the literals of all leaves are equal |
| real campaign certificates | `l16cert` finds the clause of the formula behind every clause of the file, evaluates `certOk`, compares `render nv L` with the bytes of the file: all 46 certificates of gate/pilot_cert.txt (each has clauses with another literal order; 45 of the 46 use clauses of the mirror block) and the 8 small ones of the symmetry block (header 1647366) CERT_BOUND (log/cert_pilot.out) |
| negative controls | one literal negated, one literal removed, wrong leaf: all three refused |

`leafUnsat_of_text` (PROVED): if `certOk c nv ds L` is true and cake_lpr's verdict holds for the text `render nv L`, then `fullCnf16 R16 c` is unsatisfiable. Clauses may stand in any order, literals in any order; a clause may also have more literals than the formula's.
The printer's mode `full` writes the parts in the order of the definition; that it equals `fullCnf16` is by reading, not a theorem. The binding does not use it: `clauseAt_mem` proves that every named clause is in `fullCnf16`.
About 2 s per certificate, so about 20 CPU-minutes for 609. The stack limit must be raised (`ulimit -s 1000000`), otherwise the program stops with a stack overflow (seen once; `rc=0` in log/run.log for that run is wrong, the output is what counts).
Trusted outside the kernel as in November: Lean's compiler for the two programs, sha256, cake_lpr and its reading of DIMACS.

## 4. Rows: templates and cores reconciled by the hashes of the texts
- New list: 419 templates + 208 cores = 627. **All 627 are in the Lean port** (equal sha256 of the record text, equal ids; core supports compared too).
- The port has 2 templates more: index 114 (4c4e5506920a2a87) and 289 (b7f6c3f7f19c0beb). No new row needs them, but `RowCertsUnsat` includes them.
- **Important for the wording:** the Lean port prints November's second text form of these formulas (`vb_cnf_sha256`), not the record form that track A2 certified again today. So the hypothesis `rows` is discharged by November's 629 verdicts on those texts (n66-rowsvalid/logs/cake.tsv: 629 ACCEPT, 114 and 289 included), READ here, not run again. Today's 627 runs are a second confirmation of the same formulas in another text, not the binding itself.
- November's 10,859 rows are all among the 15,648. 4,400 of the 4,813 minimal rows are among them; 413 are new and contain no November row. All 4,813 maps pass November's checker in Lean (evaluated).

## 5. Truth tests of the new lemmas
- N1-N3 (TestTail.lean): 60 random selections with 8 to 23 unused states: counter clauses all true exactly if at most 16 are unused, mirror clauses exactly if used(D) <= used(C), 0 disagreements; 4,669 sign mutants of the clauses, 0 accepted by the checks.
- N4, N6-N10 (tools/lemma_test.py, own code): 8 stored maps with 47 to 50 points and 32 random sub-maps, each with reversal and colour exchange: no violation; in 6 of the 40 the inequality is false before the choice, in 10 there are points of both kinds, so the test is not empty.
- N5: 300 random real sets with 12 points: colours as stated. That the class is kept is an argument (affine map), not a test.
- N11: evaluated in Lean, all true.

## 6. Files, limits
src/N66L16: Atoms, Tail, TailChk, Tree, RowsD0-3, RowList, Formula, Main (printer), Print (binding), CertMain (binding program), Min0-9, MinList, Cover (row checks), Sem (meanings, `Gaps16`), Assembly, Count, Reverse, Ends, RowChk0-9, CovChk, ChkAll, RowsValid (step 2), Lemmas, Statement, End; tests: TestTail, TestRows, TimeRows. Generated by tools/gen16.py: Tree, RowsD*, RowList, Min*, MinList; by tools/gen_chk.py: RowChk*, CovChk, ChkAll. Logs: log/lc.log (every compile, failed ones included), log/run.log; hashes log/SHA256SUMS.
Failed on the way and repaired: TestTail (1 compile), CertMain (2 compiles), first run of l16cert (stack overflow). In step 1 no failed compile among the files of the theorem (step 2: section 7).
l16cert was rebuilt once so that November's parsed row text is not linked in; all results of section 3 for certificates are from the new program.

## 7. Step 2, 28 December 2026 (15:32)
- **End theorem:** `N66L16.n66_bound_53`, statement as accepted, axioms [propext, Classical.choice, Quot.sound], fixed by `#guard_msgs` in src/N66L16/End.lean. The only hypotheses left are the 609 leaf verdicts and November's `RowCertsUnsat`.
- N1 to N11 PROVED (table in section 2). The rows: 49 kernel checks of the 4,813 minimal rows (RowChk0-9, 20 to 48 s each) and 32 kernel checks of the cover of all 15,648 rows (CovChk, 13 s).
- Unchanged against the gate (log/SHA256SUMS of step 1): Statement, Formula, Tail, Tree, RowList, Sem (with `Gaps16`), Assembly, TailChk, Cover.
- Clean rebuild: tools/rebuild.sh compiled all 49 files into the new folder build/clean1 with build/olean not on the path: 49 of 49 rc=0, same axioms, no `sorry` warning, all 49 oleans byte for byte equal to build/olean (log/clean1/). The word `sorry` stands only in one comment (Assembly.lean); no native_decide, axiom, unsafe, implemented_by, extern. November's oleans were read, not rebuilt, except the certificate encoder (next line).
- `rows` hypothesis: ROWS629.tsv has the hash of each of the 629 texts, written by the printer build/bin/r15rowprint_own. This program was linked here from November's certificate encoder sources (Gen, DataT*, DataC*, RowMain), which were compiled again: oleans and C files byte for byte equal to November's (log/encchk.log); the objects of EncB and N66E15.States are November's. The stored formula was found by its content (each stored file unpacked and hashed). Result: 629 of 629 formulas and proofs exist, each formula has the printed hash, each proof the hash that November recorded. cake_lpr was not run.
- Template 208 (n = 29): the full pair exists and is listed, but in November cake_lpr had no verdict on it (heap exhausted at the size used). The verdict was on a sub-formula of 7,475 clauses, last line of ROWS629.tsv (kind Tsub), printed by `st 208 trim208.idx`. `N66R15Geo.rowCertsUnsat_of_texts` (November, PROVED) gives `RowCertsUnsat` from the 628 other texts and this one.
- Failed on the way: Count, Reverse, RowsValid, one compile each, repaired.

## 8. Step 3, 28 December 2026: a CONDITIONAL theorem for 245
**Nothing is claimed about ES(8) here: the 609 leaf verdicts are not established.** Files src/ES245/: Cap53 (certificate with 53), Final245 (theorem, written by tools/gen245.py from the text of the public Split/Final246.lean), Audit (checks). Compiled by tools/lc245.sh against the oleans of verify246-20261227 (read only).
- `ES245.esNumber_eight_le_245_of_texts`: 61 hypotheses. 60 are those of the public theorem `TwoCase.Split.esNumber_eight_le_246_of_texts`, equal as Lean terms (compared in Audit); its hypothesis `c` (105 cubes) is replaced by `cubes` of `N66L16.n66_bound_53`. Conclusion `esNumber 8 ≤ 245`. Axioms: the three standard ones (`#guard_msgs`).
- Table: `FT53` is the public table `A244.FT` with the capacity 54 replaced by 53. Diff (kernel): entry 14 (54 -> 53) and entry 24 (54 -> 53) of 366, nothing else. Rows of these families: 19 (multiplier 949585133) and 32 (196291538). Rows, multipliers, slacks and trees are the public ones, not copied.
- Value: 121917446317/500000000 = 243.834892634 < 244 (with 54: 48996153861/200000000 = 244.980769305). The same from the source text by tools/es245_value.py (log/es245_value.out). The pilot has 243.834892593, lower by 0.000000041. Two parts: it also lowers the cap 54 of the row on types (`A.yI` = 166, worth 0.000000166; it stays at 54 here, because `bound_of_walk_ends_ext` has this 54 fixed), and its value of the same certificate with 54 is 244.980769430, higher by 0.000000125 than the 244.980769305 of the public Lean package. The cause of this second part was not traced. Both values are below 244.
- Texts: ES245_TEXTS.tsv. Of the 5,917 public entries 5,812 stay (5,812 different texts), the 105 cube entries (98 different texts) fall away, 609 new formulas come in.
