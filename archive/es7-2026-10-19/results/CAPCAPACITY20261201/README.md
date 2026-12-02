# Cap capacity of threefold symmetric sets without a convex heptagon: Lean proofs

1 December 2026 (KST). Lean 4.24.0, Mathlib v4.24.0 (commit `f897ebcf`), main library of the project at commit `c397989e9`.
Nothing here was reviewed by a person. No novelty and no priority are claimed.

## Result and label

**Lean-checked** (every `#print axioms` below shows only `propext`, `Classical.choice`, `Quot.sound`; raw output in `logs/`):

Let `P` be a finite set of points of the plane in general position (no three distinct points on a line), without a convex
heptagon, invariant under the rotation through 120 degrees about a point `c`. Let `a, b` be points of `P` whose orbits `A, B`
are incomparable: `b` is not in the triangle `conv A` and `a` is not in the triangle `conv B`. Then **at most eight orbits of
`P` lie in `conv (A ∪ B)` and in neither of the two triangles.**

```
theorem external_orbits_centre (c : Point) (P : Finset Point) (hgp : GeneralPosition P)
    (hR : ∀ p ∈ P, rotAt c p ∈ P) (h7 : ¬ HasConvexNGon 7 P) {a b : Point} (ha : a ∈ P) (hb : b ∈ P)
    (hab : b ∉ convexHull ℝ (orbAt c a : Set Point)) (hba : a ∉ convexHull ℝ (orbAt c b : Set Point)) :
    ((P.filter (fun x => ExternalAt c a b x)).image (orbAt c)).card ≤ 8
```

`Point`, `GeneralPosition`, `HasConvexNGon` are the definitions of the main library (`ErdosSzekeres.Definitions`);
`rotAt c p = c + ρ(p - c)` with `ρ` the matrix `((-1/2, -√3/2), (√3/2, -1/2))`; `orbAt c x = {x, ρx, ρ²x}`;
`ExternalAt c a b x` says that `x` is in the hull of the two orbits and in neither triangle. Because the hulls are invariant,
"`x` is external" and "the orbit of `x` is external" mean the same, so the set counted is the set of external orbits.
Degenerate cases: the centre may belong to `P`; it is never external, and it can be neither `a` nor `b` (a central point lies
in every triangle). `a = b` is excluded by the hypotheses. The hexagon need not be the hull of `P`.

**Attained for a linear map of order three** (`Sharp.sharp`, also Lean-checked; finite checks by `decide +kernel`, no native
evaluation). `Sharp.sharp` says that there are a `T : TriRot` (a linear map with the properties of the rotation listed in
`CapPlane`), a set of thirty points in general position, invariant under `T` and without convex heptagon, and an incomparable
pair in it with exactly eight external orbits. The proof uses thirty integer points and the map `(u,v) ↦ (-v, u-v)`. In the basis
`(1,0), (-1/2, √3/2)` this map is the rotation through 120 degrees, but the change of basis to the 120-degree rotation is not
in this folder: the main theorem above is stated for `rotAt`, the attainment only for that linear map. Parent width seven is
attained in the same sense (`Sharp7.sharp`: twenty-four integer points, the same map, seven pairwise incomparable noncentral
orbits in the triangle of one orbit). Neither example is stated in this folder for the literal rotation (`rotAt`, `rot120`).

A second type checker accepted the proofs: the declarations were exported with lean4export (commit f7f95b22, Lean 4.24.0) and
checked with nanoda (commit 7aa17cf6), 3,194 declarations for the Mathlib-free theorems and 19,820 for the plane theorems and the
two sharp examples, no errors, permitted axioms only the three above (`logs/external-core.txt`, `logs/external-plane.txt`). These
two logs cover 7 + 18 named theorems and the declarations they depend on; `external_orbits_rot120`, `external_equality_levels`,
`Sys.first_row` and `external_le_seven_of_saturation` are not among them. A separate re-check (not by a person) exported 59
declarations of this folder, these four included, together with six statements of its own, from its own compiled files, and
nanoda accepted them (23,493 declarations, no errors, the same three axioms); that log is not in this folder. Two controls were
rejected: a damaged export (one literal of a statement changed) by that checker, and one flipped sign bit in the data of the
sharp example by the Lean kernel.

## Relation to the public state

* **Row C2 of the public results table implies the main theorem.** C2 (N(3-fold) = 31: a set in general position that is
  invariant under a rotation of order three and has no convex heptagon has at most 31 points) is computer-assisted and not
  Lean-checked as a whole. Under C2 such a set has at most ten noncentral orbits; besides `A` and `B` at most eight remain, so the
  main theorem follows in one line, and so do `restricted_size`, `cap_pair_count` and the named hypothesis `EightSaturation`
  (for a `TriRot` other than the rotation after a linear change of coordinates). Under C2 the hypotheses of
  `external_le_seven_of_saturation` (heptagon-free, at least 32 points) cannot be met. Nothing of C2 is used here.
