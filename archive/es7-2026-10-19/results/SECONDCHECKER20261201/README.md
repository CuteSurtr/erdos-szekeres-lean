# SECONDCHECKER20261201: Lean results of 1 December 2026, read by a second proof checker

1 December 2026 (KST). **No person has reviewed this.** No claim of novelty or priority is made. Links point to files in this
folder only; other records of the Erdős–Szekeres repository are named by their record names.

## 1. Result and label

The Lean results listed here had been accepted by Lean's own kernel (version 4.24.0). Their compiled proofs were written to a
text format and checked a second time by nanoda_lib, a type checker for Lean 4 written in Rust, separate from Lean's kernel
(repository and commit in [results/tools.tsv](results/tools.tsv)). The check starts at the first definition of the Lean prelude
and goes through all used parts of Lean's library and of Mathlib up to the theorems.

**Result: the four sets (a) to (d) were accepted completely.** No declaration was rejected or left out, and the axioms in each
export are exactly `propext`, `Classical.choice` and `Quot.sound`.

**Label: accepted by nanoda_lib 0.4.33 (commit `7aa17cf6`) on a lean4export v4.24.0 (commit `f7f95b22`) export.** This label is
separate from "Lean-checked": it stands next to it and does not replace it. It is not a review by a person, and it says nothing
about what a statement means. A separate verification pass repeated the decisive steps from copies with its own programs and
refuted nothing; the corrections it asked for are written into this page (section 9).

| | set | targets | declarations, all checked | export bytes | checker time, memory (one run each) | constants equal to the objects | checker output |
|---|---|--:|--:|--:|---|--:|---|
| (a) | `planar`, from PLANARTEN20261201: the 119 names of its axiom audits (118 theorems, 1 definition; [targets/planar.txt](targets/planar.txt)), among them `PlanarDirect.minimal_bound`, `PlanarTenWitness.minimal_witness`, audited names of the namespaces `PlanarUnconditional`, `OctagonAnchor` and `PlanarSharpness`, and both LRAT replays (14,327 derived clauses) | 119 | 43,753 | 263,490,553 | 48.94 s, 2.10 GB (re-run: 3.34 GB) | 22,796 | `Checked 43753 declarations with no errors` |
| (b) | `n66`, from N66PARTIAL20261201: N66 without SAT input: `OmissionN66Partial.n66_bound_64`, `six_z_holes`, and `OmissionZRow.Z_eq`, `z_row` | 4 | 18,569 | 87,381,128 | 20.31 s, 2.29 GB | 63 | `Checked 18569 declarations with no errors` |
| (c) | `hall810`, from the repository of problem 810 (`erdos-810-research`, commit `997db9e3`): `Erdos810.maxRainbowC4Edges_eventually_one_quarter` (QuarterDensity), `Erdos810.sevenFourNumber_eventually_one_eighteenth` (HalfBoundedModel), and 25 theorems of HallReduction, TripleTransfer, VertexDeletion, NearQuadratic, Properification, SphereBounds, SpectralDeletion | 27 | 32,633 | 199,007,485 | 24.80 s, 1.80 GB | 837 | `Checked 32633 declarations with no errors` |
| (d) | `m12`, from MINIMAL12LEAN_20261201 and its library modules `ErdosSzekeres/Minimal12`: twelve-element oriented matroid: `ErdosSzekeres.Minimal12.exists_minimal_nonrealizable` and the 25 other audited names of Minimal12 | 26 | 17,700 | 91,539,430 | 54.97 s, 6.41 GB; up to about 10.8 GB observed | 324 | `Checked 17700 declarations with no errors` |

Only these names and what they use were checked, not every declaration of the namespaces named in a row: for example
`OctagonAnchor.label_lt`, a public lemma that no target of (a) uses, is not in the export and was not checked.

Further packages of the same day, checked in the same way because the tools were ready. They go beyond the four sets above, and
some of their records were still being finished while this was done:

