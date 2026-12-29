# CLEANUP20261229: work folders deleted after their Google Drive copies were checked

29 Dec 2026, KST. **Both parts are deleted: part 1 freed 200.5 GB, part 2 259.4 GB (§6).** Every file with content has a copy in the author's private Google Drive, except 24 git pack
files of public Lean packages (0.6 GB), which can be fetched again. No file of this repository is deleted, and no result, label or
number in it changes. The author approved both parts; the folders with the older ES(8) results, which until then had to stay on the
machine, were approved separately and by group. Earlier the same day about 230 GB of duplicate build files and scratch folders were
deleted as well; no record here names them.

What changes for a reader: older records say of some files that they are "kept", "on disk" or "retained", and give absolute paths.
Where such a path lies in a folder of the table below, the file is now only in the Drive archive. The records themselves were not
edited, because their `SHA256SUMS` cover their text.

## 1. What was deleted

`data/folders.tsv` lists the folders with the deleted part, the number of files, the bytes, the Drive archive, and the records that
name the folder. In short:

- **Part 2, older ES(8) bounds:** the search trees and row proofs in `es308-20261114`, `bal186-20261119`, `fastbb-20261113` and
  `lo33-20261113`, the earlier steps in `n66-20261113`, and the work folders of the independent checks (`verify*`, `c6upper-*`).
- **Part 2, ES(8) ≤ 246:** 5,865 formula texts (106.3 GB) of the SAT verdicts. The proofs stay on the machine.
- **Part 1, Lean records of 1 December** and the proofs of row D11: `formalize-20261201`.
- **Part 2, Erdős 810:** `e810-linux-20261121` (the unfinished M(16) run, the 182-vertex step and its re-checks; STATUS20261121_1930)
  and `erdos810-20261106`.
- **Part 1, other:** intermediate output, second copies, old clones and build output.

The bytes in the table are file sizes. Files that share storage through hard links are counted once per name, so the sum (504 GB) is
larger than the space that became free.

## 2. Checks before the deletion

1. **Unchanged:** every file had the size and modification time of the list of 27 December, which holds the SHA-256 of every file.
   For part 2 every file was also hashed again on 29 December (258.6 GB, hard links once): all equal.
2. **On Drive:** the content of every file is in a named Drive archive by its SHA-256. About 7,700 files of old git clones (objects
   and metadata) are covered by the full git bundles instead. For the older ES(8) folders, `c6upper-*`, `verify*`,
   `erdos810-20261106` and `e810-linux-20261121` it is also under its own path in the archive of its own folder, or is a hard link
   to such a file.
3. **Archives intact:** on 29 December, size and MD5 of every part of these archives on Drive were equal to the list of 27 December.
4. **Read back:** all archives of the older ES(8) folders, of `e810-linux-20261121` and of the texts were downloaded in full between
   30 November and 27 December, and the SHA-256 of every member was compared. Single files stored without an archive were compared by MD5.
   On 29 December four of the archives (`verify-LO`, `verify-G`, `lo33`, `erdos810-20261106`) were downloaded and unpacked again: 8,122
   files, all equal.
5. **Texts of ES(8) ≤ 246:** on 29 December the printers printed all 5,865 texts again, once before the older ES(8) folders were
   deleted (12 min 18 s) and once after (11 min 49 s). Every one had the recorded SHA-256 and size both times. The texts were deleted
   after the second run.
6. **Not needed by other files:** no file was open, and no symbolic link that stays points to a deleted file.

Not done: the files of part 1 were not hashed again on 29 December, and not every archive was unpacked to disk as a test. Earlier
restore tests are in [CLEANUP20261130](../CLEANUP20261130/README.md) §2.

## 3. Proofs among the deleted files

- All 2,392 LRAT proofs of part 2 in the older ES(8) folders (`es308-20261114` 1,286, `fastbb-20261113` 812, `verify309-codex-20261113`
  281, `n66-20261113` 13) are on the lists of proofs that a second checker accepted
  ([LEANLRAT20261125](../LEANLRAT20261125/README.md) and `older-20261201` there).
- In `e810-linux-20261121` 6,834 of 8,833 are on these lists. The other 1,999 are tests, controls and re-check copies, and files of the
  M(16) run.
- The compact search trees behind ES(8) ≤ 302 are also in the author's private archive on GitHub (release `trees-302-20261126`,
  [CLEANUP20261126](../CLEANUP20261126/README.md), "Trees upload").
- The M(16) run was never finished and supports no stated result. The folder also held the only record that the proofs deleted from this
  run in November had been re-checked; it is now on Drive in two copies, both in the same account.

## 4. How to get a file back

`data/RESTORE.md` of [CLEANUP20261130](../CLEANUP20261130/README.md) explains how to unpack an archive. The texts of ES(8) ≤ 246 can
be printed again from the printers instead.

## 5. Files

| File | Content |
|---|---|
| `data/folders.tsv` | the table of §1 |
| `SHA256SUMS` | hashes of the files of this record |

The full lists (path, size and archive of every file; every symbolic link and empty file) are on Drive with the deletion scripts.
SHA-256 of the two file lists: `3c4390a693797a84fbc9a6dfa931d93a1d68f3360fd662fc700eac94ca01e365` (part 1, 373,693 files)
and `6698f80914181389845f59f5df4e86ecd759c85e145e289f698f7651430da70c` (part 2, 424,765 files).

## 6. Result of part 2

| Step (29 December, KST) | Files | Bytes in files | Free space on the disk |
|---|---:|---:|---|
| Older ES(8) folders, `verify*`, `c6upper-*`, Erdős 810 (16:01) | 418,900 | 191.5 GB | 754.3 → 907.4 GB |
| Texts of ES(8) ≤ 246 (16:14) | 5,865 | 106.3 GB | 907.4 → 1,013.7 GB |

- No file was skipped: all 424,765 files of the list are gone, with 129,316 symbolic links and empty files.
- **One interruption:** the first run stopped after 3,498 files at a write-protected folder of `es308-20261114`. The folder was unlocked
  and the run finished. Seven write-protected folders of the texts were unlocked before their deletion.
- **After the deletion:** all 5,917 proof files named in the proof list of ES(8) ≤ 246 are still on the machine. This looks at the paths;
  the proofs were not checked again.
- **Kept on purpose** (about 1 GB), because it was not clear that a finished record covers them: `es308-20261114/sat`,
  `n66-20261113/p2/b14h2`, `n66-20261113/p2/c14/zpart_r6*`, `bal186-20261119/zrow/leanz` and `leanzs`, and `erdos810-20261106/cadical`.
