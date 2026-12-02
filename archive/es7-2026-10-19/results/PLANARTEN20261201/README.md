# Ten points decide whether two deletions make a planar set convex

1 December 2026 (KST). Lean 4.24.0, Mathlib v4.24.0 (commit `f897ebcf`), on top of the Erdős–Szekeres Lean library.
**No person has reviewed this.** Nothing here has been refereed, and no claim of novelty or priority is made.

## 1. Results and labels

All sets are finite sets of points of the real plane in general position (no three on a line). A *convex k-gon* of `W` is
a k-element subset of `W` in convex position; other points of `W` may lie inside it. `W` is *repairable* if at most two
deletions leave a set in convex position.

**Result A (the strongest form). Label: Lean-checked.** Axioms printed for every theorem: `propext`, `Classical.choice`,
`Quot.sound`. No hypotheses, no `native_decide`, no `sorry`. Namespace `PlanarUnconditional` unless stated otherwise.

| Lean name | Statement |
|---|---|
| `plane_local_deletion` | N ≥ 7 points without a convex (N−1)-gon contain a point whose deletion leaves no convex (N−2)-gon. |
| `six_point_core` | N ≥ 6 points without a convex (N−1)-gon contain six points without a convex pentagon. |
| `six_neighbours` | N ≥ 7, no convex (N−2)-gon: the other members of all triples through a given point whose deletion leaves a convex set lie in one six-element set. |
| `plane_eighteen` | A minimal non-repairable set with at least seven points has at most 18 points (superseded by `minimal_bound`). |
| `minimal_bound` | A minimal non-repairable set has at most ten points. `PlanarDirect.minimal_bound` is the same statement with a shorter proof. |
| `sharp` | Ten is the least k such that every non-repairable set has a non-repairable subset of at most k points (`IsLeast {k \| BoundsAll k} 10`). |
| `small_obstruction` | Every non-repairable set has a non-repairable subset of at most ten points. |
| `ten_point_test` | For at least ten points: every ten of them contain a convex octagon if and only if the set is repairable. |
| `first_bound` | n ≥ 6, N ≥ n+1, no convex n-gon: some N−n points meet every convex (n−1)-gon. |
| `common_vertices` | n ≥ 9, N = n+2, no convex n-gon: at least N−10 points lie in every convex (n−1)-gon. |
| `transversal` | n ≥ 9, N ≥ n+2, no convex n-gon: some N−n−1 points meet every convex (n−1)-gon. |
| `cup_extension` | n ≥ 9, no convex n-gon, K a cup with at most n+2 points outside: some D ⊇ K with at most one further point has no four-cap and meets every convex (n−1)-gon. Distinct x-coordinates are not assumed: "cup" and "four-cap" constrain only triples with strictly increasing x. |
| `weak_delta_through_twice` | n ≥ 9, distinct x-coordinates, no five-cap, no convex n-gon, at most 2n points: some four-cap-free D meets every convex (n−1)-gon (weak D(5,n) through 2n points). |
| `PlanarTenWitness.minimal_witness` | Ten integer points in general position that are not repairable while every proper subset is. Formerly with native evaluation, now evaluated by the kernel. |
| `PlanarSmallCups.small_cup_delta`, `ConvexBoundaryChains.split_chains` | The small-cup case and the decomposition of a convex set into a cup and a cap (unchanged; they never had hypotheses). |
| `OctagonAnchor.*` (11 theorems) | The 17-point example: no convex octagon, no five-cap, 55 convex heptagons, the anchored seven-cup with no one-point extension, and all counts of its extensions. Formerly with native evaluation, now evaluated by the kernel. |
| `PlanarSharpness.*` | `transversal` fails for n = 8 and ten points; `cup_extension` fails for n = 8 (the witness has 17 points; this number is not part of the statement); the bound ten of `card_le_ten` (section 2) is attained. |

**Result B (the form with explicit hypotheses). Label: Lean-checked modulo 18 CERTIFIED verdicts.** The same theorems
(`PlanarLocalDeletion.*`, `PlanarOmissionBound.plane_eighteen`, `PlanarTransversals.first_bound`, `SharpPlanarObstruction.*`,
`PlanarSmallCups.weak_delta_through_twice`) take the structures `DeletionVerdicts` (10 fields) or `Verdicts` (18 fields) of
`PlanarVerdicts.lean` as an argument. Each field says that one Lean-defined CNF is unsatisfiable. Standard axioms only.
Each field is also **CERTIFIED**: for the full formula printed from the same Lean term, the verified checker cake_lpr accepted an LRAT
proof with the line `s VERIFIED UNSAT`, and the SHA-256 of the formula and of the proof are recorded
([certificates/verdicts.tsv](certificates/verdicts.tsv)). Section 3 says what this link does not prove in Lean.

