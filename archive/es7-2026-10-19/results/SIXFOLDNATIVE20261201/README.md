# Sixfold octagon case: unconditional Lean theorems with native evaluation, the certificates, and how to rebuild them

1 December 2026 (KST). Sources and first proofs: 25 November 2026. Packaged, extended and rebuilt from this package on
1 December 2026.

**Result.** Among the finite point sets in the real plane that are in general position, invariant under a rotation
of order 6 about some point, and contain no convex octagon, the largest have exactly 60 points.

```lean
def HistoricalSixfoldAngles.sixfoldAvoidingSizes : Set Nat :=
  {n | ∃ (S : Finset Point) (o : Point), S.card = n ∧ GeneralPosition S ∧
    (∀ p ∈ S, sixtyDegreeTurn o p ∈ S) ∧ ¬ HasConvexNGon 8 S}
theorem HistoricalSixfoldAngles.greatest_sixfold_size : IsGreatest sixfoldAvoidingSizes 60

-- the same in the definitions of the public records (LAYERLEAN, ENCBLEAN/geo), new on 1 December 2026
def SixfoldPublicBridge.sixfoldSizes : Set Nat :=
  {n | ∃ (S : Finset Point) (c : Point), S.card = n ∧ GeneralPosition S ∧
    LayerLemma.Invariant (LayerLemma.rotAbout c (2 * Real.pi / 6)) S ∧ ¬ HasConvexNGon 8 S}
theorem SixfoldPublicBridge.greatest_sixfold_size : IsGreatest sixfoldSizes 60
theorem SixfoldPublicBridge.sixfold_es8 : -- the public EncB.Geo.sixfold_es8 without its hypothesis CubesUnsat64
    ∀ S c, GeneralPosition S → LayerLemma.Invariant (LayerLemma.rotAbout c (2 * Real.pi / 6)) S →
      61 ≤ S.card → HasConvexNGon 8 S
```

**Label: Lean with native evaluation, no hypotheses.** The axioms of these theorems are propext, Classical.choice,
Quot.sound, Lean.ofReduceBool and Lean.trustCompiler. They are **not** "Lean-checked" in the sense of RESULTS.md:
the SAT refutations are checked by compiled code (`native_decide`). They do not change the label of RESULTS row D1
(section 2).

**Lean-checked parts** (standard axioms only): the 51 geometric lemmas of section 3, the generic soundness lemmas, the
bridge lemmas, and, recompiled here, the public theorems that the second end theorem uses.

Nothing here has been reviewed by a person or refereed. No claim of novelty is made.

## 1. What was done on 1 December 2026

Everything below was compiled or run from the files of this package, in a new folder, on one machine (15 cores, 48 GB, other jobs running, two processes of this rebuild at a time by design, a third briefly). The first compile started at 03:40 (a second attempt of one support module at 03:43), the end theorem was imported at 05:18 and the second one at 05:20 (KST), including the 39 minutes of the CaDiCaL run.
Compared with the records of 25 November: every generated Lean source, table, proof page and axioms list is equal, and so are the compiled objects of the shared modules.

| stage | what was rebuilt | outcome |
|---|---|---|
| 1 | 61 library modules, 6 support modules, the 5 geometry modules that import only the library | 29 of the 51 geometric lemmas and 11 support lemmas: standard axioms only |
| 2 | both base formulas generated again by the two encoders and checked | 542c8a3a… and 479e31a9…; all 96 cube hashes equal the public ledgers |
| 3 | both formulas as checked pages, signed reflection B → A, phase covers, composition, inverse reflection | 302 of 302 files equal the 25 November hashes (sources, tables and compiled objects) |
| 4 | the 24 trimmed cores: 21 from the stored traces, 1 (B/c00000) from a new CaDiCaL 3.0.1 run whose output equals the recorded trace, 2 from stored cores | 24 of 24 equal the 25 November cores; cake_lpr accepted 24 of 24 cores and 24 of 24 complete cube formulas |
| 5 | the 24 leaf theorems (native) | 24 compiled and imported again; all inputs equal the 25 November receipts for 24; 59 min in total, at most 236 s and 2.7 GiB each |
| 6 | decoding of all 2,387,083 rows of encoder B, the geometric chain, the six 60-point sets, the implication `refutation → IsGreatest sizes 60` | all 51 lemmas: standard axioms only; 39 native theorems; tables, sources and axioms equal the record |
| 7 | `B_unsat`, `positive_A_unsat`, `A_unsat`, the 8 end theorems, and the new order-6 form | all imported; axioms as recorded; `greatest_sixfold_size`: propext, Classical.choice, Lean.ofReduceBool, Lean.trustCompiler, Quot.sound |
| 8 | the public encoder, geometry and 60-point set (kernel-checked sources of ENCBLEAN and LEANLB20261111), the bridge, and the public theorem without its hypothesis | public theorems: standard axioms only; `same_formula` and `SixfoldPublicBridge.sixfold_es8`, `SixfoldPublicBridge.greatest_sixfold_size`: native |

