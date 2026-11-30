# stream: a second verified check of the large proofs (N66 cubes, D1, C4, C5, D2)

30 Nov 2026, KST, Linux. Work directories `~/research/data/formalize-20261122/lratstream` (checker),
`second-v2-20261130` (N66 and D1), `sym-second-20261130` (C4, C5, D2). Reviewed by an AI model (not a person), see
`review/REPORT_checker.md`; not reviewed by any person.

## 1. Result

`lrats` (binary `79f0aa02…`), a streaming LRAT checker whose soundness is proved in Lean 4.24.0, accepted all **204**
proofs below. In every line the SHA-256 of the formula and of the raw proof stream equal the recorded ones, and the
SHA-256 of the checker's binary is recorded.

| set | accepted | formulas and proofs recorded in |
|---|---|---|
| 105 level-15 cubes of N66 (hypothesis H-N66C of `Combined.es302_verdicts`) | 105 of 105 | `N66N20261113/receipts/resolve-20261126` |
| 96 sixfold cubes of RESULTS D1 | 96 of 96 | `C6UPPER/receipts/resolve-20261126`, `C6UPPER/receipts/c6upper_proofs_20261124.tsv` |
| C4 (`c5_n35L`), C5 (`c4_n32L_cuts`), D2 (`B_m7K8t10`), the formulas of 25 Nov | 3 of 3 | `RECERT20261125/data/certify.jsonl` |

`tools/join.py` compares the result lines with those receipts (it reads only files of this repository): 0 problems
(`data/join.out`).

**What this adds.** With the 2,654 proofs of the parent record (Lean core's `LRAT.check`), each of the **2,759 verdicts**
that ES(8) <= 302 assumes has now been accepted by two independently verified checkers: cake_lpr (CakeML, verified in HOL4)
and a checker proved sound in Lean. The labels do not change: cake_lpr's line stays the certificate (es-research §2); this is
a second check (E2).

## 2. Checker and trust

- `src/LratS/Check.lean`: the state `St G` for the clause list `G` carries its invariants as proof fields; `St.add` accepts
  only a step that follows by unit propagation along its hints (RUP; steps with negative hints are rejected), `St.del`
  deletes; `St.unsat : st.done = true → ¬EncB.DimacsSatisfiable G` (axioms `propext`, `Quot.sound`).
- `src/LratS/Stream.lean`: reads the proof in 8 MB chunks. The reader is not verified and need not be: whatever steps it
  finds, the proof fields hold. `report`, the only function that prints `s VERIFIED UNSAT`, takes a proof of
  `TextUnsat text` (`HT.TextUnsat`: every formula that `EncB.parseDimacs` reads from the text is unsatisfiable).
- The formula is read by `EncB.parseDimacs` (record ENCBLEAN), which refuses comment lines. For C4 and C5 the text without
  its two comment lines is checked (both hashes are in `data/sym.jsonl`).
- Trust: Lean's kernel for the proof, the Lean compiler and runtime for the execution (E4). The proofs of the 105 cubes are
  raw files of up to 10 GB; the largest process of the 201 runs used 2.3 GB.
- Axioms (rebuilt olean): `St.unsat` `[propext, Quot.sound]`; `checkText`, `rup_sound`, `St.add`, `St.del`
  `[propext, Classical.choice, Quot.sound]`; `report` none.
- **Rebuild:** `src/` with `EncB` (symlink to `../../../ENCBLEAN/EncB`), `lake build lrats` from an empty directory gives
  `79f0aa02…` byte for byte (`data/rebuild.log`). `src/HT/Text.lean` is copied from the half-turn work directory.

## 3. Incident: a header bug (found and fixed on 30 Nov)

A review by an AI model (not a person) found that the first binary (`lrats_v1`, `8c25bc5c…`) allocates `2 nv + 2` words for
the number `nv` of variables in the header. At `nv = 2^60` the allocation size overflows and the runtime reads out of bounds;
one satisfiable formula with that header was accepted in 3 of 6 of the reviewer's runs (the other runs, and all my runs,
crashed). The largest header of the checked files is 1,647,847. The source now refuses headers above 10^8 variables. All 201
proofs of N66 and D1 and the three of C4, C5, D2 were checked again with the fixed binary; the tables above are these
re-runs. The first runs (N66 with v1, 105 of 105 at 30 Nov; D1 with v1, 96 of 96) are kept in the work directories
`n66-second-20261130` and `d1-second-20261130` and do not count.

The review also ran about 16,000 randomised proofs and formulas and found no other wrong acceptance (a test, not a proof).
**The review and these tests used the first binary and the source with the bug.** The fixed source (one added check, see
`src/LratS/Stream.lean`) and its binary were not reviewed or fuzzed again; the evidence for them is the clean rebuild, the axiom
audit of §2, the 16 controls and the 204 runs.

## 4. Runs

- `tools/one.sh` (N66, D1; list `data/list.txt`, results `data/second.jsonl`): `zstd -dc PROOF | lrats CNF`, one process
  per proof; then the SHA-256 of the decompressed stream is taken in a second pass. Started 20:36:13, finished 21:26:19 (5
  at a time, all in one unit); 9,215 s of checker time for the 105 cubes (largest 236 s, 1.0 GB) and 4,620 s for the 96 of D1
  (largest 151 s, 2.3 GB).
- `tools/one_sym.sh`, `tools/run_sym.sh` (C4, C5, D2; `data/sym.jsonl`): 123 s of checker time, peak 10.9 GB for the unit
  (the formulas are up to 283 MB). A first start in a 6 GB unit was stopped by the memory guard after 3 s without a result.

## 5. Controls

`controls/run.sh` (16 cases, results `controls/controls.out`, all as expected): accepted are php43 with its CaDiCaL proof,
the same with a larger header, the same without an unused lemma (Lean core's checker refuses this one because the ids are
not consecutive; every remaining step is valid), and a two-step proof. Rejected (`s NOT VERIFIED`) are a wrong hint, a
missing hint, a satisfiable formula with the same proof (two cases), a deleted clause that is used, an empty proof, a step
with a wrong literal and a RAT step on a satisfiable formula. Not checked (`s NOT CHECKED`) are a comment line, a header
with too few variables and the 2^60 header.

`join.py` has two negative controls (run once, not kept): one changed proof hash gives 1 problem, a missing line and
`accepted: no` gives an error.

## 6. Not done

- The proof bytes are bound through the recorded hashes: the checker's stream and the file are hashed in two passes over the
  decompressed stream (`one.sh`), not in one.
- The C4, C5 and D2 proofs were not checked with Lean core's checker.
- No person has reviewed the checker.

## 7. Files

`src/` (sources), `controls/`, `data/` (`second.jsonl`, `sym.jsonl`, `list.txt`, `join.out`, `rebuild.log`), `tools/`,
`review/REPORT_checker.md` (the reviewer's report, saved as received).

Re-run one proof: `zstd -dc out/LEAF/trim.lrat.zst | lrats n66-20261113/p2/c15/LEAF/it1/trim.cnf` (a run of all 201 takes
about 3.9 h single-threaded).
