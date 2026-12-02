# CLEANUP20261130: verified folders copied to the owner's Google Drive; list of folders to delete

30 Nov 2026, KST (tables: state of 2 Dec, about 15:35). Work directory `~/research/data/drive-archive-20261130`. **On 2 Dec the three folders of §4 were deleted**
with the owner's approval, after the guard of §5 had checked each of them again (§6). Later that day, also with the owner's approval, three scratch
folders of the restore tests and of a review run were deleted after every file in them had been found on Drive or copied there (end of §6). No other
folder was deleted.

Owner, 30 Nov: "can you archive in my google drive whichever ones that has been verified on this pc?", "or important ones* and
delete things that has been deleted to google drive i guess", "upload verified/important thing first then clean up this pc then
lets decide?". An AI model (not a person) reviewed the plan and the tools, and the owner asked for agents to verify: four AI
reviewers read the checker, the half-turn and threefold encoders and the cleanup; their reports are kept in the work directory
`review-20261130`. The streaming-checker record of the same day is `LEANLRAT20261125/stream`.

## 1. What is on Drive

144 folders, 561,744,788,454 bytes of archive, in the owner's private Drive (`gdrive:erdos-szekeres-archive`, scope
`drive.file`). `data/folders.tsv` has one line per folder: parts, archive bytes, entries of the manifest, SHA-256 of the
manifest, audit and read-back result, upload time, and `deleted` for the folders of §4 (`proposed` until 2 Dec). `parts/NAME.tsv` lists every part
with SHA-256, MD5 and upload time. The manifests of the proposed folders are in `manifests/` (SHA-256 of every file); those of
the other folders are on Drive (`_manifests/`) and in the work directory (their SHA-256 is in `data/folders.tsv`). Besides these
folders, `_bundles` on Drive holds the repository commits made after the bundle of `env-20261201` (`c397989e9`) as incremental git
bundles (plain files, with `README.txt` and `SHA256SUMS`). It was first named `bundle-20261202` and was renamed on 2 Dec, because
`restore_env.sh` and step 1 of `RESTORE.md` take the newest `bundle-*` folder for an archived folder with a full bundle.

Format and tools (`tools/`): `tar --sort=name --format=posix | zstd -3 | parts of 2 GiB`. `archive_one.py` writes a part,
takes SHA-256 and MD5, uploads it, compares Drive's MD5 and size, and computes the SHA-256 of every file **from the tar stream**;
this list must equal the SHA-256 of the files on disk, computed afterwards. `RESTORE.md` (on Drive, `data/RESTORE.md` here)
explains how to restore without this computer; the first, unfixed `archive_one.py` could report success after a lost upload
worker (found by the cleanup reviewer, fixed at about 20:05). `n66-resolve-20261125` and `resolve-sym-20261125` were uploaded with the
old version and were then checked by the audit and the read-back of §2.

## 2. Evidence that the copies are complete

1. **Audit** (`audit.py`, `data/audit.jsonl`): for every folder with `OK` in the column `audit` of `data/folders.tsv` (the others had just
   been uploaded) the list of parts is consecutive; Drive holds exactly these
   parts (names, sizes, MD5); the names on disk equal the manifest; the manifest from the stream equals the manifest of the
   disk; no local part is left over.
2. **Restore** (`restore_test.sh`, `data/restore.jsonl`): folder `fastbb-20261113` (6 parts, 29,090 files) was downloaded from
   Drive with rclone, every part checked against the part list on Drive, unpacked with zstd and tar, every file checked against
   the manifest on Drive, names equal; `diff -rq` against the folder on disk found no difference.
3. **Read-back** (`stream_check.py`, `data/readback.jsonl`): **every** folder was downloaded part by part and decompressed, and the SHA-256 of every member was compared with the manifest on Drive: no difference. For the
   proposed folders the result lines are required by the delete guard.
4. **Functional restore test** (1 Dec, `restore_env.sh`, `restore_functional.sh`, logs in `data/restore-test/`): the environment (`env-20261201` with the repository bundle and checkers, the Lean toolchain, cake_lpr, the
   Mathlib packages) and the newest `_sources` copy were downloaded from Drive into a new folder, every hash equal; with the original repository, toolchain, checkers and work folders hidden (bubblewrap) the records
   CATALANLEAN20261201 (24 modules) and ROWC7LEAN20261201 (192 modules) were rebuilt: all compiled modules have the recorded SHA-256, controls as expected; `formalize-20261122__fourfold` was restored and the restored
   cake_lpr accepted the restored proof of row C5. `RESTORE.md` (version 2) describes the steps.
