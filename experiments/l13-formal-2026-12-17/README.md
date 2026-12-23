# ES(8) ≤ 300, Lean-checked modulo 5,185 SAT verdicts

**Status (23 December 2026).** `L13.esNumber_eight_le_300_short_of_texts : esNumber 8 ≤ 300` is Lean-checked with the
axioms `propext`, `Classical.choice` and `Quot.sound` only, **modulo four families of SAT verdicts** that it takes as
hypotheses. It is superseded by [ES(8) ≤ 287](../es8-287-lean-2026-12-21/README.md), which uses the same four families.
Not refereed and not reviewed by any person.

| family | Lean hypothesis | formulas |
|---|---|---|
| N(8,6,6) ≤ 54, cubes | `N66R15Enc.CubesUnsat105R` | 105 (98 distinct texts) |
| N(8,6,6) ≤ 54, rows | `N66R15Geo.RowCertsUnsat` | 629 |
| N(8,5,7) ≤ 42, cubes | `L13.CubeVerdicts TextUnsat` | 416 |
| N(8,5,7) ≤ 42, rows | `L13.RowVerdicts TextUnsat` | 4,035 |

- **CERTIFIED: all 5,185.** For each formula an LRAT proof was accepted by cake_lpr (`s VERIFIED UNSAT`) and by a
  second checker proved sound in Lean and run as compiled code: the streaming checker `lrats` for 4,556 formulas
  (105 N66 cubes, 416 level-13 cubes, 4,035 level-13 rows) and the Lean-core checker `leanlrat` or `leanlrat2`
  for the 629 N66 rows (`paper/supplement/sat-receipts/receipts.tsv`). The accepted file has the SHA-256
  of the text that the Lean printer writes. [evidence/verdicts.tsv](evidence/verdicts.tsv) has one row per formula:
  its hash, the hash of the uncompressed LRAT proof and the date (UTC) of the check. The table was recounted from the
  checker receipts on 23 December 2026: 5,185 of 5,185, 5,178 distinct formulas.
- **Not discharged in Lean: all 5,185.** No verdict is proved inside the Lean kernel. The bound also trusts the two
  checkers, the native Lean printer and SHA-256.
- **Proof files.** They are too large for Git and are held by the author. The formula and proof shared by eight N66 cube
  leaves are in `paper/supplement/`. Without the others the check has to be repeated by
  solving the formulas again.
- **Replay.** The balanced budget-69 tree that this bound uses was compiled by Lean, but not every module of its import
  closure has been replayed separately (38,683 of 38,754 on 19 December). The end module of the tree is
  [Final.lean](../../archive/es7-2026-10-19/results/FORMAL20261122/fv302/joins/Final.lean); its generated chunk modules
  are not in Git and have to be generated again. ES(8) ≤ 287 does not use that tree.

The rest of this file is the working record of 17 December.

The inputs are the 416 cubes and 4,035 rows of the L = 13 run for N(8,5,7) ≤ 42.
The predecessor records are under `archive/es7-2026-10-19/results`. Commands below
use the directories of the machine that ran them.

Lean checked `esNumber 8 ≤ 300` by both the archived residual tree and the
Ferrers argument. Each route takes four certificate families, the N66 cube
and row verdicts and the L13 cube and row verdicts. All 416 original L13 cube
files matched the full renderer byte for byte. All 4,035 rendered row CNFs
matched their frozen receipt digests. The conditional conclusion and the
historical certificate records have distinct roles in the verification.

## Finite data

`gen_data.py` pins the full campaign state, row file and row receipts by SHA-256.
It checks the signed selectors, both children of each split, order of each support,
row demand, lengths and index alignment. It emits the 4,035 masks in receipt order.
Bit zero denotes state zero. Lean filters the increasing enumeration of `Fin 56`
for each mask. It proves `rows_length` and `rows_nodup`, the latter for every individual
support. The generator independently checks distinctness across the 4,035 supports.
The separate `distinct_rows` theorem below proves this property in Lean.
`L13.covers` applies the symbolic binary-tree cover proof to the actual 416 leaves.

