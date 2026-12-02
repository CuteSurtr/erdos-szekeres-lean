# Budget-64 context trees: exact check of a random sample (1 December 2026, KST)

**Result.** A sample of 118 contexts passes an exact check, and no hash, count or boundary differs from the stored Lean
receipts: 80 of the 2,136 bundle contexts, 30 of the 203 recomputed ones, both pilots and all 8 reflected ones (122 and
840 are pilots and reflected). 113 of them have a stored tree of their own; the other five (175, 217, 254, 595, 611) are
excluded only through a symmetry that rests on 37 further contexts, all checked too. In all: 150 contexts with a tree,
164 stored trees (14 contexts are stored twice), 178,285 weighted leaves, 0 mismatches.

**Label: EXACT computation on a sample** (integers only; two separately written programs agree on every leaf). For the
five contexts without a tree: exact computation plus a short written transfer argument (section "Symmetry"). Nothing is
claimed about contexts outside the sample, except in the section "Additional run", which names its trees.

**No bound.** 1,750 of the 4,096 contexts (1,104 of the 3,302 needed) have no receipt, so the local 310-point theorem
stays conditional. The budget-64 replay looked at here is a partial, conditional duplicate of the balanced half of row
A1 of `RESULTS.md` (ES(8) ≤ 310, already Lean-checked with standard axioms and without hypotheses). No Lean theorem and
nothing about the geometric meaning of the rows is claimed. Nothing here has been reviewed by a person (the programs
were written separately but by the same author), and no novelty or priority is claimed.

## What was checked

For a context k of the depth-12 table (4,096 rows, SHA-256 `c16cc3da…`) with its 12 fixed states: no 0/1 vector on the
252 states is 1 on the recorded missing states, 0 on the recorded occupied states, has at most 64 ones, and satisfies
all 3,131 rows "sum over S ≥ d" of the balanced catalog (SHA-256 `acaf6323…`, public). The statement is about these rows
only; they can be satisfied (public vectors with 71 and 72 ones satisfy all of them).

1. *Contexts.* The table is one complete binary partition of depth 12 (both programs check this); the three text files
   of the partition receipt come out with their SHA-256; every tree header and receipt has the boundary of its row.
2. *Tree.* Every node is reached exactly once; each split is on a state not yet fixed ("zero": occupied, "one":
   missing); only splits and weighted leaves occur.
3. *Leaf* (missing M, occupied O, free F, b = 64 − |M|, capacity c, row weights w, A_i = sum of w over rows containing
   i): the sum of w_r·max(0, d_r − |S_r ∩ M|) exceeds c·b + the sum over F of max(0, A_i − c); why this closes the leaf
   is shown at the top of `treecheck.py`. Every leaf also passes the form of the compiled checker (satisfied rows
   dropped, weight sum below 2^22) and a form without the capacity; the least margin is 1.
4. *Receipts.* 2,180 comparisons with the receipts (tree and result SHA-256, boundaries, theorem names, axiom lists,
   input pins, counts, ZIP members and CRC) and 985 further ones (nodes, leaves, depth and least margin against receipt,
   result file and tape): **0 mismatches**.
5. *Lean sources.* The 131 modules behind the sample (75 bundle groups, the pilot group, 45 recomputed, 10 of the
   covering contexts) were rendered again with the SHA-256 of their receipts (a reproduction: the rendering repeats the
   original format). Their 384 tapes (373,924 leaves), decoded separately, pass the rule of the Lean checker in exact
   integers. The 3,131 literal rows of the Lean catalog equal the JSON rows.

| stratum | contexts | trees | leaves | row weights | mismatches | CPU s, program A | CPU s, program B |
|---|---|---|---|---|---|---|---|
| bundle (random, 80 of 2,136) | 80 | 80 | 71,630 | 12,469,329 | 0 | 15.2 | 1.0 |
| recomputed (random, 30 of 203; 14 are stored twice) | 30 | 44 | 70,701 | 12,174,963 | 0 | 15.6 | 0.9 |
| pilots (both) | 2 | 2 | 903 | 160,012 | 0 | 0.3 | <0.1 |
| covering contexts of the reflected ones (all) | 37 | 37 | 33,406 | 5,844,096 | 0 | 7.0 | 0.5 |
| reflected (all 8): own tree of 641 (122 and 840: see pilots) | 1 | 1 | 1,645 | 290,918 | 0 | 0.4 | <0.1 |
| reflected (all 8): images, lists, receipt, Lean statement | 8 | – | – | – | 0 | 4.9 (`symcheck.py`) | 0.4 (`second_symcheck.mjs`) |

The sample is the first n contexts of each stratum in the order of SHA-256("seed:stratum:context"), seed
`b64sample-2026-12-01` (`results/sample.json`). That it was fixed before any tree was checked rests on file times only
(sample file 08:06:54, first checker output 08:08:09, KST); it does not matter, as every stored tree passes. All 117
bundle trees of the table are in the public list `ES8B64MAC20261110/receipts/mac_bundle_duplicates_20261125.tsv` with
the same SHA-256 (the list records them as byte-identical with files of the campaign behind A1).

## Symmetry and the 8 reflected contexts