5. **Restore test of row D11** (2 Dec, `restore_env.sh` and `restore_d11.sh` into a new folder, logs in `data/restore-test-20261202/`): the environment and the newest `_sources` copy (`20261202-1221`) again
   with every hash equal; with the original folders hidden, OCT9LEAN20261201 rebuilt (43 modules, 0 differences, controls 6 of 6), the executable `oct9` built from the restored sources with the restored
   toolchain has the recorded SHA-256 (`961ff1f2…`); `formalize-20261201__d11lean` restored (10 parts, 1,006 files equal); for the cube `w1_12_r12` the restored executable printed the text with the ledger's
   SHA-256 and the restored cake_lpr accepted the restored proof (`s VERIFIED UNSAT`).

## 3. Second checks behind the proposed folders

The proofs of `n66-resolve`, `resolve-queue` and `resolve-sym` were accepted by cake_lpr when they were made (records N66N20261113,
C6UPPER, RECERT20261125) and on 30 Nov by a second checker proved sound in Lean: 105 of 105, 96 of 96 and 3 of 3, formula and
proof hashes equal to the recorded ones (`LEANLRAT20261125/stream`; `tools/join.py` there compares the lines with the pushed
receipts).

## 4. Deleted on 2 December (proposed here, approved by the owner)

| folder | GiB on disk | contents | accepted by | what is lost locally if it is deleted |
|---|---|---|---|---|
| `n66-resolve-20261125` | 120.00 | 105 LRAT proofs of the N66 level-15 cubes (zstd), with their logs and run table | cake_lpr 105/105 (26 Nov) and `lrats` 105/105 (30 Nov) | the only local copy of the proofs. Re-solve: 36.5 h CaDiCaL + 4.9 h cake_lpr single-thread. The formulas are in `n66-20261113` (kept) |
| `resolve-queue-20261126` | 40.36 | 96 LRAT proofs of row D1 (zstd), run tables | cake_lpr 96/96 (26 Nov) and `lrats` 96/96 (30 Nov) | the only local copy of the proofs. Re-solve: 17.1 h + 1.2 h, byte-identical on record. The formulas are in `c6upper-replay-20261106` and `c6upper-noty12-20261106` (kept) |
| `resolve-sym-20261125` | 1.78 | 3 LRAT proofs of C4, C5 and D2, their regenerated CNFs, logs | cake_lpr 3/3 (25 Nov) and `lrats` 3/3 (30 Nov) | the only local copy of the proofs. Re-solve: about 11 min CaDiCaL + 2 min cake_lpr |

Not proposed now: the other folders of `data/folders.tsv`. Some are read by builds or by a running campaign (`fv302-20261124`,
`fv304-20261120`, `formalize-20261122/*`, `lo33-20261113`, `es8-b64-pilot-20261105`, ...), some are the only local source of the
regeneration of 302 (`es308-20261114`, `bal186-20261119`), and for some proofs there is only one cake_lpr acceptance (list in the
work directory, `review-20261130/cleanup/cleanup_table.tsv`). Folders with the same privacy question as the Zenodo package
(`es8-b64-pilot-20261105`, `zenodo-310-20261114`, `session-scratch-20261113`, `cleanup-20261123`) were not uploaded; that is an owner
decision.

## 5. Deletion procedure

`tools/guarded_delete.py FOLDER [--execute]` refuses unless all of these hold: the folder is a line of `approved.txt` (written
only after the owner named it); its manifest is the one pushed in this record and `origin/main` is the remote `main`; Drive holds
exactly the recorded parts; `readback.jsonl` has a `READ BACK OK` line with these counts; no symbolic link outside leads into
it; names, link targets and the SHA-256 of every file on disk equal the manifest **now**; no process uses the folder. It then
checks size and mtime of every file again before removing the first one. `--selftest` covers the refusals and the deletion on a
throw-away folder. Without `--execute` it only reports.

## 6. Deletions

On 2 Dec 2026 the owner was asked "Delete the three proof folders? These are n66-resolve-20261125, resolve-queue-20261126 and
resolve-sym-20261125 (162 GiB). Drive would then hold the only copies." and answered "commit and push? and if they are uploaded to
google drive then delete" (`data/approved.txt`). After the records were pushed (`32b681e45`), `guarded_delete.py` passed all its
checks for each folder in report mode and again, folder by folder, before deleting it (`data/delete.log`). An AI model (not a person)
was consulted before the deletion.