| | set | targets | declarations, all checked | export bytes | checker time, memory (one run each) | constants equal to the objects | checker output |
|---|---|--:|--:|--:|---|--:|---|
| (e) | `hallk`, from `HallKernel` (folder `research/hall-reduction` of the branch `research/810-finish-20261201` of the repository of problem 810): values on 16 to 18 points without native evaluation: `Erdos810.HallKernel.sevenFourNumber_sixteen`, `_seventeen`, `_eighteen_upper`, `_eighteen_range`, `_eighteen_interval`, `linear_21_of_32` and the replays of two LRAT proofs in the kernel | 33 | 16,955 | 153,232,273 | 238.34 s, 3.25 GB (re-run: 5.55 GB) | 922 | `Checked 16955 declarations with no errors` |
| (f) | `interval`, from ROTATIONINTERVAL20261201: interval representation of rotational orbit hulls: `ErdosSzekeres.RotationInterval.interval_theorem` and the other audited names | 18 | 26,483 | 143,462,996 | 8.14 s, 0.42 GB | 424 | `Checked 26483 declarations with no errors` |
| (g) | `involution`, from INVOLUTIONCENTRE20261201: fixed centre of an involution of a rank-three oriented matroid: `InvolutionCenter.canonical_center_of_uniform`, `canonical_center_of_free` and the other audited names | 51 | 10,718 | 49,031,422 | 2.75 s, 0.14 GB | 433 | `Checked 10718 declarations with no errors` |
| (h) | `nested`, from NESTEDORBITS20261201: strictly nested threefold orbits: `ErdosSzekeres.NestedOrbits.sharp`, `card_le_add_two`, `no_convex_hexagon` and the other audited names | 42 | 25,400 | 144,535,674 | 7.32 s, 0.37 GB | 221 | `Checked 25400 declarations with no errors` |
| (i) | `polysupp`, from `PolySupp` (folder `research/affine-supports-lean` of the same branch): affine coloured graphs with polynomial intercepts: `PolySupp.polynomial_affine_supports`, `polynomial_affine_supports_unconditional` and the other audited names (several are implications from named published theorems; these stay hypotheses) | 63 | 53,985 | 380,489,355 | 35.22 s, 0.73 GB | 235 | `Checked 53985 declarations with no errors` |
| (j) | `caps`, from CAPCAPACITY20261201: cap capacity of threefold symmetric sets without a convex heptagon: `ErdosSzekeres.CapOrbit.external_orbits_centre`, `antichain_orbits_le_eight`, `Sharp.sharp`, `Sharp7.sharp` and the other audited names | 44 | 19,839 | 198,619,853 | 17.34 s, 2.51 GB | 1,900 | `Checked 19839 declarations with no errors` |

"Declarations" counts axioms, definitions, theorems, opaque constants, types, constructors and recursors in the export; the sets
overlap in the Mathlib part. "Constants equal to the objects" is explained in section 2, point 5. Memory is the largest resident
size. **Times and memory are single measurements** on a machine that was busy with other work, and times depend on its load. The
memory did not reproduce for three sets: in the verification pass the same binary on the same exports took 3.34 GB for (a),
9.11 GB for (d) and 5.55 GB for (e), and two runs of (d) with one appended control declaration took 6.24 and 10.76 GB, so up to
about 10.8 GB was observed for (d). The other sets came within 0.03 GB of the tables. Export sizes, hashes and times:
[results/checks.tsv](results/checks.tsv).

The checker printed every target statement: `results/<set>.checker.txt`. For (a), (c), (d), (e) and (i) it also printed the
definitions listed in `targets/<set>-defs.txt`; (f), (g), (h) and (j) have no such list. Set (b) is the exception:
[results/n66.checker.txt](results/n66.checker.txt) shows only the 4 target statements, not the 9 definitions of
[targets/n66-defs.txt](targets/n66-defs.txt). In the verification pass a run with that list printed `N66Bound`, `Z`,
`Configuration` and the other definitions, and they match the source.

The 27 names of set (c) were checked a second time from an older compiled tree of the package (24 November): 57 of its 58 objects
are byte-identical to those of set (c), in `HalfBoundedModel` one `variable` line is placed differently; accepted as well (files
`results/hallold.*`).

## 2. What was done

1. **Objects and sources.** The compiled objects (`.olean`) of the records were copied and not changed. The sources next to them
   are the published ones, as the records stood when they were compared at 09:07 KST: the 35 modules of PLANARTEN20261201 and the
   two of N66PARTIAL20261201 have the hashes in the `SHA256SUMS` of those records; the 58 modules of set (c) are those of commit
   `997db9e3` of the repository of problem 810 (folder `research/hall-reduction`, and `BruteForce` in `research/local-progress`),
   with the objects of its own build of the same day; the 14 modules of Minimal12 are those of the library change set that comes
   with MINIMAL12LEAN_20261201 (`ErdosSzekeres/Minimal12.lean` and `ErdosSzekeres/Minimal12/`; they are not in the public
   repository at `c397989e9`). The library modules they import (62, 44 and 16) had the same text as in the public Erdős–Szekeres
   repository at `c397989e9` when this was compared; the verification pass did not repeat that comparison and compared only the
   printed definitions of the N66 and planar chains with the library source. Set (e) uses the objects of that package's own build
   of 05:33, whose sources equal the published ones up to comments, and set (j) the objects of that package's rebuild of 08:24,
   whose sources equal the published ones. The sets (f) to (i) were compiled here from their published sources with Lean 4.24.0,
   so their objects are not the ones of these records.
   All these comparisons were repeated at the end ([results/upstream.tsv](results/upstream.tsv), with the times and the SHA-256 of
   the `SHA256SUMS` file of each record at that time; later edits of these records are not covered). The only difference: one
   comment in a source of set (h) had been rewritten in its record after the check; without comments all sources are equal. In
   that file `997db9e3` is called the HEAD of the checkout, as it was then; the 58 sources are equal at `997db9e3` and at
   `bce3f17`, the head of the pushed branch `research/810-finish-20261201` when this record was re-checked, so this has no effect.
   Hashes of sources and objects: [results/objects.tsv](results/objects.tsv).