```bash
P=experiments/l13-formal-2026-12-17
export L13_WORK=<work directory for objects, logs and generated files>
export L13_PRIOR=<directory with the compiled objects of the 16 December records>
export L13_CAMPAIGN=<directory of the L = 13 run>
export L13_AUDIT=<directory of the frozen input hashes>
export LEAN_PATH="$L13_WORK/olean:$L13_PRIOR/work_n857/olean"
mkdir -p "$L13_WORK"/{logs,bin,native,tmp,olean/L13}
python3 -IB "$P/tools/gen_data.py" "$L13_CAMPAIGN" --out "$L13_WORK/tmp/generated"
diff "$L13_WORK/tmp/generated/Masks.lean" "$P/L13/Masks.lean"
diff "$L13_WORK/tmp/generated/Tree.lean" "$P/L13/Tree.lean"
for m in Tree Masks Rows; do
  "$P/tools/scope" build lean -j1 -R "$P" -o "$L13_WORK/olean/L13/$m.olean" "$P/L13/$m.lean"
done
```

## Native text and certificate hypotheses

`L13.cubeText` returns the actual `EncB.render` text after checking `cnfWf` on the
encoded cube, its row prefix and its lazy clauses. `L13.rowText` does the same for
the subdiagonal row formula. The fast numeric encoders are definitionally equal to the
functions in the encoder soundness theorems. `cube_unsat_of_print` and `row_unsat_of_print`
extract the well-formedness evidence and invoke the two text-to-formula bridges.

The printer accepts campaign `12` or `13` and the operations in `L13/Print.lean`.
It emits the actual selector lists, supports, counter boundaries and chain-variable map.
The extractor reads the first counter line as a bounded sentinel. It uses the measured
eager and counter counts, the exact final unit, and the declared DIMACS clause count.
The binary descriptor header is the four ASCII bytes `N857`, the row prefix and packet
count as little-endian unsigned 32-bit integers. Each packet uses six bytes in order
`tag level a b c d`. A signotope uses tag and level zero. A cap step uses tag one and
level three. A cup step uses tag two and level three, four or five. Lean checks the frame
length, all selectors, the prefix and the nonempty expansion of every descriptor.

`bind_cubes.py` joins the Lean enumeration with the full-state records by signed literal
list. Every candidate is sent back through the complete Lean printer and compared with
the original CNF until both streams end. This checks all eight clauses of each signotope
packet as well as each chain extension. The SHA-256 digest must also match the frozen
baseline. `bind_rows.py` compares the 4,035 support lists and binds each printed row
to its recorded CNF digest. The original row CNFs were not kept. The per-leaf
and per-row-batch records identify the printer and support resumption after interruption.

```bash
"$P/tools/scope" build python3 -IB "$P/tools/build_native.py"
"$P/tools/scope" build c++ -O2 -Wall -Wextra -Werror -std=c++20 "$P/tools/extract.cpp" -o "$L13_WORK/bin/extract"
"$P/tools/scope" rows python3 -B "$P/tools/bind_rows.py"
"$P/tools/scope" cubes python3 -B "$P/tools/bind_cubes.py"
export L12_CAMPAIGN=<directory of the L = 12 run>
"$P/tools/scope" build python3 -B "$P/tools/control_io.py"
```

## Geometry and trust

`L13.n857_of_verdicts` derives the bound 42 from the two L13 verdict families.
`L13.Legacy` discharges the 2,650-row base hypothesis using `all_rows_2650`. It derives
N66 at 54 from the 105 cube and 629 row-certificate hypotheses of `N66R15.n66_bound_54`.
At this N66 bound, the budget-69 exclusion gives `BalancedBound 182`.
`Res116.Main` supplies the unconditional arithmetic exclusion and applies the
residual geometry to give 116. The avoiding bound is 299 and the forcing size is 300.

`CubeVerdicts` and `RowVerdicts` require a successfully rendered text for each member
and evidence of acceptance. For `TextUnsat`, the external route requires a sound checker
and agreement between its input parser and Lean's semantics. The alternative predicate
`LeanLratVerdict` requires actual typed proof actions, the successful core LRAT check
and the E3 DIMACS round trip. `L13.leanLrat_sound` proves the implication for that
checker. A hash match or a native execution supplies no inhabitant of either verdict family.
The new modules use the ordinary Lean kernel and read-only prior objects. The executable
comparisons additionally trust the compiler, runtime, recorded input identities and SHA-256.

