# STATUS20261201: Theorem A and more rows in Lean (1 December 2026)

**Status (1 Dec 2026).** The owner asked (about 01:37 KST): "use this pc as much as possible to formalize and verify everything then upload it to my
google drive and make it resotrable". The formalization pause of 30 Nov is lifted. Previous page: [STATUS20261130](../STATUS20261130/README.md).
Not reviewed by any person. On 2 Dec the records were committed and pushed (`32b681e45`) and, with the owner's approval, the three proof
folders of CLEANUP20261130 §4 were deleted after the guard there had checked their Drive copies and every local file again (§6 there). Later that day,
also with the owner's approval, the scratch folders of the two restore tests and of a stopped review run were deleted after every file in them had been
found on Drive or copied there (`leftovers-20261202`, end of §6 there); nothing else was deleted.

**2 Dec 2026.** RESULTS row D11 is Lean-checked modulo 38 CERTIFIED verdicts ([OCT9LEAN20261201](../OCT9LEAN20261201/README.md)); since then every row of RESULTS has a Lean status. There was no session
activity after the status of 1 Dec, about 06:25; a usage limit was lifted on 2 Dec at 11:00. The D11 campaign ran unattended under its gates and finished on 1 Dec at 10:18.

## 1. New Lean results

| RESULTS row | statement | label | record |
|---|---|---|---|
| C1 | Theorem A: at least 33 points with a nontrivial isometry or affine symmetry contain a convex 7-gon | Lean-checked modulo 2,732 CERTIFIED verdicts | [FIVELEAN20261201](../FIVELEAN20261201/README.md), [THMA20261201](../THMA20261201/README.md) |
| C2 | threefold, at least 32 points | Lean-checked modulo 387 CERTIFIED verdicts | [THMA20261201](../THMA20261201/README.md) |
| C3 | half-turn, at least 33 points | Lean-checked modulo 2,345 CERTIFIED verdicts | same |
| C4 | fivefold, at least 32 points | Lean-checked, no verdict (kernel-checked refutation) | [FIVELEAN20261201](../FIVELEAN20261201/README.md) |
| C7 | largest symmetric sets without a convex 7-gon: 31, 28, 31, 30, 32, 32; nothing for orders at least 7 | Lean-checked modulo 2,733 CERTIFIED verdicts | [FIVELEAN20261201](../FIVELEAN20261201/README.md), [ROWC7LEAN20261201](../ROWC7LEAN20261201/README.md) |
| C9 | splits of heptagon-free sets; equivalence with N(7,5,7) ≥ 27 | Lean-checked | [SPLITLEAN20261201](../SPLITLEAN20261201/README.md) |
| C10 | centrally symmetric sets of 2^(k−2) points: exactly for k ≠ 4 (k ≥ 3) | Lean-checked | [CENTRALLEAN20261201](../CENTRALLEAN20261201/README.md) |
| C11 | the minimal nonrealizable twelve-element order type | Lean-checked (deletions; not the contraction minors) | [MIN12LEAN20261201](../MIN12LEAN20261201/README.md) |
| D6 | the (k−1)-fold sets of 2^(k−2) points, k = 3, 4, 5, 6, 8; the size rule; one orbit of tiny generic clusters cannot give k = 9 | Lean-checked | [SYMSETSLEAN20261201](../SYMSETSLEAN20261201/README.md), [SIZERULELEAN20261201](../SIZERULELEAN20261201/README.md), [CLUSTER8LEAN20261201](../CLUSTER8LEAN20261201/README.md) |
| D7 | the Catalan rule: m-fold sets of m·(Cat(h+1) − Cat(h)) + 1 points, every odd m = 2h + 1 | Lean-checked | [CATALANLEAN20261201](../CATALANLEAN20261201/README.md) |
| D8 | at least 49 order types of fivefold 16-point sets without a convex hexagon | Lean-checked | same |
| D9 | chord lemma | Lean-checked (the lemma, not the generated clauses) | [CHORDLEAN20261201](../CHORDLEAN20261201/README.md) |
| C8 | mirror sets: both identities for every j ≥ 2; the values for k = 3, …, 8 | Lean-checked | [MIRRORGEN20261201](../MIRRORGEN20261201/README.md), [MIRRORVALUES20261201](../MIRRORVALUES20261201/README.md) |
| D10 | two-layer threshold (Lemma 2), m ≥ 4; the abstract 56-point model is not realizable as a fourfold symmetric set | Lean-checked | [TWOLAYERLEAN20261201](../TWOLAYERLEAN20261201/README.md), [MODEL56LEAN20261201](../MODEL56LEAN20261201/README.md) |
| D11 (2 Dec) | 128 points with a rotation of order 8 and no convex 9-gon: the layer phases are not monotone on the layers 3 to 13, nor on the windows a … a + 11, a = 1 to 4 | Lean-checked modulo 38 CERTIFIED verdicts (a new formula) | [OCT9LEAN20261201](../OCT9LEAN20261201/README.md) |

