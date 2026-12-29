# N(8;6,6) ≤ 53, and ES(8) ≤ 245 as a consequence (28 and 29 December 2026)

**State: Lean-checked modulo SAT verdicts; every verdict is CERTIFIED by two different checkers. Internal check on one machine.
Not refereed, not reviewed by any person, not in the paper.** The public pages and the paper of this repository
still state ES(8) ≤ 246; nothing on them was changed for this record.

N(8;6,6) is the largest number of points in general position without a 6-cap, a 6-cup and a convex octagon. The bound so far was
54 (part of [ES(8) ≤ 246](../es8-246-lean-2026-12-25/README.md)). The largest known example has 50 points, so N(8;6,6) is between
50 and 53. Whether 53 is new against the literature was not checked again.

## Statements

```lean
theorem N66L16.n66_bound_53 (cubes : ∀ c ∈ tree609.leaves, ¬ EncB.DimacsSatisfiable (fullCnf16 R16 c))
    (rows : N66R15Geo.RowCertsUnsat) : OmissionZRow.N66Bound 53
theorem ES245.esNumber_eight_le_245_of_texts (k2 …) … (cubes : …) … : esNumber 8 ≤ 245
```

- [Statement.lean](lean/src/N66L16/Statement.lean) also writes the first conclusion out: every `Configuration n` without 6-cap,
  6-cup and convex octagon has n ≤ 53. [Final245.lean](lean/src/ES245/Final245.lean) has the second theorem.
- The second theorem has 61 hypotheses. 60 are those of the 246 theorem; only no. 4 differs, where the 105 cubes for 54 are
  replaced by the 609 cubes for 53. The two theorems were compared as Lean terms ([output](gate/audit245/statement245.out)).
- Axioms of both: `propext`, `Classical.choice`, `Quot.sound`. No `sorry`.

## Why it holds

1. **54 points leave at most 16 states unused.** Every point has one of 70 states, different points have different states, and two
   states are always used. A set of 54 points therefore uses 54 of the 70. The formula says: a set in the class exists that leaves
   at most 16 states unused.
2. **Normal form.** Reversal (x → −x) and exchange of caps and cups keep the class. They allow two extra conditions on one and the
   same set: the exchange block and the mirror block of the formula.
3. **Rows.** 15,648 lists of states cannot occur together. Lean derives all of them from 629 small formulas that were refuted in
   November.
4. **609 cubes.** The formula (39,017,853 clauses on the geometry, 17,466 on rows, counter and normal form) is split by which
   states are used. The cubes are the leaves of one split tree, so they cover every case.
5. **245.** In the count of 246 the capacity 54 of two families becomes 53, with the same multipliers. The value falls from
   48996153861/200000000 = 244.980769305 to 121917446317/500000000 = **243.834892634 < 244**, so at most 243 points remain after
   the removal of one point, and ES(8) ≤ 245. Lean evaluates this; [es245_value.py](lean/tools/es245_value.py) gives the same two fractions.

The proofs are in [lean/GATE.md](lean/GATE.md) (list of lemmas, written before the run; sections 7 and 8 are the later steps) and
in the Lean files. GATE.md says that the 609 verdicts are not established: that was so when it was written.

## Results

| what | result | label |
|---|---|---|
| cubes accepted by `cake_lpr` (exact line `s VERIFIED UNSAT`), every clause found in the frozen text | 609 of 609: 556 from this run, 45 from the pilot of 28 December, 8 from its symmetry control | CERTIFIED |
| the same 609 stored proofs, unpacked again, given to the second checker `lrats` | 609 of 609 | CERTIFIED |
| formula of each certificate bound to the Lean formula of its cube (`l16cert`, compiled Lean) | 609 of 609 | COMPUTED |
| 629 row formulas, checked again by `cake_lpr`; hashes equal to the texts that Lean prints | 629 of 629 | CERTIFIED |
| texts of the 246 theorem that the 245 theorem uses | 5,812 of 5,812; verdicts of both checkers of [27 December](../es8-246-lean-2026-12-25/verification-2026-12-27/VERIFY_246.md), not run again | CERTIFIED |
| 49 + 3 Lean files compiled into an empty folder | all | PROVED, modulo the verdicts |