```bash
"$P/tools/scope" build "$P/tools/build_formal" Verdicts Composition Legacy
. "$P/tools/formal-env"
"$P/tools/scope" build python3 -B "$P/tools/lean_controls.py"
"$P/tools/scope" build "$P/tools/replay" L13.Masks L13.Rows L13.Tree L13.Render L13.Verdicts L13.Composition L13.Legacy
```

The exact ETV control uses integer coordinates and rational slopes. It computes cap
and cup lengths at common endpoints, reconstructs the occupied states and tests all
L13 rows. It compares the Lean and C++ rendering of the occupied-support subdiagonal
CNF, runs CaDiCaL with a CNF argument only, and checks its complete satisfying assignment
against each clause.

```bash
export LEAN_PATH="$L13_WORK/olean:$L13_PRIOR/work_n857/olean"
"$P/tools/scope" build lean -j1 -R "$P/controls" -c "$L13_WORK/native/Etv.c" "$P/controls/Etv.lean"
"$P/tools/scope" build "$(lean --print-prefix)/bin/leanc" -O2 -o "$L13_WORK/bin/etv-print" \
  "$L13_WORK/native/Etv.c" "$L13_WORK/native/Render.o" "$L13_WORK"/native/{EncB.*,N857Enc.*}.o
"$P/tools/scope" build python3 -B "$P/tools/etv.py"
```

## The shorter residual proof

For any integer bound C on N857, `ShortResidual.residual_of_n857` proves the
residual bound `9*C/4 + 22` with natural-number division. This gives 116 at 42
and 114 at 41. On the owners whose first column has height at most five, each
boundary has four rightward steps among nine positions. In a section sharing
one step, the relabelled cap coordinate lies between one and three and grows
strictly through every cap turn. The existing cup label excludes a seven-cup.
N857 therefore bounds every section by C. The other owners have first column
height six and an occupied four-cap would contradict the attained cap or cup
rank of its first owner. Baek's theorem bounds this part by 22.

The common-step relabelling follows a Ferrers word argument from the project's
working notes of 17 December.
The proof uses the actual residual cap, cup and incoming-ideal definitions.
The guarded audit traversed 19,036 constants, checked the presence of the
Ferrers, Baek and actual-rank lemmas, and excluded the historical residual
tree roots, the base-row theorem and N66 from this implication. The standard
axioms are propositional extensionality, classical choice and quotient soundness.
A type control requiring the stronger residual bound 115 from the bound 42 failed.

```bash
"$P/tools/scope" build "$P/tools/build_formal" Ferrers ShortResidual
. "$P/tools/formal-env"
"$P/tools/scope" build lean -j1 "$P/controls/ShortAudit.lean"
# The following command must exit 1 with the single 116/115 type mismatch.
"$P/tools/scope" build lean -j1 "$P/controls/BadResidual.lean"
"$P/tools/scope" build "$P/tools/replay" L13.Ferrers L13.ShortResidual
```

## Simultaneous Ferrers word deletion

`L13.WordDeletion.delete_prescribed` formalizes the arbitrary-position lemma of
the same notes. A list of slots specifies both the shared letters
and the retained letters of each owner. Admissibility requires fixed numbers of
right and down steps, separation of both owners at every edge, and strict cap or
cup growth on the corresponding triples. The conclusion gives all four
properties on the shortened words in the reduced rectangle.

At a cut the proof splits the horizontal prefix count and the vertical suffix
count into a retained part and a common deleted part. This recovers the exact
shortened diagonal even for cuts in a block of deleted letters. Monotonicity of
the middle word's retained prefix and suffix gives strict growth when the cut
ordering opposes the coordinate ordering. No catalogue enumeration is needed.

```bash
"$P/tools/scope" build "$P/tools/build_formal" WordDeletion
. "$P/tools/formal-env"
"$P/tools/scope" build lean -j1 "$P/controls/WordAudit.lean"
"$P/tools/scope" build "$P/tools/replay" L13.WordDeletion
```

## The refined residual bound and rigidity

`L13.WordOwners.Residual.crossed_residual` proves the residual population bound
`(12*C+77)/5` from N857 at C. It gives **113 at 41** and **116 at 42**.
At population 116 and C=42, `rigid_116` proves exact class populations
DD=54, DR=40 and RR=22. With N66 at 53, `residual_115` gives 115 at C=42.
The general residual bound and rigidity require no N66 hypothesis.