After that `scripts/rebuild_all.sh` was run from a clean copy of this package on the same work and data folders (6 min 27 s, `logs/2026-12-01/rebuild-all.out`). It recompiled the reflection, phase covers, composition, inverse reflection, witnesses, `SixfoldExtremal`, `SixfoldRotationBridge`, the conclusions, the four final modules and `ArchivedOrderSix`, and it repeated every axioms audit (236 of 236 lines as before) and the negative controls. All other compiled modules, the cores and the cake_lpr results on the full formulas were reused by hash. `check_cores.py` was run on two cases (A/c11011, B/c00000) with a new cake_lpr run each.

Axioms audits: 236 theorems, 85 with standard axioms only, 151 native (`receipts/2026-12-01/axioms.tsv`). Largest memory of one Lean process: 4.5 GiB.

Negative controls (all rejected as intended): Lean rejects a flipped orientation witness, three chain rows and two angular rows with a flipped literal, an out-of-range clause reference (`invalid_reference_rejected`), and 4 damaged copies of the control leaf A/c00100; cake_lpr rejects 6 damaged inputs made from A/c10000 (4 on the core, 2 on the complete formula).

**Receipt-only on 1 December:** The raw traces of A/c11011 and A/c11100 (their cores were rebuilt from the stored copies, not from a trace). Nothing else; all 335 groups of section 7 were rebuilt as well. The 25 November runs themselves (their compiled objects no longer exist).

## 2. Relation to RESULTS row D1

Row D1 is the same mathematical statement. Its public evidence is a different route:

- Upper bound, public: CERTIFIED by 96 hash-bound cake_lpr verdicts (64 cubes of encoder B, 32 of encoder A) on proofs
  of CaDiCaL 2.1.3, and, via encoder B, Lean-checked end to end **modulo** the 64 verdicts of encoder B:
  `EncB.Geo.sixfold_es8` has only the standard axioms and takes `CubesUnsat64` as a hypothesis, with the trust items
  (E1)–(E6) of ENCBLEAN.
- Lower bound, public: `LeanLB.sixfold60` is Lean-checked (kernel) on the 60-point set D; the other sets are EXACT.

The theorems of this package are an **additional route** to the same statement. They **do not raise D1**:

| | public D1 | `HistoricalSixfoldAngles` (25 November) | `SixfoldPublicBridge` (1 December) |
|---|---|---|---|
| axioms of the end theorem | propext, Classical.choice, Quot.sound | these + Lean.ofReduceBool, Lean.trustCompiler | these + Lean.ofReduceBool, Lean.trustCompiler |
| hypotheses | `CubesUnsat64` (64 cake_lpr verdicts) and (E1)–(E6) | none | none |
| geometry, soundness of encoder B | kernel-checked (ENCBLEAN, LAYERLEAN) | another proof: 51 lemmas kernel-checked, the match with the 2,387,083 clauses native | the public kernel-checked proof |
| formula | Lean definition `encB 6 8 11`, texts bound by hash | text pages of the base file | text pages, proved equal to `encB 6 8 11` (`same_formula`, native) |
| refutation | 64 verdicts of cake_lpr on CaDiCaL 2.1.3 proofs; a streaming checker proved sound in Lean also accepted all 96 recorded proofs | `B_unsat`: 24 LRAT leaves checked natively, phase covers and the signed reflection B → A natively | the same `B_unsat` |
| 60 points | stated separately, kernel-checked on set D | set A, native | set D, the public kernel-checked proof |

So the native part of the second theorem is exactly `HistoricalSixfoldFiniteConclusions.B_unsat` and
`SixfoldPublicBridge.same_formula`; everything else in it is checked by the kernel. The public route trusts the verdicts
of cake_lpr and the binding of texts and hashes; this one trusts the Lean compiler and its run. Neither is stronger than
the other under the labels of RESULTS.md.