2. **Export.** `lean4export` was called with the names of the targets. It writes them and everything they depend on and nothing else.
   It drops metadata, and binder names may be merged. Export format 3.1.0.
3. **Check.** `nanoda_bin` with one thread; the three axioms are the only permitted ones and any other axiom in the file is an error;
   the extensions for literals of `Nat` and `String` are switched on, as in Lean's kernel; the stack is 4 GB. The names of all
   targets and of the definitions listed in `targets/<set>-defs.txt` are passed as declarations to print
   ([tools/mkcfg.py](tools/mkcfg.py)): the program stops if one is missing. The recorded run of set (b) printed only its 4 targets
   (section 1). So the last line `Checked N declarations with no errors` speaks about a file that contains the targets.
4. **The export read without a checker.** [tools/summary.py](tools/summary.py) counts the declarations (same number as the checker in
   every set), lists all axiom lines (the three), finds no constant that is used and not declared, and computes the axioms each
   target depends on. They agree with the `#print axioms` lines of the records for every target that has such a line
   ((a) 119 of 119, (b) 4 of 4, (d) 26 of 26; (e) to (j): [results/axioms.txt](results/axioms.txt); (c) has none).
   `results/<set>.summary.txt`.
5. **The export against the objects.** [tools/Digest.lean](tools/Digest.lean) reads the objects with Lean and without the
   exporter and writes a 64-bit digest of the type and of the value (for theorems: the proof term) of every constant of the
   modules of a set; [tools/digest.py](tools/digest.py) computes the same from the export. All constants of these modules
   that occur in the exports agree, none is different (`results/<set>.digest.txt`). The digest ignores binder
   names, binder kinds and metadata and is not cryptographic. A changed export is noticed ([results/digest-control.txt](results/digest-control.txt)).
6. **Set (d) in parts.** Most of the memory goes to one lemma (`coverage`: a kernel evaluation over 4,096 masks). In single
   measurements with the driver, that lemma alone took 5.56 GB, every other kernel evaluation at most 2.72 GB and the remaining
   17,667 declarations 0.18 GB ([results/m12.parts.txt](results/m12.parts.txt): separate runs of the 33 kernel evaluations and of
   the rest). Runs of the whole file, which evaluate it as well, were observed at up to about 10.8 GB (section 1). The table shows
   the run on the whole file.

## 3. What this adds and what it does not add

It adds: a second implementation of the rules of Lean's type theory (types, universes, recursors, quotients, definitional equality,
arithmetic of literals with another big-number library) accepts the same proof terms. A false proof that got through because of an error
in Lean's kernel, or because of the way an object was made or loaded, would have to pass here as well. This includes all kernel evaluations:
the replays of the LRAT proofs of sets (a) and (e) and the proofs by `decide`. And the exports contain no hidden axiom.

It does not add:

- **Meaning.** Whether the definitions say what the text says is not checked by any checker. The printed statements and definitions
  should be read by a person.
- **The way to the checker.** The proof terms come from objects written by Lean 4.24.0 and were exported by a Lean program. Point 5
  is a check of the exporter, but it uses Lean's own reader of objects. A source file is linked to its object by the build only.
- **Shared assumptions.** Both checkers implement the same theory with the same three axioms, and both replace functions such as
  `Nat.add`, `Nat.mod`, `Nat.land` on literals by library routines. That these functions of the export are the usual ones is
  assumed by both.
- **Correctness of the second checker.** It is not verified. Errors in it were found and corrected during 2026; the version used is
  commit `7aa17cf6` of 30 November 2026, recorded as the newest commit (not re-checked; section 5). In Lean 4.24
  strings are not built by the function that this version expects, so it would not unfold string literals; no proof here needs that
  (the 46 to 84 string literals in an export are only carried along).
- **SAT verdicts and native evaluation.** A theorem with a SAT verdict as a hypothesis is still an implication. Nothing with
  native evaluation was exported. The cake_lpr certificates were not touched.
- **Other results.** Only the listed names and what they depend on, not every declaration of the namespaces named in section 1.
  Not included, for example: `N66Patterns`, and all records that are not named in section 1.

## 4. Negative controls

