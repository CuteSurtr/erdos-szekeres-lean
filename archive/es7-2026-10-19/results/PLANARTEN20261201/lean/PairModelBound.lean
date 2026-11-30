import DeletionSystems

/-! There is no pair model on nine or more points. This is a short counting argument, it uses no SAT solver. -/

namespace PairModelBound

open DeletionSystems

variable {n : Nat} (M : PairModel n)

/-- Two different points are joined if deleting both of them repairs the set. -/
def Adj (v w : Fin n) : Prop := w ≠ v ∧ M.pair {v,w} = true

instance (v w : Fin n) : Decidable (Adj M v w) := inferInstanceAs (Decidable (_ ∧ _))

def nb (v : Fin n) : Finset (Fin n) := Finset.univ.filter (Adj M v)

variable {M}

theorem mem_nb {v w : Fin n} : w ∈ nb M v ↔ Adj M v w := by simp [nb]

theorem Adj.symm {v w : Fin n} (h : Adj M v w) : Adj M w v :=
  ⟨h.1.symm,by rw [Finset.pair_comm]; exact h.2⟩

theorem nb_symm {v w : Fin n} (h : w ∈ nb M v) : v ∈ nb M w := mem_nb.mpr (mem_nb.mp h).symm

theorem not_self {v : Fin n} : v ∉ nb M v := fun h => (mem_nb.mp h).1 rfl

theorem nb_small (v : Fin n) : (nb M v).card ≤ 3 := by
  obtain ⟨D,small,all⟩ := M.degree v
  exact (Finset.card_le_card fun w hw => all w (mem_nb.mp hw).1 (mem_nb.mp hw).2).trans small

theorem nb_nonempty (v : Fin n) : (nb M v).Nonempty := by
  obtain ⟨t,two,inside,yes⟩ := M.cover v
  obtain ⟨a,b,ne,rfl⟩ := Finset.card_eq_two.mp two
  rcases Finset.mem_insert.mp inside with rfl | h
  · exact ⟨b,mem_nb.mpr ⟨ne.symm,yes⟩⟩
  · rw [Finset.mem_singleton] at h
    subst h
    exact ⟨a,mem_nb.mpr ⟨ne,by rw [Finset.pair_comm]; exact yes⟩⟩

/-- A bad quadruple meets every edge. -/
theorem meets {v w : Fin n} (h : w ∈ nb M v) {q : Finset (Fin n)} (four : q.card = 4) (bad : M.bad q = true) :
    v ∈ q ∨ w ∈ q := by
  by_contra none
  push_neg at none
  have sub : q ⊆ Finset.univ \ {v,w} := by
    intro x hx
    refine Finset.mem_sdiff.mpr ⟨Finset.mem_univ _,?_⟩
    simp only [Finset.mem_insert,Finset.mem_singleton]
    rintro (rfl | rfl)
    · exact none.1 hx
    · exact none.2 hx
  have off := M.incompatible {v,w} (Finset.card_pair (mem_nb.mp h).1.symm) (mem_nb.mp h).2 q four sub
  simp [bad] at off

theorem nb_subset {v : Fin n} {q : Finset (Fin n)} (four : q.card = 4) (bad : M.bad q = true) (out : v ∉ q) :
    nb M v ⊆ q := fun _ hw => (meets hw four bad).resolve_left out

/-- For different points v and y, some bad quadruple avoids v and contains y. -/
theorem exchange {v y : Fin n} (ne : y ≠ v) :
    ∃ q : Finset (Fin n), q.card = 4 ∧ M.bad q = true ∧ v ∉ q ∧ y ∈ q := by
  obtain ⟨q,four,out,bad⟩ := M.single v
  by_cases inside : y ∈ q
  · exact ⟨q,four,bad,out,inside⟩
  obtain ⟨r,sub,rfour,other,rbad⟩ := M.five (insert y q) (by rw [Finset.card_insert_of_notMem inside,four]) q
    (Finset.subset_insert _ _) four bad
  refine ⟨r,rfour,rbad,?_,?_⟩
  · intro h
    rcases Finset.mem_insert.mp (sub h) with e | e
    · exact ne e.symm
    · exact out e
  · by_contra away
    apply other
    apply Finset.eq_of_subset_of_card_le _ (by omega)
    intro x hx
    exact (Finset.mem_insert.mp (sub hx)).resolve_left (fun e => away (e ▸ hx))

