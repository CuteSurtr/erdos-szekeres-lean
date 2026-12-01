# Strictly nested threefold orbits: no convex hexagon on three, at most h + 2 points on h, attained

1 December 2026 (KST). Lean 4.24.0, Mathlib v4.24.0 (commit `f897ebcf`), on top of the Erdős–Szekeres Lean library.
**No person has reviewed this.** Nothing here has been refereed, and no claim of novelty or priority is made.

## 1. Results and labels

**Label of every statement in this section: Lean-checked.** `#print axioms` prints `propext`, `Classical.choice`, `Quot.sound`
for each of them ([logs/axioms.txt](logs/axioms.txt)); the same three are all axioms used by all declarations of the seven
files. No `sorry`, no axiom declarations, no native evaluation, no solver, no hypotheses left open. Remarks about how something is
proved and about the written notes are not Lean statements.

Let R be the rotation by 120° about a point O of the plane. The orbit of p is {p, Rp, R²p}, and T_p is its convex hull.
The orbits of p_0, …, p_(h−1) are *strictly nested* if T_(p_j) lies in the topological interior of T_(p_i) for all i < j.
A *convex k-gon* of a set is a k-element subset in convex position; other points of the set may lie inside it.

1. **Hexagon theorem.** If T_c ⊂ int T_b and T_b ⊂ int T_a, the union of the orbits of a, b, c contains no six points in
   convex position (`no_convex_hexagon`; for any rotation of order three, of either sense: `no_convex_hexagon_of_order_three`).
2. **Upper bound.** A set in convex position whose points lie on strictly nested orbits has at most r + 2 points, where r is
   the number of orbits it meets (`card_le_represented_add_two`), hence at most h + 2 points on h orbits (`card_le_add_two`;
   for any rotation of order three: `card_le_add_two_of_order_three`).
3. **Multiplicities.** Such a set has at most one point on every orbit, except for one orbit with two points, or one full
   orbit (and then no point on the orbits inside it), or two orbits with two points each (`multiplicities`). If it has exactly
   r + 2 points, the last two cases are the only ones (`multiplicities_of_card_eq`). A convex heptagon therefore meets at
   least five orbits, and on exactly five it has multiplicities 3,1,1,1,1 (full orbit innermost) or 2,2,1,1,1
   (`heptagon_meets_five`, `heptagon_on_five`).
4. **Sharpness.** For every h ≥ 1 there are h strictly nested three-point orbits about the origin, 3h points in general
   position, whose largest subset in convex position has exactly h + 2 points (`sharp`). This is an existence statement. In the
   construction of its proof (`sharp_of_admissible` applied to `curve_admissible`) the representatives of the outer h − 1 orbits lie on
   the parabola t ↦ (1 − 2t, t − t²); the innermost one is (−1/10, 0), which is not on the parabola. With the construction of the
   written proof, the spiral p(t) = e^(−2t)(cos t, sin t), 0 < t < 1/100, for the outer representatives and the innermost triangle
   (1/20, √3/20), (−1/10, 0), (1/20, −√3/20): for *all* parameters
   0 < t_1 < … < t_(h−1) < 1/100 the orbits are strictly nested and the maximum is exactly h + 2 (`spiral_all`), and for
   suitable parameters the set is moreover in general position (`sharp_spiral`). Also as in the written proof: for all parameters,
   arbitrarily near the given representatives there are representatives of h strictly nested orbits in general position with the
   same maximum h + 2 (`spiral_generic_near`).
5. **Strictness is not needed for h + 2 and for the hexagon theorem.** If the closed triangles of three-point orbits are nested,
   T_(p_j) ⊆ T_(p_i) for i < j (common boundary points and equal triangles allowed), the bound h + 2 still holds
   (`card_le_add_two_weak`), and so does the hexagon theorem (`no_convex_hexagon_weak`). Here h is the number of indices: with equal
   triangles the same orbit can occur several times. The bound r + 2 (item 2) and the multiplicities (item 3) are proved only for
   strict nesting. This part is not in the written proofs.