* **What this folder adds to C2:** a Lean proof without any SAT input, and the finer lemmas, which C2 does not state: height,
  width, opposite caps, hull intersection, betweenness, antichain width eight, parent width seven, common core. A search of the
  public commit `c397989e9` found no matching statement.
* **Overlap with records of the same day.** On the branch `mac-finish-2026-12-01` of the public repository, later than
  `c397989e9`, a word search found two records that overlap with this one; nothing of them is used here.
  `THREEFOLDORBITS20261201` states antichain width eight (its T1), parent width seven (T4), the common core (T8), the eleven count
  patterns for eight external orbits (T9) and local cap lemmas (among them no three nested orbits in one cap family, the convex
  chain of one cap family and a form of the hull-intersection lemma) as written proofs, not refereed, on SAT verdicts certified by
  cake_lpr. `ROTATIONINTERVAL20261201` proves in Lean, for every rotation order `k ≥ 2`, an interval representation of the orbit
  hulls of a rotational set without a convex `⌊5k/2⌋`-gon; for order three its `four_orbit_polygon` is a form of the
  hull-intersection lemma.

## What else is proved here (all Lean-checked)

| Statement | Theorem |
| --- | --- |
| Opposite caps are incomparable (no hypothesis on heptagons) | `opposite_caps_incomparable` |
| Hull-intersection lemma: for pairwise incomparable `A, B, X` with `X ⊂ H(A,B)`, every orbit in `H(A,X) ∩ H(B,X)` is in `X` | `hull_intersection_plane` |
| Every antichain of noncentral orbits has a strict linear order in which the middle of three members is in the hull of the outer two | `antichain_betweenness` |
| Containment intervals: an orbit inside the first and the third of three members of an antichain is inside the middle one; hull membership by the members of an antichain of noncentral orbits (in particular by all maximal orbits) | `below_interval_plane`, `antichain_hull_membership` |
| An antichain of noncentral orbits has at most eight members | `antichain_orbits_le_eight` |
| Height at most two and width at most four in the first cap family of a pair in normal form (second family: see below) | `cap_height_two`, `cap_width_four` |
| Both caps of a pair in normal form together: at most eight orbits (so 8+1, 7+2, 6+3, 5+4 do not occur) | `cap_pair_count` |
| *Abstract interface:* end insertion, weighted end insertion, two-end insertion with zero or one child, nested pairs on both sides of an opposite orbit, for both cap families | the eighteen theorems `no_…` in `CapPatterns` |
| *Abstract interface:* antichains inside the two caps: at most six | `Sys.antichain_le_six` |
| *Abstract interface:* equality: the eleven level patterns for eight external orbits, and the order restriction in the row (4,2; 1,1) | `external_equality_levels`, `Sys.first_row` |
| A set consisting of the centre, the two orbits and external orbits has at most 31 points | `restricted_size` |
| Parent phase (first cap family of a pair in normal form): an orbit triangle containing `A, B` with a vertex in the closed sector from `A₀` to `B₀` excludes a cap antichain of four | `parent_phase` |
| **Parent width seven:** one orbit triangle contains at most seven pairwise incomparable noncentral orbits | `parent_width_plane` |
| **Common core:** at most two noncentral orbits lie in all four triangles of `A, B` and one orbit of each cap (only the count; that two such orbits are incomparable is proved in the abstract `common_core`) | `common_core_plane` |
| At most two noncentral orbits lie in every triangle of an antichain of eight noncentral orbits | `antichain_eight_core_plane` |
| Rotation about the origin, for any linear map with the listed properties (`TriRot`) | `external_orbits_le_eight`, `external_orbits_rot120` |

*Noncentral:* the centre, if it belongs to `P`, lies in every triangle; the Lean statements have the hypotheses `0 ∉ S` and
`0 ∉ E`. *Pair in normal form* (`Config`): `a, b ∈ P` such that the six points of the two orbits form the alternating hexagon
`a, b, Ra, Rb, R²a, R²b` (the sign conditions `Hx`); `config_of_incomp` produces one from any incomparable pair, after replacing
`b` by a point of its orbit.
`cap_height_two` and `cap_width_four` are plane statements for the first cap family (`Ccap`) only. For the second family
(`Dcap`) the same follows from `Config.heightD`, `Config.relabel` and `InD.relabel`, but it is not stated as a plane theorem.
*Abstract interface:* `external_equality_levels`, `Sys.first_row`, `Sys.antichain_le_six` and the eighteen `no_…` are
statements about `HullGeo` and `Config`, or about the abstract systems `Sys` of `CapCount`, not about point sets. The plane is
an instance (`hullGeo`, `capSys`), but these statements are not restated for point sets.