Shared with the public route: the encoders (`encoders/`, byte-identical to the public `gen.py` and `gen_b2.py`), the two
base formulas, and the definitions of `Point`, `GeneralPosition` and `HasConvexNGon`. Different: the SAT proofs (24 traces
of CaDiCaL 3.0.1 instead of 96 proofs of CaDiCaL 2.1.3), the case split (12 cubes of A and 12 of B; 12 further B cubes by
the reflection; 40 B and 20 A sign patterns contradict transitivity), the LRAT checker, and the first route's geometry.

Also new relative to the public record: encoder A's base formula without the unit Y(1,2) is unsatisfiable
(`HistoricalSixfoldBothEncoders.A_unsat`), and the two base formulas are equisatisfiable
(`HistoricalSixfoldInverseModels.unsat_iff`), both native. They are statements about the two CNF files; a geometric
statement for encoder A is not composed here.

Possible wording for RESULTS: "also an unconditional Lean theorem with native evaluation
(`SixfoldPublicBridge.greatest_sixfold_size`)". The label of D1 stays as it is.

## 3. Standard axioms and native evaluation, theorem by theorem

`receipts/2026-12-01/axioms.tsv` lists every audited theorem with its axioms as printed; the raw output of each audit is
in `logs/2026-12-01/axioms/`, the printed statements and definitions are in `logs/2026-12-01/statements.txt`.
The files `lean-output.txt` and `lean-runs.jsonl` also contain the failed first attempt (text "contains sorry", exit 1) and one accepted run called "Damaged" of a control that was withdrawn.

**Standard axioms only (propext, Classical.choice, Quot.sound, or fewer), Lean-checked, compiled fresh from this package:**

- The 51 geometric lemmas:
  - `FanChain` (8): `polygon_of_fan`, `polygon_of_rotated_fan`, `reach_start`, `reach_extend`, `octagon_of_reach_seven`, `terminal_clause`, `tangent_support`, `terminal_clause_in_disk`
  - `PolarAngles` (6): `polar_radius`, `orient_polar`, `sin_split_strict`, `polar_outer_middle`, `polar_surrounding`, `terminal_clause_for_rings`
  - `BackwardFan` (4): `backward_start`, `backward_extend`, `forward_of_backward_seven`, `backward_terminal_for_rings`
  - `HexagonNesting` (3): `polar_same_circle`, `hex_edge_nonnegative`, `nested_hexagon_edge`
  - `OrbitTurns` (8): `sector_angle_lt_iff`, `angle_antipode`, `angle_next_turn`, `polar_next_turn`, `next_hex_vertex`, `advance_sector_val`, `turn_rotate_sectors`, `turn_permutations`
  - `OrientationLiterals` (1): `other_variables`
  - `BackwardRules` (1): `checked_witness`
  - `BackwardClauses` (1): `auxiliary_true`
  - `SixfoldGeometryModel` (1): `label_point`
  - `AngularRays` (5): `rank_lt_iff`, `rank_eq_iff`, `point_at_lift`, `before_iff`, `positive_of_circle_order`
  - `HexagonNormalization` (5): `unequal_ring_phases`, `permute_hex_sectors`, `normalized_family`, `radius_le_of_containment`, `ConcentricHexagons.card_vertices`
  - `HexagonOrbitHulls` (4): `orbit_hull_alternatives`, `two_hexagon_hulls`, `sort_nested_hulls`, `hulls_comparable_of_no_octagon`
  - `SixfoldRotationSets` (3): `sixtyDegreeTurn_vertex`, `sixfold_centre_absent`, `decompose_sixfold_set`
  - `SixfoldExtremal` (1): `archived_rotation`
  - 29 of them (`FanChain`, `PolarAngles`, `BackwardFan`, `HexagonNesting`, `OrbitTurns`) import only the library; of the other 22, 17 stand in modules that
    also contain native theorems, and the 5 of `AngularRays` in a module without native theorems that imports native modules.
