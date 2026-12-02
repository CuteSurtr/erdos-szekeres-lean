# PLAN (pre-registered, 30 Nov 2026 17:15 KST): threefold row (RESULTS C2) with the Lean-defined angular encoder

Owner's words and reading: as in ../halfturn/PLAN.md. NEW encoder and NEW campaign (not a re-solve of the 116,883 pieces).

## Statement
`Tri.Geo.symThreefold33_of_texts : Tri.TextsOk d → SymReduction.Threefold33` (GeoTri/SymLink.lean), standard axioms only.
`TextsOk 1`: the top cover and the 386 jobs `triJobs 1` (6 second-layer covers, 150 two-layer nodes, 5 third-layer covers and
225 three-layer nodes below the nested-triangle nodes), printed by `bin/tri33` (SHA-256 dd716edf…).
Fivefold: `Tri.Geo.fivefold35_of_text` with the single text of `bin/five35` (SHA-256 77fec2c1…).
Theorem A: `ThmA.theoremA`, `ThmA.theoremA_affine` (../theoremA), from the half-turn, threefold and fivefold verdicts.

## Campaign
- `tools/job.sh` (as in halfturn): print, CaDiCaL 2.1.3 `--lrat` (cap 3,600 s), `lrat_trim` (untrusted), cake_lpr; only the line
  `s VERIFIED UNSAT` counts; proofs kept (zstd); `run/results.jsonl` binds text, proof and verdict.
- `run/order_a.txt` (342 jobs), then `run/order_b.txt` (45 nodes of three nested triangles).
- SAT stops the campaign. Timeouts: split once more (`TextsOk 2`).
## Acceptance
387 of 387 `s VERIFIED UNSAT`; every text re-printed with equal SHA-256; second checker leanlrat on the renumbered trimmed
proofs; controls; axiom audit. Label: "Lean-checked modulo N CERTIFIED verdicts, not reviewed by any person".
