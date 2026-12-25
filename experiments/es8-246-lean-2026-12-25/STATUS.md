# Status of ES(8) ≤ 246

25 December 2026. **Audit still in progress.**

- **Lean-checked modulo SAT verdicts.** The Lean kernel checks the whole argument with the axioms `propext`,
  `Classical.choice` and `Quot.sound` only. The theorem depends on 5,917 unsatisfiability statements, and the kernel does not check
  those: 5,509 are the verdicts of [ES(8) ≤ 247](../es8-247-lean-2026-12-25/STATUS.md), and 408 are new. All 5,917 are CERTIFIED:
  `cake_lpr`, run outside Lean, accepted a proof of each.
- **Not refereed, and not reviewed by any person. Not in the paper.** All checks so far come from inside this project.
- **Two checkers.** All 408 new formulas have also passed a second, different checker, proved sound in Lean
  ([table](evidence/verdicts246.tsv)). The 5,509 older verdicts passed two checkers earlier; their proofs were not run again for 246.
- The strongest bound here without any SAT hypothesis is still ES(8) ≤ 310.

Open in the audit:

1. Separate programs evaluated the linear-programming certificate again with the same result, once without knowing the value
   beforehand (records held by the author). Nobody outside the project has done this.
2. That the printed formulas are the texts in the Lean statements rests on Lean's printer and SHA-256, not on the kernel.
3. The proof files are too large for Git and are held by the author. [verdicts246.tsv](evidence/verdicts246.tsv) gives the
   SHA-256 of every new formula and proof.
4. Everything that is open for [247](../es8-247-lean-2026-12-25/STATUS.md) and [248](../es8-248-lean-2026-12-24/STATUS.md) is also
   open here.

Credit: as for [248](../es8-248-lean-2026-12-24/STATUS.md).

Details: [README.md](README.md).
