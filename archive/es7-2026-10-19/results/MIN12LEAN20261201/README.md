# MIN12LEAN20261201: the minimal nonrealizable twelve-element example (RESULTS row C11) in Lean

1 Dec 2026, KST. Work directory `~/research/data/formalize-20261201/min12` (written on 30 Nov in `formalize-20261122/minimal12`, audited
and controlled on 1 Dec). Not refereed; not reviewed by anyone.

## 1. Headline and label

**Lean-checked** (Lean 4.24.0, Mathlib `f897ebcf`, axioms `[propext, Classical.choice, Quot.sound]`), no SAT input, no hypotheses:

```
Minimal12.minimal12 : AbstractOrderType chi ∧
  ((tau ^ 3 = 1 ∧ ∀ i, tau i ≠ i) ∧ ∀ i j k, chi (tau i) (tau j) (tau k) = chi i j k) ∧
  ¬Realizable chi ∧ (∀ v, RealizableOff chi fun i => i = v) ∧
  (∃ s : Finset (Fin 12), s.card = 6 ∧ AbstractConvex chi s) ∧ ∀ s : Finset (Fin 12), s.card = 7 → ¬AbstractConvex chi s
```

`chi` is the sign table of [docs/MINIMAL12_OBSTRUCTION.md](../../../../docs/MINIMAL12_OBSTRUCTION.md), read from its four integer
coordinate tables (the labels `0, …, 11` are the note's `0, 2, 3, 4, 8, 10, 11, 12, 16, 18, 19, 20`). The theorem says: `chi` is an abstract order
type (a uniform acyclic rank-three chirotope); the permutation `tau` is a fixed-point-free symmetry of order 3; no twelve points of the
real plane have these signs; for every label `v` eleven points of the plane have the signs of the other labels; some six labels are in
abstract convex position and no seven are.

## 2. The statement against the note

- `AbstractOrderType`: the signs alternate, are nonzero for distinct labels, the three terms of no Grassmann–Plücker relation have one
  common sign, and no four labels form a positive circuit. `AbstractConvex s`: no label of `s` lies inside the triangle of three others.
- In the note and **not in Lean**: that every proper *contraction* minor is realizable (rank at most two, a general fact), and item 3
  (the group of the reorientation class is `S_3`, and the orientation-reversing permutation `ρ`).
- The comparison of the Lean table with the note: the 48 entries of `cols` equal the note's table (`tools/table_check.py`; `controls/Ctl.lean` checks in the kernel that
  all four tables give the same sign for every triple they contain).

## 3. Proof

Nonrealizability: 24 strict inequalities between products of two absolute determinants, each from a three-term Grassmann–Plücker
relation whose minority term is larger in absolute value than either other term (`row_lt`); the factors of the left sides are a
permutation of those of the right sides (`rows_cancel`, kernel), so the logarithms add up to `0 > 0`. The 24 rows are checked by the
Boolean program `rowOk` (kernel). Realizability of the deletions: integer coordinates (kernel). No convex seven: every seven labels contain
one of 111 listed interior-point circuits (`all_hit`, kernel recursion over the 792 subsets).

## 4. Checks

- Compiled from source on 1 Dec with `THMA20261201/tools/build.py` (64 s, 5.3 GB peak): the olean equals the one of 30 Nov byte for byte
  (`c44d5b12…`, `logs/build.tsv`). `controls/Audit.lean` prints statement and axioms (`logs/ctl_Audit.out`).
- Controls (`controls/run.sh`, 6 of 6 as expected): `Ctl` compiles; the four `Bad*` files fail because the claim is false (Lean's
  `decide` says so): a table as realization of all signs, a row with exchanged terms, "every six labels contain a circuit", and the
  certificate without its first row. An earlier `Bad.lean` (30 Nov) failed for an elaboration reason and was replaced.
- The note's own verifier `docs/certificates/minimal12/verify.py --self-test` was run again on 1 Dec (EXACT, as before).

## 5. What remains

Novelty is not established (as in the note). No person or other model has reviewed the Lean file.

## 6. Reproduce

```bash
R=archive/es7-2026-10-19/results      # from the repository root
python3 $R/THMA20261201/tools/build.py /tmp/min12-olean Minimal12 --src $R/MIN12LEAN20261201/src
$R/MIN12LEAN20261201/controls/run.sh /tmp/min12-olean /tmp/min12-ctl
```
