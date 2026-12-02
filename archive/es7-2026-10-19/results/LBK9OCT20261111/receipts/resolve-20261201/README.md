# resolve-20261201: the 68 cube proofs of Theorems 1–4 solved again with the proofs kept (1 Dec 2026)

The 68 cube proofs of this record were deleted on 25 Nov after two cake_lpr acceptances each (`../k9lb_recheck_20261124.tsv`); from then on row D11 rested on recorded verdicts. The owner asked on 1 Dec to
formalize and verify everything. `run.py` (work directory `~/research/data/formalize-20261201/d11`) built each formula again from the kept base and unit file, required its recorded SHA-256, and ran CaDiCaL 2.1.3
`--lrat` and cake_lpr `c14ff498` (heap 11,000 MB, as on 24 Nov); a verdict counts only on the exact line. Every proof is kept as zstd and was read back and hashed.

**Result** (`joins.txt`, from `joins.py`: 68 cubes, 0 problems):

- **Verdicts:** all 68 cake_lpr outputs have the exact line `s VERIFIED UNSAT` (1 Dec 01:50–04:51 KST; CaDiCaL 11.2 h, cake_lpr 1.1 h in total; one line per cube in `results.jsonl`).
- **Formulas:** every SHA-256 equals the recorded one.
- **Proofs:** the new proofs are **byte-identical to the deleted ones**, 68 of 68 raw LRAT SHA-256 equal to the recorded hash (83.8 GB raw, 21.4 GB zstd in the work directory's `out/`, not in git).
- **Second check** (`second.py`, `second.jsonl`): `lrats` (`79f0aa02…`, a streaming LRAT checker proved sound in Lean, [LEANLRAT20261125/stream](../../../LEANLRAT20261125/stream/README.md)) accepted 68 of 68. The
  formulas have up to 29.8 million clauses, so `sub.cpp` (untrusted) first restricts each proof to the steps that the empty clause needs and the formula to the clauses these steps use; `second.py` then
  compares every clause of the restricted formula with the clause of the same number in the formula itself, so an accepted refutation of the restricted formula refutes the recorded one.

**Label.** The cube verdicts are CERTIFIED again (formula and proof hashes recorded, proofs kept, accepted by cake_lpr). Unchanged: the soundness arguments of the encoding are written, not refereed, not
reviewed by anyone else and not Lean-checked; the statement stays partial (monotone runs of layer phases only).

**Runs** (`run.log`, `results.jsonl`): one cube as a pilot (01:50:18), then 6 workers from 01:50:37 (27 cubes; stopped by hand at 02:37:30, the unit's peak was 36 GB) and 4 workers from 02:37:33 to 04:50:55 (40
cubes); cubes in progress at the stop were solved again. Every line of `results.jsonl` is one accepted cube.

**Files:** `run.py` (re-solve), `results.jsonl`, `run.log`, `tools.sha256` (its tools); `second.py`, `sub.cpp`, `second.jsonl`, `second_run.log`, `second_tools.sha256` (second check); `joins.py`, `joins.txt` (comparison
with `../k9lb_recheck_20261124.tsv`; reads only files of this repository).

**Not done:** no review; no Lean encoder.
