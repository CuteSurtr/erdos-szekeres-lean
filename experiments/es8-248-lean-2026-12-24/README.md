# ES(8) ≤ 248, Lean-checked modulo 5,466 SAT verdicts

**[STATUS.md](STATUS.md): not refereed, audit still in progress.** Every set of 248 points in general position contains a
convex octagon, modulo SAT verdicts that are checked outside Lean.

```lean
theorem ES248.forces_248_of_texts
    (k2 : TextUnsat (OneLetter.Enc.cnf 2 13).dimacs) (k3 : TextUnsat (OneLetter.Enc.cnf 3 17).dimacs)
    (k4 : TextUnsat (OneLetter.Enc.cnf 4 20).dimacs) (k5 : TextUnsat (OneLetter.Enc.cnf 5 22).dimacs)
    {accept} (sound : ∀ t, accept t → TextUnsat t)
    (c : N66R15Enc.CubesUnsat105R) (r : N66R15Geo.RowCertsUnsat)
    (hc : L13.CubeVerdicts accept) (hr : L13.RowVerdicts accept)
    (h4 : ∀ P ∈ B5Text.patterns B5Text.cores4, TextUnsat (B5Text.cube4 P).dimacs)
    (h5 : ∀ P ∈ B5Text.patterns B5Text.cores5, TextUnsat (B5Text.cube5 P).dimacs)
    (l5 : TextUnsat LockPts.lockText) (ll : TextUnsat SixPts.ll.text) (ml : TextUnsat SixPts.ml.text)
    (l4m2 : TextUnsat Five.l4m2) (l3m3 : TextUnsat Five.l3m3) : ForcesConvexNGon 248 8
```

`TextUnsat t` says that the clauses that the parser reads from the text `t` have no satisfying assignment.
`TwoCase.Wide.esNumber_eight_le_248_of_verdicts` states the same as `esNumber 8 ≤ 248`.

## Hypotheses

| hypotheses | formulas | meaning | hashes |
|---|---|---|---|
| `c`, `r`, `hc`, `hr` | 5,185 | N(8;6,6) ≤ 54 and N(8;5,7) ≤ 42, as for [287](../es8-287-lean-2026-12-21/README.md) | [verdicts.tsv](../l13-formal-2026-12-17/evidence/verdicts.tsv) |
| `k2` … `k5` | 4 | windows with 2, 3, 4, 5 rows hold at most 12, 16, 19, 21 points | [verdicts248.tsv](evidence/verdicts248.tsv) |
| `h4`, `h5` | 16 + 256 | certain sets of four and five rows hold at most 20 and 23 points | the same |
| `l5`, `ll`, `ml`, `l4m2`, `l3m3` | 5 | a set and its mirror image have at most five lock points together | the same |

Here N(8;a,b) is the largest size of a set with no a-cap, no b-cup and no convex octagon. CaDiCaL 2.1.3 wrote an LRAT proof for
every new formula, and `cake_lpr` (SHA-256 `c14ff49853e890436d6a2fbf66a85b9492dad1dcd2d76254f16a89f2236c8a54`) printed
`s VERIFIED UNSAT` for it. The Lean files `ES248/Dimacs.lean` and
`ES248/Main.lean` prove that the parser reads the printed texts back, so none of the new hypotheses is true for free.

## The argument

1. **Reduction.** A projective map removes one point; the remaining set X has no 7-cap and no convex octagon. It is enough to
   show |X| ≤ 246.
2. **Words.** Every point gets a word in a 5 × 6 box, from the longest caps and cups that start with each edge at the point,
   and a second word from the mirror image. The words grow along caps and cups. This is a *labelled system*
   (`TwoCase/System.lean`).
3. **Locks.** K is the set of points that start a 7-cup and a 6-cap and end a 6-cup, and L is the set of their lock points.
   The words of these points can be changed so that the result is again a labelled system (`TwoCase/Lock.lean`).