6. **Perturbation.** Every strictly nested family of three-point orbits has arbitrarily small perturbations of its
   representatives (the rotated copies move along) that are strictly nested, in general position, and keep every subset in convex
   position (`exists_generic_near`). This is the general-position step of the written sharpness proof.

General position is **not assumed** in 1, 2, 3, 5 and 6. It is proved in 6 and, in 4, for `sharp`, `sharp_spiral` and
`spiral_generic_near`.

## 2. The Lean statements

Namespace `ErdosSzekeres.NestedOrbits`. `Point` is `Fin 2 → ℝ`; `ConvexPosition`, `GeneralPosition`, `HasConvexNGon` are the
definitions of the library (`ErdosSzekeres/Definitions.lean`): convex independence in the sense of Mathlib, no three distinct
points collinear, and a subset of exactly n points in convex position.

```lean
noncomputable def rotAbout (o : Point) (θ : ℝ) (p : Point) : Point :=
  ![o 0 + Real.cos θ * (p 0 - o 0) - Real.sin θ * (p 1 - o 1),
    o 1 + Real.sin θ * (p 0 - o 0) + Real.cos θ * (p 1 - o 1)]
noncomputable def rot (o p : Point) : Point := rotAbout o (2 * Real.pi / 3) p
noncomputable def orbit3 (o p : Point) : Finset Point := {p, rot o p, rot o (rot o p)}
noncomputable def tri (o p : Point) : Set Point := convexHull ℝ (orbit3 o p : Set Point)
def StrictlyNested (o p q : Point) : Prop := tri o q ⊆ interior (tri o p)
noncomputable def config (o : Point) {h : ℕ} (p : Fin h → Point) : Finset Point :=
  Finset.univ.biUnion (fun i => orbit3 o (p i))
noncomputable def represented (o : Point) {h : ℕ} (p : Fin h → Point) (T : Finset Point) : Finset (Fin h) :=
  Finset.univ.filter (fun i => (T ∩ orbit3 o (p i)).Nonempty)

theorem no_convex_hexagon {o a b c : Point} (hab : StrictlyNested o a b) (hbc : StrictlyNested o b c) :
    ¬ HasConvexNGon 6 (orbit3 o a ∪ orbit3 o b ∪ orbit3 o c)

theorem card_le_represented_add_two {h : ℕ} {o : Point} {p : Fin h → Point}
    (hp : ∀ i j, i < j → StrictlyNested o (p i) (p j)) {T : Finset Point}
    (hsub : T ⊆ config o p) (hT : ConvexPosition T) : T.card ≤ (represented o p T).card + 2

theorem card_le_add_two … (same hypotheses) : T.card ≤ h + 2

theorem sharp (h : ℕ) (hh : 1 ≤ h) : ∃ p : Fin h → Point,
    (∀ i j, i < j → StrictlyNested 0 (p i) (p j)) ∧ (∀ i, (orbit3 0 (p i)).card = 3) ∧
    (config 0 p).card = 3 * h ∧ GeneralPosition (config 0 p) ∧
    IsGreatest {n | HasConvexNGon n (config 0 p)} (h + 2)

theorem sharp_spiral (k : ℕ) : ∃ t : Fin k → ℝ, StrictMono t ∧ (∀ i, 0 < t i ∧ t i < 1 / 100) ∧
    (∀ i j, i < j → StrictlyNested 0 (family spiral t i) (family spiral t j)) ∧
    (∀ i, (orbit3 0 (family spiral t i)).card = 3) ∧ (config 0 (family spiral t)).card = 3 * (k + 1) ∧
    GeneralPosition (config 0 (family spiral t)) ∧
    IsGreatest {n | HasConvexNGon n (config 0 (family spiral t))} (k + 3)

theorem card_le_add_two_weak {h : ℕ} {o : Point} {p : Fin h → Point} (h0 : ∀ i, p i ≠ o)
    (hp : ∀ i j, i < j → tri o (p j) ⊆ tri o (p i)) {T : Finset Point}
    (hsub : T ⊆ config o p) (hT : ConvexPosition T) : T.card ≤ h + 2

theorem exists_generic_near {h : ℕ} {o : Point} {p : Fin h → Point}
    (hp : ∀ i j, i < j → StrictlyNested o (p i) (p j)) (h0 : ∀ i, p i ≠ o) {ε : ℝ} (hε : 0 < ε) :
    ∃ q : Fin h → Point, (∀ i, dist (q i) (p i) < ε) ∧ (∀ i j, i < j → StrictlyNested o (q i) (q j)) ∧
      (∀ i, q i ≠ o) ∧ GeneralPosition (config o q) ∧
      ∀ A : Finset (Fin h × Fin 3), ConvexPosition (A.image (pt o p)) →
        Set.InjOn (pt o q) (A : Set (Fin h × Fin 3)) ∧ ConvexPosition (A.image (pt o q))
```

