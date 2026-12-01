# 33-point sets with one or two convex heptagons: kernel proofs and exact re-check

1 December 2026 (KST). Lean 4.24.0, Mathlib v4.24.0 (`f897ebcf`). Built and checked inside the project only; not
reviewed by a person. After a separate check of the folder on the same day, also inside the project, this text was corrected
("the separate check" below, see section 8).

**Result and labels**

| | statement | label |
|---|---|---|
| 1 | The 33 points of `best_001.txt` are in general position, and exactly one of their seven-point subsets is in convex position: rows 12, 7, 8, 9, 3, 26, 11 (counted from zero). | **Lean-checked** |
| 2 | The same (33 points, general position, exactly one convex heptagon) for each of the 473 representatives. | **Lean-checked** |
| 3 | Each of the 5,196 saved sets consists of 33 points in general position, and its seven-point subsets in convex position are exactly the listed ones: one for 3,819 sets, two for 1,377 sets. | **Lean-checked** |
| 4 | The 473 representatives are among the 3,819 sets with one convex heptagon and have pairwise different order types, up to relabelling and reflection; every one of the 3,819 sets has the order type of a representative. (That these are exactly 473 order types needs one more step, which is not in the Lean files of this folder; see section 1.) | **Lean-checked** |
| 5 | Statements 3 and 4 again, with two separately written exact programs and, for the numbers of heptagons, by testing all 4,272,048 seven-point subsets of every set. | **exact computation** |

"Lean-checked" means: no `sorry`, and `#print axioms` shows only `propext`, `Classical.choice`, `Quot.sound` (the
audits in `lean/Es7NearMiss/Audit*.lean` enforce it at build time, raw output in `logs/audit_*.log`). All finite
computations are done by the kernel (`decide +kernel`); there is no native evaluation. The same statements had been proved
on 26 November 2026 with native evaluation (`Lean.ofReduceBool`, `Lean.trustCompiler`), for integer coordinates and
without the real plane (`ES7.Original.every_other_seven_contains_interior`, `ES7.Catalog.every_representative`,
`ES7.Saved.SavedCatalog.exact`, `ES7.OrderTypes.OTRepresentatives.pairwise_inequivalent`,
`ES7.OrderTypes.OTClassification.membership`; receipts of that day, not run again here). This record replaces those
proofs. The 5,196 point files are those of the archive `es7-near-misses.tar.xz` of that day (SHA-256
`0cd56c30d0021ec398c6604cf55f5f54b1bac87bfceb2da425c026e254573d61`; 5,196 of 5,196 files equal).

**Near misses.** Every set here contains a convex heptagon, so none of them is a counterexample, and **no statement
about ES(7) follows**, in neither direction. It is not claimed that one is the smallest possible number of convex
heptagons, that the sets are typical, or that 473 counts anything but the order types in this list. The search that
produced the sets is not part of this record, and nothing was searched for here. No novelty or priority is claimed:
33-point sets with exactly one convex heptagon have been in the public record before: among others 273 sets in
inputs/nearfull_p2c.txt and nearfull_p2d.txt, one from the literature in the same directory, and several hundred found by
earlier searches (results D2, N2, LBS, J2, C2; experiments/gon7-n33-near-miss-01.json). A scan of the data files of commit
c397989e9 gave at least 1,770 coordinate lists in 1,752 order types; 4 of the 473 order types of this record (79 of the
3,819 sets) are among them.

Notes (`inputs` and `results` are directories of `archive/es7-2026-10-19` in the public repository, `experiments` is in its
root):
- The 274 sets named first have 274 different order types, and the same 4 order types of this record are among these
  (`exact/public_overlap.py`, `logs/public_overlap.log`, program A only). The repository cites the literature as
  arXiv:2511.02864 and gives the problem number as 6.58 in some places and as 6.38 in others; this was not checked.
- The scan was made in the separate check; its programs and its output are not in this folder. The 1,770 lists are the ones
  with exactly one convex heptagon among 4,252 different 33-point coordinate lists, counted by a program of the separate
  check; program B agrees on these 1,770 lists. The number is a lower bound: source and document files, files above 40 MB
  and split archives were not read. None of the 4,252 lists is identical to one of the 5,196 sets, also after translation
  and scaling.
- The point files of this record and Lean statements about them were not found in the public repository at commit
  `c397989e9` (searched for coordinates of `best_001.txt` and for names).

## 1. The statements

`Point`, `GeneralPosition`, `ConvexPosition` and `HasConvexNGon` are the definitions of the repository
(`ErdosSzekeres/Definitions.lean`, real plane). In `lean/Es7NearMiss/Main.lean` the points are written out:

