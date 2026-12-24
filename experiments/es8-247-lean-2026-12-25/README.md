# ES(8) ≤ 247, Lean-checked modulo 5,509 SAT verdicts

**[STATUS.md](STATUS.md): not refereed, audit still in progress.** Every set of 247 points in general position contains a
convex octagon, modulo SAT verdicts that are checked outside Lean. This package refines the proof of
[ES(8) ≤ 248](../es8-248-lean-2026-12-24/README.md): it uses 82 of its 100 modules and has a new certificate.

The theorem is `TwoCase.Split.esNumber_eight_le_247_of_texts` in [Split/Final247.lean](Split/Final247.lean):

```lean
theorem esNumber_eight_le_247_of_texts (k2 : TextUnsat (OneLetter.Enc.cnf 2 13).dimacs) … : esNumber 8 ≤ 247
```

`forces_247_of_texts` has the same hypotheses and the conclusion `ForcesConvexNGon 247 8`. `TextUnsat t` says that the clauses that
the parser reads from the text `t` have no satisfying assignment. [audit247.txt](evidence/audit247.txt) shows the full statement.

## Hypotheses

| hypotheses | formulas | meaning | hashes |
|---|---|---|---|
| `c`, `r`, `r208`, `rc`, `hc`, `hr` | 5,185 | N(8;6,6) ≤ 54 and N(8;5,7) ≤ 42, as for [287](../es8-287-lean-2026-12-21/README.md) | [verdicts.tsv](../l13-formal-2026-12-17/evidence/verdicts.tsv) |
| `k2` … `k5`, `h4`, `h5`, `l5`, `ll`, `ml`, `l4m2`, `l3m3` | 281 | the new formulas of 248 | [verdicts248.tsv](../es8-248-lean-2026-12-24/evidence/verdicts248.tsv) |
| `vL2` … `vL28`, `vG1p1`, `vU02` … `vU28` | 43 | 43 facts about the two ends of an edge | [verdicts247.tsv](evidence/verdicts247.tsv) |

Here N(8;a,b) is the largest size of a set with no a-cap, no b-cup and no convex octagon. In 248 the hypotheses `c` and `r` speak
about clause lists; here `c`, `r`, `r208` and `rc` speak about printed texts: the whole formula in 628 of the 734 cases, a selected
part of its clauses in the other 106. `parse_text` in `Ends/Main.lean` proves that the parser reads each of the 43 new texts back,
so none of the new hypotheses is true for free.

## The argument

As for 248, one point is removed and |X| ≤ 245 must be shown for the remaining set X, which has no 7-cap and no convex octagon. The
words of the points, the 345 classes of edges, the deletion of classes and the capacities are
[those of 248](../es8-248-lean-2026-12-24/README.md#the-argument). New here:

1. **Facts about both ends of an edge.** Such a fact says: if an edge and the word of one of its ends have certain
   forms, the word of the other end has a certain form too. One fact, G1, is proved in Lean without a SAT verdict
   (`Typed/TwoEnds.lean`). Each of the 43 others follows from one small unsatisfiable formula by a general theorem
   (`Ends/Main.lean`, `Ends/Split.lean`). Every fact is also used for the mirror image. The tables in `Ends/` contain ten further facts, which are not used and have no verdict in this package.
2. **Split classes.** The classes of edges are divided according to these facts, and two more facts, proved in Lean without a
   SAT verdict, make their conditions stronger (`Split/Facts.lean`, `Split/Edges.lean`). This gives a list of 2,274 split classes, and
   every edge of X belongs to at least one of them. The points that a choice of split classes does not delete still form a labelled
   system (`Split/Edges.lean`, `Split/RowsH5.lean`).
3. **The last two points.** The last point starts no edge and the last but one starts only one, so their words are known
   (`Split/EndsCount.lean`).
4. **Count.** A certificate from linear programming combines 4,349 inequalities on the words with the capacity 54, the bound of five on
   the lock points, an inequality between the numbers of points of two kinds (`|L| ≤ |V|`, `Typed/Count.lean` of 248) and the words of
   the last two points and gives |X| ≤ 245.998954190, so |X| ≤ 245. In 322 of the inequalities every class
   is deleted at one of its ends, so at most one point is left. The kernel recomputes the certificate in exact integers
   (`Split/A245N*.lean`, `Split/Cover.lean`, `Split/Sound.lean`). The general files also allow capacities that need a rule on
   slopes, H5; this certificate uses none.

The files `Split/A245N*.lean`, `Split/Final247.lean` and the tables in `Ends/` are generated. The generators are not
included, and no proof trusts them.

## Checks

| check | result | file |
|---|---|---|
| build of the 52 modules from this directory, after the 100 modules of 248 | all compile, no `sorry`, no new axiom | [build.txt](evidence/build.txt) |
| kernel replay at trust level 0 | 52 of 52 modules | [replay.txt](evidence/replay.txt) |
| statement and axioms of the end theorems | `propext`, `Classical.choice`, `Quot.sound` only | [audit247.txt](evidence/audit247.txt) |
| sources | SHA-256 | [sources.sha256](evidence/sources.sha256) |
| the 43 new formulas | printed by Lean from this package; 43 of 43 proofs accepted by both checkers; SHA-256 of text and proof | [verdicts247.tsv](evidence/verdicts247.tsv) |
| control: each of the 43 proofs cut in half | refused by both checkers, 43 of 43 | [control247.tsv](evidence/control247.tsv) |

CaDiCaL 2.1.3 wrote the 43 proofs on 24 December 2026. The two checkers are `cake_lpr` and `lrats`, the same programs as for
[248](../es8-248-lean-2026-12-24/README.md#checks); both read the printed texts. The column `lrats_steps` is the number of added clauses
that `lrats` checked. All checks in this table were run on 25 December 2026 (Korean time) on one machine. The 100 modules of 248 were compiled again from this
repository for this build. The other prerequisites are compiled modules whose sources are the same as in this repository; they were
not compiled again here.

## Build

Lean 4.24.0 and Mathlib v4.24.0. Set up `LEAN_PATH` as for [248](../es8-248-lean-2026-12-24/README.md#build). Then, in this directory:

```sh
../es8-248-lean-2026-12-24/build.sh OUT   # the 100 modules of 248
./build.sh OUT                            # the 52 modules, into the same directory; 20 minutes on one core, 6 GB of memory
./build.sh -r OUT                         # replay in the kernel
LEAN_PATH="OUT:$LEAN_PATH" lean -j1 Audit247.lean
```

To print the 43 formulas into an existing directory TEXTS and compare them with the table:

```sh
DIR=TEXTS LEAN_PATH="OUT:$LEAN_PATH" lean -j1 Print247.lean
sha256sum TEXTS/*.cnf
```
