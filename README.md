# Upper bounds for the Erdős–Szekeres problem for convex octagons

## Results

ES(8) is the least number of points in the plane that guarantees a convex octagon when no three points are collinear. Other points of the set may lie inside the octagon.

- **ES(8) ≤ 310 is Lean-checked and unconditional.** The Lean kernel checks the geometric argument and the two omission-search certificates. They bound the balanced and residual populations by 187 and 121, respectively. [ErdosSzekeres.Omission.Compact310.forces_convex_octagon_310](experiments/omission-compact-checker-2026-11-05/assembly/Final310Compact.lean#L10)
- **ES(8) ≤ 300 is Lean-checked modulo 5,185 CERTIFIED SAT verdicts.** Those verdicts establish the cup–cap bounds $N(8;6,6)\le 54$ and $N(8;5,7)\le 42$. The first bound and a checked search tree limit the balanced population to 182. The second bound, Ferrers word deletion and Baek's 22-point theorem limit the residual population to 116. [L13.esNumber_eight_le_300_short_of_texts](experiments/l13-formal-2026-12-17/L13/Number.lean#L19)
- **ES(8) ≤ 287 is Lean-checked modulo the same 5,185 CERTIFIED SAT verdicts.** A double count of cup and cap profiles uses the capacity bounds, Ferrers word deletion and horizontal reflection. [ES8H3.esNumber_287_of_texts](experiments/es8-287-lean-2026-12-21/ES8H3/Verdicts287.lean#L374)
- **ES(8) ≤ 248 is Lean-checked modulo 5,466 CERTIFIED SAT verdicts; its audit is still in progress.** The verdicts are the same 5,185 and 281 new ones. A linear-programming certificate, recomputed by the Lean kernel, combines 4,539 inequalities on the words with the capacity 54 and the bound of five on the lock points. [ES248.forces_248_of_texts](experiments/es8-248-lean-2026-12-24/ES248/Main.lean) · [Status and open points](experiments/es8-248-lean-2026-12-24/STATUS.md)
- **ES(8) ≤ 247 is Lean-checked modulo 5,509 CERTIFIED SAT verdicts; its audit is still in progress.** The verdicts are the 5,466 of 248 and 43 new ones, each for a small formula about the two ends of an edge. These facts split the classes of edges of the 248 proof, and a new certificate, again recomputed by the Lean kernel, gives one point less. [TwoCase.Split.esNumber_eight_le_247_of_texts](experiments/es8-247-lean-2026-12-25/Split/Final247.lean) · [Status and open points](experiments/es8-247-lean-2026-12-25/STATUS.md)
- **ES(8) ≤ 246 is Lean-checked modulo 5,917 CERTIFIED SAT verdicts; a 27 December 2026 internal verification is recorded.** The verdicts are the 5,509 of 247 and 408 new ones. Together with two formulas of 248, the new ones show that each of six middle windows, families of 50 of the 462 words that a point can have, holds at most 27 points if the labels of the edges obey a rule on slopes, as they do in this proof. With these six bounds and the split classes of 247, a new certificate, again recomputed by the Lean kernel, gives one point less. The 27 December verification rebuilt all 504 project modules from source, replayed the project and library cones at trust level 0, exported and type-checked all 51,607 declarations in the Lean 4.33.1 kernel, and rechecked all 5,917 SAT verdicts with `cake_lpr` and `lrats`. [TwoCase.Split.esNumber_eight_le_246_of_texts](experiments/es8-246-lean-2026-12-25/Split/Final246.lean) · [Status and open points](experiments/es8-246-lean-2026-12-25/STATUS.md) · [27 Dec verification](experiments/es8-246-lean-2026-12-25/verification-2026-12-27/VERIFY_246.md)
- **ES(8) ≤ 245 is Lean-checked modulo 6,421 CERTIFIED SAT verdicts via $N(8;6,6) \le 53$; internal check on one machine, not replayed in a later Lean version, and not refereed.** Replacing the 105 level-15 cube verdicts for $N(8;6,6) \le 54$ with 609 level-16 cube verdicts (each accepted by both `cake_lpr` and `lrats`) establishes $N(8;6,6) \le 53$ and lowers the exact LP bound of 246 from $48996153861/200000000 = 244.980769305$ to $121917446317/500000000 = 243.834892634 < 244$, hence $\mathrm{ES}(8) \le 245$. [N66L16.n66_bound_53](experiments/es8-cap53-2026-12-28/lean/src/N66L16/Statement.lean) · [ES245.esNumber_eight_le_245_of_texts](experiments/es8-cap53-2026-12-28/lean/src/ES245/Final245.lean) · [Record and open points](experiments/es8-cap53-2026-12-28/README.md)
- **ES(8) ≥ 65 is Lean-checked.** The classical Erdős–Szekeres construction gives 64 points in general position with no convex octagon. [ErdosSzekeres.sixtyFive_le_esNumber_eight](ErdosSzekeres/LowerBound/Number.lean#L44)
- **Related archived heptagon bound: $N(7;5,7) \le 36$ (written proof with CERTIFIED SAT verdicts).** An archived November 2026 SAT study of the Erdős–Tuza–Valtr case $(7;5,7)$ establishes $N(7;5,7) \le 36$ (also written $M(5;7) \le 36$) via `cake_lpr`-certified UNSAT refutations for $N = 41, 40, 38, 37$. [ETV7SAT20261113 record](archive/es7-2026-10-19/results/ETV7SAT20261113/README.md) · [Directory](archive/es7-2026-10-19/results/ETV7SAT20261113/)

Here $N(k;a,b)$ is the largest size of an ordered configuration with no $a$-cap, no $b$-cup and no convex $k$-gon.

Each SAT verdict states that a particular Boolean formula has no satisfying assignment. For each entry, `cake_lpr` accepted an LRAT refutation and printed `s VERIFIED UNSAT`. Each refutation also passed a second checker proved sound in Lean. The choice of second checker depended on the formula family. Both checks ran as compiled programs outside the Lean kernel. The ledger gives the formula and proof digests for all 5,185 entries, covering 5,178 distinct formulas (per-entry checker receipt tables and UTC dates are held by the author). The 281 further formulas of 248 also passed both checkers and have [their own ledger](experiments/es8-248-lean-2026-12-24/evidence/verdicts248.tsv) and [second-checker table](experiments/es8-248-lean-2026-12-24/evidence/second_checker248.tsv). So did the 43 further formulas of 247 ([table](experiments/es8-247-lean-2026-12-25/evidence/verdicts247.tsv)), the 408 further formulas of 246 ([table](experiments/es8-246-lean-2026-12-25/evidence/verdicts246.tsv)), and the 609 level-16 cubes of 245 ([table](experiments/es8-cap53-2026-12-28/tables/CERTS.tsv)). None of these bounds has been refereed. [Verdict ledger](experiments/l13-formal-2026-12-17/evidence/verdicts.tsv)

## Status words

- **Lean-checked**: checked by the Lean 4 kernel. The axiom audits list only `propext`, `Classical.choice` and `Quot.sound`.
- **CERTIFIED**: CaDiCaL produced an LRAT refutation of the stated CNF formula, or of a part of its clauses that was then renumbered for the stated formula, `cake_lpr` accepted it and printed `s VERIFIED UNSAT`, and the record gives the SHA-256 digests of the formula and the refutation. *Lean-checked modulo CERTIFIED verdicts* means that the Lean theorem takes families of unsatisfiability statements as hypotheses. For $N(8;6,6)$ they concern clause lists generated in Lean, and Lean derives them from the unsatisfiability of the printed formulas or selected subformulas. For $N(8;5,7)$ they require an unsatisfiable printed formula for every row and every leaf. Each printed formula has a CERTIFIED refutation. The theorem for 248 takes eleven more hypotheses, which cover 281 printed formulas. The theorem for 247 takes these eleven and 43 more, one printed formula each; its $N(8;6,6)$ hypotheses also concern printed formulas or selected parts of them. The theorem for 246 takes the same hypotheses as 247 and one more, which covers 408 printed formulas. The theorem for 245 replaces the 105 level-15 $N(8;6,6)$ cube hypotheses of 246 with 609 level-16 cubes (6,421 verdicts in total).
- **EXACT TREE**: a branch-and-bound certificate whose every leaf margin was recomputed with exact integer arithmetic.
- **Written proof**: not machine-checked.

None of these results has been refereed. [Status labels](RESULTS.md#status-labels)

## Reproducing the checks

### Maintained library and CI build

Run from the repository root on Linux with Bash, elan, Python 3 and GNU `time`. The checkout pins Lean 4.24.0 and Mathlib 4.24.0. These are the CI build targets, in order, followed by the Python tests, axiom audit and residual continuation check. The workflow also runs exporter, geometry and finite-search controls. [Toolchain](lean-toolchain) · [Dependency manifest](lake-manifest.json) · [Full CI workflow](.github/workflows/ci.yml)

```bash
(
  set -e
  export LEAN_NUM_THREADS=1
  lake exe cache get
  for target in CoupledVariants CoupledSecondVariants CoupledThirdVariants \
                CoupledFourthVariants CoupledFifthVariants CoupledElevenObstruction \
                CoupledNineVariant; do
    /usr/bin/time -v lake build --wfail "ErdosSzekeres.Omission.$target"
  done
  /usr/bin/time -v lake build --wfail
  python3 -m unittest discover -s scripts -v
  python3 scripts/check_axioms.py
  lake env python3 scripts/check_residual32_continuation.py
)
```

### Conditional theorem for 287

A fresh clone contains all 352 project modules that the theorem imports and the data file those sources read. This Bash block builds them from source in dependency order and prints the endpoint statements and their axiom lists. Run it from the repository root. The archived builder requires GNU `/usr/bin/time`.

```bash
(
  set -e
  lake exe cache get
  repo=$PWD
  archive=$repo/archive/es7-2026-10-19/results
  geometry=$archive/FORMAL20261122
  l13=$repo/experiments/l13-formal-2026-12-17
  h3=$repo/experiments/es8-287-lean-2026-12-21
  compact=$repo/experiments/omission-compact-checker-2026-11-05
  work=$(mktemp -d)
  mkdir -p "$work/src" "$work/olean"

  ln -s "$archive/ENCBLEAN/EncB" "$archive/E3LEAN20261216/src/E3" "$work/src/"
  ln -s "$archive/ES301ROWS20261216/src/ES301Rows" "$compact/CompactChecker" "$work/src/"
  ln -s "$archive/RES117LEAN20261216/src/"{Res117,Residual32Bridge2650,ZeroState.lean} "$work/src/"
  ln -s "$archive/N857LEAN20261216/src/"{N857Enc,N857Geo} "$work/src/"
  ln -s "$geometry/comp-audit/src/LemmaZ.lean" "$geometry/n66-level15/lean/"{N66E15,N66G15} "$work/src/"
  ln -s "$geometry/n66-l15-rows/lean/"{N66R15Enc,N66R15Geo,N66R15Chk} "$l13/L13" "$h3/ES8H3" "$work/src/"

  python3 "$archive/THMA20261201/tools/build.py" "$work/olean" ES8H3.Verdicts287 \
    --src "$work/src" --repo "$repo" --toolchain "$(lean --print-prefix)" -j 1
  export LEAN_PATH="$work/olean:$(lake env printenv LEAN_PATH)"
  lean -j1 -R "$h3" "$h3/Audit287.lean"
)
```

With the dependencies already compiled, the seven `ES8H3` modules took **42.30 seconds** in total on one thread and reached **3.53 GiB** peak RSS. On 23 December 2026 a fresh clone built all 352 project modules from source on one workstation. After the eight CI build steps (19 min 22 s), the 245 experimental modules took 26 min 10 s, and the largest compiler process (`Res117.C06`) used 15.7 GiB RSS (build record held by the author). Kernel replay of the seven `ES8H3` modules accepted all 845 declarations. [Seven-module build](experiments/es8-287-lean-2026-12-21/evidence/build.txt) · [Endpoint audit](experiments/es8-287-lean-2026-12-21/evidence/audit287.txt)

### Rechecking the certificates

- **310.** The residual certificate is in Git. Recompiling the balanced certificate requires the 4,096 budget-64 context trees and their campaign records, or a new search. The recorded balanced trees have no public deposit. [Compact-checker record](experiments/omission-compact-checker-2026-11-05/README.md)
- **300.** The budget-69 balanced tree has no public deposit, and its generated Lean chunks are outside Git. Rebuilding the recorded result requires recovering the tree, regenerating the chunks and comparing them with their public hashes. [Budget-69 manifests and exporter](archive/es7-2026-10-19/results/FORMAL20261122/fv302/README.md)
- **248.** The raw LRAT proofs of the 281 new formulas have no public deposit. Lean prints every one of these formulas again. [Instructions](experiments/es8-248-lean-2026-12-24/README.md#build)
- **247.** The same holds for its 43 new formulas. [Instructions](experiments/es8-247-lean-2026-12-25/README.md#build)
- **246.** The same holds for its 408 new formulas; their proofs have 264 GB in total, uncompressed. [Instructions](experiments/es8-246-lean-2026-12-25/README.md#build) · [27 Dec verification](experiments/es8-246-lean-2026-12-25/verification-2026-12-27/VERIFY_246.md)
- **245.** The 609 level-16 cube proofs for $N(8;6,6) \le 53$ (137 GB for the 556 new proofs) have no public deposit; their SHA-256 digests and checker receipts are in [`experiments/es8-cap53-2026-12-28/tables/CERTS.tsv`](experiments/es8-cap53-2026-12-28/tables/CERTS.tsv). The remaining 5,812 verdicts are shared with 246. [Record and instructions](experiments/es8-cap53-2026-12-28/README.md)
- **300 and 287.** The complete set of raw LRAT proofs has no public deposit. Public printer inputs determine all 4,664 row entries and the one formula shared by eight cube entries. Git omits the ordered descriptors for the remaining **513 cube formulas**. Reprinting the historical texts requires recovering or reconstructing those descriptors. A new cube witness can satisfy the same formal hypothesis once its printed formula and refutation have been checked. The per-entry checker receipts and the 68-byte proof of the formula shared by eight cube entries are held by the author. [SAT verification record](experiments/l13-formal-2026-12-17/README.md) · [Reproduction guide](docs/REPRODUCIBILITY.md)

## Repository layout

| Path | Contents |
|---|---|
| [ErdosSzekeres/](ErdosSzekeres) | the maintained Lean library: definitions, Suk, HMPT, the lower bound and the omission geometry |
| [experiments/](experiments) | certificate bundles, Lean modules and check records of the ES(8) bounds (including 310, 300, 287, 248, 247, 246 with [27 Dec verification](experiments/es8-246-lean-2026-12-25/verification-2026-12-27/VERIFY_246.md), and [245](experiments/es8-cap53-2026-12-28/README.md)) |
| [archive/](archive/README.md) | research records, one directory per result or run (including [`ETV7SAT20261113`](archive/es7-2026-10-19/results/ETV7SAT20261113/) for $N(7;5,7) \le 36$) |
| [docs/](docs) | research history, proof dependencies, verification status, reproduction guide and licensing |
| [scripts/](scripts) | exporters, exact checkers and tests |
| [math.md](math.md) | the earlier mathematical exposition |

The history before 14 November 2026, 7,494 commits ending at `b80567cee`, is preserved at the tag `history-2026-11-14`. Commit ids in records from that period refer to it. Twenty-two superseded certificate files (505.7 MiB) are not in the current tree. [archive/DROPPED.tsv](archive/DROPPED.tsv) lists them, and [archive/README.md](archive/README.md) explains how to restore them.

## Comparison with the literature

The best refereed upper bound we found is ES(8) ≤ 408 (Nassajian Mojarrad and Vlachos, 2016). Schroeder's unrefereed preprint [*Erdős–Szekeres: Upper Bounds for Convex Heptagons and Octagons*](https://michaelschroeder.ai/research/ErdosSzekeres/erdos_szekeres_upper_bounds_v1.pdf) (version 1, 19 September 2026) proves ES(8) ≤ 319 and introduced the omission method used here. The public [math-rsi](https://github.com/lisresearchgroup/math-rsi) repository (archive of 20 November 2026) states a working bound ES(8) ≤ 294, which its authors mark as unreviewed; the 287 argument builds on its counting method, and the 248, 247, 246 and 245 arguments use its shifted rows and locks. Baek and Balko, [*The Erdős–Szekeres Conjecture Revisited*](https://doi.org/10.1016/j.jcta.2026.106195), prove the conjectured threshold for split octagons and for decomposable sets, not for arbitrary point sets. These comparisons rest on dated literature searches ([14 October 2026](docs/RELATED_WORK_2026-10-14.md), [6 November 2026](archive/es7-2026-10-19/results/NOVELTY20261106/README.md)), not on a claim of priority.

## Short history

| Date in 2026 | Upper bound on ES(8) | Verification status |
|---|---|---|
| 19 September | 319 | Schroeder's unrefereed preprint and companion formalization |
| 10–19 October | 317 through 311 | Lean-checked by successive omission certificates |
| 10 November | **310** | **Lean-checked, unconditional**, with a compact certificate checker |
| 13–18 November | 309, 308, 307 | Written proofs with CERTIFIED SAT verdicts and EXACT TREE checks |
| 19–26 November | 305, 304, 303, 302 | At 305 the Lean composition uses EXACT TREE and CERTIFIED inputs. The 304 and 302 bounds were Lean-checked modulo 2,759 CERTIFIED SAT verdicts. The 303 bound follows from 302. |
| 16 December | 301 | Lean-checked components modulo 3,194 CERTIFIED SAT verdicts |
| 17 December | **300** | **Lean-checked modulo 5,185 CERTIFIED SAT verdicts** by the omission and Ferrers arguments |
| 21 December | **287** | **Lean-checked modulo the same 5,185 CERTIFIED SAT verdicts** by the counting argument |
| 24 December | **248** | **Lean-checked modulo 5,466 CERTIFIED SAT verdicts** by a linear-programming certificate; audit in progress |
| 25 December | **247** | **Lean-checked modulo 5,509 CERTIFIED SAT verdicts** by the same method with split classes of edges; audit in progress |
| 25 December | **246** | **Lean-checked modulo 5,917 CERTIFIED SAT verdicts** by the same method with bounds for six middle windows; 27 Dec internal verification recorded |
| 28–29 December | **245** | **Lean-checked modulo 6,421 CERTIFIED SAT verdicts** via $N(8;6,6) \le 53$ (609 level-16 cubes); internal check on one machine, not yet kernel-replayed |

EXACT TREE means that every leaf margin in a branch-and-bound certificate was recomputed with exact integer arithmetic. The research history gives the certificate records and dates of later rechecks. [Research history](docs/RESEARCH_HISTORY.md)

## Citation

The machine-readable citation metadata lists author, title and year. [Citation metadata](CITATION.cff)

```bibtex
@unpublished{Lee2026Octagons,
  author = {Lee, Jiho},
  title  = {Upper bounds for the {Erd{\H{o}}s--Szekeres} problem for convex octagons},
  year   = {2026},
  note   = {Preprint}
}
```

## Attribution and licensing

- **Michael Schroeder** introduced the omission method used here. Schroeder's preprint and version-1 archive supply state catalogs, certificate data and substantial parts of the Lean geometry. Schroeder's original code is MIT-licensed. The manuscript, catalogs and certificate data are licensed under CC BY 4.0. [Preprint](https://michaelschroeder.ai/research/ErdosSzekeres/erdos_szekeres_upper_bounds_v1.pdf) · [Supplied Zenodo record](https://doi.org/10.5281/zenodo.22842891)
- **Jineon Baek** proved the 22-point bound used for the residual block rows and for the one-letter windows of 248, 247, 246 and 245. The port of Baek's Erdős–Tuza–Valtr formalization, including the modules distributed with Schroeder's archive, retains its Apache-2.0 license. [Adapted Lean modules](ErdosSzekeres/Vendor/ETV/) · [Provenance](docs/THIRD_PARTY.md)
- **The SII MathRSI Team** developed the shifted rows, sector budget, exchange argument and one-direction packing of lock intervals used for 287. The proofs of 248, 247, 246 and 245 use the shifted rows and the locks. Its `math-rsi` repository is MIT-licensed. This project adds the planar capacity bounds, horizontal reflection, disjointness in both directions and the Lean formalization. [Counting argument and upstream credit](experiments/es8-287-lean-2026-12-21/README.md#credit)
- **Tóth and Valtr** supplied the projective root-deletion step used in all seven upper bounds. The three-chain step in Schroeder's minimum-slope partition comes from **Norin and Yuditsky**.

Original project contributions are licensed under Apache-2.0. Adapted materials retain their upstream terms, including CC0-1.0 for the earlier vendored combinatorial prerequisites. [License](LICENSE) · [NOTICE](NOTICE) · [Licensing by component](docs/LICENSING.md)

## Limitations

The conditional bounds depend on identifying the published formulas with the bytes that the external checkers accepted. The raw per-job checker logs for the 4,451 verdicts supporting $N(8;5,7)\le 42$ and the per-entry checker receipt tables are held by the author. The bounds 248, 247, 246 and 245 have their own lists of open audit points ([248](experiments/es8-248-lean-2026-12-24/STATUS.md), [247](experiments/es8-247-lean-2026-12-25/STATUS.md), [246](experiments/es8-246-lean-2026-12-25/STATUS.md), [246 27 Dec verification](experiments/es8-246-lean-2026-12-25/verification-2026-12-27/VERIFY_246.md), [245](experiments/es8-cap53-2026-12-28/README.md)). The verification matrix records what each checker covered and the hypotheses of each Lean theorem. [Verification status](docs/VERIFICATION_STATUS.md) · [Reproducibility](docs/REPRODUCIBILITY.md) · [Proof dependencies](docs/PROOF_DEPENDENCIES.md)
