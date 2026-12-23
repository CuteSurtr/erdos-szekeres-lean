# ES(8) ≤ 287, Lean-checked modulo 5,185 SAT verdicts

**Status (23 December 2026).** Every set of 287 points in general position contains a convex octagon, **modulo four
families of SAT verdicts** (5,185 formulas). The implication is Lean-checked with the axioms `propext`,
`Classical.choice` and `Quot.sound` only. All 5,185 formulas are CERTIFIED, and none is discharged inside Lean.
**Not refereed and not reviewed by any person.** The strongest bound here without any such hypothesis is still
ES(8) ≤ 310.

```lean
theorem ES8H3.esNumber_287_of_texts (c : N66R15Enc.CubesUnsat105R) (r : N66R15Geo.RowCertsUnsat)
    (hc : L13.CubeVerdicts TextUnsat) (hr : L13.RowVerdicts TextUnsat) : esNumber 8 ≤ 287
```

`forces_287_of_texts` states the same as `ForcesConvexNGon 287 8`. The hypotheses are the four families of
[ES(8) ≤ 300](../l13-formal-2026-12-17/README.md), where the table
[verdicts.tsv](../l13-formal-2026-12-17/evidence/verdicts.tsv) gives the hashes of every formula and proof. No new SAT
run was needed for 287.

## The argument

Let N(8, a, b) be the largest number of points with no a-cap, no b-cup and no convex octagon. The verdicts give
u = N(8,6,6) ≤ 54 and C = N(8,5,7) ≤ 42, and word deletion gives T = N(8,6,7) ≤ ⌊9C/4⌋ = 94 (`N67.lean`).

Take n points with no 7-cap and no convex octagon. Let S be the points that start a 7-cup and B those that start a 6-cap.

1. **Sector budget** (`OutgoingDiagram.lean`, `SectorDeficit.lean`): 6n + ρ + ε + 5δ = 882 + 5u + 6T with slacks
   ρ, ε, δ ≥ 0. It counts 126 shifted rows of at most 7 points each.
2. **Exchange** (`BalancedException.lean`): 10T ≤ 490 + 8u + ℓ + 5ε + 5δ, where ℓ is the number of locks. If a point s
   of S ∩ B also ends a 6-cup, then all 7-cups from s end at one point q, and q is the second point of every 6-cap
   from s. This q is the lock of s.
3. **Packing in both directions** (`HorizReflect.lean`, `LockDisjoint.lean`): the reflection (x, y) ↦ (−x, y) gives a
   second set of slacks and locks, marked ′. The intervals between s and q of the two directions are disjoint, so
   12(ℓ + ℓ′) + ε + ε′ + 2u ≤ 4T + δ + δ′.
4. **Sum** (`Verdicts287.lean`): 177n ≤ 28,959 + 195u + 118T. With u = 54 and T = 94 this is n ≤ 285. A projective map
   that removes one point then gives ES(8) ≤ 287.

The same file proves ES(8) ≤ 289 from the 734 formulas of u ≤ 54 alone, and ES(8) ≤ 326 with no SAT hypothesis (weaker
than 310). This route uses no balanced search tree and not Baek's theorem.

## Credit

The 126 shifted rows, the sector budget, the augmentation by locks, the exchange step and the packing of the lock
intervals in one direction (at least five points for each lock) follow the public
[math-rsi](https://github.com/lisresearchgroup/math-rsi) repository (`plugins/happy-ending`, archive of 20 November
2026, read at commit `cf63f01219cbc120ca07ae186f7c301f57c5d5e9`). It uses them for a working bound ES(8) ≤ 294, which its
authors mark as unreviewed. That archive has no Lean files, and none of its files is included here. This record adds
the planar capacities 54 and 94, the reflection together with the disjointness of the lock intervals of the two
directions, and the Lean proofs. A keyword search of that archive found no counterpart of the reflection step; we did not
read all of it. The projective reduction and the state words come from Michael Schroeder's omission method; see
[THIRD_PARTY.md](../../docs/THIRD_PARTY.md).

## Checks

| check | result | file |
|---|---|---|
| cold build of the seven modules, 23 December | all compile, no `sorry`, no new axiom | [build.txt](evidence/build.txt) |
| statements and axioms of the end theorems | `propext`, `Classical.choice`, `Quot.sound` only | [audit287.txt](evidence/audit287.txt) |
| kernel replay at trust level 0, 23 December | 845 declarations, 0 skipped | [replay.txt](evidence/replay.txt) |
| sources | SHA-256 | [sources.sha256](evidence/sources.sha256) |

Both runs were on one machine. The build and the replay import the compiled prerequisite modules of the fresh 23 December
build of all 352 project modules (build record held by the author) and do not check those again.
On 23 December 2026 we removed two conditional instantiations that lay outside the reported results.

## Build

Lean 4.24.0 and Mathlib v4.24.0. `LEAN_PATH` must contain the compiled library, the `L13` modules of
[l13-formal-2026-12-17](../l13-formal-2026-12-17/README.md) and the modules they import: `ES301Rows` (ES301ROWS20261216),
`N857Enc` and `N857Geo` (N857LEAN20261216), and the `N66…` modules (FORMAL20261122). Then, in this directory:

```sh
mkdir -p olean/ES8H3 && export LEAN_PATH="$PWD/olean:$LEAN_PATH"
for m in N67 OutgoingDiagram SectorDeficit HorizReflect LockDisjoint BalancedException Verdicts287; do
  lean -j1 -o olean/ES8H3/$m.olean ES8H3/$m.lean
done
lean -j1 Audit287.lean
```

The build takes about one minute and 3.6 GB of memory.

## What is not checked

- The Lean kernel does not check the 5,185 unsatisfiability facts. They rest on two checkers that run outside it.
- The proof files are too large for Git and are held by the author.
- No person has read the proof.
