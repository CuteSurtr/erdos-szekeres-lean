# ES(8) ≤ 246, Lean-checked modulo 5,917 SAT verdicts

**[STATUS.md](STATUS.md): not refereed, audit still in progress.** Every set of 246 points in general position contains a convex octagon,
modulo SAT verdicts that are checked outside Lean. This package refines the proofs of [ES(8) ≤ 248](../es8-248-lean-2026-12-24/README.md)
and [ES(8) ≤ 247](../es8-247-lean-2026-12-25/README.md). It imports 82 of the 100 modules of 248 and 27 of the 52 modules of 247, and it has
43 modules of its own: six new capacities and a new certificate.

The theorem is `TwoCase.Split.esNumber_eight_le_246_of_texts` in [Split/Final246.lean](Split/Final246.lean):

```lean
theorem esNumber_eight_le_246_of_texts (k2 : TextUnsat (OneLetter.Enc.cnf 2 13).dimacs) … : esNumber 8 ≤ 246
```

`forces_246_of_texts` has the same hypotheses and the conclusion `ForcesConvexNGon 246 8`. `TextUnsat t` says that the clauses that the
parser reads from the text `t` have no satisfying assignment. [audit246.txt](evidence/audit246.txt) shows the full statement.

## Hypotheses

The theorem has 61 hypotheses. The first 60 are, word for word, those of 247.

| hypotheses | formulas | meaning | hashes |
|---|---|---|---|
| `c`, `r`, `r208`, `rc`, `hc`, `hr` | 5,185 | N(8;6,6) ≤ 54 and N(8;5,7) ≤ 42, as for [287](../es8-287-lean-2026-12-21/README.md) | [verdicts.tsv](../l13-formal-2026-12-17/evidence/verdicts.tsv) |
| `k2` … `k5`, `h4`, `h5`, `l5`, `ll`, `ml`, `l4m2`, `l3m3` | 281 | the new formulas of 248 | [verdicts248.tsv](../es8-248-lean-2026-12-24/evidence/verdicts248.tsv) |
| `vL2` … `vL28`, `vG1p1`, `vU02` … `vU28` | 43 | the new formulas of 247: 43 facts about the two ends of an edge | [verdicts247.tsv](../es8-247-lean-2026-12-25/evidence/verdicts247.tsv) |
| `d27` | 408 | six middle windows hold at most 27 points each | [verdicts246.tsv](evidence/verdicts246.tsv) |

Here N(8;a,b) is the largest size of a set with no a-cap, no b-cup and no convex octagon. The hypothesis `d27` says for each of the 408
cases in the list `Mid.cubesX Mid.split5` that its formula, printed as a text, is unsatisfiable. `unsat_of_text` in `ES248/Dimacs.lean`
(package 248) proves for every formula that a verdict on the printed text is a verdict on the formula. So `d27` is not vacuous: it implies
that the 408 formulas are unsatisfiable.

## The argument