[tools/tamper.py](tools/tamper.py) writes changed copies of an export that are still well formed (consecutive indices, no repeated
expression), so that the checker can only fail in the type-checking phase or because of an axiom. 56 changed exports: **46 rejected**
by type checking (exit code 101; the rejected declarations are the changed one or declarations that refer to it), **10 refused** because
a theorem had been turned into an axiom (exit code 1). 2 unchanged copies sent through the same pipe were accepted.
Other outcomes (signal, time-out, reading error): 0.

Kinds of change (second column of [results/controls.tsv](results/controls.tsv)). Only 6 of the 56 are damaged data: a number in the
value of `PlanarTenWitness.coords`, `OctagonAnchor.coords`, `_private.N66Partial.0.OmissionN66Partial.cycles`,
`ErdosSzekeres.Minimal12.positiveMasks` and `Erdos810.HallKernel.SixteenCore.hints`, data that kernel evaluations compute with (for
`SixteenCore.hints`, the replay of (e)), and a number in the statement and value of the LRAT replay step
`SmallDeletion.Replay8.step12980`. The other 50 change a statement, an axiom
or a name around an unchanged proof: a number in a statement (10), a statement replaced by `False` (10), a theorem declared as an axiom
(10), a theorem proved by itself (10) or by the proof of another theorem (1), a declaration removed (2), and the two rules of a
recursor exchanged (7).

The rejected declarations are named by a small driver ([tools/named_check](tools/named_check)) that calls the same library function
for every declaration. The controls of set (d) were run with the driver and without the lemma `coverage`, those of set (e) with the
driver and without the 399 lemmas of the two replays, and the changed replay of set (e) with the driver on the 268 steps of that replay
only. Every other control was run with the stock program on the whole file and once more with the driver. The 9 controls of set (b)
were run again in the verification pass with the published [tools/run_controls.py](tools/run_controls.py) and `tools/tamper.py` and
gave the same rows (verdict, exit code, number and names of the rejected declarations); the other 49 rows were read there, not run
again. The controls of the verification pass itself are in section 9.

