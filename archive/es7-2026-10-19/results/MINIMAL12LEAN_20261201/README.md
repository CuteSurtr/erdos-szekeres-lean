# MINIMAL12LEAN_20261201: RESULTS row C11 is Lean-checked (1 December 2026, KST)

**Result (Lean-checked; standard axioms only, no hypotheses, no SAT input, no native evaluation).** There is a uniform
acyclic rank-three oriented matroid on twelve elements that is not realizable over the reals, all of whose proper minors
(given by their chirotopes, §2) are realizable, with a free threefold symmetry and no abstract convex 7-gon:
`ErdosSzekeres.Minimal12.exists_minimal_nonrealizable`. It is the example of
[docs/MINIMAL12_OBSTRUCTION.md](../../../../docs/MINIMAL12_OBSTRUCTION.md). The library was built from scratch in stages
(§4); the last command, `lake build --wfail` on the whole library, ended with exit 0 after 3,324 jobs. 616 declarations
were audited: every one depends on a subset of `propext`, `Classical.choice` and `Quot.sound`.

**Not claimed.**
- Nothing here was reviewed by any person. The checks of this record ran on one machine: macOS on arm64, Lean 4.24.0 (commit
  `797c613e`), Mathlib v4.24.0 (commit `f897ebcf`). Afterwards the hosted CI passed on the commit that added the library files
  (`b9a9cb8d8`, branch `mac-finish-2026-12-01`): library build and "Axiom audit passed for 616 theorems: only standard Lean axioms."
- Novelty of the example is **not established**, and the comparison with prior work (section 4 of the note) is not in
  Lean. No bound for ES(7) or ES(8) changes.
- The folder `formalize-20261122/minimal12` of the Linux machine (8 files, 908,274 bytes as a compressed archive part; see
  [CLEANUP20261130](../CLEANUP20261130/README.md)) was not available and **was not compared** with this formalization.
  What it contains is not known here, and nothing is claimed from it.

## 1. What was added to the library

The sources were written on 24 November 2026 and had not been published. On 1 December they were copied byte for byte
onto `main` (`c397989e9`); `Summary.lean` and the last four lines of the audit are new.

| File | Content | Origin |
|---|---|---|
| `ErdosSzekeres/Minimal12.lean`, `ErdosSzekeres/Minimal12/{Types,Data,Cut,OrderType,Exchange,Coverage,Combinatorics,Geometry,Symmetry,Group,Projective,Minors}.lean` | the formalization (1,279 lines) | 24 November, unchanged |
| `ErdosSzekeres/Minimal12/Summary.lean` | general definitions and the row in one statement | 1 December |
| `ErdosSzekeres/OmissionReplay.lean` | soundness of a packed arithmetic checker (§6) | 24 November, unchanged |
| `docs/certificates/minimal12/lean_data.py`, `scripts/test_minimal12_certificate.py` | generator of `Data.lean` from the two published JSON files, and its unit test | 24 November, unchanged |
| `ErdosSzekeres.lean`, `scripts/AxiomAudit.lean` | 3 imports; 29 audit lines (587 → 616) | both dates |

The audit lines of 24 November covered 22 Minimal12 declarations and 3 of OmissionReplay. The four added on
1 December are `turn_preserves_table`, `reflection_reverses_table` and `dihedral_action`, without which the words "free
threefold symmetry" had no printed axiom line, and `exists_minimal_nonrealizable`.

## 2. The statements, word by word

Names are in `ErdosSzekeres.Minimal12`. `logs/statements.txt` prints every statement and definition as Lean reads it.

| Words of row C11 | Lean | Remark |
|---|---|---|
| 12-element | `Fin 12` | `sourceLabels` lists the labels 0, 16, 8, 2, 18, 10, 3, 19, 11, 4, 20, 12 of the note |
| oriented matroid | `IsChirotope` in the summary; `signs_alternate`, `uniform`, `rank_three_exchange` for the explicit table `chi` | chirotope axioms in rank three: signs in {−1, 0, 1}, not all zero, alternating, basis exchange in the form "some exchange term equals the product". Mathlib has no oriented matroids, so the definition is the project's |
| nonrealizable | `¬ Realizable χ ∧ ¬ Realizable (−χ)`; `vector_nonrealizable`, `nonrealizable`, `reorientation_nonrealizable` | vectors in ℝ³ with determinants (`bracket₃_eq_det`), and points of the plane. The last one covers every relabelling, every rescaling of the vectors by real factors and a global factor, so every member of the reorientation class |
| minimal | `ProperMinorsRealizable χ` in the summary; `proper_restriction_integer_realizable`, `contractions_realized`, `proper_minors_integral` | a minor is given by its chirotope: `χ` with independent labels filled in, a basis of the contracted set and, if a deletion lowers the rank, labels that restore it (the usual description, see Björner, Las Vergnas, Sturmfels, White and Ziegler, *Oriented Matroids*; cited from memory). No filled-in label: the proper restrictions, rank three. One or two: rank two and rank one, on any set of remaining labels. Rank zero has nothing to realize. The rank-one part holds for every integer table (its proof is a cast), so the content is in ranks three and two. This description is taken as the definition; it is not derived in Lean from another one. A restriction to fewer than three labels has smaller rank and belongs to the later cases. The integral theorem is the same with integer vectors |
| free threefold symmetry | `FreeThreefold χ τ`: order 3, no power τ^k with 3 ∤ k fixes an element, χ∘τ = χ; `turn_preserves_table`, `dihedral_action` | the action preserves orientation (the sign itself, not only up to a global sign) |
| no abstract convex 7-gon | `IsGreatest {k : some k elements are abstractly convex} 6`; `convex_maximum`, `seven_has_interior` | abstractly convex: no element inside the triangle of three others. `real_convex_iff`: on a realized set of at least four labels this is ordinary convex position |

