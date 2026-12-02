import ChordLean.Chord
open ErdosSzekeres Real ChordLean
-- must fail: without the condition on the angle the statement is false (see Ctl.lean) and `chord` does not prove it
example {ρ r α φ β : ℝ} (hρ : 0 < ρ) (hr : 0 ≤ r) (hφ : 0 < φ) (hφ' : φ < π) : 0 < orient (pol ρ α) (pol ρ (α + φ)) (pol r β) :=
  chord hρ hr hφ hφ' (by norm_num)