`family q t` lists q (t 0), …, q (t (k−1)) and then the innermost representative (−1/10, 0); so h = k + 1 and k + 3 = h + 2.
`pt o p (i, a)` is the a-th rotated copy of p i, and `dist` is the distance of Mathlib on `Fin 2 → ℝ` (maximum norm).
The hypothesis of 2 may be given for consecutive triangles only (`nested_of_consecutive`). All statements as Lean prints them
are in [logs/axioms.txt](logs/axioms.txt).

## 3. Degenerate cases

- **The centre as an orbit.** `orbit3 o o = {o}`; an orbit has three points exactly if p ≠ o (`card_orbit3_eq_three_iff`). Nothing
  is strictly inside the triangle of the centre, which has empty interior (`not_nested_centre`). The centre is strictly inside
  every other triangle (`centre_nested`), so it is allowed as innermost orbit in 1, 2 and 3, where it counts for one point. The written
  proof considers three-point orbits only.
- **Equal orbits.** No orbit is strictly inside itself (`not_nested_self`), strictly nested orbits are disjoint
  (`StrictlyNested.disjoint`), and h of them, none the centre, have exactly 3h points (`config_card`). Equal points are excluded because T is a finite set.
- **Definition of strict nesting.** Topological interior in the plane. It is enough that one point of the inner orbit is in the
  interior (`strictlyNested_iff_mem_interior`), or strictly to the left of the three edges of the outer triangle
  (`strictlyNested_iff_orient`).
- **Collinearity with the centre**, centre on the boundary of the hull, rays of two orbits that coincide: no assumption; the
  proof uses weak inequalities there.
- **Small cases.** For h = 0 the configuration is empty and the bound is true. `GeneralPosition` holds trivially for fewer than
  three points; the sets in 4 have 3h ≥ 3 points.
- **Controls proved in Lean.** If both nesting hypotheses are dropped, the hexagon theorem is false: the orbits of (1,0) and (−1,0) form a
  convex hexagon (`control_not_nested`, `control_false_without_nesting`). Six cannot be replaced by five: some three strictly nested
  orbits contain a convex pentagon (`control_pentagon`). So the hypotheses of 1 and 2 are satisfiable (for every h ≥ 1 by `sharp`), and the
  conclusions fail without any nesting. For three-point orbits strictness is not needed in 1 and for the bound h + 2 (item 5). Remark, not a
  lemma of this folder: neither hypothesis of 1 can be dropped alone. For a = (1,0), b = (−1,0), c = O only T_c ⊂ int T_b holds, for a = (1,0),
  b = O, c = (−1,0) only T_b ⊂ int T_a (`centre_nested`), and both times the hexagon above lies in the union of the three orbits.

## 4. The written proofs and what was found

Formalized: two unpublished notes, "Three nested threefold orbits contain no convex six" (26 October 2026) with its preliminary lemma
"Convex subsets of nested threefold orbits" (same day), and "Attaining the nested-triangle bound at every depth" (29 October 2026). SHA-256 of the three files:

```
b32a1473bf7fd6a73d2871c903a0f2b726916d66714acdd0b4cf99b7dbf46074  three-nested-orbits-no-six.md
6a7cdd5d0aebddc36550ece888b64da3f52c77f993a493f4943c2a908983cd81  nested-orbit-convex-subsets.md
50a298b195c2e304968908e628527df198754acf1302e1cb0c4b12e53a5bf05c  sharpness-of-nested-triangle-convexity-bound.md
```

