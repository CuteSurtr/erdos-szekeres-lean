# Three orbits of an order-three sign symmetry: the not-all-equal conditions and the 990 clauses

1 December 2026 (KST). Lean 4.24.0, Mathlib v4.24.0 (commit `f897ebcf`), on top of the Erdős–Szekeres Lean library
(`ErdosSzekeres.Orientation`, `Definitions`, `OrientationGeometry`). **No person has reviewed this.** Nothing here has been
refereed, and no claim of novelty or priority is made.

## 1. Results and labels

χ(P,Q,R) is the sign of `orient P Q R` = (Q₀−P₀)(R₁−P₁) − (Q₁−P₁)(R₀−P₀). *Family*: points `p a i` of the real plane, `a` an orbit,
`i` modulo three. *General position*: no three points with three different index pairs are collinear (so the points are different,
`GenPos.injective`). *Shift invariant*: χ(p a (i+1), p b (j+1), p c (k+1)) = χ(p a i, p b j, p c k) for all indices. This is a symmetry of
the signs; it need not come from a rotation or any other affine map.

**Result A. Label: Lean-checked.** Axioms printed for every theorem: at most `propext`, `Classical.choice`, `Quot.sound`
([logs/Audit.out](logs/Audit.out)). No hypotheses beyond those in the table, no `native_decide`, no `sorry`. Namespace `OrbitNAE`.

