# STATUS20261127: state after the wrap-up (27 November 2026)

> **30 Nov 2026:** superseded by [STATUS20261130](../STATUS20261130/README.md) (RESULTS row C5 Lean-checked modulo one
> verdict; the three idle watchers of §2 are gone since the 30 Nov reboot; the data inventory below is still valid).

**Status (27 Nov 2026, 12:00 KST): compute is frozen.** The owner's wrap-up of 26 Nov says: no new mathematics or
computation, start no new jobs, do not restart the budget-70 / ES(8) ≤ 301 search, no re-solves for D11, C3 or other
rows. Nothing computes (§2).

- **ES(8) ≤ 310**: Lean-checked, standard axioms only, no hypotheses.
- **ES(8) ≤ 302**: Lean-checked modulo 2,759 SAT verdicts certified by cake_lpr. 2,654 of them were also accepted by
  Lean core's LRAT checker; the 105 N66 cubes were checked by cake_lpr only. Not reviewed by any person.
- Nothing is refereed.

Previous handoff: [STATUS20261121_1930](../STATUS20261121_1930/README.md). Its §6 ("what runs") is out of date; §2
below is current.

## 1. Where the results are

- [RESULTS.md](../../../../RESULTS.md): every result with its label.
- [REVIEW.md](../../../../REVIEW.md): how to check the two ES(8) bounds without Lean (definitions, hypotheses, trust
  items E1–E6, reproduction times).
- Records:
  - [ES302N20261124](../ES302N20261124/README.md): the bound.
  - [FORMAL20261122](../FORMAL20261122/README.md): the Lean work; `combined/` holds `Combined.es302_verdicts`.
  - [LEANLRAT20261125](../LEANLRAT20261125/README.md): the second check of 2,654 verdicts.
  - [CLEANUP20261126](../CLEANUP20261126/README.md): the deletions and the trees upload.
  - [WORDING20261126](../WORDING20261126.md): the wording fixes of 26 Nov.

## 2. What runs

No research job runs. Three watchers from the last campaigns still run, with nothing to watch:

| unit | started | command |
|---|---|---|
| `esr-memguard-1126c` | 26 Nov 12:10 | `.claude/skills/es-research/scripts/memguard.sh esr 40000 bal=9500 ag=8000 r36=8500 m16=6000 p2=4000 fvr=19000 dlt=7000 n66=38000 s20=8000 vfy=20000 fv2=12500` |
| `esv-memguard-1122c` | 22 Nov 16:24 | `.claude/skills/es-research/scripts/memguard.sh esv 4000 fv=4000` |
| `esr-ygd-guard` | 24 Nov 05:09 | `~/research/data/agents-20261121/yield_guard.sh` (the YIELD file is absent) |

A memory guard is meant to run only while research jobs run. Stopping them is left to the owner:
`systemctl --user stop esr-memguard-1126c esv-memguard-1122c esr-ygd-guard`. The transient unit `esr-m16-cnc` (M(16)
re-check) failed on a timeout on 24 Nov at 17:29 and was not restarted.

## 3. Data on this machine

[`data/inventory.tsv`](data/inventory.tsv) lists all 85 entries of `~/research/data`. For each entry it gives:

- the size from one `du` run (GiB = 2^30 bytes, the "G" of `df`; hard links are counted once);
- the newest change;
- the records that name it;
- a group;
- any off-site copy;
- what it holds.

[`tools/inventory.py`](tools/inventory.py) regenerates it from [`data/notes.txt`](data/notes.txt) (the hand-written
columns). Measured 27 Nov 11:56: 656.2 GiB in `~/research/data`. The disk is 1,832 GiB, with 1,011 GiB free
(`df -B1G`).

Each folder is counted once, under its main role. Some folders hold more than that role: for example,
`n66-20261113` is 35.1 GiB, of which the H-N66R proofs (`vfy15/rows`) are 2.9 GiB.

| group | GiB | what | off-site copy |
|---|---|---|---|
| 302-lean | 264.0 | the compiled Lean proof of ES(8) ≤ 302 (the oleans of `closure3.tsv`) | the export manifests only (0.2 GiB) |
| 302-sat | 166.4 | kept SAT proofs and inputs of the 2,759 verdicts | none |
| 302-trees | 89.3 | the trees that regenerate the 302 chunk sources | 79.9 GiB in release `trees-302-20261126` |
| rows | 58.7 | proofs, CNFs and Lean builds of other RESULTS.md rows | the C2 proof `P8_1-9` only |
| keep-set | 38.2 | other items kept by owner policy | none |
| older | 26.6 | data of older records (13–23 Nov) | none |
| 310-data | 7.8 | the data that the ES(8) ≤ 310 re-check reads | none (Zenodo package not uploaded) |
| tool, admin, private, small | 5.4 | the project's Python, deletion manifests, audits, logs, notes | none |