Of the second note only the full-orbit lemma is formalized (`full_outer`, `full_inner`), not its abstract version.

**No gap was found in them, by reading.** This is not a machine check of the notes. The Lean files prove the theorems. For the spiral they
use the construction and the steps of the written sharpness proof, with different estimates; the written proof of the hexagon theorem was only read
and was not machine-checked step by step. Differences:

- *Hexagon theorem.* The note assumes nine points in general position, perturbs them so that no two are collinear with the centre,
  and then compares boundary order and angular order (centre inside) or uses a common ray, the radial order and the orbit pattern
  B, C, C, B (centre outside). The formal proof has no perturbation and no general position. It uses anti-exchange when the centre is in the
  hull, and otherwise a separating line, a four-term identity and a case split on six points (below). The last contradiction, that the
  rotation preserves the orientation of corresponding triples, is the same.
- *Bound h + 2.* The note counts with the hexagon theorem and the full-orbit lemma. The Lean proof does the same (`multiplicities`, then
  a sum over the orbits). It is not an induction on h.
- *Sharpness.* What the note concludes for the spiral (strict nesting, supporting lines at the outer points, functionals that expose the three
  inner points) is proved in the form needed, for 0 < t < 1/100 and by different estimates (`spiral_admissible`, `chosen_convex`). The note's
  intermediate formulas are not Lean statements: ρ(δ) > e^(−2δ) by the logarithmic derivative; f(u) = e^(−2u)(cos u + 2 sin u) < 1 for all
  0 < |u| < π; the lower bound r² − r√5|z| for the inner points z. `exp_gt` is the inequality f(u) < 1 for 0 < |u| < 1/100 only. The note
  perturbs the representatives to reach general position; this is `exists_generic_near`. In the proofs of `sharp` and `sharp_spiral` the
  outer representatives stay on the curve and the innermost triangle is kept; only the parameters are chosen, from the inside to the outside,
  each avoiding finitely many values.
- The perturbation step of the hexagon note is correct, by reading. Only two openness lemmas are formal: strict nesting and convex position are
  open conditions (`nested_eventually`, `convexPosition_eventually`). That the collinearities with the centre can be avoided is not formalized
  (section 6). The proof in Lean needs neither this step nor the general-position hypothesis.

**Proof of the hexagon theorem as formalized.** Let [x,y,z] be the signed area, and let T be in convex position and contain a, Ra, b, Rb, c, Rc
(two points of an orbit always have the form x, Rx).

*The centre O is in conv T* (`inside_case`). Anti-exchange: a point y ≠ O of T that lies in conv({O} ∪ T∖{y}) also lies in conv(T∖{y}). So
no y ∈ T strictly inside T_x lies in the closed sector from x to Rx if x, Rx ∈ T (`sector_contra`). One of b, Rb, R²b lies
in the sector from a to Ra; hence it is V = R²b. Likewise W = R²c. If W does not come before V in the sector, then W lies in the sector from V to
RV = b, so c = RW lies in the sector from b to Rb, a contradiction. Otherwise Rc lies in that sector.

*The centre is not in conv T* (`outside_case`). A linear function is larger on T than at O; let g be the linear function turned by 90°.
Then g(x) < g(O) < g(Rx) for x = a, b, c. Write L = x, U = Rx. For any four points and any affine g with value k at O,

(g(u) − k)[L,U,l] + (k − g(l))[L,U,u] + (g(U) − k)[l,u,L] + (k − g(L))[l,u,U] = 0.

With l, u on an inner orbit the first two terms are positive, so [l,u,L] and [l,u,U] are not both ≥ 0; if one of them is ≥ 0,
then l or u lies in the triangle of the other three points (`pair_signs`). So both are negative for all three pairs of orbits. Now
D = [a,b,c] = [Ra,Rb,Rc]. If D ≥ 0, then b lies in one of the triangles (Ra,Rb,Rc), (c,a,Ra), (c,Ra,Rc); if D ≤ 0, then Rb lies in one of
(a,c,b), (Rc,a,Ra), (Rc,c,a) (`six_points`). Contradiction.

## 5. Rebuild and re-check

