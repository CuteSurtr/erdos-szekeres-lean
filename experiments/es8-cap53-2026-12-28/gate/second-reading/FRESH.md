# FRESH: independent reading of the frozen texts (28 Dec 2026, 13:51-14:12 KST)
Read: SPEC.md, gen.py, src/*.py, build_geo.sh, tail_L16/20/22/23.txt (+json of L16), cubes.tsv, new76.json, geometry.txt, texts_L16.sha256, maps/. Not opened: the evidence folder, A2/rowproofs, every forbidden file.
Own code: st.py (states, domains), q1256.py, geo.cpp, mk.cpp, enc.py, runrow.sh, ctl.py, enctest.py, l22.py, sha.py. No project code is imported.
Notation: S in K, x-order <, L(u,v)=(a(u,v)-1, b(u,v)-1) = label of u<v. chi(i,j,k)=+ for a cup, - for a cap, i<j<k. tau = transposition of the cell set of a state.

| Q | verdict |
|---|---|
| Q1 | PROVED |
| Q2 | PROVED |
| Q3 | PROVED (each of the 39,017,853 lines is decoded and tested) |
| Q4 | PROVED for all 76, and for all 15,648 rows |
| Q5 | PROVED, both directions; only "allows <= 16" is needed |
| Q6 | PROVED (one set satisfies both blocks) |
| Q7 | PROVED: "all 609 texts unsatisfiable => every set of K has at most 53 points". Unsatisfiability of the texts was not examined |

## Basic facts
(B1) *Growth.* t<u<v. If (t,u,v) is a cap, a(u,v) >= a(t,u)+1 (append v to a longest cap ending t,u; the only new consecutive triple is t,u,v). If a cup, b(u,v) >= b(t,u)+1.
(B2) In K every a,b is in 2..5, so L(u,v) is in {1..4}^2 and I(v) is a down-set in the 4x4 grid: f1>=f2>=f3>=f4, all in 0..4. There are C(8,4)=70 such vectors, so every state is in the list.
(B3) *Domain.* For u<v with states s,t: L(u,v) is in D'(s,t) = {(i,j) in I(v)\I(u): i <= w(s)+1, j <= h(s)+1}, w = largest i, h = largest j in I(u) (0 if empty).
 L(u,v) in I(v) by definition. If L(u,v)=(i,j) were in I(u), some t<u has a(t,u)-1>=i, b(t,u)-1>=j; by B1 a(u,v)-1>=i+1 or b(u,v)-1>=j+1, contradiction. If i>=2, take a longest cap ending t,u,v: a(t,u)-1 >= i-1, so (i-1,1) is in I(u) and w>=i-1. Same for j with cups.
(B4) *Four-point rule.* a<b<c<d: in the sequence chi(abc),chi(abd),chi(acd),chi(bcd) the sign changes at most once.
 With determinants of rows (1,x,y): the vector W=([bcd],-[acd],[abd],-[abc]) is orthogonal to (1,1,1,1) and to (x_a,x_b,x_c,x_d) (Cramer). If W had at most one sign change, some linear function l(x)=p+qx has the sign of W at all four increasing x-values, so sum W_i l(x_i)>0, contradiction. So W has at least 2 changes in its 3 steps; a step of W changes sign exactly when the step of the chi-sequence does not; so chi has at most 1 change.
(B5) A 5-cap and a 5-cup with the same first point p and last point q: inner points lie strictly above / strictly below the line pq, so they are 3+3 different points and the 8 points are in convex position. Not possible in K.

## Q1 PROVED
q1256.py: 609 lines, indices 0..608, no state twice in a cube, no state 0 or 1. Any two cubes contain one state with opposite bits (all 185,136 pairs), so no choice is in two cubes. Sum of 2^-len(c) = 1 exactly (fractions), so the disjoint cubes contain all 2^70 choices. Lengths 6..13. The proof of the theorem uses only "at least one".

## Q2 PROVED
Different points have different states: for u<v, L(u,v) is in I(v) but not in I(u) (B3). All states are in the list (B2). So n points use exactly n of the 70 states; n>=54 gives at most 16 unused.
States 0 and 1 (n>=2): the leftmost point has I = empty = (0,0,0,0) = state 0. The second point has only u = first point, a=b=2, I={(1,1)}, f=(1,0,0,0) = state 1 (the only vector of sum 1).

## Q3 PROVED
*Reading.* S in K. If a state is used, "its owner" is unique (Q2). A variable whose states are all used gets the SPEC reading; C_k(a,b,c), U_k(a,b,c) are true iff a k-cap/k-cup starts at the owner of a and its last two points are the owners of b, c (so false unless a<b<c in x); CE(p,q), UE(p,q): some 5-cap / 5-cup from p to q. sel(s) = s used. A variable with an unused state gets any value.
*Clauses with an unused state are true.* geo.cpp checks for every line that each state named by a variable of the clause also occurs as -sel(state) in it, and that no positive sel occurs. So if a state is unused, -sel(state) is true. From now on all states of the clause are used.
*Families.* geo.cpp decodes every line of the FILE (own numbering of the variables from SPEC; ends at 1,647,026 as stated) and accepts only if a test proves it:
| family | lines | words and proof |
|---|---|---|
| pair impossible | 1,694 | not(u before v) when D'(u,v) is empty: B3 |
| label outside domain | 41,649 | u before v => L(u,v) is not (i,j), for (i,j) outside D'(u,v): B3. Test: true for each order that makes the before-literal false and each label of D' |
| orientation forced | 9,812 | a sign for the triple i,j,k. Test: for each of the 6 x-orders p<q<r either one of the domains D(p,q),D(q,r),D(p,r) is empty, or for both colours and all labels of the domains that respect B1 the literal is true. So it is true for the real order. (All 9,812 already hold with the plain domain I(t)\I(s).) |
| threshold monotone | 9,660 | label>=k+1 => label>=k |
| transitive order | 119,294 | |
| growth/ceiling | 869,568 | p<q<r cap and a(p,q)-1>=k => a(q,r)-1>=k+1; for k=4 the conclusion is dropped because a<=5: B1,B2. Same for cups. Test over all orders, colours, labels |
| C3/U3 start | 217,392 | a<b<c is a cap => C_3(a,b,c); cup => U_3 |
| C5=>CE, U5=>UE | 217,392 | definition |
| not (CE and UE) | 3,120 | B5 |
| four-point rule | 25,018,848 | for a<b<c<d a sign pattern with at least 2 changes is refused: B4 |
| chain step | 12,509,424 | C_k(a,b,c), c<d, (b,c,d) cap => C_{k+1}(a,c,d), k=3,4: append d. Same for cups. (a<b<c needs no literal: it is part of the reading of C_k.) |
Sum 39,017,853 = number of lines = geometry.count; the nine families above "four-point rule" give 1,489,581. Refused lines: 0. The restriction "only if the domains are not empty" in the generator only leaves clauses out, which is harmless.
*Test on maps.* 512 sets at once: the 8 maps x 4 symmetric images, 380 random sub-maps (points deleted, states recomputed), 100 random REAL point sets of K with 23-30 points (exact integer determinants). Variables with an unused state got random bits. All 39,017,853 clauses evaluated on all 512: no false clause. 33,003,540 clauses (84.6 %; at least 84 % in every family) had all states used in at least one of these sets.
*Control.* 6,000 clauses with one literal flipped / one dropped: prover refuses 5,568 / 5,971; the accepted ones are other true clauses (never false on a map); the maps alone find 1,707 / 1,667 wrong ones.

## Q4 PROVED (76 of 76; also all 15,648 rows)
enc.py: points = owners of the listed states, unknown x-order; only the families of Q3 restricted to these owners (true for K by B1-B5; labels and states are those of the whole set, chains use only the owners). If a set of K used all states of the list, the CNF would be satisfiable. Solver cadical 2.1.3, checker cake_lpr, only the line `s VERIFIED UNSAT` counted.
* 76 of 76 rows: s VERIFIED UNSAT (new76.res). All 76 are rows of the tail (all 15,648 rows are different lists).
* 15,648 rows have 4,813 inclusion-minimal ones, 2,424 up to tau. All 2,424: s VERIFIED UNSAT (min.res, ids m*). tau is allowed: reflection y->-y keeps K and turns the used set U into tau(U) (Q6). Every one of the 15,648 rows contains a checked list or its transpose.
* 300 of the other 15,572 rows directly: random.Random(20261228).sample of the sorted list: 300 of 300 s VERIFIED UNSAT (ids s*).
Longest solver time 0.93 s, no timeout. Controls: 12 lists of states used by real/abstract maps are SATISFIABLE; the canonical assignment of 120 random owner sets satisfies all 3,897,280 clauses of the encoder; no row is contained in the used set of any of the 512 test sets.

## Q5 PROVED
Read from the file: 314 new variables. Leaves: -sel(s). Each new variable z gets the reading "at least k of the states of the set A are unused"; (A,k) is computed from the clauses with z positive: A = union of the parts, k = minimum over these clauses of the sum of the thresholds of the (disjoint) premises. With this reading each of the 1,196 clauses with a new head is true for EVERY selection: premises true => at least k unused states in A. (In fact all sums are equal to k.)
The other 18 clauses contain only negated new variables. D = {f1=4, f4>=1} (20 states), R = the other 48 of 2..69: refused are D>=17, R>=17, and (D>=x and R>=17-x), x=1..16. All 18 are true if at most 16 of the states 2..69 are unused. So the lossless direction holds.
17 or more are refused: for each node and each split k=k1+k2 the clause is present (checked, 0 missing; thresholds up to 18), so the variables are forced true, and unused_D+unused_R>=17 hits one of the 18. 4,000 random selections agree (0,5,14,15,16 allowed; 17,18,30,68 refused).
The theorem needs only the first direction. The second only makes the texts easier to refute.

## Q6 PROVED
*Exchange block* (79 clauses, equal as a set to the lex form that I wrote): e_j = "the first j pairs (s,t) are equal"; at the first pair with sel(s) != sel(t): s unused, t used. The 27 pairs are (s,tau(s)), the 27 different non-trivial tau-orbits (16 states are fixed).
*Mirror block* (525 clauses, reading by the same method as Q5): with C18 = {2..69 with f1<=3, f4=0}, D as above: refused is unused(C18)>=i and used(D)>=21-i, i=1..18. That is unused(C18)+used(D) <= 20 (i=0 is trivial, |D|=20), or used(D) <= used(C18)+2. States 0,1 are used and have f1<=3, f4=0. So with C = C18+{0,1}: **used(D) <= used(C)**. New variables of the three blocks are different.
*Meaning.* f1=4 iff (1,4) in I(v) iff v is the last point of a 5-cup; f4>=1 iff (4,1) in I(v) iff v is the last point of a 5-cap. So D = last point of both kinds, C = last point of neither kind.
*Lemma.* For p in S let R(p), L(p) in {0,1,2} be the number of kinds (5-cap, 5-cup) for which p is the last / first point. Then R(p)+L(p) <= 2. Proof: p cannot be last of a 5-cap (..,t,p) and first of a 5-cup (p,q,..): if (t,p,q) is a cap, the 5-cap with q is a 6-cap; if a cup, t with the 5-cup is a 6-cup. Same with the kinds exchanged. Add the two inequalities [last cap]+[first cup]<=1 and [last cup]+[first cap]<=1.
So sum R + sum L <= 2n, and sum R <= n or sum L <= n. And sum R - n = #(R=2) - #(R=0) = used(D)-used(C).
*Step 1 (left-right).* m: (x,y)->(-x,y) keeps K (caps stay caps, cups stay cups, read backwards; convex position stays; x-coordinates stay different) and n; first and last points are exchanged. The states of m(S) are new (no simple function of the old ones), but only the lemma is needed: used(D)-used(C) for m(S) is sum L - n. So S1 = S or m(S) has used(D) <= used(C). A tie satisfies the block.
*Step 2 (up-down).* r: (x,y)->(x,-y) keeps K, n and the x-order, exchanges caps and cups, so a<->b, and I(v) becomes its transpose: used(r(S1)) = tau(used(S1)). If S1 violates the exchange block, then at the first unequal pair (s,t) s is used, t unused; in r(S1) all earlier pairs stay equal and this one is reversed, so r(S1) satisfies it. If all pairs are equal, S1 satisfies it. tau(D)=D and tau(C)=C (checked), so used(D), used(C) do not change.
S2 = S1 or r(S1) satisfies both blocks. It is a set of K with n points, so Q2, Q3, Q4, Q5 apply to S2 with its own states. The order m first, then r, is the safe one; (in the other order m could destroy the lex property).
*Controls.* tail_L20/22/23 (same blocks, other level) with the used sets of the 8 maps (47-50 points) and their 4 images: each map has an image that satisfies the complete tail; the 48- and 47-point maps satisfy it for exactly 1 of 4 images, so both steps are really needed.

## Q7 PROVED (conditional statement)
Suppose S in K has n>=54 points and all 609 texts are unsatisfiable. Q6: S2 in K, n points, normal. Assignment: geometry variables by Q3 from S2, counter / exchange / mirror variables by their readings. Geometry variables are <=1,647,026; the tail uses only sel and variables above, with the three groups disjoint, so the readings do not collide. geometry.txt true (Q3), rows true (Q4), counter true (Q2+Q5), both blocks true (Q6). sel(0), sel(1) true (Q2). By Q1 the used set of S2 lies in a cube c, so its units are true. So text c is satisfied, contradiction. Hence n<=53.
"A subset of the clauses is refuted, so the text is refuted": an assignment that satisfies the text satisfies each subset of its clauses. The subset must consist of clauses of the text of the SAME cube, literally, or after an injective renaming of variables.
The parts I checked are the frozen texts: sha256 of header + geometry.txt + units + tail_L16.txt recomputed with own code: 609 of 609 equal to texts_L16.sha256.
Assumed: correctness of cake_lpr (rows) and of my programs geo.cpp, enc.py, q1256.py; the definitions of SPEC (distinct x-coordinates, no three on a line). NOT part of the verdict: that the 609 texts are unsatisfiable.

## Cost and limits
CPU about 0.36 hours, 18 minutes wall-clock, at most 6 processes. One cake_lpr run reached 2.56 GB; five ran side by side, the total was not measured.
Some short remarks of the project's reasoning stand as comments inside the frozen sources that I had to read (etv_common.py, coupled5.py, lazymono.py, p2_sb.py); the proofs above were made from the definitions and checked on the file.

## Additions after a last pass
* last.py: new variables of the tail blocks: counter 1,647,027-1,647,340 (314), exchange 1,647,341-1,647,366 (26), mirror 1,647,367-1,647,530 (164): disjoint, no gap, all above the geometry variables. The 15,648 rows use only sel.
* Acceptance for Q4 was tested again on the stored output: 76 of 76 and 2,724 of 2,724 have exactly the line `s VERIFIED UNSAT` from the checker, nothing else but time and memory. cake_lpr sha256 c14ff49853e890436d6a2fbf66a85b9492dad1dcd2d76254f16a89f2236c8a54.
* Families that stand in src/ but are NOT in geometry.txt: in coupled5.py the static block (unguarded order/growth/four-point clauses, definition of convex_four, "every 8 owners have a non-convex 4-subset"), switched off by static=False; in lazymono.py the part under `__main__` (fixed states, cube, rows, totalizer). geo.cpp stops at any variable outside its table and no line did, so the convex_four numbers 71,646-988,540 occur in no clause.
* That a line belongs to a family is decided by my program geo.cpp for each line, not by hand.
* Self-test of enc.py used at most 13 owners per set; the satisfiable controls up to 16.
