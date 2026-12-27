# Status of ES(8) ≤ 246

25 December 2026; verification of 27 December 2026 added. **Audit still in progress.**

- **Lean-checked modulo SAT verdicts.** The Lean kernel checks the whole argument with the axioms `propext`,
  `Classical.choice` and `Quot.sound` only. The theorem depends on 5,917 unsatisfiability statements, and the kernel does not check
  those: 5,509 are the verdicts of [ES(8) ≤ 247](../es8-247-lean-2026-12-25/STATUS.md), and 408 are new. All 5,917 are CERTIFIED:
  `cake_lpr`, run outside Lean, accepted a proof of each.
- **Not refereed, and not reviewed by any person. Not in the paper.** All checks so far come from inside this project.
- **Two checkers.** On 27 December 2026 all 5,917 SAT certificates were checked again, outside Lean, by `cake_lpr` and by `lrats`, a
  second, different checker, proved sound in Lean and run as a compiled program. Both accepted every certificate
  ([table](verification-2026-12-27/RESULT.tsv)). The 5,917 entries have 5,910 different texts.
- The strongest bound here without any SAT hypothesis is still ES(8) ≤ 310.

## Verification of 27 December 2026

This was an internal verification on one machine, not an external review. It started from a clone of commit `64ceaf6ed`. All ten criteria
passed; nine of them were written before the first run, 2c was added during it. No proof was refused in the final count. Record, with the
incidents and the weaknesses of the tools: [VERIFY_246.md](verification-2026-12-27/VERIFY_246.md).

| criterion | result |
|---|---|
| 1. Fresh build of every project module below the end theorem | 504 of 504 modules |
| 2. Replay of these modules in the kernel of Lean 4.24.0 | 504 of 504 modules |
| 2b. The same for the library modules below the end theorem | 4,811 of 4,811 modules |
| 2c. All declarations that the end theorem uses, checked by the kernel of Lean 4.33.1 | 51,607 of 51,607 |
| 3. Statement and axioms of the end theorem | as published; `propext`, `Classical.choice`, `Quot.sound` only |
| 4. List of texts taken from the hypotheses of the built theorem | 5,917 entries, all in the public tables |
| 5. `cake_lpr` on the freshly printed texts and the stored proofs | 5,917 of 5,917 accepted |
| 6. `lrats` on the same texts and proofs | 5,917 of 5,917 accepted |
| 7. Damaged inputs treated as they should be | 26 of 26 |
| 8. Rounded certificate evaluated by a separate program | 244.980769305 < 245 |

What must still be trusted:

1. The kernel of Lean. 4.24.0 and 4.33.1 are versions of one program; an unpublished error in both would not be seen.
2. The Lean compiler and runtime, for the printed texts and for the side conditions in four hypotheses. Programs outside Lean gave the same
   5,917 texts and confirmed the side conditions; an error that both ways share would not be seen.
3. The two proof checkers: that they are not both wrong on the same text.
4. The scripts that connect hashes, texts and verdicts, and Python.
5. One computer and one operating system.
6. The axioms `propext`, `Classical.choice` and `Quot.sound`.

What was not checked:

1. No person outside the project has read the proof or the record. There was no run on a second machine, and the proof files are not
   deposited in public.
2. No independent implementation of the Lean kernel was used.
3. The generator written from the mathematics alone covers the 4,035 level-13 rows only, not the other 1,882 entries.
4. The clauses of the label, five-row and middle-window formulas were not evaluated on real point sets. Their meaning is proved in Lean.
5. For the 680 five-row and middle-window texts there is no newly written program; they were compared with the output of the original
   generators, which belong to this project.
6. After the run only 382 randomly chosen entries were hashed again. The verdicts do not depend on it: the proofs were hashed while the
   checkers read them.
7. The 504 project modules, and the library modules recorded before 13:22, were replayed before the last change of the replay program. The
   change concerns only a case that had stopped the program.
8. The replay in Lean 4.24.0 leaves out 74 constants of the project and 4,074 of the library that are marked unsafe or partial. The end
   theorem uses none of them.
9. The modules with the end theorems for 247 and 248 are not below this theorem and were not checked again.

## Open in the audit

1. Separate programs evaluated the linear-programming certificate again and got the same bound |X| ≤ 244, once without knowing the
   value beforehand: 244.98076943, for the certificate before its numbers were rounded for Lean (records held by the author). The rounded
   certificate has now been evaluated as well (criterion 8). Nobody outside the project has done this.
2. That the printed formulas are the texts in the Lean statements rests on Lean's printer and SHA-256, not on the kernel. All 5,917 texts
   have now been printed from commit `64ceaf6ed`, with the hashes of the tables.
3. The proof files are too large for Git and are held by the author. [verdicts246.tsv](evidence/verdicts246.tsv) gives the
   SHA-256 of every new formula and proof.
4. Everything that is open for [247](../es8-247-lean-2026-12-25/STATUS.md) and [248](../es8-248-lean-2026-12-24/STATUS.md) is also
   open here.

Credit: as for [248](../es8-248-lean-2026-12-24/STATUS.md).

Details: [README.md](README.md).