| Lean name | Statement |
|---|---|
| `both_signs` | Family in general position, shift invariant; `a, b, c` three different orbits; any `i`, `s` modulo three. Among the three triples (p a i, p b j, p c (s−j)), j = 0, 1, 2, one is positive and one is negative. |
| `three_orbit_nae` | The same for `i = 0` as "the three signs are not all equal". For three orbits these are the three conditions s = 0, 1, 2. |
| `order_three_nae`, `order_three_both_signs` | Points `P : ι → ℝ²`, no three collinear; `τ : ι → ι` with `τ∘τ∘τ = id`, no fixed point, preserving the sign of every ordered triple; `x, y, z` in three different orbits. For every `s` the signs χ(x, τʲy, τ^(s−j)z) are not all equal (exponents modulo three). |
| `order_three_set` | The same for a finite set of points with `ErdosSzekeres.GeneralPosition` (the library's definition, no three points on a line) and a self-map of the set. |
| `nine_not_monochromatic` | The core, with weaker hypotheses: nine points Aᵢ, Bⱼ, Cₖ; (A,A,A), (A,A,B), (A,A,C) not collinear; only the signs of (A,A,B) and (A,A,C) are shift invariant. For every `s` the nine determinants of Aᵢ, Bⱼ, Cₖ with i+j+k = s are not all positive and not all negative. |
| `shiftInvariant_of_affine`, `area_balance` | An affine map of positive determinant that carries every `p a i` to `p a (i+1)` makes the signs shift invariant. For a linear map R of trace −1 and determinant 1 (a rotation by 120°) the determinants of (a, Rʲb, R^(s−j)c) even have the sum zero. The results above do not use this. |
| `example_family`, `needs_symmetry` | The hypotheses can be satisfied: 33 explicit points with integer coordinates, in general position, shift invariant, and no affine map carries every `p a i` to `p a (i+1)`. This concerns this labelled family only; it does not give an order type without a symmetric realization. Without the invariance the conclusion fails: nine points in general position with a monochromatic phase. |

**Result B. Label: Lean-checked** (same axioms; section 4 says what lies outside the theorems). The clauses for eleven orbits.

| Lean name | Statement |
|---|---|
| `clause_file`, `clause_count`, `clause_width` | `dimacs (clauses 11) = clauseFile`: the text of the clause list is, character for character, the file [c3_area_balance_m11.clauses](lean/OrbitNAE/c3_area_balance_m11.clauses) of 21 October 2026 (18,315 bytes, ASCII, SHA-256 `34b2e01ddfd11fad7bd351861a4601123464f087448472564ef78e96376b6717`), read by `include_str` at compile time; 990 clauses of three literals. Evaluated by the kernel. |
| `clauses_true` (every m ≥ 1) | Family of m orbits, general position, shift invariant. An assignment that *reads* the family (for every three different labels the literal `ccw m x y z` is true exactly when the points are counterclockwise) satisfies every clause of `clauses m`. The hypothesis of invariance is redundant here (see below the table). |
| `geoVal_reads`, `geoVal_clauses` | The geometric valuation (a variable is true when the first member of its orbit of label triples is counterclockwise) reads the family, so it satisfies every clause. |
| `eleven_orbits`, `thirty_three_points` | Both parts together for m = 11; the second starts from a set of 33 points in general position with a self-map τ as above and produces the labelling (`set_family`, `orbit_equiv`). |
| `clauses_true_labels`, `eleven_labels` | The same in the terms of the encoder: points P₀, …, P₃₂ in general position whose signs do not change under x ↦ (x−11) mod 33. The hypothesis of invariance is redundant here as well. |
| `model_m9_not_realizable`, `model_m10_not_realizable`, `model_m10_conv_not_realizable` | No points in general position, with signs invariant under the rotation of the labels, have the three stated equal signs. These are signs of three stored models with 27, 30 and 30 points (read from the files by `tools/check_models.py`, not in Lean). |

*The redundant hypothesis.* The literal `ccw m x y z` is the same for a label triple and for its rotated copy. Therefore an assignment can read a
family in general position only if the signs are shift invariant: `GenPos` and `Reads` imply `ShiftInvariant`. In `clauses_true`,
`clauses_true_labels` and `eleven_labels` the invariance follows from the other hypotheses; among the theorems on the clauses it is needed only for
`geoVal_reads` and `geoVal_clauses` (and for the theorems that contain them: `eleven_orbits`, `eleven_orbits_geoVal`, `thirty_three_points`).
The implication was proved in Lean for every m ≥ 1, with the three standard axioms, in the separate check of section 5. That proof is not part of
this folder.

Degenerate cases: for fewer than three orbits the statements are empty. `GenPos` excludes equal points. In `order_three_set` the set may be any
finite set; three different orbits exist only for at least nine points.

## 2. The proof

The written proof of 21 October 2026 distinguishes three, six and nine hull vertices. The Lean proof proves the same statement by a different, shorter
argument without the convex hull; it is not a formalization of the hull cases. Put
p(r,j) = det(A_{r+1}, A_{r+2}, B_j), q(r,k) = det(A_{r+1}, A_{r+2}, C_k), Δ = det(A₀,A₁,A₂), indices modulo three. The three-term
Grassmann–Plücker relation gives

    Δ · det(A_i, B_j, C_k) = x − y,   x = p(i+1,j) q(i+2,k),   y = p(i+2,j) q(i+1,k).

Suppose all nine determinants with i+j+k = s have the same sign (the invariance reduces the nine to the three of the statement), say
y < x for all i, j with k = s−i−j; the other case exchanges B and C.

1. The sign of p(r,j) depends only on j−r, the sign of q(r,k) only on k−r. So the sign of x is e(j−i−1) and the sign of y is
   e(j−i−2) for one function e on Z/3, e(v) = sign(p(0,v) q(0,s−v)).
2. y < x shows: if e(v−1) is positive, so is e(v). Going around the cycle, e is constant.
3. The nine x have the same product as the nine y: each is the product of all eighteen numbers p(r,j), q(r,k). If e is positive, multiply the
   nine inequalities y < x; if e is negative, multiply −x < −y. Both give P < P.

Only step 1 and the reduction from nine signs to three use the symmetry. `Core.lean` has the proof in this form (`no_cycle`, `nine_not_monochromatic`).

## 3. Labels and literals

The labels are 0, …, 3m−1; the symmetry acts by R(x) = (x−m) mod 3m; `p b j` has the label (b − j m) mod 3m (`rot_eq_mod`, `label_spec`,
`pt_label`). One variable for every R-orbit of three-element sets of labels, numbered in the lexicographic order of the first members, after
`tBase m` other variables (2,893 for m = 11, `tBase_eleven`). `ccw m x y z` is the variable of the orbit, negated if the sorting permutation
of the first copy is odd. This is the numbering of the `T` block of the encoder `c3cnf.py`
(`archive/es7-2026-10-19/results/C3a/c3cnf.py` of the public repository, SHA-256 `cf73093932ef3914c33e7e909e6cf4f97f6b0b0ac30997d2050afa9508e53b3a`).
[lean/OrbitNAE/Clauses.lean](lean/OrbitNAE/Clauses.lean) has all definitions, in core Lean without imports.

Every phase (a, b, c, s) gives the clauses l₀∨l₁∨l₂ and ¬l₀∨¬l₁∨¬l₂. The 495 phases use 1,485 variables (2894 to 4711), each in one phase.

Comparisons outside the kernel ([logs/comparisons.txt](logs/comparisons.txt)):
- [tools/gen_clauses.py](tools/gen_clauses.py), a second generator written from the description, produces the same bytes.
- [tools/compare_encoder.py](tools/compare_encoder.py): the literals of all 147,180 ordered triples for m = 2, …, 12 are the same in the encoder and in
  the second generator, the encoder's literals give the same file, and the Lean definition `ccw 11` (evaluated) has the encoder's literals for all
  32,736 ordered triples. [tools/CompareC3L.lean](tools/CompareC3L.lean): no difference from the earlier Lean copy of the encoder
  (`archive/es7-2026-10-19/results/C3L/C3Encoding/Gen.lean`) on 104,340 ordered triples, m = 2, …, 11.
- [tools/test_geometry.py](tools/test_geometry.py): exact random sets (integers), with and without a linear symmetry: every literal has its meaning and
  every clause holds; a wrong phase and sets without the symmetry violate clauses.
- [tools/check_models.py](tools/check_models.py): three of the stored combinatorial models (`archive/es7-2026-10-19/results/C3a/models` of the public
  repository), one with 27 and two with 30 points, violate 5, 7 and 3 phases. The script checks that their sign tables are complete and invariant under
  the rotation of the labels; with the three theorems above these sign tables are not those of point sets, symmetric or not. That the models are solutions
  of the encoding is a statement of the older records and was not checked again; if it holds, the conditions do not follow from the encoding.
  The eight smaller models violate none; nothing follows from these clauses for them. The public note `docs/MINIMAL12_OBSTRUCTION.md` (22 October 2026)
  states that a twelve-point order type is not realizable; its 220 signs equal those of `model_m8_k7.json` on the same labels (compared in the
  separate check of section 5; the certificate of the note was not run again).

## 4. What is not claimed, and what the Lean theorems do not contain

- `clause_file` says `dimacs (clauses 11) = clauseFile`. That the string `clauseFile` is the file on disk comes from `include_str` when the module is compiled
  and from writing the string stored in the compiled module back to a file (`tools/WriteText.lean`, `cmp`), not from the kernel.
- The agreement of `ccw` with the encoder's numbering beyond the literals of the 990 clauses is by evaluation only (section 3).
- The signs of the stored models are read by a script.
- No unsatisfiability result, no bound on ES(7), no statement about the threefold case. The public record of result C2 does not mention these clauses,
  and nothing here changes it.
- The base formula of the encoder is not formalized here. `Reads` states the meaning of the `T` literals; the other variables of the base formula do not
  occur in the 990 clauses. That the encoder's base clauses hold for geometric sets is not proved here.
- The conditions are necessary, not sufficient, for realizability. Nothing is claimed for abstract order types (oriented matroids). Three stored
  models violate the conditions; whether they solve the encoding or satisfy all axioms of an oriented matroid was not checked here.
- The three-orbit theorem and the 990 clauses were not found in the public repository (commit `c397989e9`): no match for the statement, the names, the
  clause file or its hash (searched for this record and again in the separate check of section 5). Related public material: section 3 of
  `docs/MINIMAL12_OBSTRUCTION.md`, a four-orbit cut with 28 literals for the same class of sign automorphisms, by the same product method. The
  "three-orbit clause family" in `archive/es7-2026-10-19/results/C6C7REVIEW/WITNESS_REVIEW.md` is a different one: sixfold, under a Euclidean rotation.
- No novelty or priority: the literature was not searched for this record. The method (products of Grassmann–Plücker relations) is classical, and the
  literature assessment of October 2026 that accompanies the written proof (neither is part of this folder) records that the nine-point obstruction class
  is already classified in the literature.
- No review by any person. The statements and definitions printed by the compiler are in [logs/Audit.out](logs/Audit.out).

## 5. Checks of the Lean files

- [logs/build.txt](logs/build.txt): all 15 modules compiled from this folder without errors or warnings, with the SHA-256 of every source; 33 axiom
  audits. [logs/Audit.out](logs/Audit.out): the raw output (definitions, statements, axioms).
- [logs/recheck.txt](logs/recheck.txt): 493 of the 496 constants stored in the object files of the 14 other modules, all 416 theorems among them, were
  added again with the kernel's checks (the same kernel; no other proof checker was run for this log). `Lean.Environment.replay` skips unsafe
  constants, here three compiler auxiliaries: `OrbitNAE.eqCodes._unsafe_rec` in `Text` (56 of 57 constants added again), `OrbitNAE.allPairs._unsafe_rec`
  and `OrbitNAE.allTriples._unsafe_rec` in `Examples` (70 of 72). No axiom declarations.
- [logs/lean_controls.txt](logs/lean_controls.txt): negative controls. The unchanged files are accepted (baseline). Twenty damaged copies (six of the clause
  file, seven of the definitions, seven others) are rejected, each in the declaration that should notice it: fifteen by kernel evaluation, one by `decide`,
  three by a polynomial identity that fails and one by an identity modulo three that fails. The controls of the definitions compare `dimacs (clauses 4)`
  with the text that the second generator writes for four orbits.
- Separate check of 1 December 2026, made on the state of this folder before the corrections that followed from it (the logs here are from the run
  after the corrections). Its files are not part of this folder, and it is not a review by a person. It compiled the 14 modules and the three
  library modules from their sources, got the audit output that this folder had then, and found no axioms besides the three among all constants of
  these modules. Own restatements were derived in Lean: pairs of reals, with the invariance assumed only for triples of three different index pairs;
  nine points and a permutation of `Fin 9`, all three phases written out; a set of 33 points with a map as in `order_three_set` and three different
  orbits exists, so these hypotheses can be satisfied; `clauses 11` equals an explicit list that a separate script read from the file. Its own clause
  generator, encoder comparison, exact geometric tests and damaged copies agree with the results here.
  Second implementation of the kernel: nanoda_lib 0.4.33 (commit `7aa17cf6`) on exports by lean4export v4.24.0 (commit `f7f95b22`), only the three axioms
  permitted. The geometry, example, rank and count theorems, `clauses_fast`, the explicit list and the remaining theorems were accepted as exported.
  `text_check`, `clause_file`, `eleven_orbits` and `eleven_labels` were accepted only with an added definition `String.ofList := String.mk`, because this
  version expands string literals through `String.ofList`, which is absent from the export of Lean 4.24.
  Not checked there either: that the stored models solve the encoding, the soundness of the base encoding, the `lake build` and `export` lines of section 7.

## 6. Files

- `lean/OrbitNAE/`: `Clauses` (definitions), `Labels`, `Rank`, `Text` (core Lean only: labels, positions, the text of the file); `Core`, `Family`,
  `Area`, `Sound`, `Main`, `LabelForm`, `Models`, `Sets`, `Orbits`, `Examples` (Mathlib and the library); `Audit`; the clause file.
- `tools/`: `build.py`, `Recheck.lean`, `lean_controls.py`, `gen_clauses.py`, `compare_encoder.py`, `PrintTable.lean`, `CompareC3L.lean`,
  `WriteText.lean`, `test_geometry.py`, `check_models.py`.
- `logs/`: `build.txt` (modules with source hashes), `Audit.out` (raw statements and axioms), `recheck.txt` (second kernel run),
  `lean_controls.txt`, `comparisons.txt`. `SHA256SUMS`: all other files of this folder.

## 7. Rebuild

On 1 December 2026 this block was run as written in a clean copy of this folder, except for the `lake build` line and the two `export` lines (an existing
compiled Mathlib v4.24.0 and library were used); the files in `logs/` are its output.

```sh
# ES_PROJECT: checkout of the Erdős–Szekeres Lean project with Lean 4.24.0; run everything in this folder
tail -n +2 data/library_sources.tsv | while read f h; do echo "$h  $ES_PROJECT/$f"; done | shasum -a 256 -c -     # three library sources
( cd "$ES_PROJECT" && lake build ErdosSzekeres.Definitions ErdosSzekeres.Orientation ErdosSzekeres.OrientationGeometry )
export LEAN=$(cd "$ES_PROJECT" && lake env which lean)
export LEAN_PATH=$(cd "$ES_PROJECT" && lake env printenv LEAN_PATH)      # make relative entries absolute

mkdir -p build
# 15 modules and the axiom audit, less than 1 minute, up to 2 GB
python3 -B tools/build.py --build-dir build --log-dir build/logs | tee build/build.txt
# second kernel run over the object files, about 1 minute (memory not measured, similar)
for m in Clauses Labels Rank Text Core Family Area Sound Main LabelForm Models Sets Orbits Examples; do
  LEAN_PATH="$PWD/build:$LEAN_PATH" "$LEAN" -s 65536 --run tools/Recheck.lean OrbitNAE.$m; done | grep -v "modules rechecked" | tee build/recheck.txt
# damaged copies must be rejected, about 2 minutes, up to 2 GB
python3 -B tools/lean_controls.py --build-dir build --work-dir build/ctl | tee build/lean_controls.txt

# comparisons outside the kernel, about 1 minute
F=lean/OrbitNAE/c3_area_balance_m11.clauses
C3A="$ES_PROJECT/archive/es7-2026-10-19/results/C3a"
LEAN_PATH="$PWD/build:$LEAN_PATH" "$LEAN" --run tools/PrintTable.lean > build/table.txt
LEAN_PATH="$PWD/build:$LEAN_PATH" "$LEAN" --run tools/WriteText.lean build/text
cp "$ES_PROJECT/archive/es7-2026-10-19/results/C3L/C3Encoding/Gen.lean" build/C3LGen.lean
( cd build && "$LEAN" -o C3LGen.olean C3LGen.lean )
{ cmp build/text $F && echo "the text stored in the compiled module is the clause file"
  shasum -a 256 build/text
  python3 -I tools/gen_clauses.py --check $F
  python3 -B tools/compare_encoder.py "$C3A/c3cnf.py" --check $F --table build/table.txt
  LEAN_PATH="$PWD/build:$LEAN_PATH" "$LEAN" --run tools/CompareC3L.lean
  python3 -I tools/check_models.py "$C3A/models"
  python3 -B tools/test_geometry.py $F 10
} | tee build/comparisons.txt
```