Result A does not rely on cake_lpr or on a solver: the theorem `PlanarUnconditional.verdicts : Verdicts` proves all
eighteen fields inside Lean (section 2). Two of the LRAT files (7 and 8 points) are used there as data and are checked step by
step by the Lean kernel. The cake_lpr verdicts are a separate confirmation of the same eighteen statements; for 7 and 8 points
cake_lpr reads the same proof files.

## 2. How the eighteen formulas are proved unsatisfiable in Lean

A *bad quadruple* is a set of four points that is not in convex position. Two facts about the plane are used, both proved
in `TenPointPlane.lean`: a nonconvex set of at least four points contains a bad quadruple, and among five points a bad
quadruple is never the only one (five-point rule). Consequence (**exchange**): if `q` is bad and `y ∉ q`, then some bad
quadruple contained in `q ∪ {y}` contains `y`.

- **Deletion formulas, n ≥ 9** (`DeletionSystems.formula_unsat`; fields 9 to 16). A short counting proof
  (`PairModelBound.lean`), no solver. Suppose every point v lies in an *edge* {v,w} (the set without v and w is convex).
  Every edge meets every bad quadruple; for different v, y some bad quadruple avoids v and contains y (exchange), and it
  contains all neighbours of v. Degrees are at most 3. If v has three neighbours B, then B+y is bad for every other y; so no
  edge lies outside B+v, each b in B has at most one neighbour there, and n ≤ 7. If all degrees are at most 2 and v has the
  neighbours b, c, let R be the other n−3 ≥ 6 points: every y in R lies in a pair {y,z} ⊂ R that meets all edges inside R;
  this forces |R| = 6, degree two for every point of R and disjoint neighbourhoods of y and z, which contradicts the edge between a
  neighbour of y and its second neighbour. If all degrees are 1, a bad quadruple covers at most 8 points.
- **Deletion formulas, 7 and 8 points** (`SmallDeletion.unsat7`, `unsat8`). These are orientation formulas. The two LRAT
  refutations that cake_lpr accepted ([lean/small7.lrat](lean/small7.lrat), [lean/small8.lrat](lean/small8.lrat)) are
  replayed in the Lean kernel: `KernelReplay.lean` turns every derived clause into a theorem (3,672 and 10,655 of them), each
  checked by kernel evaluation of a unit-propagation function that is proved sound. Nothing is evaluated natively; the reader that
  builds the terms is not trusted.
- **Triple formulas, n ≥ 11** (`TripleSystems.formula_unsat`; fields 11 to 18). Let W be a minimal non-repairable set. An
  *omission* is a triple whose deletion leaves a convex set. Every point lies in an omission, every omission meets every
  bad quadruple, and every omission contains two points of a fixed six-point set C without a convex pentagon. By exchange, for
  all different a, b, u there is a four-element set containing u, avoiding a and b, and meeting all omissions. `OmissionSearch.lean`
  proves from this alone that |W| ≤ 10 (`OmissionSearch.card_le_ten`, stated in `OmissionFacts.lean`): choose for each point outside C an omission through it, it consists of
  the point and an edge on C. Five such edges leave 5 graphs up to relabelling, six leave 2, seven leave none; for 11 and 12
  points the remaining graphs are excluded by adding an omission through an uncovered point of C. The certificate
  (`OmissionFacts.lean`, 30 + 29 + 29 configurations with 610 + 485 + 435 children) is evaluated by the kernel in a few seconds.
  It replaces the eight solver refutations of 145 to 460 MB and the former enumeration of weighted graphs (389 according to the
  record of 24 November 2026). In `PlanarDirect.minimal_bound` it also replaces the bound 18; `PlanarUnconditional.minimal_bound`
  and `sharp` still go through `plane_eighteen`.
- `PlanarDirect.lean` derives `minimal_bound` directly from `six_point_core` and `card_le_ten`, without the triple formulas.

## 3. The 18 certificates

[certificates/cases.tsv](certificates/cases.tsv) lists the formulas. For every case ([tools/certify.py](tools/certify.py)):
the Lean program `Write*.lean` printed the DIMACS text; its SHA-256 equals the value recorded on 24 November 2026; CaDiCaL
3.0.1 refuted it; lrat-trim trimmed the LRAT proof (only to make it smaller); cake_lpr read the full printed formula and the
trimmed proof and printed exactly `s VERIFIED UNSAT` (heap 6000 MB, stack 1000 MB; up to 6.3 GB resident). Accepted: **18 of 18**.

