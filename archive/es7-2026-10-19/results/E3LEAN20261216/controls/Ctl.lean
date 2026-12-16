import E3.Main

/-!
# Positive control & kernel-checked E3 tests

Verifies exact theorem signatures and exercises both the strict `LeanLrat.lean` path and the
header-tolerant `LeanLrat2.lean` path (`nv = 10 > maxVar = 2`, as in T208) on a concrete formula.
-/

open EncB Std.Sat Std.Tactic.BVDecide E3

-- 1. Concrete UNSAT 2-variable formula: (1 ∨ 2) ∧ (-1 ∨ 2) ∧ (1 ∨ -2) ∧ (-1 ∨ -2)
def sampleCnf : CNF Nat :=
  [[(0, true), (1, true)], [(0, false), (1, true)], [(0, true), (1, false)], [(0, false), (1, false)]]

def sampleEncB : List (List Int) :=
  [[1, 2], [-1, 2], [1, -2], [-1, -2]]

def sampleProof : Array LRAT.IntAction := #[
  .addRup 5 #[2] #[1, 2],
  .addRup 6 #[-2] #[3, 4],
  .addEmpty 7 #[5, 6]
]

-- 2. Semantic bridge kernel check: `sampleCnf.Unsat → ¬ DimacsSatisfiable sampleEncB`
theorem sample_cnf_unsat : sampleCnf.Unsat := by
  intro a
  simp only [sampleCnf, CNF.eval, CNF.Clause.eval, List.all_cons, List.all_nil, List.any_cons,
    List.any_nil]
  cases a 0 <;> cases a 1 <;> rfl

theorem sample_sem_unsat : ¬ DimacsSatisfiable sampleEncB :=
  not_dimacsSatisfiable_cnfToEncB_of_unsat sample_cnf_unsat

-- 3. Strict LeanLrat path (`CNF.dimacs sampleCnf = EncB.render 2 sampleEncB`)
theorem sample_strict_rt : CNF.dimacs sampleCnf = render 2 sampleEncB := by
  rw [dimacs_eq_render sampleCnf (by decide)]
  rfl

theorem sample_strict_unsat (hchk : LRAT.check sampleProof sampleCnf = true) :
    ¬ DimacsSatisfiable sampleEncB :=
  unsat_of_lrat_strict_render (by decide) sampleCnf sampleProof sample_strict_rt hchk

-- 4. Header-tolerant LeanLrat2 path (`nv = 10 > maxVar = 2`, matching T208)
theorem sample_render10_split :
    render 10 sampleEncB =
      String.mk ("p cnf 10 4".data ++ '\n' :: (bodyR sampleEncB).data) := by
  apply String.ext
  rw [render, String.data_append, headerR_data, headerChars]
  have h10 : natDigits 10 = ['1', '0'] := by rw [natDigits_eq_toDigits]; rfl
  have h4 : natDigits sampleEncB.length = ['4'] := by rw [natDigits_eq_toDigits]; rfl
  rw [h10, h4]
  rfl

theorem sample_t208_body : lrBody (CNF.dimacs sampleCnf) = lrBody (render 10 sampleEncB) := by
  rw [lrBody_dimacs, dimacsBody_eq_bodyR sampleCnf (by decide), sample_render10_split,
    lrBody_prefix _ _ (by decide)]
  rfl

theorem sample_t208_head : lrHead (render 10 sampleEncB) = "p cnf 10 4" := by
  rw [sample_render10_split, lrHead_prefix _ _ (by decide)]

theorem sample_t208_unsat (hchk : LRAT.check sampleProof sampleCnf = true) :
    ¬ DimacsSatisfiable sampleEncB :=
  unsat_of_leanlrat2_render (nv := 10) (nc := 4) (by decide) sampleCnf sampleProof
    sample_t208_body sample_t208_head hchk

-- 5. Type-pinning checks for `N857Bridge`
example := @E3.n857_fullUnsat_of_lrat_strict
example := @E3.n857_fullUnsat_of_leanlrat2
example := @E3.n857_subUnsat_of_lrat_strict
example := @E3.n857_subUnsat_of_leanlrat2