| set | change | verdict | rejected declarations |
|---|---|---|---|
| `planar` | PlanarUnconditional.sharp: every use of 10 in the statement replaced by 9 (1 new expressions) | REJECTED | 1: PlanarUnconditional.sharp |
| `planar` | PlanarUnconditional.minimal_bound: every use of 10 in the statement replaced by 9 (1 new expressions) | REJECTED | 1: PlanarUnconditional.minimal_bound |
| `planar` | PlanarDirect.minimal_bound states False | REJECTED | 1: PlanarDirect.minimal_bound |
| `planar` | PlanarUnconditional.verdicts declared as an axiom | REFUSED | refused while reading: axiom that is not permitted |
| `planar` | OctagonAnchor.avoids proved by itself | REJECTED | 1: OctagonAnchor.avoids |
| `planar` | PlanarTenWitness.coords: use 1 of 38 in the value replaced by 56 (3 new expressions) | REJECTED | 3: _private.PlanarTenWitness.0.PlanarTenWitness.distinct_x, _private.PlanarTenWitness.0.PlanarTenWitness.quads_bad._proof_1, _private.PlanarTenWitness.0.PlanarTenWitness.gons_good._proof_1 |
| `planar` | SmallDeletion.Replay8.step12980: every use of 536870912 in the statement and the value replaced by 268435456 (10 new expressions) | REJECTED | 58: SmallDeletion.Replay8.step12980, SmallDeletion.Replay8.step13034, SmallDeletion.Replay8.step13040, SmallDeletion.Replay8.step12990, SmallDeletion.Replay8.step12995, SmallDeletion.Replay8.step12993, ... |
| `planar` | OctagonAnchor.coords: use 1 of 73 in the value replaced by 30 (19 new expressions) | REJECTED | 1: _private.OctagonAnchor.0.OctagonAnchor.fast_sign._proof_1 |
| `planar` | PlanarUnconditional.cup_extension with the proof of PlanarUnconditional.common_vertices | REJECTED | 1: PlanarUnconditional.cup_extension |
| `planar` | List.rec: rules 0 and 1 exchanged | REJECTED | 15,268: List, List.brecOn, List.Perm.refl, List.length, _private.Init.Data.List.Lemmas.0.List.eq_nil_of_length_eq_zero.match_1_1, List.Perm.length_eq, ... |
| `n66` | unchanged copy | ACCEPTED | none (positive control of the tool) |
| `n66` | OmissionN66Partial.n66_bound_64 states False | REJECTED | 1: OmissionN66Partial.n66_bound_64 |
| `n66` | OmissionN66Partial.n66_bound_64: every use of 64 in the statement replaced by 63 (1 new expressions) | REJECTED | 1: OmissionN66Partial.n66_bound_64 |
| `n66` | OmissionN66Partial.six_z_holes: every use of 6 in the statement replaced by 7 (6 new expressions) | REJECTED | 2: OmissionN66Partial.six_z_holes, OmissionN66Partial.n66_bound_64 |
| `n66` | OmissionN66Partial.n66_bound_64 proved by itself | REJECTED | 1: OmissionN66Partial.n66_bound_64 |
| `n66` | OmissionN66Partial.n66_bound_64 declared as an axiom | REFUSED | refused while reading: axiom that is not permitted |
| `n66` | _private.N66Partial.0.OmissionN66Partial.cycles: use 1 of 13 in the value replaced by 14 (5 new expressions) | REJECTED | 1: _private.N66Partial.0.OmissionN66Partial.geometricChecks._proof_1_1 |
| `n66` | declaration OmissionN66Partial.six_z_holes removed | REJECTED | 1: OmissionN66Partial.n66_bound_64 |
| `n66` | Nat.rec: rules 0 and 1 exchanged | REJECTED | 847: Nat, Nat.brecOn, Nat.add, Nat.beq, _private.Init.Prelude.0.noConfusion_of_Nat.aux, _private.Init.Data.List.Lemmas.0.List.eq_nil_of_length_eq_zero.match_1_1, ... |
| `hall810` | Erdos810.maxRainbowC4Edges_eventually_one_quarter: every use of 4 in the statement replaced by 5 (13 new expressions) | REJECTED | 1: Erdos810.maxRainbowC4Edges_eventually_one_quarter |
| `hall810` | Erdos810.sevenFourNumber_eventually_one_eighteenth: every use of 18 in the statement replaced by 19 (13 new expressions) | REJECTED | 1: Erdos810.sevenFourNumber_eventually_one_eighteenth |
| `hall810` | Erdos810.six_vertex_boundary: every use of 11 in the statement replaced by 12 (2 new expressions) | REJECTED | 1: Erdos810.six_vertex_boundary |
| `hall810` | Erdos810.sevenFourNumber_eventually_one_eighteenth states False | REJECTED | 1: Erdos810.sevenFourNumber_eventually_one_eighteenth |
| `hall810` | Erdos810.sevenFourNumber_le_maxRainbowC4Edges proved by itself | REJECTED | 1: Erdos810.sevenFourNumber_le_maxRainbowC4Edges |
| `hall810` | Erdos810.maxRainbowC4Edges_eventually_one_quarter declared as an axiom | REFUSED | refused while reading: axiom that is not permitted |
| `hall810` | declaration Erdos810.sevenFourNumber_le_maxRainbowC4Edges removed | REJECTED | 2: Erdos810.sevenFour_eventual_lower_bound, Erdos810.positiveDensity_of_dense_sevenFour |
| `m12` | unchanged copy | ACCEPTED | none (positive control of the tool) |
| `m12` | ErdosSzekeres.Minimal12.exists_minimal_nonrealizable: every use of 6 in the statement replaced by 7 (11 new expressions) | REJECTED | 1: ErdosSzekeres.Minimal12.exists_minimal_nonrealizable |
| `m12` | ErdosSzekeres.Minimal12.exists_minimal_nonrealizable states False | REJECTED | 1: ErdosSzekeres.Minimal12.exists_minimal_nonrealizable |
| `m12` | ErdosSzekeres.Minimal12.vector_nonrealizable declared as an axiom | REFUSED | refused while reading: axiom that is not permitted |
| `m12` | ErdosSzekeres.Minimal12.nonrealizable proved by itself | REJECTED | 1: ErdosSzekeres.Minimal12.nonrealizable |
| `m12` | ErdosSzekeres.Minimal12.positiveMasks: use 1 of 3484 in the value replaced by 3480 (11 new expressions) | REJECTED | 9: _private.ErdosSzekeres.Minimal12.OrderType.0.ErdosSzekeres.Minimal12.turn_table._proof_1_1, _private.ErdosSzekeres.Minimal12.OrderType.0.ErdosSzekeres.Minimal12.alt_table._proof_1_1, ErdosSzekeres.Minimal12.deletion_determinants._proof_1_1, ErdosSzekeres.Mi |
| `hallk` | Erdos810.HallKernel.sevenFourNumber_sixteen: every use of 18 in the statement replaced by 19 (1 new expressions) | REJECTED | 1: Erdos810.HallKernel.sevenFourNumber_sixteen |
| `hallk` | Erdos810.HallKernel.sevenFourNumber_eighteen_upper: every use of 24 in the statement replaced by 23 (1 new expressions) | REJECTED | 1: Erdos810.HallKernel.sevenFourNumber_eighteen_upper |
| `hallk` | Erdos810.HallKernel.linear_21_of_32 states False | REJECTED | 1: Erdos810.HallKernel.linear_21_of_32 |
| `hallk` | Erdos810.HallKernel.sevenFourNumber_seventeen proved by itself | REJECTED | 1: Erdos810.HallKernel.sevenFourNumber_seventeen |
| `hallk` | Erdos810.HallKernel.sixteen_refuted declared as an axiom | REFUSED | refused while reading: axiom that is not permitted |
| `hallk` | Erdos810.HallKernel.SixteenCore.hints: use 1 of 8285118072706 in the value replaced by 126158722 (25 new expressions) | REJECTED | 1: Erdos810.HallKernel.SixteenCore.chunk_0 |
| `interval` | ErdosSzekeres.RotationInterval.interval_theorem states False | REJECTED | 6: ErdosSzekeres.RotationInterval.interval_theorem, ErdosSzekeres.RotationInterval.interval_theorem_generalPosition, ErdosSzekeres.RotationInterval.interval_theorem_intervals, ErdosSzekeres.RotationInterval.interval_theorem_halfTurn, ErdosSzekeres.RotationInte |
| `interval` | ErdosSzekeres.RotationInterval.interval_theorem proved by itself | REJECTED | 1: ErdosSzekeres.RotationInterval.interval_theorem |
| `interval` | ErdosSzekeres.RotationInterval.interval_theorem declared as an axiom | REFUSED | refused while reading: axiom that is not permitted |
| `interval` | Nat.rec: rules 0 and 1 exchanged | REJECTED | 1,226: Nat, Nat.brecOn, Nat.add, Nat.beq, _private.Init.Prelude.0.noConfusion_of_Nat.aux, _private.Init.Data.List.Lemmas.0.List.eq_nil_of_length_eq_zero.match_1_1, ... |
| `involution` | InvolutionCenter.canonical_center_of_uniform states False | REJECTED | 1: InvolutionCenter.canonical_center_of_uniform |
| `involution` | InvolutionCenter.canonical_center_of_uniform proved by itself | REJECTED | 1: InvolutionCenter.canonical_center_of_uniform |
| `involution` | InvolutionCenter.canonical_center_of_uniform declared as an axiom | REFUSED | refused while reading: axiom that is not permitted |
| `involution` | Nat.rec: rules 0 and 1 exchanged | REJECTED | 678: Nat, Nat.brecOn, Nat.add, Nat.mul, Nat.pow, Nat.ble, ... |
| `nested` | ErdosSzekeres.NestedOrbits.sharp states False | REJECTED | 2: ErdosSzekeres.NestedOrbits.sharp, ErdosSzekeres.NestedOrbits.control_pentagon |
| `nested` | ErdosSzekeres.NestedOrbits.sharp proved by itself | REJECTED | 1: ErdosSzekeres.NestedOrbits.sharp |
| `nested` | ErdosSzekeres.NestedOrbits.sharp declared as an axiom | REFUSED | refused while reading: axiom that is not permitted |
| `nested` | Nat.rec: rules 0 and 1 exchanged | REJECTED | 1,083: Nat, Nat.brecOn, Nat.add, Nat.mul, Nat.pow, Nat.ble, ... |
| `polysupp` | PolySupp.polynomial_affine_supports_unconditional states False | REJECTED | 1: PolySupp.polynomial_affine_supports_unconditional |
| `polysupp` | PolySupp.polynomial_affine_supports_unconditional proved by itself | REJECTED | 1: PolySupp.polynomial_affine_supports_unconditional |
| `polysupp` | PolySupp.polynomial_affine_supports_unconditional declared as an axiom | REFUSED | refused while reading: axiom that is not permitted |
| `polysupp` | Nat.rec: rules 0 and 1 exchanged | REJECTED | 2,419: Nat, Nat.brecOn, Nat.add, Nat.mul, Nat.pow, Nat.ble, ... |
| `caps` | ErdosSzekeres.CapOrbit.external_orbits_centre states False | REJECTED | 1: ErdosSzekeres.CapOrbit.external_orbits_centre |
| `caps` | ErdosSzekeres.CapOrbit.external_orbits_centre proved by itself | REJECTED | 1: ErdosSzekeres.CapOrbit.external_orbits_centre |
| `caps` | ErdosSzekeres.CapOrbit.external_orbits_centre declared as an axiom | REFUSED | refused while reading: axiom that is not permitted |
| `caps` | Nat.rec: rules 0 and 1 exchanged | REJECTED | 918: Nat, Nat.brecOn, Nat.add, Nat.mul, Nat.pow, Nat.ble, ... |