```lean
theorem NearMiss.best001_unique_heptagon :
    best001.card = 33 ∧ GeneralPosition best001 ∧
      ∀ T : Finset Point,
        (T ⊆ best001 ∧ T.card = 7 ∧ ConvexPosition T) ↔ T = best001Heptagon
```

In words: the 33 listed points are 33 different points, no three on a line, and a set of seven of them is in convex
position if and only if it is the set of the seven listed points. The same file has `best001_existsUnique` (`∃!`),
`best001_ncard` (the number of convex seven-point subsets is 1), `best001_no_octagon` (no eight points in convex
position) and `best001_erase` (without any one vertex of the heptagon, the other 32 points contain no convex heptagon).

For the lists, a `Record` (`Check.lean`) holds the number of the coordinate file, its rows as integers in file order,
and the listed heptagons as lists of row numbers. `pointSet r` is the finite set of its points in the real plane,
`polySet r h` the set of the points in the rows `h`, and (`Geometry.lean`)

```lean
structure NearMiss.Exact (r : Record) : Prop where
  card : (pointSet r).card = r.rows.length
  general : GeneralPosition (pointSet r)
  index : ∀ h ∈ r.polys, h.length = 7 ∧ ∀ i ∈ h, i < r.rows.length
  heptagons : ∀ T : Finset Point,
    (T ⊆ pointSet r ∧ T.card = 7 ∧ ConvexPosition T) ↔ ∃ h ∈ r.polys, T = polySet r h
  number : Set.ncard {T : Finset Point | T ⊆ pointSet r ∧ T.card = 7 ∧ ConvexPosition T} = r.polys.length
```

| theorem (`NearMiss.`) | file | statement |
|---|---|---|
| `exact_of_check` | `Geometry.lean` | `check r a = true → Exact r`, for every record |
| `every_representative` | `Reps.lean` | `∀ r ∈ representatives`: 33 points, general position, `∃!` convex seven-point subset |
| `every_saved` | `AllSets.lean` | `∀ r ∈ saved, (pointSet r).card = 33 ∧ Exact r` |
| `saved_labels`, `ones_length`, `twos_length` | `SetIndex.lean` | the file numbers are 1, ..., 5196; 3,819 records with one listed heptagon, 1,377 with two |
| `every_one_number`, `every_two_number` | `AllSets.lean` | the number of convex seven-point subsets is 1, respectively 2 |
| `representatives_pairwise` | `Classes.lean` | the 473 representatives have pairwise different order types |
| `classification` | `Classes.lean` | 3,819 sets; the 473 representatives are among them and have pairwise different order types; every one of the 3,819 sets has the order type of a representative |

`SameOrderType S T` (`OrderTypes.lean`): there is a bijection from `S` to `T` that preserves the orientations of all
ordered triples, or reverses all of them.

"Exactly 473". `classification` is literally what the last line of the table says. That the 3,819 sets have *exactly* 473
order types also needs that `SameOrderType` is symmetric and transitive. This is elementary, but it is not in the Lean
files of this folder. The separate check proved it in Lean, with the consequence that the quotient of the 3,819 sets by
`SameOrderType` has 473 elements (axioms `propext`, `Classical.choice`, `Quot.sound`; these files are not part of this
folder). The header and the last docstring of `Classes.lean` say "exactly 473 order types" and are to be read in this sense.

Degenerate cases. `pointSet r` is a finite set, so equal rows would give fewer points; `card` excludes this. Row numbers
outside the list would be read as a default row; `index` excludes this. A listed heptagon with a repeated row would
have fewer than seven points; `heptagons` excludes this. A heptagon listed twice would make `number` false.
`ConvexPosition` asks that no point lies in the convex hull of the others, so a seven-point set with a point on an edge
or with three collinear points does not count (there are none here, by general position).

## 2. How the proofs go

The translated coordinates are natural numbers; the points are listed from top to bottom.
- **Orientations.** For a pair `b, c` the signs of all triples `b, c, x` are read off one packed product (one field for
  every `x`); `% (2^m - 1)` turns the flags into a bit mask (`leftMask_eq`, `Packed.lean`).
- **General position**: every point other than `b, c` is to the left of `b c` or of `c b`, for all pairs.
- **Heptagons.** For a lowest point `p`, level `k` is the set of pairs `(b, c)` above `p` that end a chain of `k` points,
  counterclockwise around `p`, with left turns. A whole level is one number, and one step is one packed operation for
  every `c` (`step_eq`, `Chain.lean`). Seven points in convex position with lowest point `p` give a pair on level 6
  (`chain`). If level 6 is empty there is no heptagon with lowest point `p`. For a listed heptagon with lowest point
  `p`, level 6 is empty after the removal of any one of its other six vertices, so every convex heptagon with lowest
  point `p` contains all seven (for two listed heptagons, one vertex of each is removed, in all ways).
