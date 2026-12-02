# CHORDLEAN20261201: the chord lemma (RESULTS row D9) in Lean

1 Dec 2026, KST. Not refereed; not reviewed by anyone.

## 1. Headline and label

**Lean-checked** (Lean 4.24.0, Mathlib `f897ebcf`, axioms `[propext, Classical.choice, Quot.sound]`): the chord lemma of
[CHORD20261105](../CHORD20261105/README.md) §1, both parts, for circles about the origin and for nested regular `m`-gons.

- `ChordLean.chord`: two points at angle `φ ∈ (0, π)` on a circle about the origin and a third point whose direction makes an angle of at least
  90° with the outer normal of their chord (`cos (β − (α + φ/2)) ≤ 0`) form a counterclockwise triple, for every radius of the third point.
- `ChordLean.diameter`: `orient q (−q) p = 2|q| · (p · n)`, `n` the direction of `q` rotated by −90°.
- `ChordLean.chord_rule`, `ChordLean.diameter_rule`: the same for the vertices `(i, k) = R_i e^{i(θ_i + 2πk/m)}` of nested regular `m`-gons, for all
  positive radii `R` and all phases `θ` (so also for both parities of `m` in the conventions of `C7UPPER/gen.py`).

The proof is the record's: `orient = 2ρ sin(φ/2) (ρ cos(φ/2) − r cos(β − γ))` with `γ` the direction of the outer normal (`orient_chord`).

## 2. What is not covered

The clause families generated from the lemma (976 clauses for m = 6, and those for m = 4, 5) are data of CHORD20261105 with their own EXACT
certificates; the generator `chord_rules_m.py` (interval arithmetic on phases) is not formalized.

## 3. Checks

Compiled from source with `THMA20261201/tools/build.py` (`logs/build.tsv`, 3 modules). `controls/run.sh` (3 of 3 as expected, `logs/controls.out`):
`Audit` pins statements and axioms; `Ctl` proves that the condition is needed (a far point in the direction of the normal gives a clockwise triple)
and satisfiable; `Bad1` (the condition dropped) fails.

## 4. Reproduce

```bash
R=archive/es7-2026-10-19/results      # from the repository root
python3 $R/THMA20261201/tools/build.py /tmp/chord-olean ChordLean.Chord --src $R/CHORDLEAN20261201/src
$R/CHORDLEAN20261201/controls/run.sh /tmp/chord-olean /tmp/chord-ctl
```