In the notes of October 2026, parent width and the two core statements rested on solver cores that only project-written checkers
had replayed: an enclosing orbit over a cap antichain of four (4,092 clauses) and over a three plus three antichain; a nested pair
(2,462 clauses) and an antichain of three (4,979 clauses) in the common core. Here all four steps are proved in Lean without any
of these formulas: the first two by case trees (37 leaves, and 37 to 51 leaves for each of twelve hull orders), the last two by
unit-propagation proofs of 211 to 355 steps per hull order. Trees and clauses were found by search programs and a solver; nothing
of the search is trusted, every step is an explicit term. In particular the open geometric gap recorded for the opposite phase of
an enclosing orbit is closed. (Separately, `THREEFOLDORBITS20261201` has cake_lpr certificates for SAT formulas of parent width
and of the common core; see above.)

**Named hypothesis (not proved here):** `EightSaturation` (thirty-five sign cores in the notes: with eight external orbits the
set has no further noncentral orbit). It is used only by `external_le_seven_of_saturation` (a set of at least 32 points has at
most seven external orbits for every incomparable pair), which is a Lean-checked implication, and nowhere else. Row C2 implies
`EightSaturation`, and under C2 no set meets the hypotheses of that implication (see "Relation to the public state"). `CapExtra`
also contains the implications `parent_width_le_seven` and `common_core_le_two` from named statements; those statements are
proved in `CapParent` and `CapCore`.

## Not claimed

No novelty and no priority. No bound for all orbits of a threefold set and no bound for ES(7): nested orbits inside the
triangles are not counted. No statement about abstract oriented matroids. Attainment for the rotation through 120 degrees itself
(only for the linear map `(u,v) ↦ (-v, u-v)`), sharpness of the core bound, the classification of the equality patterns, the
interval representation of the whole orbit closure and the thresholds for other rotation orders are not in this folder. Nothing
here was reviewed by a person.

## How the proof is organised

* `CapSignBase` (written by hand, no imports): abstract sign rules (`Geo`: cyclic symmetry, three-term Grassmann-Pluecker
  implications, rotation) and the sign patterns used below. `CapSignA` … `CapSignE` (no Mathlib; generated by `gen/emit.py`):
  sign derivations and the polygon lemmas, each an explicit chain of such steps; a polygon lemma ends in the 35 positive triples
  of a heptagon.
* `CapOrder` (no Mathlib): `HullGeo`, the interface to the plane, and the two relations `x ≤ℓ y :⇔ x ∈ H(A,y)`,
  `x ≤r y :⇔ x ∈ H(B,y)` on the external orbits. They are linear orders (a nine-gon argument), containment is their
  intersection (hull-intersection lemma), and the hull order of an antichain is `x ≤ℓ y` and `y ≤r x`.
* `CapPatterns` (generated by `gen/emit.py`): the polygon exclusions in terms of the hull order. `CapCount` (no imports): the
  counting argument, a purely combinatorial theorem. `CapSystem`, `CapGeneral`, `CapExtra`: assembly, normal form, antichains,
  named hypotheses.
* `CapTreeA` … `CapTreeM`, `CapParentCalls`, `CapParent`: parent width seven (generated by `gen/parent.py` and `gen/dpll.c`).
* `CapCoreA` … `CapCoreD`, `CapCore`: common core (generated by `gen/core.py`, `gen/rup.py`, `gen/cegar.py`; the search uses a SAT
  solver, the output does not).
* `CapPlane`: the plane is an instance of `HullGeo`. A quadratic form is used in the opposite-cap lemma (`opp_plane`), and also
  in `next_plane` (`a*a - a*b + b*b > 0`) and in `T120.pos` (`x*x + y*y`, file `CapMain`); `Sharp.Tob.pos`
  (`u*u - u*v + v*v`, file `CapSharp`) is the same step for the map of the sharp examples. `CapMain`, `CapMore`,
  `CapParentPlane`: statements for point sets.
* `CapChains`, `CapSharpData`, `CapSharpCheck`, `CapSharp`, `CapSharp7Data`, `CapSharp7Check`, `CapSharp7`: the sharp examples
  (data from `gen/sharp.py`). `CapChains` is a copy of the convex-chain module of the half-turn development, with another
  namespace and one import changed; that module is not in the public commit `c397989e9`. `CapAudit`: statements and axioms.