| tool | SHA-256 |
|---|---|
| cake_lpr | `2fee767af4478ed817f8bdf6feea5866e5e59f1f67c2a4477e98ee961612881d` |
| CaDiCaL 3.0.1 | `e12ecc8ce8a489394a2b7411e3fa264f037e4ceb2e615bab534158e19d04ac01` |
| lrat-trim 0.2.1-dev | `fcb4fef7d7572ee3e1e9907efc3c471919845f0718637f59cc8d556534cb3b5a` |

- [certificates/verdicts.tsv](certificates/verdicts.tsv): formula and proof hashes and sizes, the cake_lpr line, heap, times.
  All 18 trimmed proofs have the SHA-256 recorded on 24 November 2026.
- [certificates/controls.tsv](certificates/controls.tsv): two negative controls per case (36 in all), all rejected: the proof
  without its empty clause, and the proof against the formula in which one used clause got one literal more.
- The accepted proofs (2,458,787,958 bytes, compressed 328,859,675) are not in this folder. They are kept compressed in the owner's private archive repository (release `mac-finish-2026-12-01`) and Drive archive;
  [certificates/proofs.tsv](certificates/proofs.tsv) has the names, sizes and hashes of both forms. The two small ones are in `lean/`.
- Satisfiable controls ([logs/satisfiable_controls.txt](logs/satisfiable_controls.txt)): the triple formulas for 7 to 10 points, the
  deletion formulas for 6 to 8 points and the orientation formula for 6 points are satisfiable.

What is not proved in Lean about this link (it matters for Result B only):
- The text was printed by the Lean interpreter running `Write*.lean`. Cross-check: [tools/gen_cnf.py](tools/gen_cnf.py), a second
  generator written from the definitions, produces the same bytes for all 18 formulas ([logs/second_generator.txt](logs/second_generator.txt)).
- Variable k of the Lean formula is printed as DIMACS variable k+1.
- cake_lpr's reading of DIMACS was tested, not proved: with one argument it prints the parsed formula, which is byte-identical to
  the file in all 18 cases.
- The correctness of the cake_lpr binary and of SHA-256.

The step from point sets to the formulas is proved in Lean (`SmallDeletion.lean`, `SmallDeletionPlane.lean`, `DeletionSystems.lean`,
`DeletionSystemPlane.lean`, `TripleSystems.lean`, `PlanarTripleSystems.lean`).

## 4. What is not claimed

- Only point sets of the real plane. Nothing is claimed for signotopes (abstract order types), although an older written
  version of the upper bound includes them.
- `common_vertices`, `transversal`, `cup_extension` and `weak_delta_through_twice` need n ≥ 9. For n = 8 `transversal` and
  `cup_extension` are false (`PlanarSharpness`); nothing is said about weak D(5,8) or about n = 7, and no Erdős–Szekeres bound changes.
- `weak_delta_through_twice` needs distinct x-coordinates.
- No novelty or priority: the literature was not searched for this record.
- No review by any person. The definitions and statements should be read by a person before the results are cited; the compiler's
  printout of all statements and definitions is [logs/build/PlanarAudit.out](logs/build/PlanarAudit.out).
- For `OctagonAnchor` the point set and the counts are the ones of `data/octagon-anchor.json`, nothing more. `gons` and `chains` are defined
  by the signs of the turns instead of the byte table of 24 November; `mem_gons` and `mem_chains` prove what they mean for the real points.
- The second kernel run (`Recheck.lean`) uses the same kernel as the compiler. Afterwards the independent type checker nanoda_lib
  accepted an export of the audited theorems (record SECONDCHECKER20261201); that is separate from the label Lean-checked.

## 5. Files

- `lean/`: all sources. Unchanged from the record of 24 November 2026 (byte-identical): `PolygonTransversals`, `TenPointReduction`,
  `TenPointPlane`, `SmallDeletion`, `SmallDeletionPlane`, `DeletionSystems`, `DeletionSystemPlane`, `TripleSystems`, `TwoDeletions`,
  `PlanarBoundaryChains`, `PlanarSmallCups`, `Write*`. Changed by the hypothesis arguments (with small private lemmas; in
  `SharpPlanarObstruction` the theorem `checked` became `refuted`): `PlanarLocalDeletion`,
  `PlanarOmissionBound`, `PlanarTripleSystems`, `PlanarTransversals`, `SharpPlanarCertificate`, `SharpPlanarObstruction`,
  `PlanarCupExtension`, `SharpCupExtension`, `WeakDeltaTwice` ([logs/changes.diff](logs/changes.diff)). `PlanarTenWitness`: the
  proof of `controls` changed, with private helper lists. New: `PlanarVerdicts`, `PairModelBound`, `DeletionFormulaUnsat`, `OmissionSearch`, `OmissionFacts`,
  `TripleFormulaUnsat`, `KernelReplay`, `SmallReplay7`, `SmallReplay8`, `PlanarUnconditional`, `PlanarDirect`, `PlanarSharpness`,
  `OctagonAnchor` (replaces six modules and byte tables; same theorem names), `PlanarAudit`.
