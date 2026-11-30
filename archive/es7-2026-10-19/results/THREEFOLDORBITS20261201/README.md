# Threefold orbits: certified finite cases (1 December 2026, KST)

**Result.** Nine statements of October 2026 about point sets with a 120-degree rotation rested on small SAT cores that only
project-written checkers had replayed; a tenth, about central symmetry, had cake_lpr logs of 31 October and was run again. All their finite cases are now refuted by LRAT proofs
accepted by cake_lpr: **110 rows (109 distinct certificates), each with the line `s VERIFIED UNSAT`**, hashes of every formula and proof in
`verdicts.tsv`. 190 October pairs were run again: 188 are accepted, the two exceptions are explained in `uncertified.tsv` and below, and for 180 of them both
hashes stand in one October record (96 of 31 October, 84 others). For T1, T4, T5, T6 and T7 new formulas are certified that need no case split, no hull argument and no
auxiliary centre, so the written part of these proofs is now short.

**Labels.**
- SAT step: **CERTIFIED** (a stated CNF, an LRAT proof, cake_lpr, hashes recorded).
- From the statement to the formula: **written proof, not refereed** ([ARGUMENTS.md](ARGUMENTS.md)). Supporting checks: two encoders written
  separately, a clause-by-clause check, coordinate controls, damaged inputs. They are evidence for the encoders, not proofs.
- Attainment (point sets): **EXACT** (integers, two programs).
- Nothing is Lean-checked. No novelty or priority is claimed. Nothing here bounds ES(7) or ES(8). T1 and T5 together bound the number
  of orbits only by 72 (Dilworth); the public threefold row C2 gives 10.

## Statements

P is a finite point set in general position with a 120-degree rotation and no convex heptagon (T2: no convex octagon). An orbit is an orbit
of three points, its triangle the triangle of these points; two orbits are incomparable when neither triangle contains the other orbit
(equivalently: their six points are in convex position). T1 and T4 to T8 also hold for uniform acyclic rank-three
oriented matroids with a free automorphism of order three, T3 for oriented matroids without symmetry. Full table: `theorems.tsv`.

| | Statement | Certificates | Attained by |
|---|---|---|---|
| T1 | at most 8 pairwise incomparable orbits | `E2-W8-direct9` (one formula, 5,304-clause core); also `W8-cap5` + `W8-cap43` (both encoders) | 24 points, EXACT |
| T2 | octagons: at most 12 pairwise incomparable orbits | `W12-11-0` ... `W12-6-5` (six formulas; order units by a relabelling argument); second encoder `E2-W12-*` (20,863 to 47,811 clauses) | 36 points, EXACT |
| T3 | a set of 32 or more points that contains the 27-point order type Q has a convex heptagon | `EXT27-core2`, `E2-EXT27-core2` | 31 points, EXACT |
| T4 | a triangle contains at most 7 pairwise incomparable orbits | `E2-PW7-direct8`; also `PW7-*` | 25 points, EXACT |
| T5 | at most 9 strictly nested orbits | `E2-NEST-chain10-free`; also `NEST-chain10` | 27 points, EXACT |
| T6 | at most 5 nested orbits incomparable with a given orbit | `E2-NEST-inc6-free`, `E2-NEST-inc6-nophase`; also `NEST-inc6abs` | 18 points, EXACT |
| T7 | at most 5 nested orbits inside two incomparable triangles | `E2-NEST-common6-free`; also `NEST-common6` | sign table; point sets open |
| T8 | at most 2 orbits, incomparable, inside four incomparable triangles of mixed caps | `CC2-chain`, `CC2-antichain` (both encoders) | open |
| T9 | eight external orbits: eleven count patterns remain | 17 formulas on thirty points | two patterns, EXACT |
| T10 | the six-vertex projective plane gives no area obstruction (12 labelled complexes) | `RP2-case00` ... `RP2-case11` | side result |

"External" orbits (T9) lie in the hexagon of two incomparable orbits but in neither triangle. T9 is for point sets.

**Prior work.** The methods (orientation encodings, SAT certificates) are established. The October literature notes compared the statements with
Subercaseaux, Mackey, Qian and Heule (arXiv:2506.00224, whose public encoder can already pose the query behind T5), Mackey's thesis (CMU-CS-25-108), Baek and Balko
(SoCG 2025), Damasdi, Dong, Scheucher and Zeng (arXiv:2312.01223) and others, and found no matching statement. That is a bounded search, not a claim of priority.

## Files

- `theorems.tsv` statements, certificates, labels, relation to the public records; `ARGUMENTS.md` the written proofs.
- `verdicts.tsv` one row per certificate: what the formula says, formula and proof SHA-256, clauses, proof steps, the cake_lpr line and flags, the larger formula of which
  the core is a literal subset (with its own verdict), the clause check, the October proof and its verdict, the second checker, the source. The encoding argument is `ARGUMENTS.md`, section in column `argument_section`.