## Comparison with the written proofs (gaps and differences)

No false statement was noticed in the written proofs of the cap theorem while they were formalised. This is the reading made
for the formalisation, not a separate audit of the notes. Differences:

* The written height-two proof uses lengths and angles; the Lean proof uses only orientation signs.
* The written width-four proof excludes positive triples by three heptagons. In Lean the sign of an increasing triple comes from
  hull betweenness, and the agreement of hull order and angular order inside a cap needs no heptagon at all.
* Opposite caps: the written proof uses the third corner of the cap triangle. Convexity of one quadratic form on the triangle
  `O A₀ B₀` is enough, because the form vanishes at the centre.
* The separate written cases 7+2, 6+3, 5+4 are replaced by one numerical lemma on the four level sizes (`numeric_key`). In
  particular "four nonmaximal orbits exclude the opposite cap" and "three nonmaximal orbits exclude an active opposite orbit" have
  shorter proofs, and the re-choice of the outer pair in the seven-orbit proof is not needed.
* Steps stated briefly or not argued in the notes, and proved here: the alternating convex hexagon of an incomparable pair, the
  decomposition of the external region into the two cap families, transport of "same side" from a parent to a child, distinct
  phases inside an antichain, and the reduction of an arbitrary centre to the origin. The decomposition, the transport and the
  distinct phases are stated briefly in the notes.
* Not formalised from the notes: the abstract oriented-matroid versions.

## Comments in the Lean files and scripts

These corrections are given here, not in the files, so that the checked sources stay byte-identical (a changed comment changes
the hashes and, in a Lean file, requires rebuilding everything that imports it):

* `CapSignBase.lean`, line 6: `geo` is in `CapPlane`; there is no file `CapBase`.
* Docstrings in `CapParent`, `CapCore`, `CapParentPlane` and `CapExtra` that speak of the orbits of an antichain or of a core
  mean noncentral orbits, as the statements do (by `0 ∉ S`, `0 ∉ E`, `G.Pos G.O x (G.R x)`, or because the orbits lie in a
  cap).
* The docstring of `CapSharp` calls `(u,v) ↦ (-v, u-v)` the rotation in an oblique basis; this change of basis is not in this
  folder.
* The first lines of `gen/emit.py` and `gen/core.py` name files that these scripts do not write (`CapSigns.lean`,
  `CapCoreCalls.lean`). They write `CapSignA` … `CapSignE` and `CapPatterns`, and `CapCoreA` … `CapCoreD` and `CapCore`.

## Rebuild

`sh build.sh core` checks everything that does not need Mathlib (`LEAN` = Lean 4.24.0 binary; about half an hour, at most 3 GB).
`LIB_PATH=<Mathlib and main library oleans> sh build.sh plane` checks the rest (a few minutes, 2 GB). Mathlib is v4.24.0 (commit
`f897ebcf`); the main library is the public repository of the project at commit `c397989e9`. The main library modules used are
`ErdosSzekeres.ConvexCycleCuts`, `ErdosSzekeres.OrientationGeometry`, `ErdosSzekeres.Suk.TriangleMembership`,
`ErdosSzekeres.OrientationConvexity`, `ErdosSzekeres.OrientationPackets`, `ErdosSzekeres.LowerBound.Defs`; in the library copy
used for the logs, their sources and those of the ten library modules below them are byte-identical to that commit.
`build.sh` writes compiled files into `lean/`, overwrites `logs/<file>.log` and appends to `logs/status.txt`; run it in a copy
of this folder. `sh gen/regenerate.sh OUT` regenerates the generated files and compares them with `lean/` (a few minutes;
optional; 23 files, and with `CADICAL=<CaDiCaL 3.0.1 binary>` also the five common-core files, 28 in all). It compiles a C
helper with `cc`; on a machine whose
default SDK does not link, set `SDKROOT` to an installed SDK first. A run on 1 December 2026 reported all 28 files identical.
`logs/status.txt` must show exit 0 for every file, `logs/CapAudit.log` contains the statements and axioms.

Every Lean file was compiled from exactly these sources, but the logs in this folder do not come from one build: they come from
several incremental runs, and `logs/status.txt` was put together afterwards. A clean rebuild of all 48 files in a separate copy
(with the library modules compiled from commit `c397989e9`) gave exit 0 for every file and 48 compiler logs byte-identical to
the published ones; `sh build.sh plane` in a second copy gave exit 0 for its 13 files.
`shasum -a 256 -c SHA256SUMS` checks the files. There is no `sorry`, `admit`, `axiom`, `native_decide` or kernel-check option in
the sources.
