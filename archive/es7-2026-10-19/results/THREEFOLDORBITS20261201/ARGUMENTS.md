# From the statements to the formulas

1 December 2026 (KST). **Status: written proof, not refereed.** Every SAT verdict used here is named in brackets
like [E2-W8-direct9] (prefix E2: second encoder); its CNF, proof and checker line are in `verdicts.tsv`. The arguments were first written in
October 2026 as internal notes; sections 2, 3 and 6 to 9 use new formulas that need shorter arguments than those notes.

## 0. Conventions

Point sets are finite and in general position. `[abc]` is the sign of the orientation of the triple, positive for
counterclockwise; for an abstract statement it is the chirotope of a uniform acyclic oriented matroid of rank
three. Only the following facts are used by the formulas.

- **(GP)** For distinct a,b,c,d,e the three products [abc][ade], -[abd][ace], [abe][acd] are not all equal.
- **(AC)** For distinct a,b,c,d the four signs [bcd], -[acd], [abd], -[abc] (the circuit of the four labels) are not all equal.
- Four labels are **in convex position** when their circuit has two signs of each kind. A larger set is in convex
  position when all its four-subsets are.
- **(T)** Transitivity (Knuth's axiom 5 for counterclockwise systems): [tsp], [tsq], [tsr], [tpq], [tqr], [trp] are not all positive. This follows from (GP) with anchor t
  and the labels s,p,q,r, whose products would all be positive. So the labels p with [tsp]=+ (or all with [tsp]=-)
  are strictly linearly ordered by p before q exactly when [tpq]=+.
- **(D)** Designated label: if K labels, K at most 8, have a label d such that all four-subsets containing d are in convex
  position, then the K labels are in convex position. [AUX-designated5] to [AUX-designated8]; a hand proof is also
  known. Hence, when no K labels are in convex position, for every K-set and every choice of d some four-subset containing d
  is not in convex position. The formulas contain these clauses.
- A set in convex position has one positive cyclic order up to rotation, and every triple in that order is positive.
  (Order the other labels as seen from one label; the circuit of that label with three others forces each increasing triple positive.)

**Threefold symmetry.** tau is an automorphism of order three, [tau a, tau b, tau c] = [abc], that moves every label. For a
point set it is the rotation through 120 degrees, restricted to the points other than the centre. The orbit of x is x, tau x,
tau^2 x; its triangle is the triangle of these three labels. Orbit i has the labels 3i, 3i+1, 3i+2 and tau adds one to
the phase. "Heptagon-free" means that no seven labels are in convex position.

- **Lemma 1** [AUX-orientation]. Any two orbits have the same orientation. Replacing tau by its inverse if necessary,
  every orbit is positive. (For a rotation through +120 degrees this is clear.)
- **Lemma 2** [AUX-dichotomy]. Of two orbits, one triangle contains the other orbit, or the six labels are in convex position.
  The first case excludes the second. Two orbits are *incomparable* in the second case. One label of an orbit inside a
  triangle puts the whole orbit inside, by tau.
- **Lemma 3**. If A, X are incomparable then the positive cyclic order of their six labels is
  A_0, X_j, A_1, X_{j+1}, A_2, X_{j+2} for one j. Indeed tau preserves the cyclic order, so it acts as a shift by two
  or four places; a shift by four would make [A_0 A_1 A_2] negative. Rephasing X we may take j=0
  ("X_0 follows A_0"). The formulas then fix all twenty triples of the six labels.
- **Lemma 4**. If X lies inside the triangle A then, seen from A_0, the labels X_0, X_1, X_2 are linearly ordered (they satisfy
  [A_0 A_1 X_k]=+, use (T)); rephasing X we may take X_0 first, [A_0 X_0 X_1]=[A_0 X_0 X_2]=+.

- **Containment is transitive.** For point sets this is clear. For the abstract statements of sections 6 to 8 it was checked by a
  nine-label formula that cake_lpr accepted in the independent check of 1 December 2026 (that formula is not one of the 110
  certificates); the formulas of T5 to T7 themselves use consecutive containments only.

## 1. Two encoders and a clause check

Both encoders have one variable per tau-orbit of triples and one flag per tau-orbit of four-sets.

- **First encoder (October 2026, several generators).** (GP) for all anchors, (AC), the flag of a four-set equivalent to convex
  position, the polygon clauses with the smallest label as d, the hypotheses as units (in part substituted). The published
  formulas are unsatisfiable cores of these formulas.
- **Clause check** (`check/necessity.cpp`, written on 1 December 2026, shares no code with the generators or with the October audits).
  For every clause of every first-encoder formula it takes the assignment that falsifies the clause, adds the
  hypotheses of the `.spec` file, and looks for an explicit violation: a (GP) relation on five labels, an (AC) violation, a
  wrong flag on four labels, a polygon clause violated with some designated label, a declared convex four-set that is not
  convex, or a coverage condition. A clause with no such violation is reported. Result: 0 unjustified clauses in all the formulas
  listed in `logs/necessity.tsv`, including the six full octagon formulas (8,807,215 clauses). With a variable map it checks
  the cores of the second encoder in the same way (`logs/necessity_e2.tsv`; all 0 unjustified, except that formulas with coverage selectors, E2-P8-*, are not checked this way).
  Controls in `controls.tsv`.
- **Second encoder** (`check/enc2.cpp`, 1 December 2026). (AC), (T) instead of (GP), the flag only implied by convex
  position, the polygon clauses with the largest label as d, hypotheses on convex four-sets as orientation clauses, other numbering.
  `check/lazy2.cpp` is the same encoder with clauses added on demand. `check/realcheck.py` evaluates the formulas on actual
  point sets that satisfy the hypotheses (0 violated clauses); the satisfiable controls are listed in `controls.tsv`.
- The hypotheses of every case are in `specs/*.spec`, written by `check/make_specs.py`: `S a b c s` means [abc]=s, `O` the same for a
  relabelling unit, `Q` four labels in convex position, `P j i1 i2 ..` orbit j lies in one of the orbits i1, i2, ...

## 2. Antichains: width eight (heptagons)

**Theorem 1.** In a heptagon-free uniform acyclic rank-three oriented matroid with a free automorphism of order three, no nine
orbits are pairwise incomparable. In particular this holds for heptagon-free point sets with a 120-degree rotation.

*Proof.* Let the nine orbits be 0..8, positive (Lemma 1), and A = orbit 0. By Lemma 3 rephase the orbits i>0 so that their point 0
follows A_0. Then [A_0, 3i, A_1]=+, so the labels 3i lie on one side of A_0A_1, and by (T) they are linearly ordered as seen from
A_0; number the orbits 1..8 in that order. All hypotheses of `specs/W8-direct9.spec` hold, and the formula is unsatisfiable
[E2-W8-direct9]. No hull argument, no centre and no case split is used. QED.

Second proof (October): the hull of the union is a hexagon of two orbits A, B; every other orbit lies in one of two families of three caps
(Section 3); five orbits in one family are impossible [W8-cap5], and so are four and three [W8-cap43]; seven inner orbits cannot be
split otherwise. Both cases were also refuted and certified with the second encoder (`logs/second_encoder_runs.tsv`). Third proof (October): the 27-point formula of the
public C3 chain encoder (`C3a/c3cnf.py`, m=9, k=7, with acyclicity) plus pair-convexity clauses (W8-abstract27: accepted by cake_lpr, hashes in `uncertified.tsv`,
proof not in the archive because of its size); `logs/origin27.log` shows that each of its 142,182 clauses is one of these. That route needs the encoder's own written soundness proof and the
fixed-centre theorem and is kept only as a cross-check.

Sharpness: 24 points with eight pairwise incomparable orbits (two exact sets, cap splits 3+3 and 4+2; the first one also with
the centre). EXACT.

## 3. Antichains: width twelve (octagons)

**Theorem 2.** A finite point set in general position, invariant under a rotation through 120 degrees, with no eight points in convex
position, has at most twelve pairwise incomparable orbit triangles.

*Proof.* Take thirteen pairwise incomparable orbits. The hull of their union is a union of orbits in convex position, so it has three or six vertices
(nine would contain a convex octagon). Three vertices would be one orbit containing all others. So the hull is a
hexagon A_0 B_0 A_1 B_1 A_2 B_2 (Lemma 3). Every other orbit X lies inside the hexagon and outside both triangles.
A point of the hexagon outside both triangles lies in exactly one of six caps: the cap at A_kB_k is beyond A_kA_{k+1} and beyond B_{k-1}B_k,
the cap at B_kA_{k+1} is beyond B_kB_{k+1} and beyond A_kA_{k+1} ([AUX-cap-some], [AUX-cap-one]: seven labels). tau permutes the
caps of each kind, so X has one point in each of three caps of one kind; rephase X so that X_0 lies in the cap at A_0B_0 (family 0) or at
B_0A_1 (family 1). Renaming A'_k=B_k, B'_k=A_{k+1} exchanges the families. So eleven inner orbits split as (a,b), a+b=11, a>=b.
In family 0 all X_0 lie to the left of A_0B_0, so they are linearly ordered as seen from A_0 (T); number the orbits of the
family in that order ("order units" [A_0 X_0 Y_0]=+). In family 1 do the same at B_0 with the edge B_0A_1.
The six formulas (11,0), (10,1), (9,2), (8,3), (7,4), (6,5) are unsatisfiable [W12-11-0] to [W12-6-5]; also with the second encoder
[E2-W12-11-0] to [E2-W12-6-5]. QED.

The October formulas were produced by adding violated clauses on demand; the clause check covers every clause of all six (1,316,367 to 1,536,328
clauses each), and cake_lpr accepted proofs for all six full formulas as well (`logs/octagon_full_formulas.tsv`). The published cores are literal subsets of them.
The second encoder's formulas were generated from the label sets that occur in those cores (one round, no further clauses needed); every clause of their cores passes the clause check. The order units are used: October runs without them did not finish.
The same proof gives: one cap family holds at most ten pairwise incomparable orbits, both families together at most ten pairwise
incomparable orbits. (Without incomparability this fails: there is a 39-point set with eleven orbits in one cap family.)
The abstract form (a free automorphism of order three) needs in addition the standard fact that the extreme labels of a uniform
acyclic rank-three oriented matroid form one cyclic order with all other labels on its left (convex hulls of counterclockwise systems: D. E. Knuth, *Axioms and Hulls*,
1992); [AUX-two-triangles] is one small part of it. Only the form for point sets is claimed.

Sharpness: 36 points with twelve pairwise incomparable orbits, no convex octagon, also with the centre. EXACT.

## 4. A 27-point order type with extension capacity 31

P is the 31-point set `extension-31` of `points/constructions.json` (ten orbits and the centre); Q is P without the centre and without
orbit 0.

**Theorem 3.** Every set of at least 32 points in general position that contains a copy of the order type of Q (or of its mirror image) contains
a convex heptagon. The same holds for uniform acyclic rank-three oriented matroids. 31 is attained (P).

*Proof.* Restrict to Q and five more points. The orientations inside Q are fixed by the integer coordinates; the new labels have no symmetry. (GP) or
(T), (AC) on sets with a new label and the polygon clauses for seven-sets with a new label whose old part is in convex position are necessary.
Unsatisfiable: [EXT27-core2] (first encoder), [E2-EXT27-core2]. For a mirror image reflect the whole set. QED.

The realization of Q may be any realization of its order type; it is not claimed that every realization of Q extends to 31 points.
The same method gives: the order type of P without its centre has no heptagon-free extension by two points [EXT30-core], [E2-EXT30-core], and that
of P none by one point [EXT31-core], [E2-EXT31-core].

## 5. Orbits inside one triangle: width seven

**Theorem 4.** In the setting of Theorem 1, one orbit triangle contains at most seven pairwise incomparable orbits.

*Proof.* Eight pairwise incomparable orbits inside the triangle of Y: normalize the eight as in Theorem 1, add the containments
of `specs/PW7-direct8.spec`. Unsatisfiable [E2-PW7-direct8]. QED. Second proof (October, for rotations): by Theorem 2's cap argument for heptagons the six inner orbits split
4+2 or 3+3 [W8-cap5]; 4+2 is excluded by [PW7-cap4] (already A, B, four orbits of one family and Y) and [PW7-42], 3+3 by [PW7-33].
All three cases were also certified with the second encoder (`logs/second_encoder_runs.tsv`).

Sharpness: 25 points (eight orbits and the centre). EXACT.

## 6. Nested orbits: height nine

**Theorem 5.** In the setting of Theorem 1 there are no ten strictly nested orbit triangles.

*Proof.* Label them from the outermost. All orbits are positive; every inner orbit lies inside orbit 0, so Lemma 4 applies with A = orbit 0.
All hypotheses of `specs/NEST-chain10-free.spec` hold. Unsatisfiable [E2-NEST-chain10-free]. QED.
The formula without the units of Lemma 4 is unsatisfiable too (`NEST-chain10-noorder`: cake_lpr accepted it, hashes in `logs/second_encoder_runs.tsv`; the proof is too large for the archive).
Second proof (October): with an auxiliary fixed point inside all triangles and all representatives in one 120-degree sector seen from it
[NEST-chain10] (second encoder: `logs/second_encoder_runs.tsv`); for abstract oriented matroids that proof needs the fixed-centre extension theorem (a written proof that uses the
Sturmfels-Ziegler extension-space theorem), for point sets a small symmetric perturbation. The new formula needs neither.

Sharpness: 27 points, nine nested orbits. EXACT. (With the centre that set has a convex heptagon.)
The query "ten nested triangles, no heptagon" can be posed to the public encoder of Subercaseaux, Mackey, Qian and Heule (2025); no result of such a run was found.

## 7. Nested orbits beside one orbit: height five

**Theorem 6.** In the setting of Theorem 1, the orbits that are incomparable with a given orbit contain no six strictly nested ones.

*Proof.* Orbits 0..5 nested, orbit 6 incomparable with all; rephase each orbit i<6 so that its point 0 follows the point 0 of orbit 6.
Unsatisfiable [E2-NEST-inc6-free]. QED. The formula with no rephasing at all is also unsatisfiable [E2-NEST-inc6-nophase], so only Lemmas 1 and 2 are needed. Second proof with the auxiliary centre: [NEST-inc6abs] (second encoder: `logs/second_encoder_runs.tsv`).

Sharpness: 18 points. EXACT.

## 8. Nested orbits inside two incomparable orbits: height five

**Theorem 7.** In the setting of Theorem 1, two incomparable orbit triangles do not both contain six strictly nested orbit triangles.

*Proof.* Orbits 0 and 1 incomparable (point 0 of orbit 1 follows that of orbit 0), orbits 2..7 nested inside both; rephase them by Lemma 4 with A = orbit 0.
Unsatisfiable [E2-NEST-common6-free]. QED. Without the units of Lemma 4 it is unsatisfiable too (`NEST-common6-noorder`, `logs/second_encoder_runs.tsv`). Second proof with the auxiliary centre: [NEST-common6] (second encoder: `logs/second_encoder_runs.tsv`).

Five is attained by a sign table (the formula for five is satisfiable); whether five is attained by a point set is open.

## 9. The common core of four orbits

**Theorem 8.** In the setting of Theorem 1 let A, B, C, D be pairwise incomparable orbits such that A and B form the hull hexagon of the four and C, D
lie in different cap families. At most two orbits lie inside all four triangles, and two such orbits are incomparable.

*Proof.* Phases: C_0 in the cap at A_0B_0, D_0 in the cap at B_0A_1. The cyclic orders of all six pairs are then determined:
for a cap orbit and a hull orbit because the two other phases of Lemma 3 contradict a cap sign directly, for C and D by
[E2-LM-opposite-phase1], [E2-LM-opposite-phase2]. A nested pair of inner orbits is impossible [CC2-chain]. Three pairwise incomparable inner orbits E, F, G: rephase F, G so that their point 0 follows E_0;
the phase of the pair F, G is then one of two [E2-LM-three-phase2], and after exchanging F and G it is the first; impossible [CC2-antichain]. QED.
Both formulas are certified with both encoders. It is not known whether two is attained.

## 10. Eight external orbits: eleven patterns

Let P be a heptagon-free point set with a 120-degree rotation and A, B incomparable orbits. An orbit is external if it lies in the hexagon of A and B but
in neither triangle; external orbits belong to one of two cap families. In each family let p be the number of maximal and q the number of other
orbits (with respect to containment inside the chosen external orbits).

**Theorem 9.** If there are exactly eight external orbits, then up to exchanging the families (n0,n1; p0,p1) is one of (8,0;4,0), (7,1;4,1), (6,2;3,2),
(6,2;4,1), (6,2;4,2), (5,3;3,2), (5,3;3,3), (5,3;4,2), (4,4;2,2), (4,4;3,3), (4,4;4,2).

*Proof.* (a) No three nested orbits in one family [LL-chain3]; at most four incomparable ones in one family [W8-cap5]. (b) *Orbits of different families are incomparable.*
Let C_0 be in the cap at A_0B_0 and D_0 in the cap at B_0A_1. The first cap is the interior of the triangle A_0, B_0, Q with Q the crossing of A_0A_1 and
B_2B_0, so Q lies in both triangles, hence so does its orbit triangle. Let u be the direction of D_0 from the centre; its argument is strictly
between that of B_0 and that of A_1. For X in the closed cap the ray u leaves the triangle X, RX, R^2X through the edge X RX, at distance
f(X) = sin(120) |X|^2 / L(X), where L(X) = det(X-RX, u) is linear and positive on the cap. |X|^2/L(X) is convex there (Cauchy-Schwarz), so
f(C_0) <= max(f(A_0), f(B_0), f(Q)) = max(f(A_0), f(B_0)) < |D_0|, because D_0 is outside both triangles. So D_0 is not in the triangle C.
The other direction follows after renaming A'=B, B'=RA. (c) So the maximal orbits of both families with A, B form an antichain, and so do the others: p0+p1<=6 and q0+q1<=6 by Theorem 1,
p_i<=4, q_i<=4. The remaining count patterns are (8,0;4,0), two patterns for 7+1 and 25 for 6+2, 5+3 and 4+4 (`specs/EXT8-*.spec`, `specs/CAP71-case01_n71_p31.spec`). In the formulas the maximal
orbits and the others are numbered in angular order inside their classes, every nonmaximal orbit lies in some maximal orbit of its family (a coverage condition), and nothing else is prescribed.
Sixteen of the 25 cores use no variable of the additional orbit (`logs/base_core.log`), so they and [CAP71-case01_n71_p31] exclude their patterns on thirty points. QED.
The second encoder, run on all 28 patterns with thirty points, refutes exactly these seventeen [E2-P8-*]; the other eleven formulas are satisfiable (sign tables, `controls.tsv`).

A geometric proof of the same list was written in October. No claim is made that all eleven patterns occur; (8,0;4,0) and (7,1;4,1) do (two exact 31-point sets).
The upper bound "at most eight external orbits" and "eight external orbits leave room for no further noncentral orbit" are consequences of the public threefold result (33 points) and are only listed (`superseded.tsv`).

## 11. Six-vertex projective planes give no central area obstruction

Centrally symmetric sets u_i, -u_i: the doubled area of (s_i u_i, s_j u_j, s_k u_k) is s_is_j d_ij - s_is_k d_ik + s_js_k d_jk with d_ij = det(u_i,u_j). On a closed surface whose edges
each lie in two triangles, choosing opposite coefficients at the two incidences of every edge makes the sum of the areas zero; if all the triangles had the chosen orientation this would be a contradiction, so
such a family of signs is an obstruction to realizability. **Theorem 10.** For the six-vertex projective plane (all 12 labelled copies, all 2^15 edge signs) no
sign table on twelve labels that satisfies the central x-order signotope conditions has all ten chosen orientations. [RP2-case00] to [RP2-case11]. So this family yields no obstruction.
`check/rp2_check.py` rebuilds the twelve formulas (identical clause sets) and the list of complexes.

## 12. Local lemmas

All for a hull hexagon A, B (Section 3), heptagon-free. [LL-chain3]: no three nested orbits in one cap family. [W8-cap2left], [W8-cap2right], [W8-cap3outward]: in one family of pairwise incomparable orbits the representatives, with A_0 and
B_0, form a convex chain. [LL-bowtie], [LL-bowtie-same]: for pairwise incomparable A, B, X, Y with X, Y inside the hexagon of A and B, Y does not lie in the hexagon of A, X and in that of B, X at the same time.
[LL-reverse-interval]: an orbit inside both A and B is not incomparable with a cap orbit X, so it lies inside X. [LL-standard3]: the containment poset has no induced standard example S_3
(three incomparable orbits, three incomparable orbits above them, each upper one above exactly the two lower ones with other indices).
Geometric hand proofs of the first three kinds were written in October.

## 13. What is trusted

The checker cake_lpr (binary named in `README.md`); the reading of the `.spec` files as the hypotheses above; `necessity.cpp` or `enc2.cpp` for the step from hypotheses to clauses; the relabelling
arguments of Lemmas 1 to 4 and of Sections 2 to 10; for the point sets two exact integer programs. Nothing here is Lean-checked or refereed, and no novelty is claimed.