- **Convex position of the listed heptagons**: a strict supporting line at every vertex.
- **Bridge** (`Geometry.lean`): convex position in the real plane implies the four-point sign condition
  (`convexSigns_of_convexPosition`, as in the public record `LEANLB7_20261126`), and the supporting lines give
  `ConvexPosition` (`Suk.convexPosition_of_strict_supports` of the library).
- **Order types.** Same order type: the packed orientation tables of the two sets, the second one in the order of the
  listed permutation, are equal (`memberOK_sound`). Different order types: an integer `key` that does not change under
  relabelling and reflection (`keyM_map`, `keyM_map_rev`) has 473 different values on the representatives.

`Check.lean`, `OrderCheck.lean` and all generated modules in `Data/` use the core library of Lean only.

## 3. Kernel work

Every finite computation is one kernel evaluation of a Boolean function; `#print axioms` of these evaluations shows at
most `propext`. The kernel uses its built-in arithmetic for natural number literals (`Nat.add`, `Nat.mul`, `Nat.land`,
`Nat.mod`, ...), which is part of the ordinary Lean kernel. One `check` of a record (general position and the complete
list of heptagons) takes about 0.3 s. CPU time on one core, with elaboration (`logs/build_data_modules.log`):

| modules | content | CPU time |
|---|---|---|
| `Best001`, `Rep001`-`Rep040` | 474 records of statements 1 and 2 | 211 s |
| `Set001`-`Set217` | 5,196 records of statement 3 | 2,127 s |
| `Key001`-`Key040` | keys of the 473 representatives | 118 s |
| `Mem001`-`Mem217` | relabellings of the 3,819 sets | 416 s |

Each of these modules needs about 0.7 GB of memory or less (`Set020`, with file 474, needed 729 MB, that is 0.68 GiB);
`SetIndex` and `MemIndex` need about 1 GB. The modules that import Mathlib take a few seconds each and 1.7 to 2.1 GB of
resident memory (mostly mapped library files). The compiled files are reproducible: a second compilation of all 538 modules
gave 538 bit-identical files (section 8; `logs/olean.sha256` lists the hashes of all compiled modules).

**Second proof checker.** nanoda 0.4.33 (`7aa17cf6`, a separate implementation of the Lean kernel), on exports written by
lean4export v4.24.0 (`f7f95b22`), with only the three standard axioms permitted; every run ended with "Checked ...
declarations with no errors" (`logs/second_checker_*.log`, script `tools/second_check.sh`):
- statement 1 (the theorems of `Main.lean`), the general theorems `exact_of_check`, `member_sound`, `not_sameOrderType`,
  and statement 2 (`every_representative`), each with everything it depends on, Mathlib included
  (`second_checker_general.log`; the printed statements are in `second_checker_general.out` and
  `second_checker_statement2.out`);
- all kernel evaluations of statements 2, 3 and 4: the `ok` theorems of the 40 modules `Rep*`, the 217 modules `Set*` and
  the 40 modules `Key*`, and the member theorems of the 217 modules `Mem*`.

In the separate check the runs of the first point were repeated (same numbers of declarations and same printed statements;
for the export hashes see below), and 98 of the 514 module runs of the second point (same exit codes, numbers of
declarations and export hashes); of the other 416 module runs only the logs were read. In addition
`representatives_pairwise`, which uses `KeyIndex` and the pairwise part of `Classes`, passed there with everything it
depends on ("Checked 10968 declarations with no errors"). Not checked this way: `SetIndex`, `AllSets`, `MemIndex` and the
covering part of `Classes`. Damaged exports are rejected (`logs/second_checker_controls.log`). The version strings of the
two tools are plain citations; only the hashes of the binaries (`logs/second_checker_tools.sha256`) were matched.

The export hashes of the two runs with Mathlib (`logs/second_checker_general.log`) depend on how the library was compiled.
With the project's compiled library they are `79411086...` (General) and `52aa9409...` (Reps), also in the separate check.
With the library compiled from the same text with `-DElab.async=false` the export General differs only in six auxiliary
names (`_simp_1` against `_simp_1_1` and the like) and has SHA-256
`2edd43bfc888d00d573f066303c8345da5b9f9df9e9bbeb8bb779328eb57ec28`; such a difference is no error.

## 4. Exact re-check (programs)