| folder | names | bytes of files | deleted at (KST) |
|---|---|---|---|
| `resolve-sym-20261125` | 32 | 1,910,212,377 | 2026-12-02 14:48:42 |
| `resolve-queue-20261126` | 395 | 43,337,814,941 | 2026-12-02 14:49:53 |
| `n66-resolve-20261125` | 429 | 128,849,046,568 | 2026-12-02 14:52:33 |

174,097,073,886 bytes in all. Since then these proofs exist only on Drive; `data/RESTORE.md` explains how to restore them. The records that
pointed at the local folders (N66N20261113/receipts/resolve-20261126, C6UPPER/receipts/resolve-20261126, RECERT20261125) carry a note
of 2 Dec.

**Scratch folders, 2 Dec.** The owner then asked about three folders that were not on the list of §1: "can we do 1? but the thing is
that are they uploaded to our gdrive tho" (item 1 of a list of next steps was removing them), and later "ok now can we delete them or
no?". They were `restore-test-20261201` and `restore-test-20261202` (the folders of the restore tests of §2, items 4 and 5) and
`review-20261201` (logs and a partial build of a review run that was started on 1 Dec without the owner's OK and stopped after about
three minutes; it reported nothing). They had no manifest, so the guard of §5 could not be used. Instead `tools/leftover_check.py`
hashed every regular file in them (211,963) and looked for its SHA-256 among the files known to be on Drive: the manifests and part
lists of all archived folders, the `_sources` lists, and the git blobs of the pushed history, which the repository bundles on Drive
hold. 211,375 files (73,483,894,331 bytes) were found (`data/leftover_check.out`). The other 588 files (1,741,535,936 bytes: 1.72 GB
from the `.git` folders of the two clones, which were made from the repository bundle on Drive; the rest logs and build outputs) were
copied into a new folder `leftovers-20261202`, together with their list `leftover_not_on_drive.tsv` (588 lines with SHA-256; its own
SHA-256 is `dd62cce7dc0d88ee…`), and archived like every other folder (`tools/queue10.sh`; audit OK, `READ BACK OK` with 592 of 592
members; its line in `data/folders.tsv`). Then the three folders were removed with `rm -rf` (about 15:34; 75,225,448,020 bytes by
`du --apparent-size`; last line of `data/delete.log`). An AI model (not a person) was consulted before this deletion too.

## 7. Incident: power loss on 1 Dec

At 01:09:57 on 1 Dec the PC switched off during the uploads (cause unknown: the system log stops without a shutdown, the machine
was about 99 % idle). Nothing on Drive was lost. One line of `summary.jsonl` had become NUL bytes; they were cut, and the folder it
named (`verify309-codex-20261113`) was run again: its part was already on Drive and equal. `recheck-cake-20261105`, in flight, was
uploaded from the start. `archive_one.py` now flushes its log lines to disk (`fsync`); the copy in `tools/` is this version. The
manifests and part lists on Drive were then compared with the local ones for every folder: those of
`experiments/omission-compact-checker-2026-11-05/build` were missing on Drive (its upload did not go through `run_archive.sh`) and were
added; that folder passes the audit (`BASE=` the repository).

## 8. Not checked

- The Drive copy is one copy at one provider; nothing checks the data again after today. If Drive is unavailable, the deleted
  proofs must be re-solved (n66-resolve 36.5 h CaDiCaL + 4.9 h cake_lpr, resolve-queue 17.1 h + 1.2 h, from the recorded runs).
- `drive.file` sees only files that this OAuth client created; the sign-in of a test-mode app ends after seven days
  (Google's documentation) and then needs `rclone config reconnect gdrive:`.
- The restore tests ran on this computer; another computer, another operating system and the 302 chain (hundreds of CPU-hours) were not tested.
- Added on 1 and 2 Dec after the list of §1 of the first version: the environment folders; all of `formalize-20261201` (on 1 Dec `d11`, the 68 proofs of row D11 solved again, and `d11second`; on 2 Dec the
  other subfolders, among them `d11lean` with the 38 proofs of OCT9LEAN20261201, and `top` with the notes `PLAN.md` and `resume.sh`); `oldsecond-20261201`; `oldsecond2-20261201`;
  on 2 Dec at 15:31 `leftovers-20261202` (§6).
- The check before the scratch folders were deleted compared hashes with the lists recorded at upload and read-back; it did not download
  anything again, it matched contents only (not paths), and it skipped symbolic links.
- No person has reviewed the tools or the checker.
