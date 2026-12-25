# Status of ES(8) ≤ 247

25 December 2026. **Audit still in progress.**

- **Lean-checked modulo SAT verdicts.** The Lean kernel checks the whole argument with the axioms `propext`,
  `Classical.choice` and `Quot.sound` only. The theorem has 5,509 unsatisfiability statements as hypotheses, and the kernel
  does not check those: 5,466 are the verdicts of [ES(8) ≤ 248](../es8-248-lean-2026-12-24/STATUS.md), and 43 are new. All
  5,509 are CERTIFIED: `cake_lpr`, run outside Lean, accepted a proof of each.
- **Not refereed, and not reviewed by any person. Not in the paper.** All checks so far come from inside this project.
- **Two checkers.** All 43 new formulas have also passed a second, different checker, proved sound in Lean
  ([table](evidence/verdicts247.tsv)). The 5,466 older verdicts passed two checkers earlier; their proofs were not run again for 247.
- The strongest bound here without any SAT hypothesis is still ES(8) ≤ 310.

Open in the audit:

1. Separate programs evaluated the linear-programming certificate again and got the same bound |X| ≤ 245, once without knowing the
   value beforehand: 245.99895431, for the certificate before its numbers were rounded for Lean (records held by the author). Nobody outside the project has done this.
2. That the printed formulas are the texts in the Lean statements rests on Lean's printer and SHA-256, not on the kernel.
3. The proof files are held by the author. [verdicts247.tsv](evidence/verdicts247.tsv) gives the SHA-256 of every new
   formula and proof.
4. Everything that is open for [248](../es8-248-lean-2026-12-24/STATUS.md) is also open here.

Credit: as for [248](../es8-248-lean-2026-12-24/STATUS.md).

Details: [README.md](README.md).
