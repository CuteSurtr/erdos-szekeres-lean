# Erdős–Szekeres bounds in Lean

This repository formalizes bounds for the Erdős–Szekeres problem in Lean 4 and keeps the records of the
computer-assisted work around them. ES(n) is the least N such that every N points in the plane in general position (no
three on a line) contain n points in convex position; the convex polygon may contain other points of the set.

## What is proved

- **ES(8) ≤ 310.** Every set of 310 points in general position contains a convex octagon:
  `ErdosSzekeres.Omission.Compact310.forces_convex_octagon_310`. Lean-checked, standard axioms only, no hypotheses
  (10 November 2026, with a compact reflective checker; [record](experiments/omission-compact-checker-2026-11-05/README.md#10-november-2026-es8--310-is-lean-checked-compact-checker-unrefereed)).
  Octagon-free sets have at most 1 + 187 + 121 = 309 points. The proof builds on Michael Schroeder's omission method
  and catalogs ([attribution](#attribution-and-licence)); earlier Lean checks gave 317 down to 311.
- **ES(8) ≤ 287.** `ES8H3.esNumber_287_of_texts` (21 December 2026;
  [record](experiments/es8-287-lean-2026-12-21/README.md)). **Lean-checked modulo 5,185 SAT verdicts**, all CERTIFIED: each formula has an LRAT proof accepted by cake_lpr and by a second checker
  ([table](experiments/l13-formal-2026-12-17/evidence/verdicts.tsv)), and none is discharged inside Lean. The verdicts give
  N(8,6,6) ≤ 54 and N(8,5,7) ≤ 42. The counting argument builds on the public
  [math-rsi](https://github.com/lisresearchgroup/math-rsi) repository ([credit](experiments/es8-287-lean-2026-12-21/README.md#credit)).
  Not reviewed by any person.
- **ES(8) ≤ 300** (superseded by 287). `L13.esNumber_eight_le_300_short_of_texts` (17 December 2026;
  [record](experiments/l13-formal-2026-12-17/README.md)). Lean-checked modulo the same 5,185 SAT verdicts, by the omission
  method.
- **ES(8) ≤ 301** (superseded by 300 and 287). `N857Geo.forces_301_of_verdicts` / `Res117.forces_301` (16 December 2026;
  [ES301N20261216](archive/es7-2026-10-19/results/ES301N20261216/README.md),
  [ES301ROWS20261216](archive/es7-2026-10-19/results/ES301ROWS20261216/README.md),
  [RES117LEAN20261216](archive/es7-2026-10-19/results/RES117LEAN20261216/README.md),
  [N857LEAN20261216](archive/es7-2026-10-19/results/N857LEAN20261216/README.md)), which superseded **ES(8) ≤ 302**.
  Computer-assisted and unrefereed: **Lean-checked modulo SAT verdicts** — Lean-checked `Res117.forces_301` (all
  208,118 leaves of the budget-36 residual tree, 10 new elementary omission rows, and `F(19)` from `N(8,5,7) ≤ 43` +
  Baek's `22`; **zero residual coupled-row SAT verdicts**), Lean-checked SAT-encoder geometric soundness & 100%
  byte-exact SHA-256 hash binding (`N857LEAN20261216`: 2,364/2,364 coupled-row CNFs + 96/96 cube CNFs matching
  `cake_lpr`-certified `ES301N20261216`), Lean-checked `Base2650Valid` (`OmissionResidual32Bridge2650`), and
  Lean-checked `BalancedBound 182` (`E302ZZ.Final`, modulo `N66Bound 54`), modulo **CERTIFIED** `N66Bound 54`
  (`FORMAL20261122`: 105 `cake_lpr` cubes + 629 row certificates) and **CERTIFIED** `N857Bound 43` verdicts
  (`ES301N20261216`: 96 `cake_lpr` cubes + 2,364 `cake_lpr` coupled rows).
- **ES(8) ≤ 302** (superseded). `Combined.es302_verdicts` (26 November 2026; [record](archive/es7-2026-10-19/results/FORMAL20261122/combined/REMAINS.md),
  [how to review it](REVIEW.md)). Lean-checked modulo 2,759 SAT verdicts certified by cake_lpr (each proof also
  accepted by a second checker: 2,654 by Lean core's LRAT checker, the 105 N66 cubes, since 30 November, by a streaming
  checker proved sound in Lean; on 16 December, [E3LEAN20261216](archive/es7-2026-10-19/results/E3LEAN20261216/README.md)
  proved trust item E3 in Lean for Lean core's `Std.Tactic.BVDecide.LRAT.check` via both strict `LeanLrat` and
  header-tolerant `LeanLrat2`, not the external CakeML `cake_lpr` binary). Not reviewed by any person.
- **ES(n) ≥ 2^(n−2) + 1** for n ≥ 3, by the Erdős–Szekeres construction; hence **65 ≤ ES(8) ≤ 310**.
- **Suk's bound** ES(n) ≤ 2^(n + 6n^(2/3) log₂ n) and the **Holmsen–Nassajian Mojarrad–Pach–Tardos bound**
  ES(n) ≤ 2^(n + (8√2/3 + ε)√(n log₂ n)) for all large n, for ordinary real point sets (formalized, not improved).
- **Symmetric sets.** Every set of at least 33 points with a nontrivial isometry or affine symmetry contains a convex
  7-gon (Lean-checked modulo 2,732 SAT verdicts certified by cake_lpr, each proof also accepted by Lean core's LRAT checker;
  [THMA20261201](archive/es7-2026-10-19/results/THMA20261201/README.md),
  [FIVELEAN20261201](archive/es7-2026-10-19/results/FIVELEAN20261201/README.md); not reviewed by any person). Both the
  fivefold (N(5-fold) = 31) and fourfold (N(4-fold) = 28, `Four.rowC5_isometry`,
  [FOURLEAN20261216](archive/es7-2026-10-19/results/FOURLEAN20261216/README.md)) heptagon bounds are unconditionally
  Lean-checked without SAT verdicts, reducing the full symmetric-maxima theorem (`Four.rowC7`) to the same 2,732 verdicts.
  For octagons, the 6- and 7-fold cases of ES(8) = 65 hold with attainment: the largest 6- and 7-fold octagon-free sets
  have 60 and 64 points (computer-assisted), and the largest mirror-symmetric one has 46 points (Lean-checked). For 9- and
  10-gons, unconditional Lean-checked zero-SAT omission proofs give N_mirror(9) ≤ 206, N_mirror(10) ≤ 292, and
  N(9,5,8) ≤ 79, N(10,5,9) ≤ 114, N(9,5,9) ≤ 103, N(10,5,10) ≤ 145
  ([MIRROR910LEAN20261216](archive/es7-2026-10-19/results/MIRROR910LEAN20261216/README.md)). Earlier and concurrent
  symmetric results are credited in [RESULTS.md](RESULTS.md).

[RESULTS.md](RESULTS.md) lists each result with its status, Lean name or certificate, record and reproduction command,
and the [open problems](RESULTS.md#open-problems). The [exposition](math.md) gives the definitions and proofs.

## Status words

- **Lean-checked**: checked by the Lean 4 kernel, with no axioms beyond `propext`, `Classical.choice` and `Quot.sound`.
- **CERTIFIED**: a CNF formula is unsatisfiable by an LRAT proof that the verified checker cake_lpr accepted. The step
  from the geometry to the formula is a written encoder proof unless stated otherwise.
- **EXACT TREE**: a branch-and-bound certificate whose every leaf was recomputed in exact integers.
- **Written proof**: not machine-checked; some were reviewed inside the project.
- **AI model review**: some records say that a step was checked by an AI model consulted for review; that model is
  never a person. Older records, and archived tool files, logs and generated outputs (left byte-identical because
  their hashes are pinned), call it the "advisor": the word means that AI model, not a human supervisor. The prose
  of the records was reworded on 26 November 2026 ([WORDING20261126](archive/es7-2026-10-19/results/WORDING20261126.md)).

**None of the project's results has been refereed.** [RESULTS.md](RESULTS.md#status-labels) defines all labels.

## Build and verify

The project uses Lean 4.24.0 and Mathlib v4.24.0, with revisions pinned in [lake-manifest.json](lake-manifest.json).

```sh
lake exe cache get
lake build --wfail
lake env python3 scripts/check_axioms.py
python3 -m unittest discover -s scripts -v
lake env python3 scripts/check_residual32_continuation.py
```

The [hosted CI](.github/workflows/ci.yml) runs these and further checks. The library has no `sorry` or `admit`, and
the axiom audit covers 587 named theorems ([saved report](docs/validation/axiom-audit-lower-bound-2026-10-11.txt)).
The finite ES(8) certificates are too large for CI: their records and the [validation guide](docs/VALIDATION.md) say
how each check was run, and the ES(8) ≤ 310 check also needs search data kept outside Git
([RESULTS.md](RESULTS.md#a-es8-upper-bound), row A1).

## Where things are

| Path | Contents |
|---|---|
| [ErdosSzekeres/](ErdosSzekeres) | the Lean library: definitions, Suk, HMPT, the lower bound and the omission geometry |
| [experiments/](experiments) | certificate bundles and check records of the ES(8) bounds and of library results |
| [archive/](archive/README.md) | the research records, one directory per result or run (formerly `cloud/es7-2026-10-19/`) |
| [docs/](docs) | proof notes, the paper-to-Lean map, validation records and licence texts |
| [scripts/](scripts) | exporters, exact checkers and tests |
| [math.md](math.md) | the mathematical exposition |

`main` is a single snapshot commit made on 14 November 2026. The earlier history, 7,494 commits ending at `b80567cee`,
is on the branch `history` and the tag `history-2026-11-14`; commit ids named in records refer to it. A plain clone
downloads it too. `git clone --single-branch` does not, and `git fetch origin tag history-2026-11-14` adds it later.
Twenty-two superseded certificate files (505.7 MiB) are not in the snapshot;
[archive/DROPPED.tsv](archive/DROPPED.tsv) lists them, and [archive/README.md](archive/README.md) says how to restore
them and how old paths map to new ones.

## Comparison with the literature

The strongest directly comparable prior result we located is **ES(8) ≤ 319**, Theorem 1.1 of Michael Schroeder's
preprint [*Erdős–Szekeres: Upper Bounds for Convex Heptagons and Octagons*](https://michaelschroeder.ai/research/ErdosSzekeres/erdos_szekeres_upper_bounds_v1.pdf)
(version 1, 19 September 2026), which also states ES(7) ≤ 81. ES(8) ≤ 310 improves that threshold by nine points
and builds on his method. The best published bound we found is ES(8) ≤ 408 (Mojarrad–Vlachos 2016). These
statements rest on dated literature searches ([14 October 2026](docs/RELATED_WORK_2026-10-14.md),
[6 November 2026](archive/es7-2026-10-19/results/NOVELTY20261106/README.md)), not on a claim of priority. Baek and
Balko's [*The Erdős–Szekeres Conjecture Revisited*](https://doi.org/10.1016/j.jcta.2026.106195) proves the
conjectured threshold for split octagons and for decomposable sets, not for arbitrary point sets ([math.md §1.2](math.md#12-literature-comparison)).

The public [math-rsi](https://github.com/lisresearchgroup/math-rsi) repository (archive of 20 November 2026) states a
working bound **ES(8) ≤ 294**, which its authors mark as unreviewed. The ES(8) ≤ 287 argument here builds on its method.

## Attribution and licence

The omission method, the original state catalogs, the projective reduction, the minimum-slope partition and
substantial parts of the geometric formalization derive from Michael Schroeder's
[version-1 archive](https://doi.org/10.5281/zenodo.22842891). They are adapted foundations of the ES(8) proofs here,
not independently discovered methods. The additional omission inequalities, the stronger certificates and their Lean
checks are described in [math.md](math.md). The 23-point combinatorial theorem and the mirror bounds of the
symmetric-set records use Jineon Baek's formal development of his Erdős–Tuza–Valtr theorem. Suk's and HMPT's
theorems are attributed to their authors in [PAPER_MAP.md](docs/PAPER_MAP.md). Full sources, adaptations and
retained licences are documented in [THIRD_PARTY.md](docs/THIRD_PARTY.md); no endorsement by the original authors is
implied.

Original contributions are licensed under [Apache-2.0](LICENSE). Third-party material keeps its own licence:
Schroeder's code adaptations MIT, his catalogs and certificate data and the data derived from them CC BY 4.0, Baek's
modules Apache-2.0, and the prerequisites adapted from `sneed-and-feed/lean-theorems-1` CC0-1.0. See [NOTICE](NOTICE)
and [LICENSING.md](docs/LICENSING.md).