No satisfiable cube, no refused proof, no open cube. Table with all hashes: [CERTS.tsv](tables/CERTS.tsv). Final count:
[final.out](tables/final.out), written by [final.py](programs/final.py).

## Checks before the run

- All texts were frozen first: [FREEZE.sha256](freeze/FREEZE.sha256), [texts_L16.sha256](freeze/texts_L16.sha256).
- A second reading that did not get the argument derived again, from the definitions, that the cubes cover every case and that the
  normal form, the mirror block and the 76 rows added by the pilot lose nothing: [FRESH.md](gate/second-reading/FRESH.md). It is not an independent review: the
  reader is not a person, and the sources it had to read contain a few comments with the project's reasoning.
- With the bound lowered to the size of known maps the texts are satisfied: 628 assignments, for 426 of the 609 cubes. **The other
  183 cubes have no such witness.** One size further down all 267 tried assignments are refused.
- Damaged inputs (changed byte, cut proof, missing verdict, wrong cube, changed literal) were refused by the scripts and by `l16cert`.

## Cost and incidents

About 204 CPU-hours of 350 allowed (cubes 173, second checker 25, the rest Lean, binding and lost work). The 556 new proofs take 137 GB.

- The memory limit of 42.6 GB was exceeded seven times for a short time (at most 46.0 GB). One job was stopped each time and repeated.
- The driver was changed twice during the run: another split between solving and checking, and a repair (two finished processes had
  not been noticed, so two slots stood idle). Versions: `gate/camp_v1.py`, `gate/camp_v2.py`, `programs/camp.py`.
- For cube `ooohho_40h_52o_46o_44o_45o_39o` the file that says "solved" was written by hand from the solver's log. Its proof
  passed both checkers like all others.
- The script for the row formulas first used wrong names for 104 files and the wrong form of one formula; repaired and repeated.
- `gate/audit245/bridge.out` ends with an error: an extra print command named a constant that does not exist. The lines above it are the result.

## What must be trusted, and what was not checked

- The kernel of Lean 4.24.0, the three axioms, the Lean compiler for `l16cert` and `lrats`, `cake_lpr`, SHA-256, the scripts that join the tables, one computer.
- **The new Lean files were not replayed in the kernel and not checked by the kernel of a later Lean version.** For 246 both was done.
- No person has reviewed the new proofs.
- The certificates of the pilot and of this run were made on the same machine by the same project.

## Files

| folder | content |
|---|---|
| `lean/` | sources (`src/N66L16`, `src/ES245`), tools, logs of the two clean builds, [ROWS629.tsv](lean/ROWS629.tsv), [ES245_TEXTS.tsv](lean/ES245_TEXTS.tsv) |
| `freeze/` | generator, cubes, hashes of all texts, sources of the tools |
| `tables/` | certificates, binding, cover, cost per job, hash list of the end state |
| `programs/`, `rows/` | driver, second check, final count, row formulas checked again |
| `gate/` | second reading, satisfiable tests, comparison of the 245 and 246 theorems |

`SHA256SUMS` covers every file here. The files are unchanged copies from the working folder, so paths in them point to the machine of the run.
**Not in Git:** the 609 proofs and formulas (hashes in CERTS.tsv), the formula texts, `geometry.txt`, the tails and the binaries (hashes in
FREEZE.sha256), oleans, the log of the run (hashes in [NOT_INCLUDED.sha256](NOT_INCLUDED.sha256)).
The Lean files are not part of the build of the repository. They were compiled by `lean/tools/rebuild.sh` and `lean/tools/lc245.sh`
against the libraries of the November packages and of the 246 verification.

To check one stored cube again: `programs/second/check2.sh DIR/` (second checker) or `freeze/tool/cert53.sh DIR ID` (whole chain).