/-- A set with at least k elements has an element outside any set with fewer than k elements. -/
private theorem pick {s t : Finset (Fin n)} (h : t.card < s.card) : ∃ x ∈ s, x ∉ t :=
  Finset.exists_mem_notMem_of_card_lt_card h

private theorem card_rest {s : Finset (Fin n)} : (Finset.univ \ s).card = n - s.card := by
  rw [Finset.card_sdiff_of_subset (Finset.subset_univ s),Finset.card_univ,Fintype.card_fin]

/-! ### A point of degree three -/

private theorem full_quad {v y : Fin n} (three : (nb M v).card = 3) (out : y ∉ insert v (nb M v)) :
    (insert y (nb M v)).card = 4 ∧ M.bad (insert y (nb M v)) = true := by
  have ne : y ≠ v := fun e => out (e ▸ Finset.mem_insert_self _ _)
  have away : y ∉ nb M v := fun h => out (Finset.mem_insert_of_mem h)
  have size : (insert y (nb M v)).card = 4 := by rw [Finset.card_insert_of_notMem away,three]
  obtain ⟨q,four,bad,vq,yq⟩ := exchange (M := M) ne
  have eq : insert y (nb M v) = q :=
    Finset.eq_of_subset_of_card_le (Finset.insert_subset yq (nb_subset four bad vq)) (by omega)
  exact ⟨size,eq ▸ bad⟩

