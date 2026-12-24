# Status of ES(8) ≤ 248

25 December 2026. **Audit still in progress.**

- **Lean-checked modulo SAT verdicts.** The Lean kernel checks the whole argument with the axioms `propext`,
  `Classical.choice` and `Quot.sound` only. The theorem has 5,466 unsatisfiability statements as hypotheses, and the kernel
  does not check those: 5,185 are the verdicts of [ES(8) ≤ 287](../es8-287-lean-2026-12-21/README.md), and 281 are new. All
  5,466 are CERTIFIED: `cake_lpr`, run outside Lean, accepted a proof of each.
- **Not refereed, and not reviewed by any person.** All checks so far come from inside this project.
- **Two checkers.** Since 25 December all 281 new formulas have also passed a second, different checker, proved sound in Lean
  ([table](evidence/second_checker248.tsv)). The 5,185 older verdicts passed two checkers earlier; their proofs were not run
  again for 248.
- The strongest bound here without any SAT hypothesis is still ES(8) ≤ 310.

Open in the audit:

1. The linear-programming certificate was evaluated again by separate programs with the same result (record held by the
   author), but this second evaluation was not blind, and nobody outside the project has done one.
2. That the printed formulas are the texts in the Lean statements rests on Lean's printer and SHA-256, not on the kernel.
3. The proof files are too large for Git and are held by the author. [verdicts248.tsv](evidence/verdicts248.tsv) gives the
   SHA-256 of every new formula and proof.

Credit for what the proof uses:

- **Michael Schroeder**, omission method: the projective reduction of Tóth and Valtr in the form without a 7-cap, and the words of points.
- **MathRSI** ([math-rsi](https://github.com/lisresearchgroup/math-rsi)): the shifted rows of at most seven points, and the
  locks. Its authors mark their working bound ES(8) ≤ 294 as unreviewed.
- **Jineon Baek**: the bound of 22 points used for the one-letter windows, from the adapted Lean port in this repository.

Details: [README.md](README.md), [THIRD_PARTY.md](../../docs/THIRD_PARTY.md).
