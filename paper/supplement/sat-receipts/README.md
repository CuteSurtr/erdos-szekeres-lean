# SAT receipts and cube printer checks for ES(8)

The receipt table binds all **5,185 ledger rows** to a cake_lpr success and a second-checker success. The rows identify **5,178 distinct CNF/LRAT pairs**. Eight N66 leaves share one pair. The native Lean printers reproduced the certified DIMACS byte count and SHA-256 for **all 97 N66 and 416 L13 descriptors** in the external archive, which is held by the author.

| Ledger family | Verdict rows | Second checker | Cube descriptors in the external archive |
|---|---:|---|---:|
| N66 cube | 105 | lrats | 97 |
| N66 row | 629 | leanlrat for 628, leanlrat2 for template 208 | — |
| N857 cube (L13) | 416 | lrats | 416 |
| N857 row (L13) | 4,035 | LratS | — |

## Files

The nine public files occupy **3,572,985 bytes** uncompressed. TSV counts exclude the header. All SHA-256 values for formulas and proofs refer to their uncompressed bytes.

| File | Bytes | Contents |
|---|---:|---|
| `receipts.tsv` | 2,112,309 | 5,185 ordered records with both input digests, both checker results, UTC dates, second-checker binary digests and receipt sources |
| `second-line-details.tsv` | 504,958 | 5,185 records in the same order with the original second-checker line digest and any byte and step counts |
| `shared-n66-17dec.txt` | 1,625 | The dated batch transcript, including one line per shared leaf |
| `verdicts.corrected.tsv` | 833,194 | 5,185 ledger rows with the eight N66 dates corrected |
| `verdicts.diff` | 6,886 | Unified diff from the original public ledger, changing eight date cells |
| `printer-checks.tsv` | 87,551 | 513 live printer results with leaf index, descriptor digest, output byte count, output digest and match flag |
| `verify_deposit.py` | 13,828 | Python 3 standard-library verifier and optional printer replay |
| `VERIFY_LOG.txt` | 5,404 | Receipt, archive, printer and publication checks |
| `README.md` | 7,230 | This guide |

## What the receipts record

The export follows the order and identifiers in `experiments/l13-formal-2026-12-17/evidence/verdicts.tsv`. Each join checked the leaf or row identity and both input hashes. All 5,185 cake_lpr lines read exactly `s VERIFIED UNSAT`. The recorded cake_lpr binary SHA-256 is `c14ff49853e890436d6a2fbf66a85b9492dad1dcd2d76254f16a89f2236c8a54`.

For 50 N66 cubes, all 629 N66 rows and all 416 L13 cubes, the primary timestamp is the completion time of the receipt covering the checks. Another 47 N66 cubes have a dedicated cake_lpr stage timestamp. Each of the 4,035 L13 rows has its own primary and second completion timestamps. Its second receipt also records the digest of the corresponding primary receipt. The eight shared leaves have a primary UTC date and a dated batch reference. All primary dates are 17 December 2026 UTC.

For the 105 N66 cubes, the second results come from the 30 November LratS check. For the 629 N66 rows, the archive records the date of the run, 25 November, with day precision. The public archive `archive/es7-2026-10-19/results/LEANLRAT20261125` contains the cube records in `stream/data/second.jsonl` and the ordinary row results in `data/results.jsonl`. For trimmed template 208, `data/special_t208.json` binds the hashes and `test/v2_controls.out` supplies the successful leanlrat2 line. The L13 second results were recorded on 17 December. The labels `lrats` and `LratS` preserve the source spellings and denote the same binary.

The 629 leanlrat and leanlrat2 results preserve the entire original line. Each of the 4,556 streaming lines contains a machine filename between its verdict and the suffix `bytes N steps S`. For these rows, `second_result` preserves the exact verdict through `TextUnsat)`. The companion table preserves the two numeric fields and SHA-256 of the **complete original line**, including the filename and excluding its newline. Given the original filename, the hashed UTF-8 text can be reconstructed as `<second_result> <filename> bytes <N> steps <S>`, using one space at each separator.

### Shared N66 CNF

Transcript lines 3–10 identify all eight leaves. Its header time `2026-12-18T01:49:35+09:00` is **2026-12-17T16:49:35Z**. Each leaf line records the 112-byte CNF, the 68-byte LRAT, their digest prefixes, the exact cake_lpr line and the first 40 characters of the LratS line. The full CNF SHA-256 is `93548e48070ecd84d62a45419e5b1d6fff7dd55d8fd5913197da7ddf0954f25d`. The full LRAT SHA-256 is `4abc909157f4739095282820c516d755a3dcb0c20c8c7f61880ee934a2894e54`. Both were checked against the files for each leaf.

Each shared receipt cites its transcript line in `source`. Its `second_checked_utc` refers to the separately recorded 30 November check, which supplies a complete LratS line for the same pair. The corrected ledger changes just the eight `checked_utc` values from `2026-12-23` to `2026-12-17`. The eight indexed text descriptors for these leaves are already in the public N66 level-15 descriptor directory.

## External descriptor archive

| External file | Bytes | Contents |
|---|---:|---|
| `descriptors.tar.zst` | 75,994,684 | 513 regular files in a zstd-compressed tar |
| `descriptors.members.tsv` | 106,570 | 513 entries giving family, ID, zero-based index, member name, descriptor length and SHA-256, and certified CNF length and SHA-256 |
| `SHA256SUMS` | 176 | Checksums of the archive and manifest |

Archive SHA-256 is `a14ca89adbbf9610277f4da01f759528973b6a930882b9227cc51894451dac52`. Manifest SHA-256 is `87e155bc825391a121606845aacf783e9c205790510f927e5bf97ae6b25e385d`.

The 97 text files under `descriptors/n66-level15/<index>.txt` occupy 371,041,951 bytes. The 416 binary sequences under `descriptors/l13/<id>.bin` occupy 537,414,858 bytes. The 513 member payloads total **908,456,809 bytes**. Packing preserved every leaf's input, including L13 leaves with identical descriptor bytes. Each member was unpacked, measured and hashed against its recorded descriptor digest. The printers then read those unpacked members. N66 produced 1,860,487,559 matching DIMACS bytes and L13 produced 25,890,526,055.

## Verification

From the public deposit directory, use Python 3.8 or newer. The first command uses the corrected ledger. The second checks against a separate copy of the published ledger. It accepts both the original edition and the eight-date correction.

```sh
python3 verify_deposit.py
python3 verify_deposit.py --ledger verdicts.tsv
```

To reproduce the printer checks, make the three external files and the two native executables available in the current directory. The public Lean entry points are `N66R15Enc/Main.lean` and `L13/Print.lean`. The verifier calls `n66r15print trim INDEX DESCRIPTOR` or `n857print 13 cube INDEX DESCRIPTOR` and hashes stdout through EOF. It checks the descriptor bytes, printer exit status, DIMACS length and both the manifest and ledger digests. Pass one printer to run one family. Add `--id LEAF_ID` to select a leaf.

```sh
sha256sum -c SHA256SUMS
tar --zstd -xf descriptors.tar.zst
python3 verify_deposit.py --members descriptors.members.tsv --descriptor-root . \
  --n66-printer ./n66r15print --l13-printer ./n857print
```

Receipt verification checks the recorded evidence. Replaying an LRAT proof requires the CNF and LRAT files identified by that row's two hashes.