Two things the checker does not notice, as it should be: a file without declarations is accepted (`Checked 0 declarations`), and a file from
which an unused declaration is removed is accepted. This is why the number of declarations and the names of the targets are checked (points 3 and 4).

## 5. Programs

[results/tools.tsv](results/tools.tsv): versions, commits and SHA-256 of the source archives, of `Cargo.lock` and of the two programs.
The sources of both programs are unmodified; the programs and the exports (1.7 GB) are not part of this folder.

The verification pass confirmed the SHA-256 of both source archives, the commit ids embedded in them (`7aa17cf6…` and `f7f95b22…`),
that fresh extracts equal the source trees used, `Cargo.lock`, and the SHA-256 of the two programs used (`nanoda_bin` `66965461…`,
`lean4export` `b736c0f9…`). It had no network access and no Rust toolchain with the locked crates, so three things rest on the records
made when the programs were built and were not reproduced: that `nanoda_bin` was built from that source, the checker's own tests
(54 passed, 0 failed; [results/rebuild-test.txt](results/rebuild-test.txt)), and that `7aa17cf6`, of 30 November 2026, was the newest
commit. What ties the runs to the published source is the recorded SHA-256 of the binary.

## 6. Rebuild

In an empty folder next to copies of `tools/` and `targets/`; `LEAN_PATH` must list the folders with the compiled objects of a set,
of the library and of Mathlib v4.24.0 with its packages (absolute paths). Lean 4.24.0 must be the `lean` in `PATH`.