Contexts 122, 175, 217, 254, 595, 611, 641 and 840 are excluded through the symmetry TC (transpose, then rotated
complement; it reverses the state numbers). Transfer argument (top of `symcheck.py`): the TC image of a solution
satisfies the base rows, hence all rows, has as many ones and lies in the image of the context; so a context is excluded
once every context compatible with its image is. Two programs (0/1 diagrams in Python, lattice words in JavaScript): T,
C and TC are involutions and permute the 2,685 base rows; only 2,909, 2,934 and 2,992 of the 3,131 rows map into the
catalog, so the 446 derived rows are *not* permuted, but each follows from earlier rows for 0/1 vectors (446 integer
derivations replayed, least margin 1); the eight images and their lists of compatible contexts over all 4,096 equal the
receipt; the 37 listed contexts have group receipts, and their trees pass. One program only: the statement and proof
lines of `ReflectedBudget64.lean` agree with these numbers, no other context outside the bundle is covered by bundle
contexts through T, C or TC (`symcheck.py`), and the listed boxes fill each image exactly (`second_symcheck.mjs`). The
symmetries are public (ES8SLACK, P2).

So 175, 217, 254, 595 and 611 rest on exact computation plus this written argument; their Lean receipt (native
evaluation) was read and compared as text, not compiled. `CatalogSymmetry.lean`, `ReflectedBudget64.lean`, the
`Budget64Recovered` modules, the prefixes and the orbit cover were compiled neither here nor in the separate check.

## Recount of the receipts (two programs, from the files)

"Has a receipt": a stored JSON receipt names `Budget64Local.context<k>` or `Budget64Reflected.context<k>`.
- 2,136 in 534 group receipts + 2 pilots + 203 recomputed (287 ZIPs: 172 and 115, 84 contexts in both stores) + 5 only
  reflected = **2,346 of 4,096**; 1,750 have none.
- Of the 3,302 contexts needed by the orbit cover 2,198 have one and 1,104 do not; of the 698 omitted ones 52 have one;
  all 96 prefix contexts have one. One program (`recount.py`): the image of each omitted context conflicts with all
  698; all 4,272 bundle files have the SHA-256 of the public list, the tree and result in each ZIP those of its
  receipt.

Receipts record compilations with native evaluation (`Lean.ofReduceBool`, `Lean.trustCompiler`); the axiom lists were
read from them. Outside the exact check, two receipts (pilot group, group 192–195) and the catalog were compiled again
with Lean 4.24.0 to the recorded objects (`results/lean-spot.txt`, `results/catalog-compile.txt`). `code_correct` has
standard axioms; the two receipts are Lean with native evaluation, not Lean-checked.

## Negative controls

- 1,279 damaged tree files, refused by both programs: for each of the 164 trees one weight set to 0, one weight lowered
  by 1, a leaf removed and its sibling moved up, a leaf made open; for 24 trees 26 further kinds (capacity off by 1,
  redirected pointer, swapped children, another context's boundary, budget 65, …; one kind skipped once). A changed
  weight or capacity is used only if the exact margin becomes ≤ 0.
- 216 damaged inputs refused and 24 undamaged ones accepted: catalogs (24) and context tables (72) by both programs,
  tapes (120) by the tape program `tapecheck.py`. For 12 further tapes it was only checked that flipping one bit changes
  the SHA-256 of the text; no checker ran on them. Wrong permutations, the other symmetries, swapped masks, a withheld
  covering context and a raised demand of any derived row are detected.
- True solutions: 331 tests with 330 distinct vectors that satisfy all rows: 328 random ones (90 to 107 ones), the C
  image of the public 71-vector (context 2886) and the T = C image of the public 72-vector (context 2513, tested twice;
  that vector is fixed by TC). The leaf containing the vector passes at budget 64 and fails at the vector's number of
  ones; without the capacity it fails already at 65, in all cases.
- Brute force: 1,500 small instances in the full file format, 10,500 trees, 5,242 accepted by both programs, all of them
  true. On all tested files the two programs give the same verdict. One difference is known: a tree header whose `path`
  has `false` or `true` instead of 0 or 1 is accepted by A and refused by B; harmless, as the header is only compared
  with the table.

## Additional run (outside the sample)

Both programs also ran on **every stored tree**: 2,425 trees, 2,341 contexts (all with a receipt except the five only
reflected), 2,431,300 leaves. All are accepted with the recorded nodes, leaves, depth and least margin, and the two
outputs are identical byte for byte (A 525 s, B 33 s of CPU; `results/all.json`, `results/all-trees.tsv`). Label: EXACT
computation for these trees. Tapes and Lean sources were compared for the sample only. Nothing is claimed about the
1,750 contexts without a receipt.

## Separate check

On the same day a separate check inside the project, not a review by a person, repeated these items from the original
folders with its own programs (among them a C++ tree checker written from the statement, which agrees per leaf with A
and B on all 2,425 trees). Its corrections of wording and documentation are applied here; its programs and logs are not
in this folder. It also found that contexts 316 and 918 follow from stored trees through TC (one program, no receipt);
both are omitted contexts, so no count above changes.

## What is public already

A1, with its 4,096 trees checked in the Lean kernel; the row catalog, the 446 derivations, the SHA-256 list of the
bundle files, the leaf counts of the exported trees (equal for all 117 bundle trees of the sample; pilots and recomputed
trees are other solver runs) and the symmetries. The context table is not a file of the public tree, but the public tool
`ES8UPPER20261105/tools/extract_contexts.py` reproduces it byte for byte from the tag `history-2026-11-14` in 17 s
(`REBUILD.md`). Not in the public tree at commit `c397989e9`: this check, the local receipts, the trees (one is in
`example/`) and their checker `OmissionReplay`, whose source was added to the library on 1 December 2026
(`ErdosSzekeres/OmissionReplay.lean`, branch `mac-finish-2026-12-01`, same SHA-256 `894d116d…`).

## Run it again

`REBUILD.md`: the context table from the public tag, a one-tree example, the source of each of the 583 inputs, the
commands (the full run takes about 9 minutes of one core, below 1 GB), the Lean command lines and the programs.
`shasum -a 256 -c SHA256SUMS` checks the files.