As for 247, one point is removed and |X| ≤ 244 must be shown for the remaining set X, which has no 7-cap and no convex octagon. The words of
the points, the 345 classes of edges, the deletion of classes and the older capacities are [those of
248](../es8-248-lean-2026-12-24/README.md#the-argument). The facts about the two ends of an edge, the 2,274 split classes and the words of
the last two points are [those of 247](../es8-247-lean-2026-12-25/README.md#the-argument). New here:

1. **Middle windows.** A word in the 5 × 6 box is a set of five of the letters 1, …, 11. Four letters between 2 and 10 define a *row* of 11
   words: the seven sets that contain all four letters, and the four sets that contain 1, 11 and three of the four letters. Fix a set D of
   two of the letters 7, 8, 9, 10. The six rows defined by D and two of the letters 3, 4, 5, 6 form a *middle window*; it has 50 words.
   There are six such windows, one for each D (`Mid/Defs.lean`, `Split/Ext.lean`).
2. **Rule H5** (not the hypothesis `h5`). An edge is a pair of points, ordered by x-coordinate. In a labelled system every edge has a label,
   a pair of numbers. Rule H5 speaks about two edges that end at the same point: for the edge with the larger slope, the first number is not
   larger and the second is not smaller (`B5Text/H5.lean` of 247). All labelled systems that occur in the count obey the rule
   (`Split/RowsH5.lean` of 247).
3. **New capacity.** Each of the six windows holds at most 27 points in every labelled system without a convex octagon that obeys rule H5
   (`MidH/Main212.lean`, `high212_of_run` in `Split/Ext.lean`). In each mirror image D lies below the block 6, 7, 8, 9, with two free
   letters below the block and one above it. The formula depends only on these numbers, so one formula serves all six windows. It says that
   at least 28 points without a convex octagon form a labelled system, have words in six such rows and obey the rule in mirror form, for
   edges that start at the same point. It also contains the known bounds 7, 12 and 16 for certain sets of one, two and three of the rows (12
   and 16 come from `k2` and `k3`).
4. **408 cases.** Eight of the 50 words lie in three rows each. The formula is divided into 93 cases by which of these eight words occur: 37
   cases with at most two of them, and 56 cases that fix the first three that occur. Five of the 93 cases are divided again, each into 64
   parts, by which of six further words occur. This gives 88 + 5 · 64 = 408 formulas. Lean proves that the 93 cases cover all possibilities
   (`cubes212H_cover` in `MidH/Run212.lean`) and that the 64 parts do (`unsat_of_signs` in `MidH/Split.lean`).
5. **Count.** A certificate from linear programming combines 3,510 inequalities on the words with the capacity 54, the bound of five on the
   lock points, two inequalities between the numbers of points of three kinds (`|L| ≤ |V|` and `|L| ≤ |K|`, `Typed/Count.lean` of 248; K and
   L as there, V the set of last-but-one points of the 7-cups that lead from the latest owner of a lock point to that point) and the words
   of the last two points and gives |X| ≤ 244.980769305, so |X| ≤ 244. A new middle window is used in 170 of the inequalities. In 356
   others, for every class of edges one of the two ends is deleted, so no edge and at most one point is left. The kernel recomputes the
   certificate in exact integers (`Split/A244*.lean`, with `Split/Cover.lean` and `Split/Sound.lean` of 247).

The files `Mid/T212a.lean`, `Mid/T212b.lean`, `Split/A244*.lean` (except `Split/A244Stat.lean`) and `Split/Final246.lean` are generated. The
generators are not included, and no proof trusts them.

Some material is not used by the theorem. `Mid/` treats middle windows of every shape, in every box up to 5 × 6 and also without rule H5:
for example `Mid.cube`, `Mid.capacity` and `Mid.mid212` (`Mid/Formula.lean`, `Mid/Reduce.lean`, `Mid/Main212.lean`) are the formulas and
theorems without the rule. No verdict in this package belongs to them, and the theorem does not depend on them.

## Checks

| check | result | file |
|---|---|---|
| build of the 43 modules from this directory, after the modules of 248 and 247 | all compile, no `sorry`, no new axiom | [build.txt](evidence/build.txt) |
| kernel replay at trust level 0 | 43 of 43 modules | [replay.txt](evidence/replay.txt) |
| statement and axioms of the end theorems | `propext`, `Classical.choice`, `Quot.sound` only | [audit246.txt](evidence/audit246.txt) |
| sources | SHA-256 | [sources.sha256](evidence/sources.sha256) |
| the 408 new formulas | 408 of 408 proofs accepted by both checkers; SHA-256 of text and proof | [verdicts246.tsv](evidence/verdicts246.tsv) |
| control: three of the texts, printed by Lean from this package, with their proofs, and with each proof cut in half | both checkers accept the complete proofs and refuse the halves | [control246.tsv](evidence/control246.tsv) |

CaDiCaL 2.1.3 wrote the 408 proofs on 24 and 25 December 2026, in about 99 hours of solver time. In all 408 cases it refuted a smaller
formula, without the clauses that restrict the signs of the four triples of any four points. The steps that the refutation uses were then
renumbered for the full text; the others were left out. The two checkers are `cake_lpr` and `lrats`, the same programs as for
[248](../es8-248-lean-2026-12-24/README.md#checks); both read the full texts and the renumbered proofs. The column `lrats_steps` is the
number of added clauses that `lrats` checked. A text has about 90 MB; uncompressed, a proof has between 46 MB and 4.6 GB, and all 408 have
264 GB. They are too large for Git and are held by the author.

`Print246.lean` prints the 408 names of the table and any chosen text. Five of the texts were printed with it, and their hashes are those of
the table. All 408 texts had been printed before with an earlier version of these modules, again with the same hashes; its end theorem has
the same statement, and all definitions that the statement uses are the same.

The build, the replay, the audit and the control were run on 25 December 2026 (Korean time), all on one machine. The modules of 248 and 247
were compiled from this repository on the same day; since then only comments changed in three modules of 247. The other prerequisites are
compiled modules whose sources are the same as in this repository; they were not compiled again here.

## Build

Lean 4.24.0 and Mathlib v4.24.0. Set up `LEAN_PATH` as for [248](../es8-248-lean-2026-12-24/README.md#build). Then, in this directory:

```sh
../es8-248-lean-2026-12-24/build.sh OUT   # the 100 modules of 248
../es8-247-lean-2026-12-25/build.sh OUT   # the 52 modules of 247, into the same directory
./build.sh OUT                            # the 43 modules, into the same directory; 9 minutes on one core, 6 GB of memory
./build.sh -r OUT                         # replay in the kernel
LEAN_PATH="OUT:$LEAN_PATH" lean -j1 Audit246.lean
```

To print formulas into an existing directory TEXTS and compare them with the table (about four minutes for each text):

```sh
LEAN_PATH="OUT:$LEAN_PATH" lean -j1 Print246.lean        # the 408 names
DIR=TEXTS NAMES="10000000 0110001*" LEAN_PATH="OUT:$LEAN_PATH" lean -j1 Print246.lean
sha256sum TEXTS/*.cnf
```