- `certificates/`: `cases.tsv`, `verdicts.tsv`, `controls.tsv`, `proofs.tsv`, `results.jsonl` (raw record, times are KST), `logs/` (solver,
  trimmer and checker output of every case).
- `tools/`: `build.py`, `Recheck.lean`, `lean_controls.py`, `certify.py`, `make_verdicts.py`, `gen_cnf.py`, `omission_facts.py` (writes
  `OmissionFacts.lean`), `anchor_lists.py` (data block of `OctagonAnchor.lean`).
- `logs/`: raw compiler output of every module with all 170 axiom audits (`build/`, `build.txt`), second kernel run over the object
  files (`recheck.txt`: 23,262 constants of 35 modules, `recheck_library.txt`: 1,341 constants of the 62 library modules as built by lake, a serial build names and shares fewer auxiliary lemmas; all accepted
  again, no axiom declarations among them), 14 rejected damaged copies (`lean_controls.txt`), comparisons and controls of the generators.
- `data/octagon-anchor.json`: the 17 integer points. `SHA256SUMS`: all files of this folder.

The library modules used (`ErdosSzekeres.OrientationConvexity`, `OrientationPackets`, `OrientationObstructions`,
`Omission.ProjectiveTransfer`, `Suk.FourPoint`, `LowerBound.Defs`, `Omission.PlanarChains` and what they import) have the source
hashes recorded on 24 November 2026 ([data/library_sources.tsv](data/library_sources.tsv), 62 files; first command of section 6).

## 6. Rebuild

```sh
# ES_PROJECT: checkout of the Erdős–Szekeres Lean project with Lean 4.24.0; run everything in this folder
tail -n +2 data/library_sources.tsv | while read m h; do echo "$h  $(echo $m | tr . /).lean"; done > library.sha256
( L="$PWD/library.sha256"; cd "$ES_PROJECT" && shasum -a 256 -c "$L" | grep -v ': OK$' )     # must print nothing
( cd "$ES_PROJECT" && lake build ErdosSzekeres.OrientationConvexity ErdosSzekeres.OrientationPackets \
    ErdosSzekeres.OrientationObstructions ErdosSzekeres.Omission.ProjectiveTransfer ErdosSzekeres.Suk.FourPoint \
    ErdosSzekeres.LowerBound.Defs ErdosSzekeres.Omission.PlanarChains )
export LEAN=$(cd "$ES_PROJECT" && lake env which lean)
export LEAN_PATH=$(cd "$ES_PROJECT" && lake env printenv LEAN_PATH)

python3 -B tools/build.py --build-dir build --log-dir build/logs          # 35 modules, 170 axiom audits, about 6 minutes, about 5 GB
python3 -B tools/lean_controls.py --build-dir build --work-dir build/ctl  # 14 damaged copies must fail, about 5 minutes
ulimit -s 65520
for f in build/*.olean; do                                                # second kernel run, about 5 minutes
  LEAN_PATH="$PWD/build:$LEAN_PATH" "$LEAN" -s 65536 --run tools/Recheck.lean $(basename $f .olean); done
python3 -B tools/omission_facts.py build/facts.lean && cmp build/facts.lean lean/OmissionFacts.lean
python3 -B tools/omission_facts.py --control                              # ten points: must end with an open configuration
python3 -B tools/anchor_lists.py data/octagon-anchor.json lean/OctagonAnchor.lean
python3 -B tools/gen_cnf.py --check certificates/cases.tsv

# certificates (3 GB of proofs, about 25 minutes with the controls); CADICAL, LRAT_TRIM, CAKE_LPR: paths of the three tools
mkdir run && cd run
LEAN_PATH="$PWD/../build:$LEAN_PATH" python3 -B ../tools/certify.py --lean-dir ../lean    # add --only small7 for one case
```

`LEAN_PATH` from `lake env` may contain relative paths; make them absolute first if so.
