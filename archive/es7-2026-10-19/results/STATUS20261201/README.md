# STATUS20261201: Mac work of 1 December 2026 (formalized, re-checked, archived)

**Status (2 December 2026, KST).** The owner asked on 1 December, 02:04 KST, to formalize what was left unfinished on
the Mac, re-check it, and upload everything to Google Drive and GitHub. Only Mac-made work was touched; nothing made on the
Linux machine was read, changed or re-solved. Everything below is on the branch `mac-finish-2026-12-01` of this repository
(not merged into `main`) or on the branches named in section 3. **No person has reviewed any of it.** Labels as in
RESULTS.md; "second checker" means that the independent type checker nanoda_lib 0.4.33 accepted a lean4export v4.24.0
export ([SECONDCHECKER20261201](../SECONDCHECKER20261201/README.md)).

Previous page: [STATUS20261130](../STATUS20261130/README.md).

## 1. New records on this branch

| record | result | label |
|---|---|---|
| [PLANARTEN20261201](../PLANARTEN20261201/README.md) | the sharp ten-point theorem (two deletions), octagon test, deletion lemma for N >= 7, transversals, cup extension, weak D(5,n) through 2n points (n >= 9), real plane | Lean-checked, no hypotheses (also modulo 18 CERTIFIED verdicts); second checker |
| [MINIMAL12LEAN_20261201](../MINIMAL12LEAN_20261201/README.md) and library `ErdosSzekeres/Minimal12` | RESULTS row C11: minimal nonrealizable 12-element oriented matroid with a free threefold symmetry and no abstract convex 7-gon | Lean-checked; hosted CI passed (`b9a9cb8d8`, 616 declarations); second checker |
| [CENTRAL14_20261201](../CENTRAL14_20261201/README.md) | 14-element sign table with a half-turn symmetry, no convex 7-subset, not realizable | Lean-checked (companion, not a RESULTS row) |
| [N66PARTIAL20261201](../N66PARTIAL20261201/README.md) | N66 <= 64 without SAT input; the 22 patterns compiled again | Lean-checked; second checker |
| [HALFTURNMAC20261201](../HALFTURNMAC20261201/README.md) | 566 half-turn certificates re-checked (row C3 unchanged) | CERTIFIED (each case); the theorem is not in Lean |
| [THREEFOLDORBITS20261201](../THREEFOLDORBITS20261201/README.md) | ten October statements on threefold orbits | SAT step CERTIFIED (110 certificates); encoders written, not refereed |
| [SIXFOLDNATIVE20261201](../SIXFOLDNATIVE20261201/README.md) | 60 is the maximum for octagon-free sets with a rotation of order 6, no hypotheses | Lean with native evaluation (row D1 unchanged); 24 cores and 24 cube formulas CERTIFIED |
| [INVOLUTIONCENTRE20261201](../INVOLUTIONCENTRE20261201/README.md) | unique fixed one-element extension of a sign-preserving involution of an acyclic rank-three chirotope | Lean-checked; second checker; formula known in the literature |
| [NESTEDORBITS20261201](../NESTEDORBITS20261201/README.md) | three nested threefold orbits contain no convex hexagon; h + 2 bound, sharp | Lean-checked; second checker |
| [ROTATIONINTERVAL20261201](../ROTATIONINTERVAL20261201/README.md) | interval theorem for rotational point sets, every k >= 2, threshold floor(5k/2) sharp | Lean-checked; second checker |
| [ORBITNAE20261201](../ORBITNAE20261201/README.md) | three-orbit not-all-equal theorem for an order-three sign symmetry; the 990 clauses | Lean-checked |
| [NEARMISS33_20261201](../NEARMISS33_20261201/README.md) | the 5,196 saved 33-point sets and their 473 order types | Lean-checked (near misses only: nothing about ES(7)); partly second checker |

Only RESULTS row C11 changed its label. No ES bound changed. Nothing here is claimed as new.
| [CAPCAPACITY20261201](../CAPCAPACITY20261201/README.md) | at most eight external noncentral orbits, cap lemmas, parent width seven and common core without SAT input | Lean-checked; second checker; row C2 already implies the main inequality |
| [ESARCHIVECHECK20261201](../ESARCHIVECHECK20261201/README.md) | 92 archived Mac SAT refutations rebuilt byte for byte and re-checked (42 of them only re-check superseded or public results) | CERTIFIED (each CNF); rung-36 case A stays open |
| [SECONDCHECKER20261201](../SECONDCHECKER20261201/README.md) | the independent type checker nanoda_lib accepted exports of the planar chain, N66, the main #810 theorems, Minimal12 and six more packages | accepted by nanoda_lib 0.4.33 on lean4export exports; separate from Lean-checked |
| [B64SAMPLE20261201](../B64SAMPLE20261201/README.md) | the partial budget-64 replay: all 2,425 stored trees accepted by two exact programs | EXACT; a partial duplicate of row A1; no bound |