- 16 generic soundness lemmas: `ArchivedResearchCNF.selected_mem`, `ArchivedResearchCNF.unsat_of_checked_blocks`, `ArchivedLRATPages.consume_spec`, `ArchivedLRATPages.run_spec`, `ArchivedLRATPages.check_sound`, `ArchivedResearchCNF.unsat_of_member_subset`, `ArchivedResearchCNF.unsat_of_direct_pages`, `ArchivedResearchCNF.unsat_of_selected_pages`, `Erdos810.CyclicArchive.all_exact_formulas_unsat`, `Erdos810.CyclicFrontier.covers`, `Erdos810.CyclicFrontier.eliminate_closed`, `HistoricalSixfoldCubes.selected_true`, `HistoricalSixfoldCubes.covered`, `HistoricalSixfoldCubes.rejected`, `SixfoldEncoderReflection.model_reflection`, `SixfoldEncoderReflection.transfer_refutation`.
- New on 1 December 2026, the bridge to the notation of the public records: `sixtyDegreeTurn_eq_rotAbout`, `rotAbout_five_sixths`, `closed_under_inverse`, `closed_of_order_six`, `orderSixAvoidingSizes_eq`.
  `sixtyDegreeTurn o` equals `rotAbout o (2π/6)` (LAYERLEAN, ENCBLEAN/geo), and a finite set closed under the rotation of order 6 in one
  direction is closed under the other one.
- The bridge to the public encoder: `SixfoldPublicBridge.decodeLit_eq`, `SixfoldPublicBridge.not_satisfiable_of_unsat`, `SixfoldPublicBridge.encB_unsat_of_equal`; the public 60-point set `SixfoldPublicBridge.sixfold60` and `sixty_attained`;
  the public theorems recompiled here: `EncB.Geo.sixfold66_of_no_model`, `EncB.Geo.sixfold66_of_unsat`, `EncB.Geo.sixfold66_of_cubes64`, `EncB.Geo.sixfold_es8`, `EncB.Geo.sixfold_es8_order6`, `EncB.encB_satisfiable_6811`, `EncB.encB_unsat_of_cubesUnsat64`, `ErdosSzekeres.LayerLemma.sixfold_octagon` (`sixfold_es8` with the hypothesis `CubesUnsat64`).

**Native evaluation (also Lean.ofReduceBool and Lean.trustCompiler), never to be called Lean-checked:**

- 47 theorems of the geometry folder: the other 39 of
  `FanChain`, `PolarAngles`, `BackwardFan`, `HexagonNesting`, `OrbitTurns`, `OrientationLiterals`, `PhaseOrder`, `NestingClauses`, `BackwardRules`, `ArchivedBackwardRows`, `BackwardClauses`, `SixfoldGeometryModel`, `AngularRays`, `AngularClauses`, `HexagonNormalization`, `HexagonOrbitHulls`, `SixfoldRotationSets`, `SixfoldExtremal`,
  and the 8 end theorems `convex_octagon`, `concentric_octagon`, `regular_hexagons`, `sixfold_octagon`, `sixfold_maximum`, `sixfold_set_upper_bound`, `sixty_one_forces_octagon`, `greatest_sixfold_size`.
  Without the SAT part: `geometric_model` (one explicit valuation satisfies all 2,387,083 clauses of encoder B) and the theorems `*_of_refutation`,
  which have the hypothesis `CNF.Unsat (formula B)`.
- Finite part: the 24 leaves `SixfoldLeaf{A,B}cXXXXX.unsat`, `HistoricalSixfoldPhaseA/B.*`, `HistoricalSixfoldReflection.*`, `CompleteSixfoldSAT.*`,
  `HistoricalSixfoldInverseModels.*`, `HistoricalSixfoldFiniteConclusions.{positive_A_unsat, B_unsat}`, `HistoricalSixfoldBothEncoders.{A_unsat, B_unsat}`.
- The six 60-point sets: `Sixfold00`–`Sixfold05`, 8 theorems each.
- New on 1 December 2026: `order_six_octagon`, `greatest_order_six_size` (the 25 November end theorem for a rotation of order 6 in either direction); `SixfoldPublicBridge.same_formula`;
  `SixfoldPublicBridge.{encB_unsat, sixfold66, sixfold_es8, sixfold_es8_order6, greatest_sixfold_size}`.

## 4. The 24 leaf formulas and the cake_lpr verdicts

Each leaf is a base formula with six more unit clauses (the signs of Y(1,2), Y(1,3), Y(1,4), Y(2,3), Y(2,4), Y(3,4)); its SHA-256 is in the public ledgers. The proofs are the CaDiCaL 3.0.1 traces of 3 November 2026; their 24 raw hashes are in the public `C6UPPER/SHA256SUMS.txt` and none of them is a proof of the 6 November replay (CaDiCaL 2.1.3) behind D1's CERTIFIED label (`scripts/check_public_hashes.py`).