The other assertions of the note:

| Note | Lean | Remark |
|---|---|---|
| uniform; acyclic | `IsUniform`, `uniform`; `IsAcyclic`, `acyclic` | acyclic: every four-element circuit has both signs (in a uniform rank-three oriented matroid these are all circuits) |
| maximum abstract convex subset size six | as above | 6 is attained |
| assertion 3, the group is S₃ | `PreservesReorientationClass` and the group `G` in the summary; `preservesClass_iff`, `mem_symmetryGroup`, `symmetryEquivS3` | `symmetryEquivS3` is a definition (an isomorphism); the equation is the one of section 4 of the note |
| orders 1, 2, 2, 2, 3, 3; no order 4 or 6 | `motion_orders`, `class_orders` | |
| ρ reverses all signs, ρτρ = τ⁻¹ | `reflection_reverses_table`, `dihedral_action` | |
| the twelve deletions | `deletion_geometry` | eleven real points in general position, largest convex polygon exactly 6 |
| section 3, the 28-sign filter and its reversal | `cyclic_cut_impossible`, `cyclic_reversed_cut_impossible` | the hypothesis is only that positive (negative) triples stay positive (negative) under the label map; general position is not needed |

**Not in Lean:** the four orbit-product inequalities as such (the Lean proof uses the 24 expanded comparisons), the
minimum determinants 4, 12, 11, 6, the hull cycles, that the 111 listed circuits are all of them, the 264-candidate
computation of `symmetry.py` (Lean proves assertion 3 in another way), section 4 of the note, and the link between the
literals and the JSON files (next section).

## 3. The link between the note, the JSON files and the Lean literals

- `python3 docs/certificates/minimal12/lean_data.py --check` regenerates `Data.lean` from `certificate.json` and
  `c3-cut.json` (both unchanged) and compares bytes: equal. It is a unit test now.
- `tools/check_note_against_lean.py` was written separately on 1 December (it imports none of the older programs). It
  reads the table, the permutations, the hull cycles, the Grassmann–Plücker table and the orbit products of the note, the
  two JSON files and `Data.lean`, and recomputes the numbers of sections 1 to 3: 41 checks pass
  (`logs/check_note_against_lean.log`). Among them: the 24 Lean comparisons are exactly the 24 expanded comparisons of the
  note, and the list of 111 circuits is complete.
- Controls: 18 damaged inputs are rejected (`logs/negative_controls.log`). Ten damaged tables make a Lean module fail with
  an error and none is accepted (`logs/lean_negative_controls.log`). One more is not counted: with the first 60 of the 111
  circuits removed, 110 of the 792 seven-subsets contain none of the remaining ones (counted in Python), but Lean stops
  in `Coverage` with a stack overflow instead of an error, and writes no object. The undamaged copies pass.
- The older exact verifiers `verify.py --self-test`, `symmetry.py` and `verify_cut.py` were run again
  (`logs/exact_verifiers.log`).

## 4. Build and audit of 1 December 2026

One machine (macOS on arm64, 15 cores, 48 GB), shared with other jobs. The sources were frozen first
(`logs/sources.sha256`: 226 Lean files, the three files that pin Lean and Mathlib, and the 14 certificate files that the
library reads) and had the same hashes after C. `.lake/build` did not exist. Mathlib and the other packages were existing
objects at the pinned revisions; Lake accepted them without rebuilding, and no file below `.lake/packages` changed.

| Command (`logs/build.log`) | Result |
|---|---|
| A. `LEAN_NUM_THREADS=2 lake build --wfail` on the top targets of the 138 modules of about 3 GB or less | exit 0 |
| B. `LEAN_NUM_THREADS=1 lake build --wfail` on each of 29 larger modules, one at a time | 28 times exit 0, once exit 1 (below) |
| C. `LEAN_NUM_THREADS=3 lake build --wfail` (the whole library) | exit 0, "Build completed successfully (3324 jobs)" |
| D. the same command after `Summary.lean` had been extended | exit 0, 3,324 jobs; `Summary` and the root module compiled again |