The 2,733 verdicts of Theorem A were solved on 30 Nov; on 1 Dec the last second checks were made, all kept proof files were hashed, every text was printed
again with rebuilt executables, 144 modules were compiled from source and replayed in the kernel.

## 2. Verification

- **D11** (k = 9): its 68 cubes were solved again from the kept formulas; all proofs are byte-identical to the recorded ones, accepted by cake_lpr and by `lrats`, and kept
  ([receipts](../LBK9OCT20261111/receipts/resolve-20261201/README.md)). The cube verdicts are CERTIFIED again.
- **D11 in Lean** (2 Dec, OCT9LEAN20261201): 38 of 38 new cube texts UNSAT, accepted by cake_lpr and by `lrats` (1 Dec, 06:22 to 10:18, after the gates); on 2 Dec all 38 stored proofs re-checked with
  cake_lpr against re-printed texts, the E3 test on all 38 texts, one text re-printed by Lean's interpreter with the same SHA-256, the record rebuilt from empty (43 modules, 0 differences, controls 6 of 6),
  all 43 modules replayed in the kernel, and the cube list printed by Lean equal to the solved one.
- **Rebuild from empty**: the reproduce block of every new record (except THMA20261201, which has its own) was run into an empty directory: 0 source and 0 compiled-module differences, all controls as expected
  (`data/repro_summary.tsv`, `data/repro_all.sh`).
- **Kernel replay** (`THMA20261201/tools/ReplayMod.lean`, as lean4checker does): 144 modules of THMA20261201, 103 + 24 modules of the other records (`data/replay_new.out`, `data/replay_rest.out`) and 38 modules of
  FIVELEAN20261201 (`logs/replay.out` there), all accepted, no axiom declared.
- **Older SAT proofs**: a second checker proved sound in Lean accepted 12,765 + 13,457 kept proofs of November ([older-20261201](../LEANLRAT20261125/older-20261201/README.md)).
- **Drive archive** (CLEANUP20261130, state of 2 Dec 15:35): 144 folders uploaded, audited and read back (561,744,788,454 bytes of archive, 523.2 GiB, 0 differences), among them all of
  `formalize-20261201` (the 38 OCT9 proofs in `d11lean`); the environment (Lean toolchain, Mathlib packages, checkers, repository bundle of c397989e9) is there too. A **restore
  test** from Drive alone, with the original folders hidden, rebuilt CATALANLEAN20261201 (24 modules) and ROWC7LEAN20261201 (192 modules) with the recorded hashes, and the restored cake_lpr accepted a restored proof.
  On 2 Dec a second one for row D11 (`restore_d11.sh`, CLEANUP20261130 §2): OCT9LEAN20261201 and its executable rebuilt from Drive with the recorded hashes, controls 6 of 6, the proof folder restored, one
  cube's text printed again with the ledger's SHA-256 and its restored proof accepted by the restored cake_lpr.
  Since 2 Dec Drive holds the only copies of the three deleted folders (`n66-resolve-20261125`, `resolve-queue-20261126`, `resolve-sym-20261125`).
- Power loss on 1 Dec, 01:09:57 (cause unknown, the machine was idle apart from the upload): no data lost, see CLEANUP20261130 §7.

## 3. What remains without Lean

Since 2 Dec no RESULTS row (D11 was the last until then). Verdict hypotheses remain: C1 (2,732), C2 (387), C3 (2,345), C5 (1), C7 (2,733), D1 and D2 (their texts), D11 (38) and
ES(8) ≤ 302 (2,759); C4 has none. The trust items E1–E6 of the verdict-based results stay (E3 tested, not proved).

## 4. Owner decisions open

Upload of the folders held back; the paper and e-mails. Done on 2 Dec: commit and push (`32b681e45`); deletion of the three proof folders of
CLEANUP20261130 §4 (§6 there); deletion of the two restore-test folders and `review-20261201` (75.2 GB), after the files in them that were not yet on Drive
had been archived as `leftovers-20261202` (end of §6 there). Offered on 2 Dec: a kernel check of
C5's proof, which would remove C5's verdict hypothesis. Untested: the proof has about 2.3 million hints and uses another encoder, and FIVELEAN20261201 judged it too large for the kernel on 1 Dec;
a pilot on a slice of the proof would decide whether it is feasible. No time estimate is given.
