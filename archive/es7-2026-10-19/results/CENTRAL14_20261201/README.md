# CENTRAL14_20261201: a 14-element nonrealizable sign table with a half-turn symmetry (1 December 2026, KST)

**Result (Lean-checked; standard axioms only, no SAT input, no native evaluation).** An explicit uniform, acyclic
rank-three sign table on the labels 0, …, 13 is invariant under i ↦ 13 − i, satisfies the three-term Grassmann–Plücker
sign conditions and has no seven labels all of whose four-subsets are convex (`Central14Witness.finite_checks`). **No map
from the labels to points of the real plane has these orientation signs** (`Central14Witness.no_realization`). It is a
companion of RESULTS row C11 ([MINIMAL12LEAN_20261201](../MINIMAL12LEAN_20261201/README.md),
[docs/MINIMAL12_OBSTRUCTION.md](../../../../docs/MINIMAL12_OBSTRUCTION.md)), not part of it.

**Second file (Lean-checked, standard axioms).** `CentralAreaObstructions`: for each listed pattern of orientation signs
on 14 or 16 points in antipodal pairs, no real points have these signs, because a signed sum of the triangle areas is
identically zero. The file has six theorems; `central14_0` and `central14_1` are the same statement, so there are **five
different patterns**.

**Not claimed.**
- **Points of the plane only.** There is no statement about vectors in ℝ³ or about the reorientation class. (For an acyclic
  table, vectors can be moved into an affine chart by a standard argument; Lean has it for C11 only.)
- **No minimality.** Whether the proper minors are realizable is not shown. Earlier attempts to realize deletions of a pair
  did not settle it.
- The finite checks are Boolean programs on lists of natural-number labels, evaluated by `decide` in the kernel. They are
  not stated for a general oriented-matroid structure. That the three-term conditions imply the chirotope axioms for a
  uniform table is standard and not in Lean (the Python check below tests the full exchange condition).
- `CentralAreaObstructions` excludes only the listed patterns. Nothing here concerns 28, 32 or 34 points or ES(7).
- Historical novelty is **not established**. Unrealizable combinatorial symmetry is classical: J. Richter-Gebert, *Two
  interesting oriented matroids* (1996), Theorem 3.1, has a realizable 14-element example with a symmetry that no
  realization shows. The method of the main proof (a biquadratic final polynomial) is in section 4 of that paper. Both
  references are taken from the notes of 31 October and were not read again for this record.
- One machine, not run by the hosted CI, not reviewed by any person.

## 1. The statements

`logs/statements.txt` prints them. In words:

| Theorem (`Central14Witness.`) | Statement | Axioms |
|---|---|---|
| `uniform_checked` | all 364 triples have a nonzero sign | `propext` |
| `alternating_checked` | the sign changes under swapping the first two labels, is invariant under cyclic shifts, and is 0 on repeated labels | `propext` |
| `acyclic_checked` | each of the 1,001 circuits on four labels has both signs | `propext` |
| `gp_checked` | for every anchor and every four other labels, the three Grassmann–Plücker terms have both signs | `propext` |
| `central_checked` | χ(i, j, k) = χ(13 − i, 13 − j, 13 − k) | `propext` |
| `no_seven_checked` | each of the 3,432 seven-subsets contains a four-subset that is not convex | `propext` |
| `triples_count`, `seven_sets_count` | the lists have 364 and 3,432 entries | none |
| `finite_checks` | the six checks together | `propext` |
| `no_realization` | no p : Fin 14 → ℝ × ℝ has the 364 orientation signs | `propext`, `Classical.choice`, `Quot.sound` |
| `no_central_realization`, `no_translated_central_realization` | the same for antipodal pairs with centre 0, or any centre, by a twelve-area identity (`area_identity`) | the same three |
| `area_translate` | areas are invariant under translation | the same three |

A four-set is called convex when the product of its four signs is 1. On this table this means that no label lies inside
the triangle of the other three (compared in Python for all 1,001 four-sets).

`no_realization` multiplies strict inequalities between products of two determinants: 50 three-term identities with
total weight 51, whose logarithms sum to zero. Each identity is proved by `ring`. No symmetry is used.