```sh
# the checker (Rust 1.92.0; 25 seconds, about 1 GB)
curl -sSL -o nanoda.tar.gz https://codeload.github.com/ammkrn/nanoda_lib/tar.gz/7aa17cf6d5aca6a298db935f5a317076db2d1e25
gunzip -c nanoda.tar.gz | git get-tar-commit-id                       # 7aa17cf6...
mkdir nanoda && tar xzf nanoda.tar.gz -C nanoda --strip-components=1
(cd nanoda && cargo build --release --locked && cargo test --release --locked)
export NANODA="$PWD/nanoda/target/release/nanoda_bin"
cp nanoda/Cargo.lock tools/named_check/Cargo.lock
(cd tools/named_check && cargo build --release)
export NAMED="$PWD/tools/named_check/target/release/named_check"
# the exporter (10 seconds; on macOS set SDKROOT for the linker)
curl -sSL -o lean4export.tar.gz https://codeload.github.com/leanprover/lean4export/tar.gz/f7f95b22c1bff79cfbec7f32c13ced73a1b4fdcd
gunzip -c lean4export.tar.gz | git get-tar-commit-id                  # f7f95b22...
mkdir lean4export && tar xzf lean4export.tar.gz -C lean4export --strip-components=1
(cd lean4export && lake build lean4export)
export EXPORT="$PWD/lean4export/.lake/build/bin/lean4export" LEAN_SYSROOT="$(lean --print-prefix)"

# one set, for example n=n66 with LEAN_PATH=<LemmaZ, N66Partial>:<library>:<Mathlib and packages>
ulimit -s 65520
sh tools/export.sh $n                                                 # compare with results/checks.tsv
python3 -B tools/mkcfg.py $n
/usr/bin/time -l "$NANODA" cfg/$n.json > $n.checker.txt; tail -1 $n.checker.txt
python3 -B tools/summary.py exp/$n.ndjson targets/$n.txt
lean -s 65536 --run tools/Digest.lean $n.digests $(cat targets/$n.modules) && python3 -B tools/digest.py exp/$n.ndjson $n.digests
python3 -B tools/run_controls.py exp/$n.ndjson targets/$n.controls $n.controls.tsv
# the controls of m12: SKIP=targets/m12.coverage in front of the last line; those of hallk: SKIP=targets/hallk.skip, and
# ONLY=targets/hallk.chunks16 for targets/hallk.controls-replay; the parts of m12:
"$NAMED" cfg/m12.json 2 skip targets/m12.kernel
for x in $(cat targets/m12.kernel); do echo $x > one; "$NAMED" cfg/m12.json 1e9 only one; done
```

The lines of this block up to the controls were run literally for `n=n66` in an empty folder (Python 3.9, the first three controls): the programs were built again, the
export has the recorded hash, and the checker gives the recorded result ([results/rebuild-test.txt](results/rebuild-test.txt)). The verification pass did not repeat
this rebuild (section 5). For the other sets the same steps were run with the same programs but not once more from this text. For `n=n66`,
[tools/mkcfg.py](tools/mkcfg.py) also passes the definitions of `targets/n66-defs.txt`, so the output shows them, unlike `results/n66.checker.txt`; the last
line is the same.

Measured once each (Apple silicon, one thread, the machine was busy with other work): export of (a) 268 s, of (b) to (d) 4 to 9 s, below 1 GB of own memory and
about 3 GB with the mapped Mathlib objects; checker as in the tables. Times depend on the load: in the verification pass the export of (a) took 162 s and 2.77 GB.

## 7. Files

- `results/`: `checks.tsv`, `controls.tsv`, `objects.tsv`, `tools.tsv`, `axioms.txt`, `digest-control.txt`, `m12.parts.txt`,
  `planar.driver.txt` and `hallk.driver.txt` (slowest declarations), `upstream.tsv`, `rebuild-test.txt`, and for every set the raw output of the
  checker, time and memory, the summary and the digest comparison.
