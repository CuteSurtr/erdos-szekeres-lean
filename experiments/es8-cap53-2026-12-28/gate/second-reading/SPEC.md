# SPEC: what is frozen (no arguments here, only definitions and file formats)
## Objects
- *Point set*: n points in the plane, different x-coordinates, no three on a line, numbered 0..n-1 by x. A triple i<j<k is a *cup* if (i,j,k) turns left (positive determinant), else a *cap*.
- *k-cap / k-cup*: i1<...<ik whose consecutive triples are all caps / all cups. A 2-cap or 2-cup is any pair.
- *Class K*: point sets without a 6-cap, without a 6-cup and without 8 points in convex position. N(8;6,6) = the largest n in K.
- *State of the point v* in a set of K: for u<v let a(u,v), b(u,v) = number of points of the longest cap / longest cup whose last two points are u,v. I(v) = the set of cells (i,j), i,j >= 1, with i <= a(u,v)-1 and j <= b(u,v)-1 for some u<v.
  I(v) is written as f = (f1,f2,f3,f4), f_i = number of j with (i,j) in I(v). The 70 vectors 4 >= f1 >= f2 >= f3 >= f4 >= 0, sorted by (sum, vector), are the states 0..69. The owner of state s = the point with state s. "Used" = some point has this state.
## Claimed theorem
If all 609 frozen texts are unsatisfiable, then every set of K has at most 53 points.
## The frozen texts (folder ../../freeze, read only)
Text of cube c = header `p cnf 1647530 NC`, geometry.txt (39,017,853 clauses), units (see below), tail_L16.txt (17,466 clauses). cubes.tsv = index, id, literals `state:bit` (1 = used, 0 = unused). gen.py writes everything; src/lazymono.py and src/coupled5.py produce the first 1,489,581 clauses of geometry.txt.
Variables (n = 70 states; pairs, triples in the order of itertools.combinations; ordered triples in the order of itertools.permutations):
| variable | number | intended reading |
|---|---|---|
| before(i,j), i<j | 7*pair(i,j)+1 | the owner of i is left of the owner of j |
| cap_ge(i,j,k), cup_ge(i,j,k), k = 2,3,4 | 7*pair+2..4, 7*pair+5..7 | for the two owners u<v (in x): a(u,v)-1 >= k, b(u,v)-1 >= k |
| orient(i,j,k), i<j<k | 16905+1+triple(i,j,k) | the determinant of the owners taken in the order i,j,k of the STATES is positive |
| (917,... numbers not used by any clause) | | |
| sel(s) | 988541+s | state s is used |
| C_k(a,b,c), U_k(a,b,c), k = 3,4,5 | from 988611 on | some k-cap / k-cup starts at the owner of a and its last two points are the owners of b, c |
| CE(p,q), UE(p,q) | between them | a 5-cap / 5-cup goes from the owner of p to the owner of q |
| above 1647026 | | counter, exchange block, mirror block: no reading is given, find one |
Units of a cube: sel(0), sel(1), and for every literal s:b the literal sel(s) if b = 1, -sel(s) if b = 0.
Tail (tail_L16.txt, line numbers from 1): 1-15648 rows (clause -sel(s) for all s of a list T); then 1,214 counter clauses; 79 clauses called "exchange block" (made from the 27 pairs in tail_L16.txt.json); 525 clauses called "mirror block". gen.py, function tail, writes them.
The normal form = exchange block + mirror block. The 76 rows to be judged are in ../../freeze/new76.json (lists of states).
## Evidence files (use them or not)
evidence/justification.json: one entry per minimal row: kind cycle (an order of the states), core / transported (a formula and a map of its points to states), mirror (image of another row). evidence/template_certs.jsonl, core_certs.jsonl: the formulas (points' states, list of 8-sets, tests) with hashes; formulas and proofs themselves: /home/jay/research/data/es8-4h-20261228/A2/rowproofs/*.zst.
maps/*.map: known maps (first 4 bytes n, then n^3 bytes, byte 4+(i*n+j)*n+k = 1 for a cup, 0 for a cap, i<j<k); check66.py tests the definition by brute force. etv.map is a real point set with 50 points; the others are colourings with the four-point rule (colours of abc, abd, acd, bcd change at most once), not known to be point sets.