4. **Deleting classes of edges.** The edges fall into 345 classes. For any choice of classes, the points that the choice does
   not delete still form a labelled system, with changed words (`Typed/Interval.lean`, `Wide/Interval.lean`).
5. **Capacities.** In every labelled system a family of words holds a limited number of points: one-letter windows
   (`OneLetter/`), five-row families (`B5Text/`, `Tree/`), boxes, and the lock points (`LockPts/`, `SixPts/`, `Five/`).
6. **Count.** Steps 4 and 5 give linear inequalities. A certificate from linear programming combines 4,539 inequalities on the words
   with the capacity 54, the bound of five on the lock points and an inequality between the numbers of points of two kinds
   (`|L| ≤ |V|`, `Typed/Count.lean`) and gives
   |X| ≤ 246.971541310, so |X| ≤ 246. The kernel recomputes the certificate in exact integers (`Wide/A248*.lean`,
   `Wide/Sound.lean`).

Some comments use internal labels (Theorem A, B, E, K6, F, Lemma 1, and so on). The Lean statements do not need them. The generators named in some comments
(`gen_rows.py`, `gentab.py`, `gsq14.cpp`, `gsqh.cpp`) are not included: their output is in the Lean files, or Lean prints it
again, and no proof trusts them.

## Checks

| check | result | file |
|---|---|---|
| build of the 100 modules into an empty directory | all compile, no `sorry`, no new axiom | [build.txt](evidence/build.txt) |
| kernel replay at trust level 0 | 100 of 100 modules | [replay.txt](evidence/replay.txt) |
| statements and axioms of the end theorems | `propext`, `Classical.choice`, `Quot.sound` only | [audit248.txt](evidence/audit248.txt) |
| sources | SHA-256 | [sources.sha256](evidence/sources.sha256) |
| the 281 new formulas | SHA-256 of text and proof, number of accepted `cake_lpr` runs | [verdicts248.tsv](evidence/verdicts248.tsv) |
| second checker | 281 of 281 proofs accepted, same hashes | [second_checker248.tsv](evidence/second_checker248.tsv) |

The second checker is `lrats`, a streaming LRAT checker proved sound in Lean 4
([source and controls](../../archive/es7-2026-10-19/results/LEANLRAT20261125/stream/README.md); SHA-256 of the program
`79f0aa0291552ee23236e20d164a1ab2da5250ad8008b53e6caeb699fbbded66`). It ran on 25 December 2026 (Korean time) as a compiled program outside
the kernel. What it proves about a text is, word for word, the hypothesis `TextUnsat` of the theorem above. Its 16 controls
gave the expected answers before the run ([output](evidence/second_checker_controls.txt)). In a first pass the pipe to the
checker broke off for four proofs, so that it read no proof steps and refused them (record held by the author); the table
shows the complete second pass over all 281.

All other runs were on 23 and 24 December 2026, and all runs were on one machine. Before this build, the
seven `ES8H3` modules were compiled again from the same sources. The other prerequisites are the compiled modules of a fresh clone of the public repository; their sources
are the same as in this repository, and they were not compiled again here.

## Build

Lean 4.24.0 and Mathlib v4.24.0. Build the prerequisites first with the block *Conditional theorem for 287* of the
[main README](../../README.md#conditional-theorem-for-287). Replace its `work=$(mktemp -d)` by a
fixed new directory, so that `$work/olean` is kept, and set `LEAN_PATH` as in its last lines. Then, in this directory:

```sh
./build.sh OUT        # compile; about 17 minutes on one core, 6 GB of memory
./build.sh -r OUT     # replay in the kernel
LEAN_PATH="OUT:$LEAN_PATH" lean -j1 Audit248.lean
```

To print formulas and compare them with the table:

```sh
LEAN_PATH="OUT:$LEAN_PATH" lean --run Print248.lean DIR small sq302_1111 c5_00000000
sha256sum DIR/*.cnf
```