`Boundary.path` constructs the Ferrers word from the actual residual column heights.
`Boundary.cell` proves the diagonal membership rule for every bounded antitone
height function. `WordOwners` applies it to the actual cap and cup ranks and
proves the exclusion of the RD prefix from the no-junction property. `WordSections`
uses the general simultaneous deletion theorem on real restricted configurations.
A 3-by-5 shortened assignment forbids a five-cap and a seven-cup. The DD section
has a 4-by-4 assignment and therefore admits the N66 population bound.

The first eight fibres give 4(DD+DR) ≤ DR+8C. The eight fibres sharing a right
step at position 1 and a down step at one of positions 2 through 9 give
5DR+6RR ≤ 8C. The Baek bound gives RR ≤ 22. The two finite sum identities,
the population partition and the arithmetic are all proved in Lean. The finite
sums and the rigidity argument are from the same working notes.
The axiom audit traverses 19,361 constants for the general bound, tests the
presence of both counts and the actual ranks, and checks that N66 enters only
the 115 specialization. The negative control attempts to substitute 112 for 113.

```bash
"$P/tools/scope" cubes "$P/tools/build_formal" Boundary WordOwners WordSections Crossed
. "$P/tools/formal-env"
"$P/tools/scope" cubes lean -j1 "$P/controls/CrossedAudit.lean"
# Expect the single 113/112 type mismatch.
"$P/tools/scope" cubes lean -j1 "$P/controls/BadCrossed.lean"
"$P/tools/scope" cubes "$P/tools/replay" L13.Boundary L13.WordOwners L13.WordSections L13.Crossed
```

## Uniqueness of whole row supports

`L13.distinct_rows` proves that the ordered list of 4,035 supports itself has
no duplicates. The kernel decides distinctness inside each of 61 residue classes
of the original bit masks. Since equal masks have the same residue, these 61
checks imply the global claim. Equal decoded supports have the same membership
decision at each bit below 56. The kernel also checks that every mask is below
2^56, so every higher bit is zero. Extensionality for natural-number bits gives
injectivity. The 61 small checks are grouped four per module for bounded memory.
Each group, the combination and the support theorem passed a fresh kernel replay.

```bash
python3 -IB "$P/tools/gen_buckets.py" "$L13_WORK/tmp/bucket-regen"
for f in "$L13_WORK"/tmp/bucket-regen/*.lean; do diff "$f" "$P/L13/$(basename "$f")"; done
"$P/tools/scope" light "$P/tools/bucket_checks" build
. "$P/tools/formal-env"
"$P/tools/scope" light lean -j1 "$P/controls/DistinctAudit.lean"
"$P/tools/scope" light "$P/tools/bucket_checks" replay
```

## Numeric composition and import identities

`number_of_budget69` and `short_number_of_budget69` give the literal numeric
conclusion `ErdosSzekeres.esNumber 8 ≤ 300`. Each takes the archived budget-69
exclusion and four certificate families. The short bridge's dependency audit
visited 27,458 constants and checked that only N857 and Baek enter its residual
part. The two N66 families are unsatisfiability predicates on the 105 level-15
cube formulas and 629 row formulas, 421 templates and 208 cores. The two L13
families concern all 416 cubes and 4,035 rows. The LRAT alternative closes the
text-checker implication with Lean's checked LRAT semantics for L13.

The selected input hashes match **all 37,972 objects** in the archived FV302
acceptance table, all 149 N66 objects in the separate level-15 table, and the
2,650-row base object. This verifies identity with the earlier build. Earlier
kernel checks apply to their pinned artifacts. The fresh replays in this branch
check the new modules' own declarations in environments importing their dependencies.

```bash
. "$P/tools/formal-env"
"$P/tools/scope" tiny python3 -B "$P/tools/check_inputs.py" --full-fv
"$P/tools/scope" cubes "$P/tools/build_formal" NumericBridge
"$P/tools/scope" cubes lean -j1 "$P/controls/NumericAudit.lean"
"$P/tools/scope" cubes "$P/tools/replay" L13.NumericBridge L13.Print
```

`tools/scope` uses disjoint lane locks to enforce the combined ceiling, the
research slice and explicit CPU affinity on CPUs 6–9. It checks for 28 GiB
host available memory, less than 22 GiB combined parent anonymous memory,
kernel memory and shared memory, and 105 GiB disk space before each launch.
Processes use one Lean thread and zero swap. A return code of 75 permits
resumption once the admission thresholds are met.

