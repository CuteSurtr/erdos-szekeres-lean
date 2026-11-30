import TripleSystems
import OmissionFacts
import DeletionFormulaUnsat

/-! A satisfying assignment of the triple formula would give a covering family of omissions with a six-point core.
Hence the formula is unsatisfiable for eleven or more points, without any SAT solver. -/

namespace TripleSystems

open Std.Sat DeletionSystems

private theorem clause_true {F : CNF Nat} {a : Nat → Bool} (yes : F.eval a = true) {c : CNF.Clause Nat} (hc : c ∈ F) :
    c.eval a = true := List.all_eq_true.mp yes c hc

private theorem positive_elim {xs : List Nat} {a : Nat → Bool} (yes : (positive xs).eval a = true) :
    ∃ i ∈ xs, a i = true := by
  obtain ⟨l,hl,ok⟩ := List.any_eq_true.mp yes
  obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hl
  exact ⟨i,hi,by simpa using ok⟩

theorem card_front {n : Nat} (large : 6 ≤ n) : (front n).card = 6 := by
  have eq : front n = (Finset.univ : Finset (Fin 6)).map (Fin.castLEEmb large) := by
    ext i
    simp only [front,Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_map]
    constructor
    · intro h
      exact ⟨⟨i.val,h⟩,Fin.ext rfl⟩
    · rintro ⟨j,rfl⟩
      exact j.isLt
  rw [eq,Finset.card_map,Finset.card_univ,Fintype.card_fin]

theorem covering_of_assignment {n : Nat} (large : 6 ≤ n) {a : Nat → Bool} (yes : (formula n).eval a = true) :
    OmissionSearch.Covering (ground n) (front n) (fun t => t.card = 3 ∧ admissible t ∧ a (takeKey t) = true) := by
  classical
  have req {c : CNF.Clause Nat} (hc : c ∈ required n) : c.eval a = true :=
    clause_true yes (List.mem_append_left _ (List.mem_append_left _ hc))
  have geo {c : CNF.Clause Nat} (hc : c ∈ geometryRules n) : c.eval a = true :=
    clause_true yes (List.mem_append_left _ (List.mem_append_right _ hc))
  have all (s : Finset (Fin n)) : s ⊆ ground n := Finset.subset_univ _
  have pairBad {A : Finset (Fin n)} (two : A.card = 2) : ∃ q ⊆ ground n \ A, q.card = 4 ∧ a (badKey q) = true := by
    have ok := req (List.mem_append_left _ (List.mem_append_left _
      (List.mem_map.mpr ⟨A,mem_subsets.mpr ⟨all A,two⟩,rfl⟩)))
    obtain ⟨i,hi,on⟩ := positive_elim ok
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hi
    obtain ⟨sub,four⟩ := mem_subsets.mp hq
    exact ⟨q,sub,four,on⟩
  have companion {F : Finset (Fin n)} (five : F.card = 5) {q : Finset (Fin n)} (sub : q ⊆ F) (four : q.card = 4)
      (bad : a (badKey q) = true) : ∃ r ⊆ F, r.card = 4 ∧ r ≠ q ∧ a (badKey r) = true := by
    have ok := geo (List.mem_append_left _ (List.mem_flatMap.mpr ⟨F,mem_subsets.mpr ⟨all F,five⟩,
      List.mem_map.mpr ⟨q,mem_subsets.mpr ⟨sub,four⟩,rfl⟩⟩))
    have rest : (positive (((subsets F 4).filter (· != q)).map badKey)).eval a = true := by simpa [bad] using ok
    obtain ⟨i,hi,on⟩ := positive_elim rest
    obtain ⟨r,hr,rfl⟩ := List.mem_map.mp hi
    obtain ⟨rm,ne⟩ := List.mem_filter.mp hr
    obtain ⟨rs,rc⟩ := mem_subsets.mp rm
    exact ⟨r,rs,rc,by simpa using ne,on⟩
  have incompatible {t : Finset (Fin n)} (three : t.card = 3) (adm : admissible t) (on : a (takeKey t) = true)
      {q : Finset (Fin n)} (sub : q ⊆ ground n \ t) (four : q.card = 4) : a (badKey q) = false := by
    have ok := geo (List.mem_append_right _ (List.mem_flatMap.mpr ⟨t,(in_triples t).mpr ⟨three,adm⟩,
      List.mem_append_left _ (List.mem_map.mpr ⟨q,mem_subsets.mpr ⟨sub,four⟩,rfl⟩)⟩))
    simpa [on] using ok
  refine ⟨all _,card_front large,fun t h => h.1,fun t _ => all t,fun t h => h.2.1,?_,?_⟩
  · intro v _
    have ok := req (List.mem_append_right _ (List.mem_map.mpr ⟨v,List.mem_finRange v,rfl⟩))
    obtain ⟨i,hi,on⟩ := positive_elim ok
    obtain ⟨t,ht,rfl⟩ := List.mem_map.mp hi
    obtain ⟨mem,has⟩ := List.mem_filter.mp ht
    obtain ⟨three,adm⟩ := (in_triples t).mp mem
    exact ⟨t,⟨three,adm,on⟩,of_decide_eq_true has⟩
  · intro x _ y _ xy u _ ux uy
    have hit {q : Finset (Fin n)} (four : q.card = 4) (bad : a (badKey q) = true) (t : Finset (Fin n))
        (ht : t.card = 3 ∧ admissible t ∧ a (takeKey t) = true) : ∃ z ∈ t, z ∈ q := by
      by_contra! none
      have sub : q ⊆ ground n \ t := fun z hz => Finset.mem_sdiff.mpr ⟨all _ hz,fun h => none z h hz⟩
      rw [incompatible ht.1 ht.2.1 ht.2.2 sub four] at bad
      exact Bool.noConfusion bad
    obtain ⟨q,sub,four,bad⟩ := pairBad (Finset.card_pair xy)
    have out {z : Fin n} (hz : z ∈ ({x,y} : Finset (Fin n))) : z ∉ q := fun h => (Finset.mem_sdiff.mp (sub h)).2 hz
    have xq := out (Finset.mem_insert_self x _)
    have yq := out (Finset.mem_insert_of_mem (Finset.mem_singleton_self y))
    by_cases uq : u ∈ q
    · exact ⟨q,four,uq,xq,yq,hit four bad⟩
    obtain ⟨r,rs,rfour,ne,rbad⟩ := companion (by rw [Finset.card_insert_of_notMem uq,four])
      (Finset.subset_insert u q) four bad
    refine ⟨r,rfour,?_,?_,?_,hit rfour rbad⟩
    · by_contra ur
      apply ne
      apply Finset.eq_of_subset_of_card_le _ (by omega)
      intro z hz
      exact (Finset.mem_insert.mp (rs hz)).resolve_left (fun e => ur (e ▸ hz))
    · intro h
      exact (Finset.mem_insert.mp (rs h)).elim (fun e => ux e.symm) xq
    · intro h
      exact (Finset.mem_insert.mp (rs h)).elim (fun e => uy e.symm) yq

theorem formula_unsat {n : Nat} (large : 11 ≤ n) : CNF.Unsat (formula n) := by
  intro a
  cases h : (formula n).eval a with
  | false => rfl
  | true =>
    have bound := OmissionSearch.card_le_ten (covering_of_assignment (by omega) h)
    rw [ground,Finset.card_univ,Fintype.card_fin] at bound
    omega

end TripleSystems

assert_no_sorry TripleSystems.formula_unsat
#print axioms TripleSystems.covering_of_assignment
#print axioms TripleSystems.formula_unsat
