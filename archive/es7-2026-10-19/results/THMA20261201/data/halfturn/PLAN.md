# PLAN (pre-registered, 30 Nov 2026 16:50 KST): half-turn row (RESULTS C3) with a new, Lean-defined encoder

Owner's words (30 Nov, about 14:50 KST): "before we delete something can we continue formalizing and verifying them".
Read as: continue the formalization of the open SAT rows (C3, then C2, D11), which lifts the 26 Nov freeze for them; nothing
is deleted. This is a NEW encoder and a NEW campaign, not a re-solve of the 2,385 records of C2FINAL.

## Statement
`Ang.Geo.halfTurn34_of_verdicts : Ang.HalfVerdicts → HalfTurn34` (GeoAng/Main.lean), standard axioms only.
`HalfVerdicts` = `TextUnsat` of 2,345 texts printed by `bin/ht34` (SHA-256 995870f9…): 1 top cover, 8 second-layer covers
(a = 1..8), 8 x 287 second-layer pieces (`canonSecond a`), 40 hexagonal hulls (`canonHex`).

## Campaign
- `run/list.txt` = `ht34 list` (the theorem's own lists). Order in `run/order.txt`: 49 covers/hexagons, 448 two-line second
  layers (the slow class), 1,848 three-line second layers.
- Per text (`tools/job.sh`): print, CaDiCaL 2.1.3 `--lrat` (cap 3,600 s in the first pass), `lrat_trim` (untrusted), cake_lpr
  on the trimmed proof; only the line `s VERIFIED UNSAT` counts. Proofs kept as zstd (trimmed); table `run/results.jsonl`
  binds text SHA-256, proof SHA-256, verdict.
- A SAT answer creates `run/STOP` and ends the campaign (the encoder would be too weak for that piece).
- Timeouts go to `run/unknown.jsonl`; they are split further (third layer or split tree) in Lean BEFORE the piece list is
  fixed in the final statement, and only those pieces are re-run.
- 22 workers, unit `esr-ht-run`, guard track ht = 34,000 MB, total 40,000 MB.

## Acceptance
1. 2,345 of 2,345 verdicts (or the split replacements) with `s VERIFIED UNSAT`, 0 rejected, 0 SAT.
2. Every printed text re-printed and its SHA-256 equal to the recorded one (all 2,345).
3. Second checker: Lean core's LRAT checker (`leanlrat`) on the trimmed proofs where memory allows (count reported).
4. Controls: the same encoder at 32 points must be satisfiable; must-fail Lean controls; axiom audit.
5. Final label: "Lean-checked modulo N CERTIFIED verdicts, not reviewed by any person".

## Estimates
Cost is HEURISTIC: a 64-piece sample of the Python twin averaged about 35 s without its four slowest pieces (3 hit a 900 s
cap); no upper bound is known for the two-line class.

## Amendment 1 (30 Nov 2026, 17:43 KST; the start time of the first pass in the header is corrected here: it started about 16:31)
The first pass (86 of 2,345 verdicts, all `s VERIFIED UNSAT`, 0 unknown; kept in `run_v1/`) was stopped at 17:29, because a
smaller formula solves the slow class 2 to 7 times faster (19 pieces timed, `~/research/data/c3-half-20261130/core/ab.txt`).
- `Ang/Enc2.lean`: of the chains around the centre only those whose first four vertices lie in the first sector are listed
  (`cycCl2 4`). Every clause of the new base is a clause of the old base (`base2_sub`), so the new texts are weaker
  hypotheses' texts in the safe direction: each new text is a subset of the old one, and the theorem is re-proved on them.
- The piece list is unchanged (`ht34 list` of both printers is byte-identical); all 2,345 texts change, so ALL verdicts are
  recomputed; none of the first pass counts. New printer SHA-256: see `run/tools.sha256` (60b11837…).
- The slow finite checks of `Ang/Checks.lean` (39 GB peak, 196 s) were rewritten as Boolean programs (3.5 GB, 16 s); the
  statements used by the proof are unchanged.
- Second checks run during the campaign (`tools/second_all.sh`): each text is printed again, hash-compared, and Lean core's
  LRAT checker runs on the renumbered trimmed proof (`tools/lrat_renum`, untrusted).

## Amendment 2 (30 Nov 2026, 20:30 KST)
- Incident: at 19:36:58 a reviewer process (an AI agent of this session) deleted /dev/shm/htv_*, the printed texts of the jobs then
  running. Their cake_lpr runs fail with "no such file" and the rows say REJECTED. `tools/recheck.py` prints the text again, requires
  the recorded SHA-256 of text and kept proof, and runs cake_lpr; a new row (`"recheck": true`) is appended. Acceptance item 1 becomes:
  every text has an accepted row, and every REJECTED row is such a missing-file row followed by an accepted re-check.
- `tools/job.sh` now keeps the text in run/tmp and re-hashes it after cake_lpr; only the exact line `s VERIFIED UNSAT` counts.
- Timeouts: the CPU quota of the unit was lowered for other checks (between 18:07 and 20:07), so the 3,600 s wall-clock cap was too
  short for some pieces. `tools/run2.sh` runs every text without an accepted row again with a cap of 14,400 s. Only texts that time
  out again are split in Lean (this changes `HalfVerdicts`).
- Dates: the plan header (16:50) and "pre-registered" are not exact; the first pass was started at 16:39 (first result 16:38:23 in a
  trial), the second pass at 17:39:54.

## Amendment 3 (30 Nov 2026, 22:00 KST)
- Correction of Amendment 2, which stays as written: the CPU quota of `esr-ht-run` was 1,500 % until 21:37 (22 workers, so about
  68 % of a thread each), not only between 18:07 and 20:07; it has been 2,000-2,200 % since 21:37. `unknown.jsonl` holds 10 timeouts (the
  hit pieces are those that ran in the low-quota period), not 5. `tools/run2.sh` re-runs all of them with a cap of 14,400 s.
- At 21:48 none of the 1,848 three-line pieces had finished; at 21:59 92 had (mean 11 s of CaDiCaL, largest 102 s).
