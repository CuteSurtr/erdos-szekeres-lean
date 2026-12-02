# SYMSETSLEAN20261201: the 49 fivefold 16-point sets (RESULTS D8) and the prime-fold sets (RESULTS D6) in Lean

1 Dec 2026, KST. Work directory `~/research/data/formalize-20261201/sym16`. Not refereed; not reviewed by anyone.

## 1. Headline and label

**Lean-checked** (Lean 4.24.0, Mathlib `f897ebcf`, axioms `[propext, Classical.choice, Quot.sound]`, kernel evaluation with `decide +kernel`, no
`native_decide`, no hypotheses):

```
SymSets.fortyNine : ∃ F : Fin 49 → Finset Point,
  (∀ i, (F i).card = 16 ∧ GeneralPosition (F i) ∧ Invariant (rotAbout 0 (2 * Real.pi / 5)) (F i) ∧ ¬ HasConvexNGon 6 (F i)) ∧
  ∀ i j, i ≠ j → ¬ SameOrderType (F i) (F j)
SymSets.primeFoldSets : ∀ k ∈ {3, 4, 5, 6, 8}, ∃ S : Finset Point, S.card = 2 ^ (k - 2) ∧ GeneralPosition S ∧
  Invariant (rotAbout 0 (2 * Real.pi / (k - 1 : ℕ))) S ∧ ¬ HasConvexNGon k S
```

`SameOrderType S T`: some bijection from `S` to `T` keeps the orientation signs of all triples, or reverses all of them. The sets `F i` are those
of [SYM16FIVE20261110](../SYM16FIVE20261110/README.md): orbit representatives and centre in `Z[ζ₅]`, written out by `tools/gen.py` (`--check`
regenerates the Lean files byte for byte; the SHA-256 of every set file is in the generated text). `k = 8` is `LeanLB.sevenfold64`
([LEANLB20261111](../LEANLB20261111/README.md)), `k = 6` is `F 0`; for `k = 3, 4, 5`: two opposite points, a triangle with its centre, two squares.

## 2. What is covered and what is not

- **D8**: the whole statement. The comparison with the list of 46 in arXiv:2506.00224 is not a Lean statement.
- **D6**: the sets. The size rule was Lean-checked before (`PRIMEFOLD/compat/lean`). **Not in Lean**: that one orbit of rotated tiny generic
  clusters cannot give k = 9 (CERTIFIED on written proofs), and the general conjecture.

## 3. Proof

- The sets: the checker of LEANLB20261111 (`LeanLB.G`: exact coordinates in `Z[2cos(2π/5)]` with certified integer approximations; dynamic programme
  for chains of left turns), as one Boolean program `Dat.ok`; `Dat.sound` gives the four properties. 49 sets, 7 per module (`SymSets/Check`).
- Distinct order types: `inv` is a number computed from the orientations alone: `Σ_{p,q} (Σ_{r left of pq} (l(p,r)³ + 1))²` with `l(p,r)` the number of
  points left of `pr`. `inv_eq`: a bijection that keeps the orientations keeps it. For every set the number of the set and of its mirror image
  are computed in the kernel (`val0` … `val6`), and `vals_distinct` compares all pairs, also against mirror images.
- A simpler invariant (the sorted vectors of `min(l, 14 − l)`) takes only 46 values on the 49 sets; three pairs are separated only by the finer number.

## 4. Checks

Links under `src/` (sources of other records) are not in `SHA256SUMS`; `logs/build.tsv` gives the SHA-256 of every source that was compiled. - Compiled from source with `THMA20261201/tools/build.py` (53 modules, `logs/build.tsv`).
- `controls/run.sh` (6 of 6 as expected, `logs/controls.out`): `Audit` pins statements and axioms; `CtlInv` (the invariant of a list does not depend on
  its order, and changes when a point is dropped or the orientation reversed). Must fail, and do: `Bad1` (no five points in convex position),
  `Bad2` (rows not closed under the rotation), `Bad3` (a repeated set), `Bad4` (fifty sets).

## 5. Reproduce

```bash
R=archive/es7-2026-10-19/results      # from the repository root
python3 $R/SYMSETSLEAN20261201/tools/gen.py --check
python3 $R/THMA20261201/tools/build.py /tmp/symsets-olean SymSets.Small --src $R/SYMSETSLEAN20261201/src -j 3   # about 19 CPU-minutes
$R/SYMSETSLEAN20261201/controls/run.sh /tmp/symsets-olean /tmp/symsets-ctl
```
