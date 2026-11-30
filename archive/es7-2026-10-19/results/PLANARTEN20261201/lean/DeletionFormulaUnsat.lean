import PairModelBound

/-! Conversely, a satisfying assignment of the formula gives a pair model. Hence the formula is
unsatisfiable for nine or more points, without any SAT solver. -/

namespace DeletionSystems

open Std.Sat

private theorem clause_true {F : CNF Nat} {a : Nat → Bool} (yes : F.eval a = true) {c : CNF.Clause Nat} (hc : c ∈ F) :
    c.eval a = true := List.all_eq_true.mp yes c hc

private theorem positive_elim {xs : List Nat} {a : Nat → Bool} (yes : (positive xs).eval a = true) :
    ∃ i ∈ xs, a i = true := by
  obtain ⟨l,hl,ok⟩ := List.any_eq_true.mp yes
  obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hl
  exact ⟨i,hi,by simpa using ok⟩

private theorem negative_elim {xs : List Nat} {a : Nat → Bool} (yes : (negative xs).eval a = true) :
    ∃ i ∈ xs, a i = false := by
  obtain ⟨l,hl,ok⟩ := List.any_eq_true.mp yes
  obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hl
  exact ⟨i,hi,by simpa using ok⟩

theorem model_of_assignment {n : Nat} {a : Nat → Bool} (yes : (formula n).eval a = true) : Nonempty (PairModel n) := by
  classical
  have vertex {v : Fin n} {c : CNF.Clause Nat} (hc : c ∈ vertexRules v) : c.eval a = true :=
    clause_true yes (List.mem_append_left _ (List.mem_append_left _ (List.mem_flatMap.mpr ⟨v,List.mem_finRange v,hc⟩)))
  have pairs {t : Finset (Fin n)} (two : t.card = 2) {c : CNF.Clause Nat} (hc : c ∈ pairRules t) : c.eval a = true :=
    clause_true yes (List.mem_append_left _ (List.mem_append_right _ (List.mem_flatMap.mpr
      ⟨t,mem_subsets.mpr ⟨Finset.subset_univ _,two⟩,hc⟩)))
  have fives {F : Finset (Fin n)} (size : F.card = 5) {c : CNF.Clause Nat} (hc : c ∈ fiveRules F) : c.eval a = true :=
    clause_true yes (List.mem_append_right _ (List.mem_flatMap.mpr ⟨F,mem_subsets.mpr ⟨Finset.subset_univ _,size⟩,hc⟩))
  refine ⟨⟨fun q => a (badId q),fun t => a (pairId t),?_,?_,?_,?_,?_⟩⟩
  · intro v
    obtain ⟨i,hi,ok⟩ := positive_elim (vertex (v := v) List.mem_cons_self)
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hi
    obtain ⟨sub,card⟩ := mem_subsets.mp hq
    exact ⟨q,card,fun h => (Finset.mem_erase.mp (sub h)).1 rfl,ok⟩
  · intro v
    obtain ⟨i,hi,ok⟩ := positive_elim (vertex (v := v) (List.mem_cons_of_mem _ List.mem_cons_self))
    obtain ⟨t,ht,rfl⟩ := List.mem_map.mp hi
    obtain ⟨mem,has⟩ := List.mem_filter.mp ht
    exact ⟨t,(mem_subsets.mp mem).2,of_decide_eq_true has,ok⟩
  · intro v
    refine ⟨Finset.univ.filter (fun w => w ≠ v ∧ a (pairId {v,w}) = true),?_,fun w ne ok => by simp [ne,ok]⟩
    by_contra! big
    obtain ⟨B,sub,four⟩ := Finset.exists_subset_card_eq (show 4 ≤ _ by exact big)
    have inc : B ⊆ Finset.univ.erase v := by
      intro w hw
      exact Finset.mem_erase.mpr ⟨(Finset.mem_filter.mp (sub hw)).2.1,Finset.mem_univ _⟩
    obtain ⟨i,hi,off⟩ := negative_elim (vertex (v := v) (List.mem_cons_of_mem _ (List.mem_cons_of_mem _
      (List.mem_map.mpr ⟨B,mem_subsets.mpr ⟨inc,four⟩,rfl⟩))))
    obtain ⟨w,hw,rfl⟩ := List.mem_map.mp hi
    have on := (Finset.mem_filter.mp (sub (mem_members.mp hw))).2.2
    simp [on] at off
  · intro F size q sub four bad
    have mem : q ∈ subsets F 4 := mem_subsets.mpr ⟨sub,four⟩
    have ok := fives size (List.mem_map.mpr ⟨q,mem,rfl⟩)
    have rest : (positive (((subsets F 4).filter (· != q)).map badId)).eval a = true := by
      simpa [bad] using ok
    obtain ⟨i,hi,yes'⟩ := positive_elim rest
    obtain ⟨r,hr,rfl⟩ := List.mem_map.mp hi
    obtain ⟨rm,ne⟩ := List.mem_filter.mp hr
    obtain ⟨rs,rc⟩ := mem_subsets.mp rm
    exact ⟨r,rs,rc,by simpa using ne,yes'⟩
  · intro t two on q four sub
    have ok := pairs two (List.mem_map.mpr ⟨q,mem_subsets.mpr ⟨sub,four⟩,rfl⟩)
    simpa [on] using ok

theorem formula_unsat {n : Nat} (large : 9 ≤ n) : CNF.Unsat (formula n) := by
  intro a
  cases h : (formula n).eval a with
  | false => rfl
  | true =>
    obtain ⟨M⟩ := model_of_assignment h
    exact False.elim (PairModelBound.no_pair_model large M)

end DeletionSystems

assert_no_sorry DeletionSystems.model_of_assignment
assert_no_sorry DeletionSystems.formula_unsat
#print axioms DeletionSystems.model_of_assignment
#print axioms DeletionSystems.formula_unsat