## 2. Other repositories

- **erdos-810-research**, branch `research/810-finish-20261201` (not merged): the 143 Hall-reduction Lean files that existed only
  on the Mac; `HallKernel` (g(16;7,4) = 18, g(17;7,4) = 21, 23 <= g(18;7,4) <= 24 with standard axioms); the cyclic 43-vertex optimum 430
  (Lean-checked modulo 3,705 CERTIFIED verdicts); the cyclic encoder for all n, k (soundness Lean-checked; optima for n <= 36 modulo one
  verdict each); a 404-leaf sample of the 56-point refutations (CERTIFIED; the 56-point case stays open); the polynomial-intercept theorem
  modulo Weil's bound; four statements of the problem file proved under Lean 4.33.1; build notes (every module compiled again except
  `LargerTripleBounds`, which needs more than 26 GB).
- **iwasawa-change-of-coordinates**, branch `cayley-sign-lemmas`: the Cayley left domain is nonempty exactly on SO(n) (the open step of
  that project), with the Haar-measure consequences up to a constant.
- **singmaster-lean**, branch `audit-2026-12-01`: audit of commit 185891d (every README claim agrees with its Lean statement in a
  variant build) and new Lean proofs (C(33552,12815) appears exactly six times; C(2m,m) exactly three times for 2 <= m <= 500).
- **erdos-810-research** also holds `research/finite-values-check`: all 107,324 archived witness graphs re-checked by two programs, the
  exhaustive runs for M(4..12) repeated (EXACT), 41 formulas CERTIFIED.

## 3. Archives

- Google Drive folder `erdos-szekeres-archive-mac` (the Linux archive `erdos-szekeres-archive` was not touched): 49 archives of the Mac
  research folders and of the results of 1 December, each read back from Drive and compared file by file with its manifest. Most of them
  have a second copy in releases `mac-*-2026-12-01` of the private archive repository; the large result files (proofs, cores,
  certificates; 9.7 GB) are in its release `mac-finish-2026-12-01`.
- The owner decided on 2 December to delete the local copies. Two rounds went file by file: a file was removed only if its archive had
  been read back from Drive and the file on disk still had the SHA-256 of the manifest (about 246,000 files, 119 GB; the lists are in
  the archive `session-tools`). Then whole folders were removed without a per-file list: the rest of the repository clone (`.git`,
  tracked files, about 5 GB of ignored downloads and builds, and about 130 git-ignored files of 1.6 MB under `experiments/` and
  `research-bridge/jobs`), the half-turn worktree (with an unarchived raw solver trace of 4 GB that the solver can make again), a duplicate
  clone, the working folder of 1 December (its results are in the archives `finish` and `finish-records`), eight old worktrees,
  Python environments, and six staging files whose content is kept in `proof-archives`. The Git folder was archived after the last
  commit (`lean4-git-final`).
- A third round on 2 December, at the owner's request, removed what had been kept: the working copies of problem 810, the Singmaster
  and Iwasawa clones, the half-turn folder of 1 December, and the Lean packages and toolchain they used. First every branch of the three
  repositories went into git bundles, each cloned again and compared. These include three never-pushed branches of erdos-810-research
  (52 commits of 6 to 20 November; their last trees are published) and the uncommitted drafts of 24 November, committed on a local
  branch (170 of the 174 files are published unchanged). The bundles and the half-turn base formula, which no earlier archive held, are
  in the archive `final-local-20261202` (read back from Drive) and in the private release `mac-final-local-20261202`. Lean build
  folders, packages and the toolchain were not archived; they can be built or downloaded again.

## 4. Not done, or open

- The half-turn theorem (row C3) is not proved in Lean; 1,397 of 2,296 orbits have no kept certificate on the Mac.
- The cyclic 56-point formula of problem 810 is open; 285 cubes of the recorded partition have no refutation there.
- Rung 36 case A of the M(5;7) model: 34 cubes open. The partial h(6) = 30 search: 288,043 of 312,418 cubes pending.
- The budget-64 replay was not finished (it would duplicate row A1).
- Written proofs not formalized: the mirror order-type transfer, the oscillatory affine operator, the centre spaces (CAT(0)), the
  bounded-VC and quadratic-coset notes of problem 810, the fixed-centre theorem for odd orders (topological input).
- Weil's bound for Kloosterman sums is a named hypothesis, not proved.
- Nothing has been reviewed by a person.

## 5. Owner decisions open

1. Merging `mac-finish-2026-12-01`, `research/810-finish-20261201` and `cayley-sign-lemmas` into their `main` branches.
2. Singmaster: merging `log-bound-parity` into `main`.
3. E-mails, deposits and postings (unchanged from STATUS20261130).
