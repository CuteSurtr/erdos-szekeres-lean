# Verification of ES(8) <= 246 from the public commit 64ceaf6ed (27 December 2026)

Every line is **NOT CONFIRMED** until a result with a file name stands next to it. The criteria were written before the first run; 2c was added during the run, after the trust audit.

**State on 27 December 2026: all ten lines are CONFIRMED (last one 13:43 KST); two readers tried to refute all ten and did not succeed.** This is an internal check on one machine by one project, not an external review; what it still rests on stands under "What still has to be trusted", and what nobody looked at under "What was not checked".
"Reader" and "audit" have the meaning that RESULTS.md of the repository gives to "reviewer" and "internal review": no reader here is a person.

**Commit on the public server.** Asked on 27 December 2026, 21:00:48 KST, without signing in: `main` and the default branch of the public repository point to 64ceaf6edfa88eb687fce89260f242b6cf19c93b, whose tree is
d71fcad78f6fe6241066845ad44fb1c631a2497b. The clone used for this check has the same commit, the same tree and no changed file.

## Closing criteria
| no. | what must hold | state | evidence |
|---|---|---|---|
| 1 | Fresh build: new clone of public main 64ceaf6ed; every project module below the end theorem compiled from source, no old compiled project file on the path | **CONFIRMED**: 504 of 504 modules (352 prerequisites, 152 package modules), 0 failures, no `sorry` | `olean/build.tsv`, `log/build.log` |
| 2 | Kernel replay at trust level 0 of **every** project module of the cone, by the same kernel version (Lean 4.24.0), False refused as control | **CONFIRMED**, 13:21:30: 504 of 504 modules, 75,492 constants accepted, no axiom among them, no failure; the replayed files are the built ones (SHA-256). Not replayed: 74 `_unsafe_rec` copies made by the compiler, none used by the theorem | `mods.project.tsv`, `log/replay_project.log` |
| 2b | Kernel replay of the library modules of the cone (Mathlib, Batteries, Lean core, ...; they come compiled), same kernel version | **CONFIRMED**, 13:39:15: 4,811 of 4,811 modules, 408,812 constants accepted, no failure in the final run. Not replayed: 4,074 constants marked unsafe or partial, none used by the theorem (the export for 2c stops at such a constant). No stored file changed since the start; both tables together have 488,452 constants, as many as a separate scan of the files | `mods.lib.tsv` (SHA-256 47fca7ea...0fdb2ae), `log/replay_lib.log`, `log/finalcheck.log`, `log/twice.out` |
| 2c | Added on 27 December after the trust audit: all 52,543 constants on which the end theorem depends (51,607 declarations), exported to a text file, type checked from an empty environment by the kernel of **Lean 4.33.1**, which has the public soundness fixes and GMP 6.3.0 | **CONFIRMED**, 13:43:10: 51,607 of 51,607 declarations, 0 refused, 0 missing, each checked once in one of 36 parts; 197 of 197 recursors equal the ones this kernel generates; a false theorem refused in every part; controls 5 of 5; axioms propext, Quot.sound, Classical.choice | `kernel2/`, `log/kernel2.log`, own recount from the raw outputs `log/k2count.log` |
| 3 | Statement: definitions printed from the new build and read again; axioms propext, Classical.choice, Quot.sound only | **CONFIRMED**: audit byte-identical to the public `audit246.txt`; `esNumber 8 <= 246` proved equivalent to the plain sentence on 246 points; scan of 75,566 constants without a finding | `log/audit246.txt`, `log/statement.txt`, `tools/lean/Statement.lean` |
| 4 | Coverage: the list of texts comes from the hypotheses of the freshly built theorem; 5,917 entries, 5,910 different texts, all in the public tables, every table row hit | **CONFIRMED** | `coverage.tsv`, `log/mkq.log` |
| 5 | Per entry: text printed by the new build -> SHA-256 = public table -> cake_lpr on that text and the stored proof (SHA-256 = public table) writes exactly `s VERIFIED UNSAT` | **CONFIRMED**: 5,917 of 5,917 entries, 5,910 of 5,910 texts, finished 12:53:14, no proof refused; every counted check started after the last change of `check.py` | `RESULT.tsv` (SHA-256 8b2638c1...1cfefea), `pair.log` of audit A4 (0 deviations), `log/rehash.log` (all 5,917 texts hashed again afterwards, unchanged) |
| 6 | The same with the second checker lrats, built from the public sources | **CONFIRMED**: 5,917 of 5,917 | `RESULT.tsv` |
| 7 | Controls with the final check.py: damaged proofs, damaged packed files, wrong hashes, cut texts, a satisfiable text, a foreign proof, too small a heap | **CONFIRMED**: 26 of 26 with the final version, 12:53:20 | `tools/controls2.py`, `log/controls_final.log` |
| 8 | The rounded certificate in the Lean files evaluated by a separate program | **CONFIRMED**: 48996153861/200000000 = 244.980769305 < 245 | `tools/arith.py` |