Both programs use integers only (files 474 and 2615 have coordinates with 1,600 and 618 bits).
- `exact/check_a.py`: determinants, dynamic programme over convex chains with bit masks and backward enumeration, for
  every set; order types by a canonical sign word over all hull vertices and both orientations.
- `exact/check_b.c`: own integer arithmetic of any size; growth of subsets all of whose four-point subsets are in convex
  position; order types by a canonical sign word over the 14 starting positions at the heptagon; `brute`: all 4,272,048
  seven-point subsets of every set; `maps`: the listed relabellings on all triples.

Results (`logs/compare.log`, `logs/recheck.log`, `logs/brute.log`, `logs/maps.log`):
- 5,196 different files, all in general position; 3,819 with exactly one and 1,377 with exactly two convex heptagons;
  the lists of heptagons of A and B are equal to each other, to the saved lists and to the saved transcripts of the
  earlier checker (labels and coordinates). Brute force: the same numbers for all 5,196 sets.
- Order types of the 3,819 sets: 473 classes in A, in B and in the saved records, the same partition (also 473 classes
  when reflections are not allowed); class sizes 2 to 241. The 3,819 saved relabellings preserve the signs of all
  20,836,464 triples (A-side script and program B); none of them reverses orientations.
- SHA-256 of the list of file hashes `c0c0dcfb02b58f8ebf841e60ba352ca636878496d60df0307e739cb5b9656854`; SHA-256 of the
  sorted partition `c7f6a2a1148eb11b8afc82b3170e41d1e5bd1bae7ef707f08c239d2248f0e32c` (JSON list of lists of numbers).

## 5. Controls

- **Programs** (`logs/controls.log`): 60 sets each with a collinear triple, with a repeated point and with a missing row:
  all rejected by A and B. 60 sets with a heptagon vertex moved inside: the saved list is not reported for any of them.
  200 sets with a perturbed point: A = B = brute force, 137 of them no longer match the saved list. 60 relabelled,
  reflected and sheared copies keep their canonical words. 200 damaged relabellings: all rejected.
- **Lean** (`Controls.lean`, `OrderControls.lean`): the kernel evaluates the check of 18 wrong records (no or a wrong
  listed heptagon, wrong boundary order, a repeated heptagon, a label outside the list, collinear or repeated points, moved
  points, damaged auxiliary data, one of two heptagons missing, ...) and 8 wrong order type claims to `false`; 7 positive
  controls are accepted, among them the 32 points without one vertex (no heptagon).
- `tools/lean_data_check.py` reads the coordinates and heptagons back from the Lean modules with its own parser and
  compares them with the point files (`logs/lean_data_check.log`).

## 6. Rebuild

Everything below uses only files of this folder, a C compiler, Python 3, and for Lean the toolchain
`leanprover/lean4:v4.24.0` with the compiled library of the repository (which includes Mathlib).

```sh
shasum -a 256 -c SHA256SUMS
# point files, hashes
python3 -B tools/unpack_points.py data/points.txt data/sets.tsv work/points
# the two programs, comparison, controls (A about 90 s, B about 8 s, brute force about 4 minutes)
cc -O2 -std=c11 -o work/check_b exact/check_b.c
python3 -B exact/check_a.py work/points 1 5196 work/a.tsv
work/check_b sets work/points 1 5196 > work/b.tsv
work/check_b maps work/points data/maps.txt
work/check_b brute work/points 1 5196 > work/brute.tsv
python3 -B exact/recheck.py work/points data/sets.tsv data/maps.txt work/a.tsv work/b.tsv
mkdir -p work/ctl && python3 -B exact/controls.py work/points data/sets.tsv data/maps.txt work/check_b work/ctl
# the generated Lean modules are equal to what the generators write
python3 -B tools/gen_records.py best work/points data/listing.tsv lean/Es7NearMiss/Data --check
python3 -B tools/gen_records.py reps work/points data/listing.tsv lean/Es7NearMiss/Data --check
python3 -B tools/gen_records.py sets work/points data/listing.tsv lean/Es7NearMiss/Data --check
python3 -B tools/gen_orders.py keys work/points data/listing.tsv data/maps.txt lean/Es7NearMiss/Data --check
python3 -B tools/gen_orders.py members work/points data/listing.tsv data/maps.txt lean/Es7NearMiss/Data --check
python3 -B tools/gen_index.py data/listing.tsv lean/Es7NearMiss --check
python3 -B tools/gen_reject.py work/points data/listing.tsv lean/Es7NearMiss/Controls.lean --check
python3 -B tools/gen_reject_orders.py work/points data/listing.tsv data/maps.txt lean/Es7NearMiss/OrderControls.lean --check
for p in "Best 1" "Rep 473" "Set 5196"; do set -- $p
  python3 -B tools/lean_data_check.py lean/Es7NearMiss/Data $1 work/points data/sets.tsv $2; done
# Lean, in the root of the repository after "lake build":
export LEAN_PATH=$(lake env printenv LEAN_PATH)
sh <this folder>/lean/build.sh core best controls reps        # statements 1 and 2
sh <this folder>/lean/build.sh sets keys members classes      # statements 3 and 4
```

