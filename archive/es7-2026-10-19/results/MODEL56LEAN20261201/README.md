# MODEL56LEAN20261201: the abstract 4-fold 56-point model is not realizable (RESULTS row D10) in Lean

1 Dec 2026, KST. Work directory `~/research/data/formalize-20261201/model56`. Not refereed; not reviewed by anyone.

## 1. Headline and label

**Lean-checked** (Lean 4.24.0, Mathlib `f897ebcf`, axioms `[propext, Classical.choice, Quot.sound]`, kernel evaluation, no hypotheses): `Model56.model56`, for the sign table `chi` of the model
`604f8d10…` of [ALGAN20261112](../ALGAN20261112/README.md) §7 (56 labels; label `4l + s` is the point `s` of layer `l`):

1. the table is symmetric under the rotation `s → s + 1 (mod 4)`;
2. it satisfies every three-term Grassmann–Plücker relation (all 19,099,080: a label and four others);
3. **no 56 points of the real plane that are symmetric under the rotation by 90° about the origin have these signs.**

Item 3 is the claim of row D10; items 1 and 2 say that it is not a triviality of an inconsistent table.

## 2. Proof

A biquadratic final polynomial on the twelve points of layers 11, 12, 13 (`certRows`: 35 comparisons with weights, total weight 206, from `ALGAN20261112/logs/cert_11_12_13.json`). In a three-term
relation the term of the minority sign is larger in absolute value than each other term (`row_lt`); the logarithms of the determinants of one rotation orbit are equal (`G_okey`); with the
weights the two sides of the 206 strict inequalities are the same sum (`rows_cancel`, kernel). The method is that of [MIN12LEAN20261201](../MIN12LEAN20261201/README.md). The Grassmann–Plücker
relations are checked by a program on bit rows (`GPCheck.lean`, `gpOk`, proved sound by `gp_sound`), 56 kernel evaluations.

`tools/gen.py` writes the table from the model file (`data/gp_m4K8t14.model.json.xz`, SHA-256 of the JSON `604f8d101e72a3de…`) through the encoder `C7UPPER/gen.py` at `(m, K, t) = (4, 8, 14)`;
`gen.py --check` compares.

## 3. What is not covered

The other properties of the model (encoder-A rules, no convex octagon, acyclicity), the 79 other infeasible three-layer subsets, the search loops of ALGAN20261112 and the model of ROT456 (never
tested this way). The 4-fold 56-point question stays open.

## 4. Checks

Compiled from source with `THMA20261201/tools/build.py` (9 modules, `logs/build.tsv`; the Grassmann–Plücker modules take about 150 s and 6.3 GB each). `controls/run.sh` (5 of 5 as expected,
`logs/controls.out`). `Ctl.lean`: the labels, the rotation and some signs. Must fail, and do: `Bad1` (the certificate without its first comparison), `Bad2` (exchanged terms), `Bad3` (one flipped sign
breaks a relation).

## 5. Reproduce

```bash
R=archive/es7-2026-10-19/results      # from the repository root
PYTHONDONTWRITEBYTECODE=1 python3 $R/MODEL56LEAN20261201/tools/gen.py --check
python3 $R/THMA20261201/tools/build.py /tmp/m56-olean Model56.Theorem --src $R/MODEL56LEAN20261201/src -j 1
$R/MODEL56LEAN20261201/controls/run.sh /tmp/m56-olean /tmp/m56-ctl
```
