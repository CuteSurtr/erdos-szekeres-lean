# HALFTURNMAC20261201: half-turn certificates and Lean files on the Mac (1 December 2026)

**Result (certificates).** For 566 cases of the central 34-point search (RESULTS row C3, half-turn), cake_lpr printed
`s VERIFIED UNSAT` on 1 December 2026 on a trimmed sub-formula whose every clause was compared with the clause at its
recorded position in the full formula. Each full formula was rebuilt and its SHA-256 equals the recorded one. The cases are
519 orbits regenerated on the Mac on 25-27 November, 45 further orbits, and the two relative covers `P6_cover` and
`P7_cover`, which had no proof on the Mac before. Row C3's label does not change.

**Not claimed.** The half-turn theorem is not proved in Lean here. Of the 2,296 orbits, 899 now have a kept certificate on
the Mac (335 of the archived index of 1-2 November, 519, and 45); 1,397 rest on the recorded verdicts of October. All eight
relative covers, the hull cover and the 120 hexagonal hulls have a kept certificate. The formulation "every real
configuration satisfies the base formula" is formalized for 11,016 of the 16,653,336 clauses (136 angular and 10,880
hull clauses), the conv variables have no Lean semantics yet, and reductions A and B are not formalized. No person has
reviewed this. The Linux machine's half-turn work (its record names appear in CLEANUP20261130) was not read or used.

## 1. Certificates

- `verdicts.tsv`: case, SHA-256 of the full formula, of `core.cnf` and `core.lrat`, sizes, the cake_lpr line, the Lean
  theorem, SHA-256 of the bundle, date. `new-receipts.jsonl`: the 47 cases finished on 1 December, with the recorded proof
  they were compared with.
- Solver CaDiCaL 3.0.1 (`e12ecc8c...`), trimmer lrat-trim (`fcb4fef7...`), checker cake_lpr (`2fee767a...`).
- For the 47 cases of 1 December the LRAT stream has the recorded length and SHA-256 (47 of 47), i.e. it is the proof that
  both checkers accepted in October; one of them (`P6_7-8-16`) is the trace of 27 November, whose run had been interrupted
  before its last step. The stream was hashed while it was produced and kept compressed only until it was trimmed.
- Second check of all 566: Lean's LRAT checker by native evaluation (axioms `propext`, `Classical.choice`, `Quot.sound`,
  `Lean.ofReduceBool`, `Lean.trustCompiler`), so not "Lean-checked". The 47 theorems of 1 December have the form
  `CNF.Unsat (formula (HT34Base.pages ++ units))` with one compiled copy of the base (85 modules, 2,033 pages), so that they
  can be combined; the 519 earlier ones each carry their own copy of the base.
- Negative controls (`tools/controls.py`, `controls2.py`): a dropped derivation step, a missing empty clause, a flipped cube
  literal and a shifted clause position are rejected by cake_lpr and by the Lean check where applicable; the intact proof is
  accepted by both.
- The bundles (positions, core formula, core proof) are in the owner's private archive repository, release
  `halfturn-certificates-2026-12-01` and branch `research/c2-certificates`, and in the owner's Drive archive.

## 2. Lean files (`lean/`)

A copy of the hand-written development, not part of the root library (some files use native evaluation). To build, copy
`lean/ErdosSzekeres/HalfTurn` and `lean/research` into a checkout and run
`lake build --wfail ErdosSzekeres.HalfTurn.Realization ErdosSzekeres.HalfTurn.GeometricClauses
ErdosSzekeres.HalfTurn.Witness32 ErdosSzekeres.HalfTurn.ConvexChains`. Rebuilt on 1 December with Lean 4.24.0;
`logs/axioms.tsv` lists all 116 theorems: 104 with standard axioms only, 12 with native evaluation.

| file | content | axioms |
|---|---|---|
| `Geometry.lean`, `NormalForm.lean` | centre, antipodes, the unique angular labelling from any point, hull vertex exists | standard |
| `Refutation.lean` | paged LRAT checking, selected clauses refute the full text, covers from refutations | standard |
| `ConvexChains.lean` | chain bound for convex subsets | standard |
| `TripleLiterals.lean`, `Realization.lean`, `GeometricClauses.lean` | meaning of all 42,875 signed triples; the 136 + 10,880 clauses hold | native |
| `ChainData32.lean`, `Witness32.lean` | the 32-point example (public row C7 has a stronger check, `LeanLB.halfturn32`) | native |

## 3. Files

`verdicts.tsv`, `new-receipts.jsonl`, `tools/` (scripts; `<work>`, `<repository>`, `<verification>` are local folders),
`lean/`, `logs/axioms.tsv`, `SHA256SUMS`.