## What an accepted entry means
- cake_lpr (SHA-256 c14ff498...c8a54) is the CakeML-verified checker. Only the exact output `s VERIFIED UNSAT` counts; the exit code is ignored.
- lrats: its line `s VERIFIED UNSAT (LratS, ...` is printed by a function that takes a Lean proof of `TextUnsat text` as an argument (axioms propext, Classical.choice, Quot.sound; `log/lrats_axioms.txt`).
  What is trusted there is the Lean compiler and runtime, not the checking algorithm.
- Both read the same file, printed by the fresh build. The SAT solver is not trusted.

## Incidents
- 10:01:22: L13 cube 0 was refused (`HASH`). Its text file was empty: a second print run of mine had opened it at 10:00:24 and was stopped one second later. The proof hash was right.
  The text was printed again (same SHA-256 as the first print and as the public table) and the item is checked from the start (`log/incidents/`).
- Several units were stopped by the memory guard because my limits were too low. A stopped item leaves no result and is checked again in full.
- `check.py` first did not unpack `.gz` proofs. It refused them (wrong hash); no such run was recorded.
- `Lean/Replay.lean` does not find auxiliary recursors of nested types in the core library, and needs up to 25 GB on small modules. `ReplayLib.lean` runs the same code on the bare kernel environment.

- 10:19 to 10:25: five N66 cubes (74, 25, 52, 28, 85) ended with `CakeML heap space exhausted.` because I had lowered the heap to 1,800 MB. That is no verdict. `check.py` now ends with code 4 and the item runs again
  with the full heap (`log/incidents/n66cube_74.txt`, `heap_c4.txt`).
- 12:24:55: N66 core row 80 ended with the same heap message at 1,200 MB; the scheduler repeated it with 4,000 MB, accepted at 12:25:08 (`q/rows.heap.log`).
- 10:46: 659 results had been recorded before the last change of `check.py` (10:20:08), and its older versions were not kept. They were moved to `log/superseded/` and these items are checked again with the final version
  (`log/incidents/old_script_659.txt`).

