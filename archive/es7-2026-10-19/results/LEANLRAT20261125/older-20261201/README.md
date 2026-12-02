# older-20261201: a second check of the kept LRAT proofs of November

1 Dec 2026, KST. Work directory `~/research/data/oldsecond-20261201` (the full result lines `second.jsonl`, SHA-256 `48014245…`). Not reviewed by anyone.

## 1. Result

Most LRAT proofs of November had been accepted by one cake_lpr run only. `lrats` (binary `79f0aa02…`, a streaming LRAT checker proved sound in Lean, [../stream](../stream/README.md)) was run on every kept
proof file that lies next to its formula (same file stem) in 12 work folders (`summary.tsv`):

| | proofs |
|---|---|
| files that look like LRAT proofs in these folders | 29,162 |
| with a formula beside them (checked here) | 12,899 |
| accepted | **12,765** |
| formula contains the empty clause (nothing to check) | 95 |
| other (`other.tsv`, every one explained) | 39 |

The 39 others (`other.tsv`): 23 mock formulas and proofs of a test of a supervisor script, 2 deliberate negative controls (cake_lpr rejected them too), 5 controls with a satisfiable formula (`SAT_CHECKED` in their
`result.json`), 5 satisfiable test instances (models verified in their folder), 2 files of runs that ended with SIGTERM, 1 file whose `.zst` is truncated (`ts7_m14`, known since November) and 1 proof in binary
format (next paragraph). The reasons were read from the logs beside the proofs. **No proof that a claim rests on was rejected**, except the truncated file: its cake_lpr line exists, the proof
itself can no longer be checked.

`c2_nolcup6_m15` (conjecture C2(6) at 15 points) is kept as binary LRAT, which `lrats` does not read. `bin2text.cpp` (untrusted) converts the kept stream (hash equal to the recorded one); cake_lpr `c14ff498`
accepted the text (exact line) and so did `lrats` (`c2six_run.log`).

The 95 formulas with an empty clause: 87 in `delta-recert-20261119` (small sizes of DELTA2N20261113), 4 and 3 in the `conjts` folders, 1 `ts7_m7`. One of them was read (`a4_n5_m4_strong`): the clause of a candidate set Δ
is the disjunction of its possible obstructions (DELTA2N20261113 README), and at these sizes some Δ has none, so the disjunction is empty. The other 94 were not read: open item.

**Second batch** (`second_old3.py`, `summary2.tsv`, work directory `~/research/data/oldsecond2-20261201`, `second.jsonl` `f6327d2b…`): for proofs without a formula beside them, the formula with the same file stem elsewhere in
the same work folder (exactly one such file): 13,483 more, **13,457 accepted**, 23 formulas with an empty clause, 3 others (`other2.tsv`: unfinished runs). The pairing is by file name; `accepted2.tsv.zst` lists which
formula (SHA-256) each proof refutes.

## 2. What this means

A second acceptance (E2) for these proofs, not a new claim and no change of any label: cake_lpr's line stays the certificate (es-research §2). `lrats` checks unit-propagation steps only and reads the formula with
`EncB.parseDimacs`, which refuses comment lines and extra blanks in the header; such lines were dropped or normalised (`checked_formula_sha256_if_different` in `accepted.tsv.zst`).

## 3. Not covered

- 2,781 proof files for which no formula was found by name (2,000 in `e810-linux-20261121`, 597 in `satopen-20261113`, 143 in `roadmap-20261115`, 41 elsewhere; several of these formulas are built from a base and units): not checked here.
- Whether the formulas say what their records claim (the encoders) was not looked at.

## 4. Files

`summary.tsv` (per folder), `other.tsv` (the 39), `accepted.tsv.zst` (path, SHA-256 of formula and proof), `second_old.py` (first 883 lines; stopped by the memory guard) and `second_old2.py` (the rest, with a memory
budget), `second_old3.py`, `summary2.tsv`, `other2.tsv`, `accepted2.tsv.zst` (second batch), `tools.sha256`, `tools2.sha256`, `tools3.sha256`, `bin2text.cpp`, `c2six_run.sh`, `c2six_run.log`, `SHA256SUMS`.
