import MidH.Run212

/-!
# The 408 cubes of the run

`cubesX X`: the cubes of `cubes212H` that are not in `X`, and for every cube of `X` its 64 parts with all signs of the six names `b2`
(kind HighB, index 2; one for each row). Verdicts on the formulas of `cubesX X` give the verdicts on the 93 formulas of `cubes212H`
(`runH_of_splits`). `split5` are the five cubes that were split; `cubesX split5` has 88 + 5 · 64 = 408 members.
-/

open TwoCase ES301Rows Std.Sat

namespace Mid

open B5Text (R6 caps0)

/-- all lists of `n` signs -/
def signs : ℕ → List (List Bool)
  | 0 => [[]]
  | n + 1 => (signs n).flatMap fun s => [true :: s, false :: s]

/-- Every assignment satisfies the unit clauses of one of the sign lists. -/
theorem exists_signs (G : GenOut) (ν : ℕ → Bool) : ∀ l : List ℕ, ∃ s ∈ signs l.length, (units G (l.zip s)).eval ν = true
  | [] => ⟨[], by simp [signs], rfl⟩
  | a :: l => by
    obtain ⟨s, hs, h⟩ := exists_signs G ν l
    have key : ∃ b : Bool, ∀ c, G.clause [B5Text.oLit (a, b)] = some c → CNF.Clause.eval ν c = true := by
      cases e : G.var (.o a) with
      | none => exact ⟨true, fun c hc => by simp [B5Text.oLit, GenOut.clause, e] at hc⟩
      | some i =>
        refine ⟨ν i, fun c hc => ?_⟩
        cases hν : ν i <;> simp [B5Text.oLit, GenOut.clause, e, hν] at hc <;> subst hc <;> simp [CNF.Clause.eval, hν]
    obtain ⟨b, hb⟩ := key
    refine ⟨b :: s, List.mem_flatMap.mpr ⟨s, hs, by cases b <;> simp⟩, ?_⟩
    simp only [units, CNF.eval, List.zip_cons_cons, List.filterMap_cons, List.all_eq_true] at h ⊢
    intro c hc
    split at hc
    · exact h c hc
    · rename_i d hd
      rcases List.mem_cons.mp hc with rfl | hc
      · exact hb _ hd
      · exact h c hc

/-- **A cube is refuted if it is refuted with every sign combination of further names.** -/
theorem unsat_of_signs {F : CNF ℕ} {G : GenOut} {P : List (ℕ × Bool)} (l : List ℕ)
    (h : ∀ s ∈ signs l.length, (F ++ units G (P ++ l.zip s)).Unsat) : (F ++ units G P).Unsat := by
  intro ν
  obtain ⟨s, hs, e⟩ := exists_signs G ν l
  have := h s hs ν
  simp only [units, CNF.eval, List.filterMap_append, List.all_append] at this e ⊢
  rw [e, Bool.and_true] at this
  exact this

def splitP (P : List (ℕ × Bool)) : List (List (ℕ × Bool)) := (signs 6).map fun s => P ++ (b2 ⟨2, 1, 2, 0⟩ R6).zip s

def cubesX (X : List (List (ℕ × Bool))) : List (List (ℕ × Bool)) := (cubes212H.filter fun P => !X.contains P) ++ X.flatMap splitP

theorem runH_of_splits (X : List (List (ℕ × Bool))) {m : ℕ} (V : RunH ⟨2, 1, 2, 0⟩ R6 caps0 m (cubesX X)) :
    RunH ⟨2, 1, 2, 0⟩ R6 caps0 m cubes212H := by
  intro P hP
  by_cases e : P ∈ X
  · refine unsat_of_signs (b2 ⟨2, 1, 2, 0⟩ R6) fun s hs => V _ (List.mem_append_right _ (List.mem_flatMap.mpr ⟨P, e, List.mem_map.mpr ⟨s, ?_, rfl⟩⟩))
    rwa [show (b2 ⟨2, 1, 2, 0⟩ R6).length = 6 by decide +kernel] at hs
  · exact V P (List.mem_append_left _ (List.mem_filter.mpr ⟨hP, by simpa using e⟩))

/-- the five cubes in which none of the eight core names is present, or only the one with number 3, 4, 5 or 7 (counted from 0) -/
def split5 : List (List (ℕ × Bool)) := [99, 3, 4, 5, 7].map fun j => ((cores ⟨2, 1, 2, 0⟩ B5Text.R6).zipIdx).map fun a => (a.1, a.2 == j)

theorem split5_mem : ∀ P ∈ split5, P ∈ cubes212H := by decide +kernel
theorem split5_card : split5.length = 5 ∧ split5.Nodup ∧ cubes212H.length = 93 ∧ (cubesX split5).length = 408 := by decide +kernel

end Mid

#print axioms Mid.runH_of_splits
#print axioms Mid.split5_card
