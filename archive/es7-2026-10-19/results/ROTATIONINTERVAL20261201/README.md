# Interval representation of rotational orbit hulls: Lean proof

1 December 2026 (KST)

**Result.** Theorem 1 (global and local form), Lemma 3 and Theorem 2 of the written note "A sharp interval theorem for rotational point sets" (26 October 2026, with its two companion notes on the general theorem and on sharpness) are proved in Lean for all rotation orders `k >= 2`, together with the sufficient direction, in the form needed, of the criterion for two linear orders that the note cites, and the explicit 12-point example for `k = 3`.

**Label: Lean-checked.** Lean 4.24.0, Mathlib v4.24.0. `#print axioms` of every theorem listed below shows only `propext`, `Classical.choice`, `Quot.sound` (raw output: `logs/axioms-audit.log`). The sources contain no unproved step, no axiom declaration and no native evaluation. Nothing here has been reviewed by a person.

## Statements in plain terms

Points are the project's `Point` (`Fin 2 -> R`); general position, convex position and "contains a convex n-gon" are the project definitions `GeneralPosition`, `ConvexPosition`, `HasConvexNGon` from `ErdosSzekeres/Definitions.lean`. A convex n-gon is a set of n points in strictly convex position; other points may lie inside.

Let `k >= 2`, let `P` be a finite set of points that the rotation by `2*pi/k` about `c` maps into itself. The orbits are the orbits of the points of `P` other than `c`; each has exactly `k` points. For a family `S` of orbits, `cl(S)` is the set of orbits contained in the convex hull of the union of `S`.

| Lean theorem (namespace `ErdosSzekeres.RotationInterval`) | Meaning |
| --- | --- |
| `interval_theorem` | **Theorem 1.** If `P` contains no convex `floor(5k/2)`-gon, there are two rankings `l`, `r`, each a bijection from the orbits onto `1, ..., m` (`m` the number of orbits), such that for every nonempty family `S` and every orbit `T`: `T` is in `cl(S)` if and only if `l(T) <= max l(S)` and `r(T) <= max r(S)`. |
| `interval_theorem_intervals` | The same with closed real intervals: `T` is in `cl(S)` if and only if the interval of `T` lies in the convex hull of the intervals of `S` (take `[-l(T), r(T)]`). |
| `four_orbits_of_not_representable`, `four_orbits_of_not_byIntervals` | **Theorem 1, local form.** If there is no such pair of rankings (no such intervals), at most four of the orbits contain a convex `floor(5k/2)`-gon. |
| `interval_theorem_order` | Theorem 1 for any rotation of order `k`, that is by `2*pi*m/k` with `m` coprime to `k`, and the orbits of that rotation. |
| `interval_theorem_generalPosition` | Theorem 1 with the hypothesis of general position, as in the written statement. The hypothesis is not used. |
| `intervalRepresentable_iff_byIntervals` | For a finite family of orbits the two formulations (two strict rankings; closed real intervals, equal endpoints allowed) are equivalent. |
| `IntervalRepresentable.containment` | In particular containment of orbit hulls is the intersection of two linear orders. |
| `interval_theorem_halfTurn`, `interval_theorem_threefold` | The cases `k = 2` (half-turn, no convex pentagon) and `k = 3` (no convex heptagon). |
| `four_orbit_polygon` | **Lemma 3.** Four distinct orbits `A, B, X, Y` with `A, B, X` pairwise incomparable under containment in convex hulls, `X` in `H(A,B)`, `Y` in `H(A,X)` and in `H(B,X)`, `Y` not in `H(X)`: their union contains a convex `floor(5k/2)`-gon. |
| `IsTwoChoice.exists_rep` | The sufficient direction, in the form needed, of the representation criterion used by the written proof (attributed there to Adaricheva and Gjonbalaj). It is a theorem about choice functions. Let `ex` assign to every subset of a finite set its extreme elements, with the two standard properties of extreme elements of a finite convex geometry (`heritage`, `outcast` in `IsTwoChoice`). If every subset has at most two extreme elements and the Square Property (as in the note) holds, two linear orders describe the extreme elements of all subsets. It is proved here from scratch, without geometry, so the Lean proof does not rest on the cited paper. |
| `OrbitFamily.anti_exchange` | Whole-orbit closure has the anti-exchange property (part of the written proof, not needed for the Lean proof). |
| `sharpness` | **Theorem 2.** For every `k >= 2` there is a set of `4k` points in general position, invariant under the rotation by `2*pi/k` about the origin, consisting of four orbits, whose whole-orbit closure is representable neither by two rankings nor by any closed intervals, which contains a convex `floor(5k/2)`-gon, and in which every subset in convex position has at most `floor(5k/2)` points. |
| `threshold_optimal` | So "no convex `floor(5k/2)`-gon" in Theorem 1 cannot be replaced by "no convex `(floor(5k/2)+1)`-gon", for any `k >= 2`, even for sets in general position. |
| `explicit_example` | The 12-point example for `k = 3` from the note, divided by 100: generators (1,0), (1,1), (0.8,0.4), (0.35,0.7) in the basis (1,0), (-1/2, sqrt(3)/2). General position, invariant under the rotation by `2*pi/3`, four orbits, whole-orbit closure not representable, a convex heptagon, no convex octagon. |