Every file of the library that is imported (`ErdosSzekeres/{Definitions,Basic,Orientation,OrientationGeometry}.lean`,
`ErdosSzekeres/Suk/{TriangleOrder,BaseChart,BaseOrder,SupportingLines,TriangleMembership}.lean`) is identical to commit
`c397989e9` of the public Erdős–Szekeres repository. The run recorded in `logs/` was started as

```sh
LEAN=<lean 4.24.0> LEAN_PATH=<Mathlib v4.24.0 and its packages>:<compiled library> sh check.sh OUTPUT_DIR
```

with compiled files of Mathlib and of the library that were already on the machine; it did not rebuild them. From the root of a checkout of
the public repository, with this folder at the absolute path `$N`, the following lines should give the same environment. They were **not** run
for this folder.

```sh
lake exe cache get                                  # Mathlib v4.24.0
lake build ErdosSzekeres.Suk.TriangleMembership
LEAN=$(lake env which lean) LEAN_PATH=$(lake env printenv LEAN_PATH) sh $N/check.sh nested-check
```

`check.sh` compiles the seven files (about 10 seconds each, 2 to 3 GB), prints the statements and axioms, sends all constants of the
seven files and of the nine library files to the Lean kernel a second time, and runs the controls. Then

```sh
cd $N && shasum -a 256 -c SHA256SUMS
python3 -I tools/numeric_check.py                   # 25 seconds, evidence only
```

Logs of the run made for this folder: [logs/build.txt](logs/build.txt), [logs/axioms.txt](logs/axioms.txt), [logs/recheck.txt](logs/recheck.txt),
[logs/controls.txt](logs/controls.txt), [logs/numeric_check.txt](logs/numeric_check.txt).

Limits of the controls. `tools/controls.py` compiles no undamaged copy as a positive control; the undamaged files are compiled by `check.sh`
in the same run, with the same Lean options (`logs/build.txt`). `lean/Recheck.lean` has no negative control in this folder. The copy with the wrong angle
of the rotation fails already at the first coordinate lemma, so it says little about the main proof.

| File | Content |
|---|---|
| `lean/NestedOrbitsCore.lean` | rotation, orbits, strict nesting, `no_three_pairs` |
| `lean/NestedOrbitsBound.lean` | full orbits, multiplicities, the bound, the hexagon theorem, rotations of order three |
| `lean/NestedOrbitsWeak.lean` | closed nesting |
| `lean/NestedOrbitsSharp.lean` | admissible curves, general position, the parabola, `sharp` |
| `lean/NestedOrbitsSpiral.lean` | the spiral of the written proof |
| `lean/NestedOrbitsPerturb.lean` | small perturbations into general position |
| `lean/NestedOrbitsExtra.lean` | degenerate cases, corollaries on heptagons, controls |
| `lean/NestedOrbitsAudit.lean`, `lean/Recheck.lean` | axioms audit, second kernel pass |
| `tools/controls.py` | eight damaged copies of the files must be rejected by Lean, and a `sorry` must be reported |
| `tools/numeric_check.py` | random and constructed configurations in floating point |

## 6. What is not claimed or proved

- No abstract (oriented matroid) version of the hexagon theorem or of the bound h + 2.
- Nothing about how many nested orbits force a convex heptagon. The construction in 4 contains a convex heptagon for h ≥ 5.
- The remark of the sharpness note on point copoint graphs and convex dimension is not formalized.
- The first step of the hexagon note (a perturbation after which no two points are collinear with the centre) is not formalized;
  the formal proof does not need it.
- No novelty, no priority. At commit `c397989e9` the public repository does not contain these statements; the closest entry of its RESULTS.md is
  D5 (layer lemma: without K ≤ 2m points in convex position the convex layers of a set with an m-fold rotation are single strictly nested
  orbits). The later commit `979d9488a` of the same repository (1 December 2026 KST, on a branch) names an "h+2 bound for nested orbits" in line 42 of
  `archive/es7-2026-10-19/results/THREEFOLDORBITS20261201/uncertified.tsv`, as a written proof that is not part of that folder; it gives neither the
  statement nor a Lean file.