`tools/ReplayAudit.lean` takes a module, its source path, its output object,
a sibling module name or a dash, and a list of theorem names. It imports the
source's actual dependencies at trust level zero, elaborates the source with
the Lean frontend, and serializes its object. It then reads each object and
replays every declaration into the original import environment. It rejects
pre-existing declarations, newly declared axioms, unsafe or partial code,
missing imports, and missing target theorems. It audits the transitive axiom
union using Lean's own collector, sharing visited constants between theorems.
The control in `evidence/join-driver.txt` used 4,672 real imports and replayed
all 120 declarations of the word deletion module and 27 of the Ferrers module.

## Four-premise forcing theorem

The ordinary Lean 4.24.0 compiler checked `L13.Final` against the archived
`E302ZZ.Final.excludes_69` and the certified base. Its two theorems expose
only the N66 cube and row hypotheses and the L13 cube and row hypotheses,
using either `TextUnsat` or the Lean LRAT predicate on the L13 text. Under
these four premises there is a convex octagon in every 300-point set in
general position. The stock compile took 3,089.46 seconds with a maximum
resident set of 9,613,372 KiB. The source and object identities are recorded in
`evidence/four-premises.txt`.

```bash
"$P/tools/scope" whole "$P/tools/build_formal" Final
```

`python3 -B "$P/tools/n66_records.py"` compares the historical N66 data ledgers.
The cube ledger agrees on all 105 indices, 98 distinct texts, across the archived
printer, campaign, certificate, verification and file-digest columns. All
629 row CNF hashes agree with the archived checker records under the same row
kind, index and certificate ID. Template 208 uses the checked trimmed sub-CNF.
These are comparisons of historical records. The four-premise Lean theorems
continue to state the semantic N66 hypotheses explicitly.

`tools/EndpointTypes.lean` reads the serialized end declarations separately.
It specializes the verified bridge type to the selected acceptance predicate,
checks that removing the two unused proof binders yields exactly the four-premise
type, and checks the two direct proof dependencies in the serialized proof.
For the stock forcing module this passed for both acceptance predicates.

```bash
. "$P/tools/formal-env"
"$P/tools/scope" tiny lean -j1 --run "$P/tools/EndpointTypes.lean" Final
```

## Numerical endpoint verification

`L13/Number.lean` specializes both numerical bridges with the archived
budget-69 theorem. Its four named statements cover the historical and Ferrers
routes with both acceptance predicates. After compiling `L13.Final` and
`L13.NumericBridge`, the shared-import driver elaborates this module, kernel
replays both end modules and checks the transitive axiom union. Its output is
written to `logs/End.log`. The following commands check the numerical types
against the independent template and bind every new source to its serialized
object and replay log.

```bash
. "$P/tools/formal-env"
"$P/tools/scope" whole "$P/tools/check_end"
"$P/tools/scope" tiny lean -j1 --run "$P/tools/EndpointTypes.lean" Number
python3 -B "$P/tools/module_manifest.py" > "$L13_WORK/modules.tsv"
```

The completed run imported 38,753 modules, elaborated all four numeric endpoints
and replayed their declarations and both forcing declarations at trust level zero.
The cumulative axiom audit visited 6,582,118 constants across the six targets
and found only `propext`, `Quot.sound` and `Classical.choice`. Direct inspection
of the serialized proofs verified all six four-premise types and their use of
the archived budget-69 theorem. The other 35 module replays and the two
end-module replays account for all **548 declarations in all 37 new modules**.
The module manifest records each source hash, object hash and replay result.

The memory limit of the endpoint run was raised from 12 to 20 GiB while it ran,
to reduce cache refaults. The same process completed with zero swap, CPUs 6–9, 20,312,412 KiB maximum
resident set and 5,440.09 seconds wall time. The parent retained its 36 GiB
hard limit and 33 GiB high limit. The default reproducibility wrapper keeps
the 12 GiB combined limit.

The final manifest requires every module to contain no unsafe or partial
declarations. The Ferrers boundary is expressed directly with natural-number
recursion to avoid a compiler-generated implementation helper. The four
crossed-fibre modules were rebuilt and replayed after that change. Their
rerun dependency check and the 113/112 negative control are recorded in
`evidence/crossed.txt`.