The definitions in Lean (files `Base.lean`, `Main.lean`; `rotAbout`, `Invariant`, `orbitFS` as in the public layer lemma of the project):

```
def rotAbout (c : Point) (θ : ℝ) (p : Point) : Point :=
  ![c 0 + Real.cos θ * (p 0 - c 0) - Real.sin θ * (p 1 - c 1),
    c 1 + Real.sin θ * (p 0 - c 0) + Real.cos θ * (p 1 - c 1)]
def Invariant (f : Point → Point) (S : Finset Point) : Prop := ∀ p ∈ S, f p ∈ S
def orbitFS (f : α → α) (p : ℕ) (x : α) : Finset α := (Finset.range p).image (fun i => f^[i] x)
def orbits (c : Point) (k : ℕ) (P : Finset Point) : Finset (Finset Point) :=
  (P.erase c).image (orbitFS (rotAbout c (2 * Real.pi / k)) k)
def hull (S : Finset (Finset Point)) : Set Point :=
  convexHull ℝ ((S.biUnion id : Finset Point) : Set Point)
def orbitClosure (O S : Finset (Finset Point)) : Finset (Finset Point) :=
  O.filter fun T => (T : Set Point) ⊆ hull S
def IntervalRepresentable (O : Finset (Finset Point)) : Prop :=
  ∃ l r : Finset Point → ℕ,
    Set.BijOn l O (Finset.Icc 1 O.card : Finset ℕ) ∧
    Set.BijOn r O (Finset.Icc 1 O.card : Finset ℕ) ∧
    ∀ S, S ⊆ O → S.Nonempty → ∀ T ∈ O,
      (T ∈ orbitClosure O S ↔ l T ≤ S.sup l ∧ r T ≤ S.sup r)
def RepresentableByIntervals (O : Finset (Finset Point)) : Prop :=
  ∃ a b : Finset Point → ℝ, (∀ T ∈ O, a T ≤ b T) ∧
    ∀ S, S ⊆ O → S.Nonempty → ∀ T ∈ O,
      (T ∈ orbitClosure O S ↔
        Set.Icc (a T) (b T) ⊆ convexHull ℝ (⋃ U ∈ S, Set.Icc (a U) (b U)))

theorem interval_theorem {k : ℕ} (hk : 2 ≤ k) {c : Point} {P : Finset Point}
    (inv : Invariant (rotAbout c (2 * Real.pi / k)) P) (hno : ¬ HasConvexNGon (5 * k / 2) P) :
    IntervalRepresentable (orbits c k P)
```