`LEAN` is the `lean` binary of the toolchain if `lean` in the search path is another version. `build.sh` compiles the
modules one after another with plain `lean` and stops at the first error, warning or `sorry`.

## 7. Files

- `lean/Es7NearMiss/`: `Check` (the check and its data types), `Packed`, `Chain`, `CheckSound` (soundness, core library
  only), `Geometry` (real plane), `Main` (`best_001.txt`), `RepIndex`, `Reps`, `SetIndex`, `AllSets`, `OrderCheck`,
  `OrderSound`, `OrderTypes`, `KeyIndex`, `MemberList`, `MemIndex`, `Classes`, `Audit*`, `Controls`, `OrderControls`;
  `Data/`: generated modules (`Best001`, `Rep001`-`Rep040`, `Set001`-`Set217`, `Key001`-`Key040`, `Mem001`-`Mem217`).
  `library_files.sha256`: the nine modules of the repository that are used (equal to commit `c397989e9`).
- `data/`: `points.txt` (number and 33 coordinate pairs per line), `sets.tsv` (number, SHA-256 of the point file, number of
  convex heptagons, their labels, order type), `maps.txt` (member, representative, sign, images of the rows 0 to 32),
  `listing.tsv` (input of the generators).
- `exact/`, `tools/`: programs. `exact/compare.py` was run once against the saved search records
  (`logs/compare.log`; the hashes of these inputs are in `logs/inputs.sha256`), `exact/recheck.py` needs only `data/`;
  `exact/public_overlap.py` compares with 274 of the earlier public sets, not with all of them.
- `logs/`: raw output. The first four of the five hashes in `logs/inputs.sha256` (candidates, classes, members,
  `es7check.py`) occur in the receipts of 26 November 2026, as do the hashes of the archive and of `best_001.txt`. The
  fifth is a digest formed on 1 December 2026 (KST) and occurs in no receipt. The digest over all point files and
  transcripts in the receipts, `21bd3735dde79b68e1630bf90bbcfa1b5de2bb925155c4d86fa536f2fed44227`, was recomputed in the
  separate check and agrees.
- Two comments in the Lean files name things that do not exist. The header of `Check.lean` refers to
  `Es7NearMiss/Sound.lean`; the soundness proof is in `Packed`, `Chain`, `CheckSound` and `Geometry`. The header of
  `OrderSound.lean` refers to `key_map`; the theorems are `keyM_map` and `keyM_map_rev`. The Lean files were left as they
  are, so that all hashes of sources and compiled files stay valid.

## 8. What remains

- Whether 33 points in general position always contain a convex heptagon (ES(7) = 33) is open, and nothing here bears on
  it.
- How the sets were found, the number of convex heptagons of other sets, and the minimum over all 33-point sets are not
  treated.
- Nothing here was reviewed by a person. The label of statement 5 is "exact computation"; that there are also 473 classes
  when only orientation-preserving relabellings are allowed is part of statement 5 and not of statement 4.
- Builds: every module was compiled once from the files in this folder (byte-identical sources); `core`, `best`,
  `controls`, `reps` and `keys` were compiled a second time with `build.sh` in a fresh copy of this folder
  (`logs/fresh_build.log`), and of the modules `Set*` and `Mem*` a sample (`logs/fresh_sample.log`); the results were
  bit-identical. In the separate check all 538 modules were compiled from the text of this folder in a fresh copy, against a
  library compiled from the text of commit `c397989e9`: 538 of 538 compiled files are bit-identical to `logs/olean.sha256`,
  and there was no output except that of the audits. A `lake build` was not tried, also not in the separate check.
- The separate check of 1 December 2026 (KST) worked on copies of this folder, inside the project; it is not a review by a
  person, and its programs and logs are not part of this folder. It repeated the two programs, the brute force and the
  controls, and counted and classified the sets with a third program of another method; all results agree. It did not
  check 416 of the module runs of the second proof checker, the version strings of the tools, the problem number of the
  citation, and the route by `lake build`. Corrected after it: this text and the comments of `exact/public_overlap.py` and
  `lean/build.sh`. The Lean files, the data and the logs are unchanged.
- The programs were written in one session; the two programs use different methods and different languages, but not
  different authors.