What Lean checked are the **trimmed cores** (lrat-trim, then a restriction to the input clauses that the proof uses), not the 86.6 GB of raw traces; the step from trace to core needs no trust. cake_lpr checked two things for every case:

- **the complete cube formula** (24 of 24 accepted): the core proof, renumbered for the formula (`expand_core.cpp`), against the cube CNF whose SHA-256 is in the public ledgers. This is a certificate for the public formula itself, bound to the SHA-256 of the CNF and of the renumbered proof (`receipts/2026-12-01/full-formulas.tsv`);
- **the core** (core.cnf, core.lrat), as follows. That core.cnf is a selection of clauses of the cube formula is checked by `cores.py` and `check_cores.py` and, independently and natively, by the `selection` inside each Lean leaf.

- 24 of 24 cores: **certificate**, cake_lpr (sha256 2fee767a…) printed exactly `s VERIFIED UNSAT` on (core.cnf, core.lrat); both SHA-256 are in `receipts/2026-12-01/cores.tsv`.
- 17,414,407 selected input clauses and 33,211,252 derived clauses in total; 33.4 GB of core text, 8,088,927,240 bytes compressed (folder `cores/`, kept in the owner's private archive repository, release `mac-finish-2026-12-01`, and Drive archive).
- Source of the core: recorded CaDiCaL 3.0.1 trace: 21.
- Source of the core: stored core (the raw trace was not read): 2 (A/c11011, A/c11100).
- Source of the core: CaDiCaL 3.0.1 run again on 1 December 2026 (2,351 s); output equal to the recorded trace: 1 (B/c00000).
- B/c00000: its trace was no longer stored (only a binary DRAT form of it was). CaDiCaL 3.0.1 was run again on 1 December (2,351 s); the output has the recorded size and SHA-256 (3,896,481,971 bytes, a76391d0…), and the core equals the recorded one (04f9ef37…); see `receipts/2026-12-01/stage4-resolve-Bc00000.json`.
- A/c11011 and A/c11100: the stored cores (equal to the 25 November receipts) were used; their raw traces were not read on 1 December.
- For A/c10000 cake_lpr was also run on the cube formula (9379eb4b…) with the output of lrat-trim, before the restriction: `s VERIFIED UNSAT` (`stage4-full-formula-pilot.json`).

| case | cube CNF | renumbered proof | core.cnf | core.lrat | selected clauses |
|---|---|---|---|---|---|
| A/c00000 | 85485df72f2b | 0216a73f738c | 407b3613ca55 | 67d82207fdca | 701,327 |
| A/c00001 | ef59da1b52dd | c732b037cd92 | c2b75d82ed41 | 267a46085a03 | 712,396 |
| A/c01001 | bea187502a62 | 45cfafdb5535 | 3cd8a93021bf | a19ee0906c55 | 719,237 |
| A/c01011 | ccb712e46447 | 87608467f9bf | 2abe62b82d66 | f20a3cb87ca7 | 704,023 |
| A/c10000 | 9379eb4b1675 | de902549d23c | 31f589c01fe5 | 150d54534cc2 | 628,804 |
| A/c10100 | af394b045052 | 5c508e6bd6c3 | 4dabbe503eca | 30f1bf054904 | 713,683 |
| A/c11000 | 153f913a744a | 411fdf564fe5 | 65a286e00c93 | 94d20f0f7988 | 783,477 |
| A/c11001 | 6235587deb0c | b1a8114168e1 | 9c0c21423dc6 | f2f6127491e0 | 735,433 |
| A/c11011 | 8789c9f29b95 | ee26adc6607f | acb95c88d5cd | a473a4a1d1e1 | 676,730 |
| A/c11100 | 98f9e9720cc7 | cf73257c1415 | feb0c949d93d | f09b54eb2a44 | 703,908 |
| A/c11110 | 53bb2a1934e7 | 34134f9ae652 | 841d3d653df8 | fc83703be5a4 | 742,647 |
| A/c11111 | e5854419334e | 38a20c880e98 | 84e0bfaece85 | 1efda411894c | 710,966 |
| B/c00000 | 206f2b4f3ebf | e9800b2cafd8 | 92b0cf14aefc | 04f9ef37347d | 729,248 |
| B/c00001 | acc3782cc69d | ac1862214777 | ab44610ef421 | c74a652f3b78 | 777,536 |
| B/c01001 | 46373120a1d3 | a4d95ca7329d | 3bc32db8b81e | aaad97b1a912 | 707,007 |
| B/c01011 | b8fde94c53af | 09a59ab97e79 | c4dabb8c5326 | 3015c7621f2f | 764,632 |
| B/c10000 | 6d3767dfe087 | 2e65dddec42b | 91efda0b5311 | a50a7c0535ce | 672,688 |
| B/c10100 | e2afaf9cf47d | 80875f4267fb | 409cd58a2036 | 29e01a0118e0 | 782,913 |
| B/c11000 | 560a5f794fcf | ca4dd173fe29 | c2fa93f4cdbc | aee423994f84 | 728,597 |
| B/c11001 | 903f8aee3f3f | cbd31346e8c6 | 52733646b15e | 3cdab0dd6433 | 740,481 |
| B/c11011 | 32bdbdc2a615 | bb61da3feaab | 14ed9519af24 | 1861cc98c557 | 772,755 |
| B/c11100 | 62f92eddb789 | 88b8653a21dc | 6abb7c932751 | 139ec9f210d2 | 663,893 |
| B/c11110 | 20587c9fe9f9 | d10b76cd054e | 76ce80f11edd | 745a0c2dccaf | 761,959 |
| B/c11111 | 0fa206f7b75f | cfac9a43b7d9 | ff2133a6a2c7 | 9c551bd4f163 | 780,067 |

## 5. How to rebuild

Needed:
- the Lean toolchain leanprover/lean4:v4.24.0 (commit 797c613e) and compiled Mathlib f897ebcf. `lake exe cache get` in
  this folder (it only contains the pin) writes Mathlib to `.lake/packages`; any other folder with the same compiled
  packages will do;
- Python 3.11 or later (standard library only), `zstd`, a C++17 compiler. On macOS set SDKROOT if linking fails;
- three binaries that are not shipped: CaDiCaL 3.0.1 (used here: sha256 e12ecc8c…), lrat-trim 0.2.1-dev (fcb4fef7…) and
  cake_lpr (2fee767a…). Only cake_lpr is trusted, and only for the certificates of section 4;
- for the 24 leaves: either the trimmed cores (folder `cores/`, about 8.1 GB, listed in `receipts/2026-12-01/cores.tsv`,
  kept outside this package), or the recorded traces of 3 November 2026, or CaDiCaL again (about half an hour to an hour
  per case; the same binary reproduces the recorded traces byte for byte).

Space and time on the machine used here: Lean at most 4.5 GB per process, cake_lpr 2.5 GB on the cores (heap 2,400 MB) and 2.9 GB on the complete formulas (heap 2,800 MB), lrat-trim 3.4 GB on the
largest trace; the compiled leaves are 33.5 GB (15.2 GB on disk with `leaves.py --compress` on macOS), the cores 8.1 GB, the scratch
folder of one core up to 8 GB. Stages 1–3 and 6 took about 15 minutes, a core 2–4 minutes, a leaf 2–4 minutes, stages 7–9 five minutes.
`lake exe cache get` needs the network and was not run for this package.

Everything on the headline path:

```
export LEAN="$(lake env which lean)" PACKAGES="$PWD/.lake/packages" CADICAL=/path/cadical LRAT_TRIM=/path/lrat-trim CAKE_LPR=/path/cake_lpr
shasum -a 256 -c SHA256SUMS
sh scripts/rebuild_all.sh WORK DATA --traces TRACES.tsv            # TSV: case (for example A/c10000), path of the trace
sh scripts/rebuild_all.sh WORK DATA --solve --allow-new-traces     # or: run CaDiCaL again
```

The stages one by one (`L` stands for `--lean "$LEAN" --packages "$PACKAGES" --work WORK/build`):

```
python3 -B scripts/build_library.py L                                             # 61 library modules, support, 29 lemmas
python3 -B scripts/formulas.py --out DATA/formulas                                # both encoders; 96 cube hashes
python3 -B scripts/check_public_hashes.py
python3 -B scripts/shared_modules.py L --formulas DATA/formulas --cadical "$CADICAL" --lrat-trim "$LRAT_TRIM"
python3 -B scripts/geometry.py L --formulas DATA/formulas                         # no SAT proof needed; all 51 lemmas
c++ -std=c++17 -O2 -o WORK/select_core scripts/select_core.cpp
python3 -B scripts/cores.py --formulas DATA/formulas --out DATA/cores --scratch WORK/scratch --select-core WORK/select_core \
    --cadical "$CADICAL" --lrat-trim "$LRAT_TRIM" --cake-lpr "$CAKE_LPR" --traces TRACES.tsv
c++ -std=c++17 -O2 -o WORK/expand_core scripts/expand_core.cpp
python3 -B scripts/full_formulas.py --cores DATA/cores --formulas DATA/formulas --scratch WORK/scratch --expand-core WORK/expand_core \
    --cake-lpr "$CAKE_LPR" --out WORK/full                                        # cake_lpr on the complete cube formulas
python3 -B scripts/negative_controls.py --core DATA/cores/Ac10000 --scratch WORK/scratch --cake-lpr "$CAKE_LPR" --heap 2800 \
    --formulas DATA/formulas --expand-core WORK/expand_core --out WORK/controls.json
python3 -B scripts/leaves.py L --cores DATA/cores                                 # 24 leaves, one after another
python3 -B scripts/conclude.py L                                                  # end theorems
python3 -B scripts/public_bridge.py L --theorem                                   # the public theorem without its hypothesis
python3 -B scripts/collect_axioms.py --logs WORK/build/logs/axioms --check receipts/2026-12-01/axioms.tsv
```

A cold run reports 235 of 236 axioms rows until `leaves.py --control` has built A/c00100. If DATA/cores is already filled, `rebuild_all.sh` does not run cake_lpr on the cores; run `check_cores.py` then.
With a copy of the cores, `cores.py` can be replaced by
`python3 -B scripts/check_cores.py --cores DATA/cores --formulas DATA/formulas --scratch WORK/scratch --cake-lpr "$CAKE_LPR"`.
The small control case: `cores.py --case A/c00100 --solve --allow-new-traces` (other options as above, `--out DATA/controls`), then
`leaves.py L --cores DATA/controls --control`.

`scripts/shared_modules.py`, `geometry.py`, `leaves.py` and `conclude.py` compare every generated source, table, proof page
and axioms list with the records of 25 November (`receipts/2026-11-25`).

## 6. What is not proved here

- No unconditional theorem with standard axioms only. That would need kernel-checked refutations: of the 24 leaves
  (33,211,252 derived clauses in the trimmed cores) together with the signed reflection and the phase covers, or of the 64
  cubes of `CubesUnsat64`.
- Nothing about other rotations, and nothing about ES(8) in general.
- Encoder A's geometry: only its 240 order rows and 330 nesting rows are matched to the geometric configuration.
- That the embedded text pages are the files with the recorded SHA-256 is checked by Python (hash of the reassembled
  pages), not in Lean. Neither end theorem needs it: in each one the refutation and the soundness statement concern the
  same Lean term (in the second one by `same_formula`).
- `HistoricalSixfoldPhaseA.covers_by_phase_orders` has the gate Y(1,2) as a hypothesis; for encoder B the gate is empty.
- Compiled Mathlib (revision f897ebcf) and the Lean toolchain v4.24.0 (797c613e) were used as they are.
- The eight short "How to recheck" notes of 25 November are not included (their commands need the private archive; this README
  replaces them), and neither are the private proof archive and its recovery tools.
- The compiled objects of the 25 November run were deleted at the time; the rebuild of 1 December produced the same
  sources and, for the shared modules, the same objects.

## 7. Certificates of the superseded ten-layer search (four further families)

They concern the search of 5 November 2026 for a ten-layer configuration (records SIX10CEGAR, SIX10LINUX20261105, CHORD20261105). The question "54 or 60" was settled by SIX60, so they are historical and change no RESULTS row. **Label: Lean with native evaluation** for the per-group theorems. The 45 generic lemmas they rest on (`lean/certificates/`, soundness of the integer elimination, of the bracket and chord certificates) are **Lean-checked**: compiled again on 1 December, standard axioms only (`generic_lemmas.py`, raw output `logs/2026-12-01/certificate-generic-axioms.txt`); `SixfoldCutControls.lean` holds five native control examples. `row_coverage.py` re-checks the bookkeeping (every row of the three clause files is covered exactly once).

| family | content | groups | rebuilt on 1 December, compared with 25 November | script |
|---|---|---|---|---|
| Orientation certificates | 16,372 forbidden sign patterns on ten sixfold orbits (exact integer elimination); 10,608 of 10,917 rows of cuts.clauses and all 10,608 rows of cuts_verified.clauses | 256 | 256 of 256 groups rebuilt, 256 equal to the record in every field except the time stamp (256 with equal compiled objects) | `orientation_cuts.py` (needs the portable-arithmetic pack, 114 MB, kept outside this package) |
| Recovered orientation cuts | new integer witnesses for the 309 rows of cuts.clauses whose witnesses were lost | 13 | 13 of 13 groups rebuilt, 13 equal to the record in every field except the time stamp (object hashes not recorded) | `recovered_cuts.py` |
| Bracket certificates | 436 Grassmann–Plücker clauses, 55 final polynomials; none of the 101 blocked models is realized by ten sixfold orbits (other placements of 60 points are not excluded by the theorem) | 21 | 21 of 21 groups rebuilt, 21 equal to the record in every field except the time stamp (21 with equal compiled objects) | `bracket_proofs.py` |
| Chord and facial certificates | 4,264 clauses valid for ten sixfold seeds in normal form; 106 further rows | 45 | 45 of 45 groups rebuilt, 45 equal to the record in every field except the time stamp (45 with equal compiled objects) | `chord_clauses.py` |

Receipts: `receipts/2026-11-25/certificates` (one JSON line per group), `receipts/2026-12-01/certificates` (this rebuild), raw axioms output in `logs/2026-12-01/certificate-axioms.txt.gz`. `compare_groups.py` compares the two, `find_integer_weights.py` is the search that found the recovered witnesses (needs NumPy, SciPy, CVXPY; not needed for a replay).

## 8. Files

| path | content |
|---|---|
| `lean/library/` | the 61 modules of the public library that the rest imports (`ErdosSzekeres.*`), unchanged; `ORDER.txt` is a build order |
| `lean/support/` | DIMACS reader (`SixteenPointCertificate.lean`, from another project, with the two data files it embeds; only `decodeLit` and `readDimacs` are used), paged formulas, paged LRAT checker with its soundness proof |
| `lean/finite/` | phase covers, signed reflection, composition of the cases, inverse reflection (a template), both refutations |
| `lean/geometry/` | 22 modules: fan criterion, polar signs, nesting, chains, angular clauses, normalization, hulls, rotation sets, end theorems |
| `lean/witness/` | the 60-point sets: coordinates, convex chains, template |
| `lean/bridge/` | new on 1 December 2026: the rotation of the public records, the public encoder, the public theorem without its hypothesis, the maximum with the public sets |
| `lean/public_encoder/` | the public modules that the bridge uses (ENCBLEAN `EncB`, `geo/ES8Geo`); unchanged except one path in a comment of `Render.lean` |
| `lean/public_sets/` | the public kernel-checked 60-point set D (record LEANLB20261111) with what it imports; unchanged |
| `lean/certificates/` | the four certificate families of section 7 |
| `encoders/` | the two public encoders (`gen.py`, `gen_b2.py`), unchanged |
| `scripts/` | build and check stages; `names.py` lists all audited theorems; `certificates/` are the checkers of section 7 |
| `historical_scripts/` | the scripts that wrote the 25 November receipts, for reference |
| `inputs/` | public ledgers and encoder metadata, the six `.pts` files, inputs of section 7 |
| `receipts/2026-11-25/` | the original receipts: copies, or one JSON line per case or group |
| `receipts/2026-12-01/` | receipts of the rebuild: `axioms.tsv`, `cores.tsv`, `leaves.tsv`, one JSON per stage |
| `logs/2026-12-01/` | raw `#print axioms` output, printed statements, negative controls, one line per Lean run (time, memory, hashes), stage outputs |
| `CLAIMS.tsv` | claims, theorems, labels, evidence |
| `PROVENANCE.tsv` | origin, SHA-256 before and after, and whether a file is verbatim, adapted, rewritten or new |
| `SHA256SUMS` | every file of the package |
| `lakefile.toml`, `lake-manifest.json`, `lean-toolchain` | only the Mathlib pin |
| `LICENSE`, `NOTICE`, `docs/` | license texts that belong to the copied public modules |