(`5 * k / 2` is the integer part, `noncomputable` is left out.)

Degenerate cases: if `P` is empty or `P = {c}` the family of orbits is empty and the statement is true with empty rankings. The centre may or may not belong to `P`; it is discarded. General position is never assumed except where named. The families `S` are nonempty, as in the written statement.

## What is not claimed

- No bound on `|P|` or on the number of orbits, and no statement about any Erdos-Szekeres number.
- Nothing about abstract oriented matroids.
- The criterion for two linear orders is proved only in the direction and in the form needed. Neither the other direction nor the formulation with closure operators is part of this folder.
- The representation describes containment of whole orbits in hulls of whole orbits, not the orientation of single triples.
- For general `k`, Theorem 2 only shows that suitable radii exist. The number of convex heptagons of the 12-point example (21 in the note) is not formalized.
- No novelty and no priority.

## Comparison with the written proof

The statements of Theorem 1 (both forms), Lemma 3 and Theorem 2 are confirmed. The Lean proof follows the same plan, but several steps of the written proof were replaced, so they were bypassed and not checked by Lean:

1. General position is not needed for Theorem 1 and Lemma 3 (strictness comes from the extreme points).
2. The normalization of the phases `arg A_0 < arg X_0 < arg B_0` in Lemma 3 is not used. It is enough that `A`, `B` and `Y` each have one point in every angular gap of `X`.
3. "A simple polygon with only left turns is convex" is not used. Each vertex of the polygon gets one supporting line or is an extreme point of `H(A,B)`; the signs follow from one identity between 2 x 2 and 3 x 3 determinants (`chain_fwd`, `chain_bwd`).
4. The cited criterion for two linear orders (Lemma 40 of the cited paper) is not used; its sufficient direction, in the form needed, is proved (`IsTwoChoice.exists_rep`, a theorem about choice functions with `heritage` and `outcast`). The Square Property in it was compared with the note only, not with the cited paper. The mention of Lemma 40 at the head of `Order.lean` is to be read in this sense.
5. Theorem 2: the case "centre not in the hull" is replaced by counting antipodal rays (two opposite selected points put the centre in the hull), so no separation theorem is needed. General position is obtained by choosing the two radii one after the other outside finite sets; the parity arguments of the note are replaced by the remark that at most two of the `4k` rays are congruent modulo `2k`. The bound `s < cos q` is imposed directly instead of being derived from the monotonicity of `F`.

No error was noticed while reading these steps, but reading is not a proof. In the local form (`four_orbits_of_not_representable`) the set `P` need not be invariant: the orbits are the full rotation orbits of its points. They are subsets of `P` when `P` is invariant.

## Public state

The public repository of the project was searched at commit `c397989e9`. At commit `c397989e9` it contains neither the written notes nor a Lean proof of this theorem (searched for the author names of the cited criterion, "interval theorem", "interval-representable", "whole-orbit", "general-rotation", and file names with "interval" or "rotation"; the only hits are unrelated uses of "whole-orbit subset", and three unrelated data files and one unrelated script with "rotation" in the name).

Later commits of the same repository, on a branch, name the theorem. In `979d9488a` and `099024d62` (1 December 2026), line 42 of `archive/es7-2026-10-19/results/THREEFOLDORBITS20261201/uncertified.tsv` lists the "sharp rotational interval theorem" with the remarks "written proofs, no SAT step" and "not part of this folder", and line 45 counts the interval theorem among the written theorems that are not part of that record. The written notes and a Lean proof are not in these two commits either.

The written notes are not included in this folder. The definitions and lemmas copied from LAYERLEAN and ENCBLEAN are public at commit `c397989e9`.

## Files

