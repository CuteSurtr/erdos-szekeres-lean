# STATUS20261130: RESULTS row C5 is Lean-checked modulo one certified verdict (30 November 2026)

**Status (30 Nov 2026).** The owner asked (30 Nov, 10:38 KST): "can we start to formalize everything (continue where we
left off) commit and push, and delete things that are already committed and pushed to the git?" Done today: the pending
local commit 031949e9d was pushed (main = origin/main); RESULTS row C5 (fourfold heptagon) is Lean-checked modulo one
CERTIFIED verdict. Nothing was deleted; see §4. No compute campaign was started: the only jobs were the Lean and SAT
runs of C5 (a few minutes each, under the 25-thread cap; memory guard running meanwhile).

Previous page: [STATUS20261127](../STATUS20261127/README.md) (data inventory, where the proofs are, tiers for freeing
disk, owner decisions). Its "compute is frozen" line described the 26 Nov wrap-up; the freeze on new computation
and on re-solves of D11, C3 and other rows still holds except for the work of §1, which needed no re-solve.

## 1. What changed

| item | commit | record |
|---|---|---|
| STATUS20261127 pushed (was local since 27 Nov) | 031949e9d | STATUS20261127 |
| RESULTS row C5: Lean-checked modulo one CERTIFIED verdict (text 254f0686…, 1,479 kernel-checked cuts, encoder B at (4,7,8)) | f7a811781 (+ corrections of the same day) | [FORMAL20261122/fourfold](../FORMAL20261122/fourfold/README.md) |

Label: **Lean-checked modulo one CERTIFIED verdict; not reviewed by anyone.** Earlier, C5 was CERTIFIED (25 Nov) by a
different formula without a Lean encoder. RESULTS, FORMAL20261122/README.md (§1 table, §5) and RECERT20261125 were updated.

## 2. What remains of "the formalization programme" (scope "302 + SAT results' encoders")

- **Done:** ES(8) ≤ 302 modulo 2,759 verdicts; D2 (sevenfold) and C4, C5 (heptagon cases) modulo one verdict each; the
  lower bounds C7; ES(8) ≤ 310 end to end.
- **No Lean encoder:** C2 (threefold), C3 (half-turn), D11 (k = 9). Their SAT pieces' proofs were deleted or kept only
  for samples, so a Lean statement needs a re-solve campaign first. Recorded sizes and times, as quoted from the records:
  C2 rests on 116,883 SAT pieces (C3FINAL, RESULTS row C2); C3 on 2,385 UNSAT records (C2FINAL); D11's cube verdicts (the
  proofs were deleted on 25 Nov after 68 of 68 re-checks) need about 20 GB of disk for a re-run (LBK9OCT20261111 §12).
  No estimate of a full re-solve is recorded; nothing was started. This is an owner decision.
- Independent reviews: ES(8) ≤ 302 part 3 and all of today's work are not reviewed by anyone.

## 3. What runs

Nothing. The machine rebooted on 30 Nov (the three idle watchers of STATUS20261127 §2 are gone); the memory guard
`esr-memguard-1130` started today was stopped at 11:35:02 KST. `esr-ygd-guard` and the old M(16) unit were never restarted.

## 4. Deletion (owner question, nothing done)

The literal request ("things already committed and pushed to the git") was measured on 30 Nov: Git holds 0.73 GB of blobs
(28,270 objects reachable from origin/main). A scan of `~/research/data` found 288,077 local files that are byte-identical
to one of them, 0.2 GB in all, mostly tiny files (verdict lines, markers) inside evidence folders such as
`formalize-20261122` and `fv302-20261124`; some of them are read by records and tallies, so deleting them would free
almost nothing and break folders. So no file was deleted.

What is large is not in Git: the compiled Lean proof (264 GiB), the SAT proofs and inputs, the trees and the rest (see
STATUS20261127 §3). The one group that is already on GitHub is the **80 GiB of tree originals**, in the private release
`trees-302-20261126` (46 parts; GitHub's SHA-256 of every part equals the local one, CLEANUP20261126). Deleting them
would leave GitHub as the only copy; a rebuild from scratch would then start with an 85.9 GB download, and REVIEW.md §4
and CLEANUP20261126 (which say these originals stay) would have to be updated. Not done without the owner's explicit OK.

## 5. Owner decisions open (from STATUS20261127 §5, unchanged unless noted)

1. Tier 1 (the 80 GiB above): delete the originals? §4 above lists the consequences.
2. Off-site copy of the ~576 GiB that exist only on this machine, and where to put it.
3. The other tiers (older folders, SAT proofs, compiled proof), each with its own condition (STATUS20261127 §4).
4. Re-solve campaigns for C2, C3, D11 so that their encoders can be formalized.
5. The Zenodo package of the 310 data (CHECK.md, issue A); merging `origin/es-mac-2026-11-21`; the paper and e-mails.

## 6. Files

- Data of today: `~/research/data/formalize-20261122/fourfold` (83 MB with oleans; sources and logs in the record) and
  `~/research/data/c5-cuts-20261130` (cut search, 6 MB: scripts, logs, the cut lists). Both are small entries of the
  data folder; `STATUS20261127/data/inventory.tsv` was not regenerated.
