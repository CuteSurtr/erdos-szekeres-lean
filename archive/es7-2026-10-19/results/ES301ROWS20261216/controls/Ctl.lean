import ES301Rows.Main

/-! Positive control: type-checks the 10 specialized rows and `composition_301`. -/

open ErdosSzekeres ErdosSzekeres.Omission

example : Partition.BalancedBound 182 → Partition.ResidualBound 117 → ForcesConvexNGon 301 8 :=
  ES301Rows.composition_301

example : ES301Rows.LoStar.card = 70 ∧ ES301Rows.R5a.card = 56 ∧
    ES301Rows.R5b.card = 56 ∧ ES301Rows.R5c.card = 56 :=
  ⟨ES301Rows.LoStar_card, ES301Rows.R5a_card, ES301Rows.R5b_card, ES301Rows.R5c_card⟩

example : ES301Rows.W1.card = 56 ∧ ES301Rows.W2.card = 56 ∧
    ES301Rows.F1.card = 56 ∧ ES301Rows.F2.card = 56 ∧
    ES301Rows.F3.card = 56 ∧ ES301Rows.F4.card = 56 :=
  ⟨ES301Rows.W1_card, ES301Rows.W2_card, ES301Rows.F1_card, ES301Rows.F2_card, ES301Rows.F3_card, ES301Rows.F4_card⟩