| File | Content |
| --- | --- |
| `RotInterval/Order.lean` | Two linear orders from a choice function with at most two values. Imports only a few Mathlib files. |
| `RotInterval/Base.lean` | Orbits, rotations, hull vertices (definitions and basic lemmas copied from the public records LAYERLEAN and ENCBLEAN of the project, only the namespace is changed), whole-orbit hulls, extreme orbits, anti-exchange, definition of interval representability. |
| `RotInterval/Polar.lean` | Orbits in polar form, supporting edges of pairs of orbits. |
| `RotInterval/Polygon.lean` | Lemma 3. |
| `RotInterval/Main.lean` | Theorem 1 in all forms, and the obstruction used for sharpness. |
| `RotInterval/Sharp.lean` | Theorem 2. |
| `RotInterval/Example.lean` | The explicit example for `k = 3`. |
| `RotInterval/Audit.lean` | `#check` and `#print axioms` of the theorems above. |
| `logs/axioms-audit.log` | Raw output of `Audit.lean`. |
| `logs/compile-*.log` | Raw compiler output of the modules. |
| `controls/` | Two negative controls: files that Lean must reject. Each only shows that one given proof term is ill-typed, not that the changed statement is false (see below). |
| `logs/rebuild.log` | Raw output of one run of `rebuild.sh` (with the negative controls); see below for the time of that run. |
| `check/sharp_check.py` | Floating-point sanity check of the sharpness family for `k = 2, ..., 7`; not part of any proof. |
| `rebuild.sh`, `SHA256SUMS` | Rebuild script and checksums. |

## Rebuild

Needs Lean 4.24.0 and the project library with Mathlib v4.24.0 (compiled). The modules import `ErdosSzekeres.Basic`, `ErdosSzekeres.OrientationGeometry`, `ErdosSzekeres.Suk.PairSupports` and `ErdosSzekeres.Suk.TriangleMembership`; with their imports these are ten project modules.

The run recorded in `logs/rebuild.log` was started as

```
LEAN=<path of the Lean 4.24.0 binary> LEAN_PATH=<compiled Mathlib v4.24.0 and its dependencies>:<compiled project library> sh rebuild.sh
```

with a local copy of the project library; the ten imported project modules are byte-identical to the public commit `c397989e9`. `rebuild.sh` checks `SHA256SUMS` first, and `SHA256SUMS` contains the hash of `logs/rebuild.log`; so this log was first written by a run before the last regeneration of `README.md` and `SHA256SUMS`. A later run on the files as published, with the same compiler, printed the same output.

From the root of the project repository the following should be equivalent, but it was not run:

```
lake build ErdosSzekeres.Basic ErdosSzekeres.OrientationGeometry ErdosSzekeres.Suk.PairSupports ErdosSzekeres.Suk.TriangleMembership
lake env sh <this folder>/rebuild.sh
```

`rebuild.sh` verifies `SHA256SUMS`, searches the sources for forbidden words, compiles the modules in order into a new temporary folder, runs `Audit.lean`, and fails if an axiom other than `propext`, `Classical.choice`, `Quot.sound` appears. It also runs the negative controls: each file in `controls/` must be rejected by Lean with exactly one error, a type mismatch, and an unproved statement must show `sorryAx`. One run takes about one minute of processor time and about 2.4 GB. After a change of any file regenerate `SHA256SUMS`.

The two files in `controls/` only show that one given proof term is ill-typed. They do not show that the changed statements are false. That Theorem 1 is false with "no convex `(floor(5k/2)+1)`-gon" in place of "no convex `floor(5k/2)`-gon" (`WeakerHypothesis.lean`) is `threshold_optimal` (Lean). That Lemma 3 is false without the hypothesis "`Y` not in `H(X)`" (`MissingContainment.lean`) is not proved in Lean. It rests only on an exact computation that is not part of this folder, with one counterexample each for `k = 2, 3, 4, 6` (largest convex subset 4, 6, 8, 12 points; `floor(5k/2)` is 5, 7, 10, 15).
