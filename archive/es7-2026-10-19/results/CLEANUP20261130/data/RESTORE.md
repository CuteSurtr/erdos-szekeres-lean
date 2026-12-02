# How to restore from this archive (30 Nov 2026; rewritten and tested 1 Dec 2026)

Each folder is stored as `NAME/NAME.tar.zst.0000`, `.0001`, ...: one tar stream (sorted names, hard links and symbolic links kept), compressed with `zstd -3`, cut into parts of 2 GiB.
`formalize-20261122/x` is stored as `formalize-20261122__x`. `_manifests/NAME.jsonl` lists the parts (SHA-256, MD5, bytes). `_manifests/NAME.stream.sha256` lists every file of the folder with its SHA-256
(`HARDLINK target  name` and `SYMLINK target  name` for links). `_sources/TIME/` holds the uncommitted repository state (a patch, the untracked records, the commit it belongs to). `_tools/` holds the scripts.

## 1. One folder, without this computer (browser only)

1. In Google Drive open the folder `NAME`, download every part (at most 2 GiB each) and `_manifests/NAME.*`.
2. Check each part: `sha256sum NAME.tar.zst.*` must equal the `sha256` fields of `NAME.jsonl`.
3. Unpack in order: `cat NAME.tar.zst.* | zstd -d | tar -xf -` (the shell sorts the part names; the numbers have four digits).
4. Check every file: `grep -E '^[0-9a-f]{64}  ' NAME.stream.sha256 | sha256sum -c --quiet`.

Only `sha256sum`, `zstd` and `tar` are needed. Some stored files use symbolic links with absolute paths below the original `~/research/data`, so unpack a set that is linked together to the same paths as before.

## 2. The whole working environment on a blank Linux machine (x86-64)

Needed from the system: `bash`, `python3`, `git`, `zstd`, `tar`, GNU `time` (`/usr/bin/time`), `sha256sum`; for new solver runs also `g++` (versions used here: `env-20261201/versions.txt`).

1. Download `env-20261201`, `leanprover--lean4---v4.24.0`, `cake_lpr`, `packages`, the newest `bundle-*` folder if there is one, and the newest `_sources/TIME` (as in §1). With rclone,
   `_tools/restore_env.sh NEW_FOLDER` does steps 1 to 4 and compares every hash with Drive.
2. `env-20261201/bin` has cake_lpr, cadical, leanlrat, lrat_trim, lrat_renum, zstd and rclone (hashes in `bin.sha256`); the checker `lrats` is in the folder `formalize-20261122__lratstream` (`bin/lrats`). Original places: the toolchain lies in `~/.elan/toolchains/`, `cake_lpr` in
   `~/research/sat/tools/`, `packages` (Mathlib and its dependencies, compiled) in `REPOSITORY/.lake/`.
3. Repository: `git clone --branch main env-20261201/repo-20261201.bundle repo` (or the newest bundle).
   Commits made after `c397989e9` (the commit of that bundle) are in `_bundles/` as incremental bundles; its `README.txt` says how to
   `git fetch` them into `repo`. If you do, skip the patch of step 4 (it belongs to `c397989e9`; every file it changes was committed
   afterwards) and take only `.claude` and `AGENTS.md` from the untracked tar:
   `zstd -dc TIME/repo-untracked.tar.zst | tar -xf - .claude AGENTS.md`; every other file in it was committed later, some in a newer
   version. (`bundle-*` folders are archived like the others and hold a full bundle.)
4. Overlay: in `repo`, `git apply --index TIME/repo-diff.patch` and `zstd -dc TIME/repo-untracked.tar.zst | tar -xf -`; `TIME/git-head.txt` names the commit it belongs to.
5. Link or move `packages` to `repo/.lake/packages`. Rebuild a record with the commands of its README; `build.py` takes `--repo`, `--mathlib` and `--toolchain`.

**Tested on 1 Dec 2026** (`_tools/restore_env.sh`, `_tools/restore_functional.sh`; logs `restore-test-20261201`): everything above was downloaded from Drive into a new folder and every hash was equal. With the original
repository, toolchain, checkers and work folders hidden (bubblewrap), the records CATALANLEAN20261201 (24 modules) and ROWC7LEAN20261201 (192 modules, the whole chain of Theorem A) were rebuilt: every compiled module
has the recorded SHA-256, the controls are as expected (4 of 4 and 4 of 4). The folder `formalize-20261122__fourfold` was restored and the restored cake_lpr accepted the restored proof of row C5.
Not tested: another computer; another operating system; the folders that are linked together (§4); the 302 chain (hundreds of CPU-hours).

## 3. The sign-in (rclone)

`gdrive:` uses the owner's own Google OAuth client with the scope `drive.file`: rclone sees only the files that this client created. On another computer either use the browser (§1), or install rclone
(`env-20261201/bin/rclone`), run `rclone config` in a terminal, choose Google Drive, enter the **same** client id and secret (Google Cloud console, the owner's project) and the scope `drive.file`, and sign in. A different
client does not see the files; a remote with the full `drive` scope does. Files uploaded by the first, shared rclone client earlier on 30 Nov are not visible to the own client.

Google ends the sign-in of a test-mode app seven days after it was given (Google's documentation, "OAuth consent screen, Testing", read on 30 Nov 2026). If rclone then reports an authorisation error, run
`rclone config reconnect gdrive:` and sign in again with the same client.

Scripts: `_tools/stream_check.py FOLDER` reads a whole archive back and hashes every member (done for every folder, `readback.jsonl`); `_tools/restore_test.sh FOLDER` restores one folder and compares it with the disk.

## 4. Sets to restore together

- `n66-resolve-20261125` (the 105 proofs) with the formulas `n66-20261113/p2/c15/*/it1/trim.cnf`
- `resolve-queue-20261126` (the 96 D1 proofs) with `c6upper-replay-20261106` and `c6upper-noty12-20261106` (the formulas)
- `formalize-20261201__d11` (the 68 D11 proofs) with `lb-k9oct-20261111` (the base formulas and unit files)
- `delta-recert-20261119` with `delta2-20261113` (its formulas are symbolic links into the second)
- `verify-E2-20261113` with `etv7sat-20261113/run/lad_ns37_N37.cnf`
- `es308-20261114`: the trees `runs/b35s20/bb` and `bb-s1` share hard links and are in one archive
- the compiled ES(8) <= 302 proof: `fv302-20261124`, `fv304-20261120`, `formalize-20261122__res-slices-fv`, the other
  `formalize-20261122__*` folders and `experiments__omission-compact-checker-2026-11-05__build` (repository build files)

Not in the archive (owner decision open): `es8-b64-pilot-20261105`, `zenodo-310-20261114` (the search data of ES(8) <= 310), `cleanup-20261123`, `session-scratch-20261113`.
