import CyclicProofSoundness

set_option autoImplicit false
namespace Erdos810.CyclicFrontier

open Std.Sat

def units (cube : List (Literal Nat)) : CNF Nat := cube.map fun lit ↦ [lit]

def blockers (cubes : List (List (Literal Nat))) : CNF Nat :=
  cubes.map fun cube ↦ cube.map Literal.negate

def guards (base : Array (CNF.Clause Nat)) (positions : List Nat) : CNF Nat :=
  positions.filterMap fun i ↦ base[i]?

theorem guard_mem {base : Array (CNF.Clause Nat)} {positions : List Nat} {c : CNF.Clause Nat}
    (hc : c ∈ guards base positions) : c ∈ base.toList := by
  obtain ⟨i, _, eq⟩ := List.mem_filterMap.mp hc
  obtain ⟨hi, found⟩ := getElem?_eq_some_iff.mp eq
  rw [← found]
  exact Array.getElem_mem_toList hi

theorem blocked_eval (a : Nat → Bool) (cube : List (Literal Nat)) :
    CNF.Clause.eval a (cube.map Literal.negate) = !CNF.eval a (units cube) := by
  induction cube with
  | nil => rfl
  | cons l tail ih =>
    rcases l with ⟨i, pol⟩
    simp only [List.map_cons, CNF.Clause.eval_cons, Literal.negate, ih, units, CNF.eval_cons,
      CNF.Clause.eval_nil, Bool.or_false, Bool.not_and]
    cases a i <;> cases pol <;> rfl

/-- The refutation of the blocking clauses certifies that every model of the original
base and root satisfies one of the recorded terminal cubes. -/
theorem covers (base : Array (CNF.Clause Nat)) (positions : List Nat)
    (root : CNF Nat) (cubes : List (List (Literal Nat)))
    (refuted : CNF.Unsat (guards base positions ++ root ++ blockers cubes))
    (a : Nat → Bool) (sat : CNF.eval a (base.toList ++ root) = true) :
    ∃ c ∈ cubes, CNF.eval a (units c) = true := by
  rw [CNF.eval_append, Bool.and_eq_true] at sat
  have gs : CNF.eval a (guards base positions) = true := by
    apply List.all_eq_true.mpr
    intro c hc
    exact List.all_eq_true.mp sat.1 c (guard_mem hc)
  apply Classical.byContradiction
  intro missing
  have blocked : CNF.eval a (blockers cubes) = true := by
    apply List.all_eq_true.mpr
    intro c hc
    obtain ⟨cube, mem, rfl⟩ := List.mem_map.mp hc
    rw [blocked_eval]
    cases value : CNF.eval a (units cube) with
    | false => rfl
    | true => exact False.elim (missing ⟨cube, mem, value⟩)
  have no := refuted a
  simp [gs, sat.2, blocked] at no

def certified (base : CNF Nat) (children : List (CNF Nat)) : Prop :=
  ∀ child ∈ children, CNF.Unsat (base ++ child)

theorem certified_append {base : CNF Nat} {xs ys : List (CNF Nat)}
    (hx : certified base xs) (hy : certified base ys) : certified base (xs ++ ys) := by
  intro child hc
  rcases List.mem_append.mp hc with h | h
  · exact hx child h
  · exact hy child h

theorem eliminate_closed {base : CNF Nat} {closed opened : List (List (Literal Nat))}
    (each : ∀ c ∈ closed, CNF.Unsat (base ++ units c))
    (a : Nat → Bool) (base_sat : CNF.eval a base = true)
    (hit : ∃ c ∈ closed ++ opened, CNF.eval a (units c) = true) :
    ∃ c ∈ opened, CNF.eval a (units c) = true := by
  obtain ⟨c, h, eval⟩ := hit
  rcases List.mem_append.mp h with hc | ho
  · have no := each c hc a
    simp [base_sat, eval] at no
  · exact ⟨c, ho, eval⟩

end Erdos810.CyclicFrontier

assert_no_sorry Erdos810.CyclicFrontier.covers
assert_no_sorry Erdos810.CyclicFrontier.eliminate_closed
#print axioms Erdos810.CyclicFrontier.covers
#print axioms Erdos810.CyclicFrontier.eliminate_closed
