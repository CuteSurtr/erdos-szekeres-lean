import SizeRule.Main
open ErdosSzekeres SizeRule
-- must fail: m = 6 (the statement is false, see Ctl.lean)
example : ∃ (c : Point) (S : Finset Point), S.card = 2 ^ (6 - 1) ∧ LeanLB.Invariant (LeanLB.rotAbout c (2 * Real.pi / (6 : ℕ))) S :=
  (size_rule 6 (by norm_num)).2 (Or.inr ⟨by decide, Or.inl (by norm_num)⟩)