- 12:41: the replay program was corrected before the replay of all modules. A later version of the official file closed two gaps: stored data of inductive types were not compared with the generated ones (#16717), and
  constructors or recursors marked unsafe were skipped without notice (#16894). `ReplayLib.lean` now has both tests, four forged types as controls in every run, and a final test that every constant of the module is in the
  new environment. The 56 modules replayed with the earlier version are done again (`log/superseded/mods.project.tsv.first56`).

- 12:43:44 and earlier: the memory guard stopped the unit of the checks when the machine had less than 10 GB available. 12:53 to 13:00: the project replay was stopped several times because several modules shared one process and
  their memory added up; each project module now has its own process. Stopped modules leave no line in the result table and run again.
- 12:53:36: the additional control with large satisfiable texts was stopped at its memory limit after 2 of 4 cases (both as expected); repeated with more memory: 4 of 4 as expected (`log/controls3.log`).
- 13:22: the library replay stopped at `Std.Data.DHashMap.Internal.RawLemmas`: `constant has already been declared 'Std.DHashMap.Internal.Raw₀.getD.congr_simp'` (`log/incidents/replay_lib.1.log`). No proof was refused. Lean core stores
  the same generated helper theorem in two modules, and `ReplayLib.lean` took the second copy for an error. The official replay program skips such a copy. `ReplayLib.lean` now also checks the proof of the second copy, under another name.
  The 504 project modules and the library modules recorded before 13:22 were replayed with the version before this change; the change concerns only the case that stopped the program before, and none of them stopped.
- `log/replaylib.sha256` lists two versions of `ReplayLib.lean`: 9a9c5fe2... (until 13:22, kept in `log/superseded/`) and 98fac773... (final). Checking the list therefore shows one line FAILED for the older version.
- 13:25: the launch loop of `replay.py` was made faster (it had gone through the whole queue in every round). What is checked did not change.

## The two weaknesses of Lean 4.24.0 (criterion 2c)
- Public pull requests of leanprover/lean4 fixed soundness bugs of the kernel after 4.24.0: #14498, #14577, #14613, #14616, #14806, #14807, #14838. The source of 4.24.0 has the old code (`log/a3check/`). The published examples
  need declarations built on purpose by metaprograms. `#print axioms` and a replay with the same version do not show such a declaration.
- The toolchain contains GMP 6.1.2. Lean requires 6.3.0 since #14833. The bugs named in the GMP release notes concern numbers of gigabytes, or functions with negative bases.
- The export is written by Lean 4.24.0 (`kernel2/Export.lean`) and compared back with the compiled library, constant by constant (`kernel2/back.log`: 51,607 declarations, 52,543 constants equal, up to `mdata` and names of bound variables).
- One definition is added: `String.ofList := String.mk`. The newer kernel unfolds string literals through that name; without it 4 declarations are refused.
- Control with the published examples: the five proofs of False that Lean 4.24.0 accepts without an axiom (#14498, #14577, #14613, #14806, #14807) went through the same export and the same checker. None is accepted: four are refused by
  the kernel of 4.33.1, the fifth contains a free variable and is refused by the export already (`log/k2false/*.res`).

## Rebuild of cake_lpr
`cc -O2 basis_ffi.c cake_lpr.S` from the sources of commit 033aad53 gives the same file as the installed checker, SHA-256 c14ff498...c8a54 (`cakebuild/`).

## Second copies and axioms in the 5,315 modules
`log/twice.out`: 488,452 stored constants, 488,167 different names. The 285 second copies are all theorems with the same statement and the same universe parameters; each copy is checked in the replay of its own module.
In 24 cases (10 modules) the later module imports the other copy, so the special branch of `ReplayLib.lean` was used; the other 261 pairs are in unrelated modules (`log/twicectl/paths.out`). Controls of that branch: 10 of 10, among them
the right statement with a wrong proof and another statement under the same name, both refused (`log/twicectl/ctl.out`).
The 5,315 modules are closed under imports: 35,388 import lines, none leads outside; the only module that nobody imports is `Split.Final246` with the end theorem (`log/closure.out`).
14 axioms, all in Init.Prelude and Init.Core of Lean itself. The end theorem uses three of them: propext, Classical.choice, Quot.sound.

## The end statement read without Lean
`log/endstmt.py` reads the export `kernel2/full.txt` with plain Python and prints the end theorem (`log/endstmt.out`): 61 hypotheses, conclusion `esNumber 8 <= 246`, 3 axioms.
`esNumber n` is the infimum of the N such that every finite set of at least N points of the plane in general position contains n points in convex position (`ConvexIndependent` of Mathlib).

**What the hypotheses say.** All 61 are about texts: no assignment satisfies the text. Four of them (`c`, `r208`, `hc`, `hr`) also say that a function of the project yields this text from a list
(`printClauses .. = some _`, `litsBounded .. = true`, `subCnfChecked .. = some _`, `cubeText`, `rowText`). These side conditions are not shown by the proof checkers. They hold because the compiled printers ran through, and a
separate program evaluated them for every entry (see A7).

## Audits by separate readers
Each has its own folder with a report and the raw output. Their evidence was looked at before a line was taken over here.
| audit | result | own check of the evidence | left open by it |
|---|---|---|---|
| A1 encoding: do the formulas say what Lean assumes; axioms, symmetry steps, cube splits | no gap; written proofs S1 to S10, W1 to W9; splits cover all cases, with negative controls | proofs read; covering program run again, same output | clauses of the label, five-row and middle texts were not evaluated on real point sets (their meaning is proved in Lean) |
| A2 generator written from the mathematics only | 4,035 of 4,035 L13 rows unsatisfiable in its own encoding (solver answers); on 300 small cases never "original unsatisfiable, own one satisfiable"; 4 differences explained by its stronger clauses | 129 rows compared by hash | covers the L13 rows only |
| A3 trust list | six weaknesses W1 to W6 | see the table below | |
| A4 refusal and integrity | cause of the refusal confirmed; no passed entry was checked against a wrong file | final script run: 0 deviations, 5,910 of 5,910 texts, 5,917 of 5,917 entries | |
| A5 attempt to refute the finished criteria | 1, 3, 4, 8 not refuted; 4,003 real configurations without a contradiction | outputs read | the public server was not asked for the commit (done afterwards, see the top) |
| A6 second opinion on the kernel weakness | confirmed: five published examples prove False in 4.24.0 without an axiom; 4.33.1 refuses all five; none of the shapes occurs in this proof | outputs read; reason for criterion 2c | 4.33.1 is a repaired version of the same program |
| A7 second program for the printed texts | all 5,917 texts have the same SHA-256 when a program outside Lean writes them (5,237 by a new port of the Lean definitions, 680 by running the original C++ generators again); side conditions hold for all entries | tables counted again; original generators built again, 174 of 174 randomly chosen texts equal (`log/a7check/spot.py`); the ports built again in another folder and run on all entries: 4,035 rows, 416 and 105 cubes, 421 templates and 208 cores equal, side conditions without an exception (`log/a7check/ports.log`) | the 680 five-row and middle texts have no new port; the generators belong to the same project |
| A8 attempt to refute criteria 2, 2b, 2c, 5, 6, 7 from the raw files | none refuted. Own hash of all 52,543 constants equal in the compiled library, in the export and in what the 4.33.1 checker is given; the official replay function accepts the end module and 14 random project modules; text and proof of 382 random entries hashed again, equal; 14 of 14 controls with one checker refusing alone | outputs read, weaknesses compared with the logs | six weaknesses of the tools, below |

**Weaknesses found by A8 (none changes a result).**
- W1: each start of the replay overwrote the log, so the last logs do not show all modules. `keep2.sh` searched the log of every start for FAILED before the next start; the only hit is the one of 13:22 (`log/keep.log`). The axioms come from the separate scan (`log/twice.out`).
- W2: the replay tables hold no time and no hash of the tool, and only the `.olean` part is hashed. No stored part changed after 12:41 (`log/finalcheck.log`).
- W3: `kernel2/k2.py` can forget a failed part if it is started again. See the next section.
- W4: `controls2.py` had no case in which only one checker refuses; A8 ran 14 such cases with stub checkers.
- W5: the exit code of an accepted check is not stored, for both checkers. Only the exact output line counts.
- W6: `check.py` does not compare the hash of lrats with a fixed value. The file has the recorded hash, and its content was last written at 09:29, before the first counted result (10:25:10).

**The restart problem of `kernel2/k2.py`** (SHA-256 d9aedcc8...ab0313, the program that ran criterion 2c in 36 parts). The file is evidence and stays as it is.
- What is wrong: at a new start the program takes from the earlier parts only the numbers of the checked declarations and the lines REFUSED (function `res`). It does not read again how a part ended. A part that printed RECURSOR DIFFERS and
  ended with NOT ACCEPTED has written all its numbers, so after a restart nothing of the failure is left and the program can print KERNEL2 OK. A8 showed this with a damaged recursor: first start KERNEL2 NOT OK, then, after a restart
  before the controls, KERNEL2 OK although all 36 part logs say NOT ACCEPTED (`k2neg.out`, `k2neg-restart.out` of audit A8).
- Two related points: a restart after the controls crashes, because the program takes `ctl.plan` for a numbered part (shown by A8). A part that is stopped for memory after its last number is not run again, so its last line is never written (found by reading
  the program, not by a run).
- Why this result does not depend on it: there was one start (13:39:16, "to do 51607 heavy 0 done 0"); all 36 parts ended by themselves with exit code 0, none was stopped; all 36 part logs end with ACCEPTED and "recursors equal 197 of 197", none contains
  DIFFERS. `log/k2count.py`, which does not use `k2.py`, requires exactly this.
- Before any further use, in a new copy only: count a part only if the last line of its log says ACCEPTED, and run it again in full otherwise; ignore plan files without a number; repeat A8's test with the damaged recursor and a restart.

**Proof files.** `check.py` hashes the same stream of bytes that it sends to both checkers, so a later change of a proof file cannot touch a verdict. Only the text is opened again by the checkers; all texts were hashed again afterwards.

## What still has to be trusted
1. **The kernel of Lean.** Criterion 2 and 2b use version 4.24.0, criterion 2c uses 4.33.1. Both are versions of one program; an error that is in both and that nobody has published would not be seen.
2. **The Lean compiler and runtime** for the printed texts and the four side conditions. A7 repeats this step with programs outside Lean for all 5,917 texts; the two ways agree on every byte. What is left: an error that both ways share.
3. **The two proof checkers.** cake_lpr is verified in HOL4 down to machine code (300 lines of C around it are not); lrats is proved in Lean and compiled. A false acceptance needs the same wrong answer from both programs on the same text.
4. **The scripts**: `check.py` (hash, two checkers, exact line), `mkq.py`, `result.py`, `replay.py`, `k2.py`, and Python. Tested with damaged inputs (criterion 7; controls inside each replay and in `k2.py`), read by A3 to A5.
5. **The machine**: one computer, one operating system, no second run elsewhere.
6. **The three axioms** propext, Quot.sound, Classical.choice, as in almost every proof with Mathlib.

## What was not checked
1. **No person outside the project has read the proof or this record.** There was no run on a second machine. The proof files are not deposited in public.
2. **No independent implementation of the Lean kernel was used** (third-party code, not installed). The kernel of 4.33.1 is a corrected version of the same program.
3. The generator written from the mathematics alone (A2) covers the 4,035 L13 rows only, not the other 1,882 entries.
4. The clauses of the label, five-row and middle texts were not evaluated on real point sets. Their meaning is proved in Lean.
5. The 680 five-row and middle texts were compared with the output of the original generators, which belong to this project; there is no newly written program for them.
6. After the run only 382 randomly chosen entries were unpacked and hashed again, not all proof files. The verdicts do not depend on it (see "Proof files").
7. The 504 project modules, and the library modules recorded before 13:22, were replayed with the version of `ReplayLib.lean` before its last change. The change concerns only the case that had stopped the program.
8. Not replayed by 4.24.0: 74 constants of the project and 4,074 of the library that are marked unsafe or partial. The end theorem uses none of them.
9. Criterion 2c was not among the criteria written before the first run.
10. This check is about the end theorem for 246. The modules with the end theorems for 247 (`Split.Final247`) and 248 (`ES248.Main`) are not below it and were not checked again.

## Files
The numbers above refer to the folder of this check, which holds 113 GB (texts, compiled modules, export) and is kept by the author. The repository gets this record, the result tables, the programs and the small logs, with the same relative paths;
`pair.log` of A4 and `k2neg.out` of A8 are in `audits/`. `SHA256SUMS` lists what is there, `NOT_INCLUDED.sha256` the hashes of the export, the checkers, the printers, the audit reports, `k2neg-restart.out` and the scripts that were left out. The hash of every text and every proof is in `RESULT.tsv`.
The proof files themselves lie outside that folder and are too large for Git. Third-party sources (`log/a3check/`, `cakebuild/`) and the raw folders of the audits are not copied either.