- `cores.tar.xz` the formulas and proofs (`<id>.cnf`, `<id>.lrat`), 58,624,180 bytes; 110 formulas and 110 proofs (the pairs `E2-LM-opposite-phase2` and
  `E2-LM-same-phase2` are identical). It is kept in the owner's private archive repository (release `mac-finish-2026-12-01`) and Drive archive, not in this repository.
- `superseded.tsv` 124 further certificates that are **listed only** (hashes, verdicts): 44 follow from public row C2 (for point sets), 50 from the public central-32
  records, 29 concern one 28-point set whose own saturation is not a public statement (smaller saturated sets are public), one is a copied control.
- `uncertified.tsv` what remains uncertified or open, and why.
- `controls.tsv` negative and positive controls (eleven rows are fixed text without a published log); `logs/` raw cake_lpr output of the 110 rows, tables for the other
  runs; `specs/` the hypotheses of every case; `points/constructions.json` the point sets; `check/` the programs that `recheck.sh` uses (the solving scripts and the
  pinned copy of the public encoder are not included); `SHA256SUMS`.

## Tools

- cake_lpr: macOS arm64 binary, SHA-256 `2fee767af4478ed817f8bdf6feea5866e5e59f1f67c2a4477e98ee961612881d`. It exits with code 0 even when it rejects; only the line counts.
- Second checker: `lrats`, the streaming LRAT checker of the public record LEANLRAT20261125/stream (soundness proved in Lean 4.24.0, axioms `propext`, `Classical.choice`,
  `Quot.sound`; run as compiled code), built from that source. It accepts proofs without RAT steps; `logs/lrats.log`: 110 of 110 proofs accepted (the 12 projective-plane formulas
  were read without their comment line). The certificate is the cake_lpr line.
- CaDiCaL 3.0.1 (`e12ecc8ce8a489394a2b7411e3fa264f037e4ceb2e615bab534158e19d04ac01`), `--lrat --binary=false`; lrat-trim (`fcb4fef7d7572ee3e1e9907efc3c471919845f0718637f59cc8d556534cb3b5a`).
- Three October proofs (of `NEST-chain10`, `ee7bff08...`, of its metric variant and of one control) and the 33 formulas of the 32-point saturation were restored from
  the lossless archive with its documented command; all hashes equal the October records.

## Check again

```
CAKE_LPR=/path/to/cake_lpr sh check/recheck.sh WORKDIR
```

checks all hashes, runs cake_lpr on every certificate, rebuilds the second encoder's formulas and compares their hashes, repeats the clause check, the auxiliary
lemmas, the projective-plane formulas, the constructions, the coordinate controls and the damaged inputs. On 1 December 2026 (KST) it ran through on the
unpacked folder (`logs/recheck.log`).

## What the checks found

- Every clause of every first-encoder formula follows from the stated hypotheses and the axioms (0 unjustified clauses; `logs/necessity.tsv`), including the six
  full octagon formulas (8,807,215 clauses) and the 27+5 extension core. The same holds for the second-encoder cores under their variable maps (`logs/necessity_e2.tsv`),
  except the 17 `E2-P8` cores, which are not in that table; a separate check found 0 unjustified clauses in them too.
- The 25 October record left one gap: the seven-element cap lemma had a solver log but no proof. It is now certified (`AUX-cap-some`, `AUX-cap-one`), and so are
  the designated-label lemma (5 to 8 labels), the equal orientation of all orbits and the dichotomy "containment or convex position".
- Trimming: the octagon formulas (1.3 to 1.5 million clauses) have cores of 26,343 to 41,885 clauses.
- October's `standard3.core` proof file belongs to a formula that is no longer on disk; the core was solved again.

## Superseded (listed only, `superseded.tsv`)

- **At most eight external orbits** (26 certificates) and **eight external orbits leave no room for another noncentral orbit, so at most 31 points** (18 certificates):
  for point sets both follow from row C2 of `RESULTS.md`, because nine external orbits, or eight and another one, would give 33 points. For most pieces of C2 only
  the verdict strings and a CNF hash are kept, which is weaker than recorded verdicts with proofs; these 44 certificates are independent evidence for the special case, and all are accepted by cake_lpr with 0 unjustified clauses.
- **Saturation of the central 32-point set** (50 certificates, run again today): claim ABSAT7. **The 28-point centrally symmetric saturated set** (29): smaller sets are public
  (SATG20261118). One copied control formula (threefold hexagons, 15 points): public records C3-S and SYMMAX.

## Remains open or uncertified

See `uncertified.tsv`: the reduction-free octagon formula (UNKNOWN), sharpness of T7 and T8 by point sets, the time-limited searches of October, and the machine-checked
soundness of the encoders, which nobody has attempted for these formulas.