A to C ran from 04:48 to 05:27 (KST), D later the same morning. In A to C the log has exactly one "Built" line for each of
the 225 modules, and there is no warning anywhere. Between C and D only `Summary.lean` changed (it had stated the minors
for one-element deletions and contractions only; SHA-256 `3e0d7a33…` before, `1152b86e…` now), and `logs/sources.sha256`
lists the final files.

The one failure is not a proof failure: the Lean process of `Omission/CoupledCoreThird` was ended (exit
code 137) at about 10 GB by the machine's memory guard, because all jobs together were above its limit of 22 GB, and the next command compiled the module in 65 s. The largest resident
memory was 14 GB (`Omission/CoupledCoreEleven`) and 13 GB (`Omission/GeneralResidualBlocks`), which includes about 2.5 GB
of memory-mapped objects and varies between runs; of the new modules `Minimal12/Symmetry` needs the most, 7 GB.

`lake env python3 scripts/check_axioms.py`: "Axiom audit passed for 616 theorems: only standard Lean axioms"
(`logs/axiom-audit.txt`). Of the 616 declarations 615 are theorems and one, `symmetryEquivS3`, is a definition; 580 use
all three axioms, 21 `propext` and `Quot.sound`, 7 only `propext`, 8 none. The lists agree with the audit of 11 October on
its 587 names and with an unpublished audit of 24 November on its 612 names. A first, interrupted run of the same morning
compiled all modules too, and an audit of its objects gave the same output; so did the audit between C and D.

`logs/source_scan.log`: no `sorry`, `admit`, `axiom`, `native_decide`, `implemented_by`, `extern`, `unsafe`, `opaque`,
macro or elaborator in the 15 new Lean files (comments and strings removed). The other hits of the scan are in two
older files of the library.

## 5. Tests

In an export of the repository with this change set, `python3 -m unittest discover -s scripts -v` runs 130 tests: 103
pass and 27 optional ones are skipped (they need Z3, HiGHS or `lake env`), `logs/unittest.log`. Without the change set it
is 129 tests with 102 passes and the same 27 skips. `test_minimal12_certificate.py` (1 test) and `test_axiom_audit.py`
(3 tests) also pass in the working copy of the build.

## 6. OmissionReplay

`ErdosSzekeres/OmissionReplay.lean` has three audited soundness theorems for a checker of weighted omission trees that
keeps the tree on a tape of packed natural numbers: `leaf_sound`, `run_sound`, `combine` (standard axioms). They change no
RESULTS row. Local re-proofs of older ES(8) bounds used the checker with native evaluation; those are not published here
and are not Lean-checked in the sense of RESULTS.md.

## 7. Files

| File | Content |
|---|---|
| `logs/build.log`, `logs/sources.sha256` | the from-scratch build (§4) and the hashes of its inputs |
| `logs/axiom-audit.txt` | the full axiom report (same as [docs/validation/axiom-audit-minimal12-2026-12-01.txt](../../../../docs/validation/axiom-audit-minimal12-2026-12-01.txt)) |
| `logs/statements.txt`, `tools/Statements.lean` | statements, definitions and kinds of the new declarations |
| `logs/check_note_against_lean.log`, `tools/check_note_against_lean.py` | the comparison of §3 |
| `logs/negative_controls.log`, `tools/negative_controls.py` | damaged inputs |
| `logs/lean_negative_controls.log`, `tools/lean_negative_controls.py` | damaged tables in Lean |
| `logs/exact_verifiers.log`, `logs/unittest.log`, `logs/source_scan.log` | the older verifiers, the Python suite, the scan for forbidden constructs |
| `SHA256SUMS` | hashes of the Lean sources, the inputs and the files of this record |

## 8. How to repeat

From the repository root, with Mathlib in `.lake/packages` (`lake exe cache get`):

```sh
python3 docs/certificates/minimal12/lean_data.py --check
lake build --wfail
lake env python3 scripts/check_axioms.py
R=archive/es7-2026-10-19/results/MINIMAL12LEAN_20261201
python3 -I $R/tools/check_note_against_lean.py .
python3 -I $R/tools/negative_controls.py . .cache/m12-controls
python3 -I $R/tools/lean_negative_controls.py . .cache/m12-lean-controls
lake env lean -j1 $R/tools/Statements.lean
python3 docs/certificates/minimal12/verify.py --self-test
python3 docs/certificates/minimal12/symmetry.py
python3 docs/certificates/minimal12/verify_cut.py
```