**About 576 GiB exist only on this machine**: everything except the 80.0 GiB in `trees-302-20261126` (private
archive repository). The Mac may hold copies of some campaign data; that was not checked.

Where the kept SAT proofs are (`LEANLRAT20261125/data/results.jsonl` and the re-solve records):

| verdicts | proofs | where |
|---|---|---|
| H-N66C, 105 cubes | 105 | `n66-resolve-20261125/out` (120.0 GiB; the only copy) |
| H-N66R, 629 certificates | 628 | `n66-20261113/vfy15/rows`; `cert T 208` is a trimmed certificate, checked separately |
| H-ROWS block P, 812 rows | 812 | `fastbb-20261113/p2/proofs` (705) and `fastbb-20261113/killtools` (107) |
| H-ROWS blocks Q, U, A, 1,213 rows | 1,213 | `es308-20261114/cuts-*` |
| D1 (sixfold), 96 cubes | 96 | `resolve-queue-20261126/d1/out` (40.4 GiB; the only copy) |
| C4, C5, D2 | — | `resolve-sym-20261125/out` |
| C2, case `P8_1-9` | 1 | GitHub release `c2-p8-1-9-2026-11-25` (private archive repository) |

## 4. Freeing disk later (owner decisions; nothing is scheduled)

| tier | GiB | what | before deleting |
|---|---|---|---|
| 1 | 80.0 | tree originals already in `trees-302-20261126`: `bal186-20261119/zrow/{b69zs54,b67}`, `es308-20261114/{runs,inputs}`, `fv302-20261124/export/ctx`, `formalize-20261122/res-slices-fv/export` | the owner's OK; REVIEW.md §4 and CLEANUP20261126 say these originals stay, so both must be updated. A rebuild from scratch then starts with a download. `es308-20261114/cuts-*` (row proofs) stays. |
| 2 | ≤ 26.6, plus raw runs inside other folders | the `older` group | an off-site copy first; check each folder against the keep-set and the records in `cited_by`; the owner's OK |
| 3 | about 172 | the folders that hold the kept SAT proofs (table above) | the house rule: keep a proof until an independent check has re-run it. The 105 N66 verdicts have no second check. The 24 Nov policy also needs pushed receipts, an AI-model review (not a person) and the owner's OK. The N66 re-solve took 104.2 CPU-h (36.5 h). |
| 4 | 264.0 | the compiled 302 proof | any later check of the end theorem would first need a rebuild of at least 675 CPU-h (REVIEW.md §4) |

## 5. Owner decisions open

1. An off-site copy of the ~576 GiB, and where to put it:
   - Google Drive: needs rclone installed (third-party code) and the owner's own sign-in;
   - more GitHub releases: no install needed.
   Either way, upload jobs need an exception to "start no new jobs". A sensible order: proofs first (`n66-resolve`,
   `resolve-queue`, the other kept proofs), then the 310 data, then the compiled proof.
2. Local deletions, tier by tier (§4).
3. Stopping the three idle watchers (§2).
4. The Zenodo package of the 310 data: `zenodo-310-20261114/CHECK.md`, issue A (personal data in files).
5. Merging `origin/es-mac-2026-11-21` (not merged since 21 Nov).
6. Formalizing rows C2, C3, C5 and D11 (frozen since 26 Nov). C5 needs no new SAT runs; the others need re-solves.
7. The paper and any e-mails (owner only; outside this repository).

## 6. Changes on 27 Nov

- This page and its inventory.
- `experiments/omission-compact-checker-2026-11-05/MEMGUARD_STOPPED_esv-fv-{fcatz,fcatz2,bridgez2}.txt` were moved to
  `~/research/data/fv304-20261120/logs/` (SHA-256 unchanged). They had been untracked since 20 Nov and belong to that
  run's logs. `git status` now shows only `.claude/` and `AGENTS.md`, which are deliberately untracked.

## 7. Regenerate the inventory

```bash
cd archive/es7-2026-10-19/results/STATUS20261127
python3 -I tools/inventory.py > data/inventory.tsv   # about 10 s; group totals on stderr
```

The script stops if a folder of 100 MiB or more has no line in `data/notes.txt`, or if `notes.txt` names a folder
that is gone.