- `targets/`: names, modules and controls of every set. `tools/`: the programs. `SHA256SUMS`: SHA-256 of every file of this folder except
  `SHA256SUMS` itself.

## 8. Remarks

- PLANARTEN20261201 says in its section 4 that no other proof checker was run on its Lean files. That was true when it was
  written; this folder is such a run.
- Public state at `c397989e9` of the Erdős–Szekeres repository: no run of nanoda_lib or lean4export is recorded there;
  NOVELTY20261106 and ROADMAP20261106, archived records of the ES(8) bounds, and the experiment
  `experiments/omission-compact-checker-2026-11-05` say that none was made. The results here do not change that for those theorems.
- The checker has been used in the project before. The pushed branch `research/810-finish-20261201` of the repository of problem 810
  (at `bce3f17`) records runs of nanoda_lib on other theorems of problem 810: `research/statement-file-lean` (README line 252,
  nanoda 0.4.33) and `research/cyclic-encoder` (README line 214, with a driver; three declarations were refused there). It records
  none under `research/hall-reduction`, so sets (c) and (e) are not public as runs of this checker.

## 9. Verification pass

A separate verification pass, not a review by a person, re-ran the decisive steps of this record from copies, with its own
configuration, reader and audits, and refuted nothing: 17 points accepted, none rejected. It checked this folder against
`SHA256SUMS` (114 files, all equal); afterwards only this README and `SHA256SUMS` were changed, to write in the corrections listed
at the end of this section.

- **Exports and checker.** It made the exports of all ten sets again from the objects with the recorded `lean4export`; every
  SHA-256 equals [results/checks.tsv](results/checks.tsv) (the export of `hallold` was checked by its hash). The stock
  `nanoda_bin` with the recorded hash accepted every set with the same number of declarations, and its output is byte-identical
  to `results/<set>.checker.txt`, except for (b) (section 1).
- **Reading the exports.** Its own reader of the export format finds only the three axioms, nothing unsafe or partial, no
  undeclared constant, no duplicate, and all targets. Its own Lean `#print axioms` audits agree with the axioms per target of
  that reader for every target, and so do the types.
- **Exporter.** For (a) to (d), all 112,655 exported declarations have the same kind and type in Lean's environment as in the
  export, and every definition the same value; one auxiliary type of (c) with more than 200,000 nodes was compared by size only.
- **Source to object.** `LemmaZ`, `N66Partial`, `QuarterDensity`, `HalfBoundedModel`, `ErdosSzekeres.Minimal12.Summary`,
  `PlanarUnconditional` and `PlanarDirect`, compiled again from their published sources, gave byte-identical objects;
  `PlanarDirect` only with the build flags of PLANARTEN20261201.
- **Statements.** The headline statements were read down to their definitions; they match the prose and none is vacuous.
  `N66Bound 64` has no hypothesis. The two bounds of problem 810 are about `sSup` of sets proved to be bounded. The chirotope
  axioms of Minimal12 rule out a trivial non-realizability. `PolySupp.polynomial_affine_supports` takes `WeilKloosterman p` as a
  hypothesis, and the `_unconditional` version does not.
- **Its own controls**, all with the stock binary. Accepted: two copies with one appended theorem that repeats a proved
  statement with its proof (for (b) and (d)). Rejected with exit code 101: the bound of (b) with 63 in place of 64 and the
  original proof; `False` with that proof; the one-quarter statement of (c) with `sevenFourNumber` in place of
  `maxRainbowC4Edges` and the original proof (a true statement with a wrong proof); the `coverage` statement of (d) with `true`
  replaced by `false`; one bit cleared in a clause mask of `SmallDeletion.Replay7.step2152` of (a); a second definition under an
  existing name (rejected while reading). An appended axiom was refused with exit code 1; with the hard-error setting off, the
  theorem that uses it was rejected as not found. Of these only the cleared bit is damaged data; in the `coverage` control the
  evaluation over 4,096 masks was run (10.8 GB), but the rejection comes from the changed statement.
- **Versions** (section 5) and **public state** (section 8): as stated there. The export metadata give Lean 4.24.0 (`797c613e`)
  and format 3.1.0.

Corrections from this pass, written into the sections above: the memory figures are single measurements, with up to about
10.8 GB observed for (d) (sections 1, 2 and 6); the names of (a) are the 119 audited ones, not whole namespaces (sections 1
and 3); `results/n66.checker.txt` lacks the definitions (sections 1, 2 and 6); the build of the checker from source, its tests and
"newest commit" rest on the recorded binary hash (sections 3 and 5); the HEAD of the 810 checkout (section 2); the library text was
not compared again (section 2); earlier runs of the checker on the 810 branch (section 8); the kinds of negative controls
(section 4).
