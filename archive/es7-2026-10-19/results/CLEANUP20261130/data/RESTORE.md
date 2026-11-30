# How to restore a folder from this archive (written 30 Nov 2026)

Each folder of `~/research/data` is stored as `NAME/NAME.tar.zst.0000`, `.0001`, ...: one tar stream (sorted names, hard links and
symbolic links kept), compressed with `zstd -3`, cut into parts of 2 GiB. `formalize-20261122/x` is stored as `formalize-20261122__x`.
`_manifests/NAME.jsonl` lists the parts (SHA-256, MD5, bytes). `_manifests/NAME.stream.sha256` lists every file of the folder with
its SHA-256 (`HARDLINK target  name` and `SYMLINK target  name` for links). `_sources/` holds the small Lean sources and records.

## Without this computer (browser only)

1. In Google Drive open the folder `NAME`, download every part (a part is at most 2 GiB) and `_manifests/NAME.*`.
2. Check each part: `sha256sum NAME.tar.zst.*` must equal the `sha256` fields of `NAME.jsonl`.
3. Unpack in order: `cat NAME.tar.zst.* | zstd -d | tar -xf -` (the shell sorts the part names; the numbers have four digits).
4. Check every file: `grep -E '^[0-9a-f]{64}  ' NAME.stream.sha256 | sha256sum -c --quiet`.

Only `sha256sum`, `zstd` and `tar` are needed. The stored files use symbolic links with absolute paths below the original
`~/research/data`, so unpack a set that is linked together to the same paths as before.

## With rclone on the original computer

`tools/restore_test.sh FOLDER` (Drive to a new folder `restore/FOLDER.full`, all checks above plus a comparison with the folder on
disk) and `tools/stream_check.py FOLDER` (reads the whole archive back, hashes every member, writes nothing but temporary parts).

The sign-in `gdrive:` uses the owner's own Google OAuth client with the scope `drive.file`: rclone sees only the files that this
client created. A new client (for example on another computer) does not see them; use the browser, or a remote with the full
`drive` scope. Files uploaded by the first, shared rclone client earlier on 30 Nov are not visible to the own client either.

Google ends the sign-in of a test-mode app seven days after it was given (Google's documentation, "OAuth consent screen,
Testing", read on 30 Nov 2026). If rclone then reports an authorisation error, run `rclone config reconnect gdrive:` and sign in
again with the same client.

## Sets to restore together

- `n66-resolve-20261125` (the 105 proofs) with the formulas `n66-20261113/p2/c15/*/it1/trim.cnf`
- `resolve-queue-20261126` (the 96 D1 proofs) with `c6upper-replay-20261106` and `c6upper-noty12-20261106` (the formulas)
- `delta-recert-20261119` with `delta2-20261113` (its formulas are symbolic links into the second)
- `verify-E2-20261113` with `etv7sat-20261113/run/lad_ns37_N37.cnf`
- `es308-20261114`: the trees `runs/b35s20/bb` and `bb-s1` share hard links and are in one archive
- the compiled ES(8) <= 302 proof: `fv302-20261124`, `fv304-20261120`, `formalize-20261122__res-slices-fv`, the other
  `formalize-20261122__*` folders and `experiments__omission-compact-checker-2026-11-05__build` (repository build files)