| Theorem (`CentralAreaObstructions.`) | Generators | Areas |
|---|---|---|
| `pattern00_impossible` | 8 | 13 |
| `pattern01_impossible` | 8 | 14 |
| `pattern02_impossible` | 8 | 15 |
| `central14_0_impossible` = `central14_1_impossible` | 7 | 12 (the identity of `Central14Witness.area_identity`) |
| `central14_2_impossible` | 7 | 12 |

Each has axioms `propext`, `Classical.choice`, `Quot.sound`, as do the six `…_identity` theorems. The two tables
`central14_0` and `central14_1` of the search were the same table (364 equal signs), extracted twice.

## 2. Checks of 1 December 2026

On one machine (macOS on arm64; Lean 4.24.0, commit `797c613e`; Mathlib `f897ebcf`):

- `check.sh` (`logs/check.log`, `logs/axioms.txt`): both modules compile with exit code 0, their objects are imported into
  a new module, and the axioms of all 26 theorems are printed and tested: "Axiom audit passed for 26 theorems: only
  standard Lean axioms". The objects have the SHA-256 of the receipt of 24 November (`914ba056…`, `af195809…`). The
  modules contain no `sorry`, `admit`, `axiom`, `native_decide` or other construct of the scan in
  `MINIMAL12LEAN_20261201/logs/source_scan.log`.
- `tools/check_central14.py` (`logs/check_central14.log`), written separately from the generators: 25 checks pass. The Lean
  table is the alternating extension of the 364 signs of `central14_0.chirotope.json`; it is uniform and acyclic, keeps
  every sign under i ↦ 13 − i, and satisfies the three-term conditions and also the full exchange condition; each of the
  3,432 seven-subsets has a four-subset that is not convex (six labels can be convex); the twelve-area identity and the
  six identities hold as alternating forms; the 50 rows use 122 brackets, their sum of total weight 51 cancels on 88 of them, and they are the relations
  and the final sum of the Lean proof; `central14_0` and `central14_1` are the same pattern.
- `tools/central14_controls.py` (`logs/central14_controls.log`): seven damaged copies are rejected by
  `check_central14.py`, and the five that change a Lean file are rejected by Lean too.

## 3. Origin and receipts

The two modules were written on 31 October 2026 and compiled then (`receipts/central14-lean.log`,
`receipts/central-area-lean.log`, `receipts/lean-audit.json`). On 24 November they were compiled again, imported into a
new module, and the axioms of all 26 theorems were read from the objects (`receipts/geometry-readback-2026-11-24.json`).
The files are byte-identical: SHA-256 `bf63e841…` and `17f823c9…`. One linter warning of `Central14Witness.lean` (line
1081, a style hint) is as in October.

The Lean files are generated:

- `generate_biquadratic_lean.py` audits `central14-biquadratic.json` (50 rows), writes the proof of `no_realization` and
  calls `generate_central14_lean.py`, which adds the table and the finite checks from `small-area-patterns/`;
- `generate_area_lean.py` writes `CentralAreaObstructions.lean` from the two `manifest.json` files.

They overwrite files in their own directory, so run them in a copy. On 1 December a run in a copy gave both modules byte
for byte (`logs/regenerate.log`). `biquadratic_check.py` is the search that found the 50-row certificate on 31 October
(it needs the z3 Python package); it was not run again.

## 4. Files

| File | Content |
|---|---|
| `Central14Witness.lean`, `CentralAreaObstructions.lean` | the two modules |
| `Audit.lean`, `Statements.lean` | axioms of all 26 theorems; the statements |
| `check.sh` | compiles the modules, imports the objects, prints the statements and audits the axioms |
| `tools/check_central14.py`, `tools/central14_controls.py` | independent check of the literals; damaged copies |
| `generate_*.py`, `biquadratic_check.py`, `central14-biquadratic.json`, `small-area-patterns/`, `area-patterns/` | generators and their inputs |
| `receipts/` | receipts of 31 October and 24 November |
| `logs/` | logs of 1 December |
| `SHA256SUMS` | hashes of all files of this directory |

## 5. How to repeat

From the repository root, with Mathlib in `.lake/packages` (`lake exe cache get`):

```sh
R=archive/es7-2026-10-19/results/CENTRAL14_20261201
sh $R/check.sh .cache/central14
python3 -I $R/tools/check_central14.py $R
python3 -I $R/tools/central14_controls.py $R .cache/central14-controls .
```