private theorem no_three (large : 9 ≤ n) {v : Fin n} (three : (nb M v).card = 3) : False := by
  classical
  set B := nb M v with hB
  set X := Finset.univ \ insert v B with hX
  have vb : v ∉ B := not_self
  have sizeX : X.card = n-4 := by rw [hX,card_rest,Finset.card_insert_of_notMem vb,three]
  have inX {x : Fin n} : x ∈ X ↔ x ≠ v ∧ x ∉ B := by simp [hX]
  have outside {x : Fin n} (hx : x ∈ X) : x ∉ insert v B := (Finset.mem_sdiff.mp hx).2
  have toB {x : Fin n} (hx : x ∈ X) : ∃ b ∈ B, b ∈ nb M x := by
    obtain ⟨p,hp⟩ := nb_nonempty (M := M) x
    by_cases pB : p ∈ B
    · exact ⟨p,pB,hp⟩
    exfalso
    obtain ⟨y,yX,yo⟩ := pick (s := X) (t := {x,p}) (by have := Finset.card_le_two (a := x) (b := p); omega)
    obtain ⟨four,bad⟩ := full_quad three (outside yX)
    simp only [Finset.mem_insert,Finset.mem_singleton,not_or] at yo
    rcases meets hp four bad with h | h
    · rcases Finset.mem_insert.mp h with e | e
      · exact yo.1 e.symm
      · exact (inX.mp hx).2 e
    · rcases Finset.mem_insert.mp h with e | e
      · exact yo.2 e.symm
      · exact pB e
  have single (b : Fin n) (hb : b ∈ B) : (nb M b ∩ X).card ≤ 1 := by
    by_contra! two
    have vn : v ∈ nb M b := nb_symm hb
    have vX : v ∉ X := fun h => (inX.mp h).1 rfl
    have sub : insert v (nb M b ∩ X) ⊆ nb M b := Finset.insert_subset vn Finset.inter_subset_left
    have size : (insert v (nb M b ∩ X)).card = (nb M b ∩ X).card+1 :=
      Finset.card_insert_of_notMem fun h => vX (Finset.mem_inter.mp h).2
    have le := Finset.card_le_card sub
    have small := nb_small (M := M) b
    have all : insert v (nb M b ∩ X) = nb M b := Finset.eq_of_subset_of_card_le sub (by omega)
    have three' : (nb M b).card = 3 := by omega
    have inside {p : Fin n} (hp : p ∈ nb M b) : p = v ∨ p ∈ X := by
      rw [← all] at hp
      exact (Finset.mem_insert.mp hp).imp id fun h => (Finset.mem_inter.mp h).2
    obtain ⟨x,xX,xo⟩ := pick (s := X) (t := nb M b ∩ X) (by omega)
    have xb : x ∉ nb M b := fun h => xo (Finset.mem_inter.mpr ⟨h,xX⟩)
    obtain ⟨c,cB,cx⟩ := toB xX
    have cb : c ≠ b := fun e => xb (nb_symm (e ▸ cx))
    obtain ⟨d,dB,dout⟩ := pick (s := B) (t := {b,c}) (by have := Finset.card_le_two (a := b) (b := c); omega)
    simp only [Finset.mem_insert,Finset.mem_singleton,not_or] at dout
    have notIn {e : Fin n} (he : e ∈ B) : e ∉ nb M b := by
      intro h
      rcases inside h with rfl | hX'
      · exact vb he
      · exact (inX.mp hX').2 he
    have out : d ∉ insert b (nb M b) := by
      simp only [Finset.mem_insert,not_or]
      exact ⟨dout.1,notIn dB⟩
    obtain ⟨four,bad⟩ := full_quad three' out
    rcases meets cx four bad with h | h
    · rcases Finset.mem_insert.mp h with rfl | h
      · exact (inX.mp xX).2 dB
      · exact xb h
    · rcases Finset.mem_insert.mp h with e | h
      · exact dout.2 e.symm
      · exact notIn cB h
  have covered : X ⊆ B.biUnion (fun b => nb M b ∩ X) := by
    intro x hx
    obtain ⟨b,hb,adj⟩ := toB hx
    exact Finset.mem_biUnion.mpr ⟨b,hb,Finset.mem_inter.mpr ⟨nb_symm adj,hx⟩⟩
  have count := (Finset.card_le_card covered).trans (Finset.card_biUnion_le_card_mul B _ 1 single)
  omega

/-! ### All degrees at most two -/

private theorem no_two (large : 9 ≤ n) (deg : ∀ x, (nb M x).card ≤ 2) {v : Fin n} (two : (nb M v).card = 2) : False := by
  classical
  set B := nb M v with hB
  set R := Finset.univ \ insert v B with hR
  have vb : v ∉ B := not_self
  have sizeR : R.card = n-3 := by rw [hR,card_rest,Finset.card_insert_of_notMem vb,two]
  have inR {x : Fin n} : x ∈ R ↔ x ≠ v ∧ x ∉ B := by simp [hR]
  -- every point of R belongs to a pair of points of R which meets all edges inside R
  have cover (y : Fin n) (hy : y ∈ R) : ∃ z ∈ R, z ≠ y ∧ ∀ p ∈ R, ∀ s ∈ R, s ∈ nb M p → s ≠ y → p ≠ y → p = z ∨ s = z := by
    obtain ⟨q,four,bad,vq,yq⟩ := exchange (M := M) (inR.mp hy).1
    have sub : insert y B ⊆ q := Finset.insert_subset yq (nb_subset four bad vq)
    have size : (insert y B).card = 3 := by rw [Finset.card_insert_of_notMem (inR.mp hy).2,two]
    have one : (q \ insert y B).card = 1 := by rw [Finset.card_sdiff_of_subset sub,four,size]
    obtain ⟨z,hz⟩ := Finset.card_eq_one.mp one
    have zmem : z ∈ q \ insert y B := by simp [hz]
    obtain ⟨zq,zo⟩ := Finset.mem_sdiff.mp zmem
    simp only [Finset.mem_insert,not_or] at zo
    have qmem {p : Fin n} (hp : p ∈ q) (pR : p ∈ R) (py : p ≠ y) : p = z := by
      have : p ∈ q \ insert y B := by
        refine Finset.mem_sdiff.mpr ⟨hp,?_⟩
        simp only [Finset.mem_insert,not_or]
        exact ⟨py,(inR.mp pR).2⟩
      rwa [hz,Finset.mem_singleton] at this
    refine ⟨z,inR.mpr ⟨fun e => vq (e ▸ zq),zo.2⟩,zo.1,?_⟩
    intro p pR s sR adj sy py
    exact (meets adj four bad).imp (fun h => qmem h pR py) (fun h => qmem h sR sy)
  have atMost (b : Fin n) (hb : b ∈ B) : (nb M b ∩ R).card ≤ 1 := by
    have vn : v ∈ nb M b := nb_symm hb
    have vR : v ∉ R := fun h => (inR.mp h).1 rfl
    have sub : insert v (nb M b ∩ R) ⊆ nb M b := Finset.insert_subset vn Finset.inter_subset_left
    have size : (insert v (nb M b ∩ R)).card = (nb M b ∩ R).card+1 :=
      Finset.card_insert_of_notMem fun h => vR (Finset.mem_inter.mp h).2
    have le := Finset.card_le_card sub
    have := deg b
    omega
  set T := B.biUnion (fun b => nb M b ∩ R) with hT
  have sizeT : T.card ≤ 2 := by
    have h := Finset.card_biUnion_le_card_mul B (fun b => nb M b ∩ R) 1 atMost
    rwa [two,mul_one] at h
  have free {x : Fin n} (hx : x ∈ R) (xT : x ∉ T) : nb M x ⊆ R := by
    intro p hp
    refine inR.mpr ⟨?_,?_⟩
    · rintro rfl
      exact (inR.mp hx).2 (nb_symm hp)
    · intro pB
      exact xT (Finset.mem_biUnion.mpr ⟨p,pB,Finset.mem_inter.mpr ⟨nb_symm hp,hx⟩⟩)
  have inner (y : Fin n) (hy : y ∈ R) : ∃ p ∈ R, p ∈ nb M y := by
    by_contra! none
    obtain ⟨z,zR,_,all⟩ := cover y hy
    have sub : R \ insert z T ⊆ nb M z := by
      intro x hx
      obtain ⟨xR,xo⟩ := Finset.mem_sdiff.mp hx
      simp only [Finset.mem_insert,not_or] at xo
      obtain ⟨p,hp⟩ := nb_nonempty (M := M) x
      have pR := free xR xo.2 hp
      have xy : x ≠ y := by rintro rfl; exact none p pR hp
      have py : p ≠ y := by rintro rfl; exact none x xR (nb_symm hp)
      rcases all x xR p pR hp py xy with e | e
      · exact False.elim (xo.1 e)
      · exact e ▸ nb_symm hp
    have c1 := Finset.card_le_card sub
    have c2 := Finset.le_card_sdiff (insert z T) R
    have c3 := Finset.card_insert_le z T
    have := deg z
    omega
  have tight (y : Fin n) (hy : y ∈ R) : ∃ z ∈ R, (∀ p ∈ R, ∀ s ∈ R, s ∈ nb M p → s ≠ y → p ≠ y → p = z ∨ s = z) ∧
      (nb M y).card = 2 ∧ Disjoint (nb M y) (nb M z) ∧ nb M y ⊆ R ∧ z ∉ nb M y := by
    obtain ⟨z,zR,zy,all⟩ := cover y hy
    have sub : R \ {y,z} ⊆ nb M y ∪ nb M z := by
      intro x hx
      obtain ⟨xR,xo⟩ := Finset.mem_sdiff.mp hx
      simp only [Finset.mem_insert,Finset.mem_singleton,not_or] at xo
      obtain ⟨p,pR,hp⟩ := inner x xR
      by_cases py : p = y
      · exact Finset.mem_union_left _ (nb_symm (py ▸ hp))
      · rcases all x xR p pR hp py xo.1 with e | e
        · exact False.elim (xo.2 e)
        · exact Finset.mem_union_right _ (nb_symm (e ▸ hp))
    have pairSub : ({y,z} : Finset (Fin n)) ⊆ R := by simp [Finset.insert_subset_iff,hy,zR]
    have c1 := Finset.card_le_card sub
    rw [Finset.card_sdiff_of_subset pairSub,Finset.card_pair zy.symm] at c1
    have c2 := Finset.card_union_add_card_inter (nb M y) (nb M z)
    have dy := deg y
    have dz := deg z
    have empty : (nb M y ∩ nb M z).card = 0 := by omega
    have eq : R \ {y,z} = nb M y ∪ nb M z := Finset.eq_of_subset_of_card_le sub (by
      rw [Finset.card_sdiff_of_subset pairSub,Finset.card_pair zy.symm]; omega)
    have inside : nb M y ⊆ R \ {y,z} := eq ▸ Finset.subset_union_left
    refine ⟨z,zR,all,by omega,Finset.disjoint_iff_inter_eq_empty.mpr (Finset.card_eq_zero.mp empty),
      inside.trans Finset.sdiff_subset,?_⟩
    intro h
    have := (Finset.mem_sdiff.mp (inside h)).2
    simp at this
  obtain ⟨y,hy⟩ := Finset.card_pos.mp (show 0 < R.card by omega)
  obtain ⟨z,zR,all,two',apart,inside,zo⟩ := tight y hy
  obtain ⟨p,hp⟩ := Finset.card_pos.mp (show 0 < (nb M y).card by omega)
  have pR := inside hp
  obtain ⟨_,_,_,twoP,_,insideP,_⟩ := tight p pR
  obtain ⟨s,hs,sy⟩ := pick (s := nb M p) (t := {y}) (by rw [Finset.card_singleton]; omega)
  rw [Finset.mem_singleton] at sy
  have py : p ≠ y := fun e => not_self (e ▸ hp)
  rcases all p pR s (insideP hs) hs sy py with e | e
  · exact zo (e ▸ hp)
  · exact Finset.disjoint_left.mp apart hp (nb_symm (e ▸ hs))

theorem no_pair_model (large : 9 ≤ n) (M : PairModel n) : False := by
  classical
  by_cases deg3 : ∃ v, (nb M v).card = 3
  · obtain ⟨v,three⟩ := deg3
    exact no_three large three
  have le2 (x) : (nb M x).card ≤ 2 := by
    have := nb_small (M := M) x
    have : (nb M x).card ≠ 3 := fun h => deg3 ⟨x,h⟩
    omega
  by_cases deg2 : ∃ v, (nb M v).card = 2
  · obtain ⟨v,two⟩ := deg2
    exact no_two large le2 two
  have le1 (x) : (nb M x).card ≤ 1 := by
    have := le2 x
    have : (nb M x).card ≠ 2 := fun h => deg2 ⟨x,h⟩
    omega
  obtain ⟨q,four,_,bad⟩ := M.single ⟨0,by omega⟩
  have covered : Finset.univ \ q ⊆ q.biUnion (nb M) := by
    intro x hx
    obtain ⟨p,hp⟩ := nb_nonempty (M := M) x
    have pq := (meets hp four bad).resolve_left (Finset.mem_sdiff.mp hx).2
    exact Finset.mem_biUnion.mpr ⟨p,pq,nb_symm hp⟩
  have count := (Finset.card_le_card covered).trans (Finset.card_biUnion_le_card_mul q _ 1 fun x _ => le1 x)
  rw [card_rest,four] at count
  omega

end PairModelBound

assert_no_sorry PairModelBound.no_pair_model
#print axioms PairModelBound.no_pair_model
