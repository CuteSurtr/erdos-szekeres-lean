import L13.WordOwners

/-! Two prescribed letters on the actual residual configuration and their capacities. -/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.Subsets ES301Rows

namespace L13.WordOwners

open WordDeletion

theorem countP_ofFn {N : Nat} {α : Type*} (f : Fin N → α) (q : α → Bool) :
    (List.ofFn f).countP q = ∑ i, if q (f i) then 1 else 0 := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [List.ofFn_succ, List.countP_cons, Fin.sum_univ_succ, ih]
    omega

private def mask (i j : Fin 10) (a b : Bool) (t : Fin 10) : Option Bool :=
  if t = i then some a else if t=j then some b else none

private def slot {V : Type*} (p : Option Bool) (data : V → Bool) : Slot V :=
  match p with
  | some b => .fixed b
  | none => .keep data

private def slots {V : Type*} (p : Fin 10 → Option Bool) (data : V → Fin 10 → Bool) : List (Slot V) :=
  List.ofFn fun k ↦ slot (p k) (fun v ↦ data v k)

private theorem word_slots {V : Type*} (p : Fin 10 → Option Bool) (data : V → Fin 10 → Bool)
    (v : V) (realizes : ∀ k b, p k = some b → data v k = b) :
    word (slots p data) v = List.ofFn (data v) := by
  rw [word, slots, List.map_ofFn]
  congr 1
  funext k
  cases e : p k with
  | none => simp [slot, e, Slot.read, Function.comp_apply]
  | some b => simp [slot, e, Slot.read, Function.comp_apply, realizes k b e]

private theorem dimensions {V : Type*} (data : V → Fin 10 → Bool) (i j : Fin 10) (ne : i ≠ j)
    (a b z : Bool) :
    fixed (slots (mask i j a b) data) z =
      (if a=z then 1 else 0) + (if b=z then 1 else 0) := by
  rw [fixed, slots, countP_ofFn]
  have each (k : Fin 10) :
      (if Slot.isFixed z (slot (mask i j a b k) (fun v ↦ data v k)) then 1 else 0) =
      (if k=i then (if a=z then 1 else 0) else 0) +
      (if k=j then (if b=z then 1 else 0) else 0) := by
    by_cases ki : k=i <;> by_cases kj : k=j <;> simp_all [slot, mask, Slot.isFixed]
  simp_rw [each, Finset.sum_add_distrib]
  simp

namespace Residual
variable {n : Nat}

noncomputable def fibre (g : Residual n) (i j : Fin 10) (a b : Bool) : Finset (Fin n) := by
  classical exact Finset.univ.filter fun v ↦ g.bit v i = a ∧ g.bit v j = b

theorem bit_path (g : Residual n) (v : Fin n) : List.ofFn (g.bit v) = g.full v := by
  apply List.ext_getElem
  · simp [g.length]
  · intro k h h'
    simp only [List.getElem_ofFn, bit, List.getD_eq_getElem _ _ h']

theorem avoids (g : Residual n) (i j : Fin 10) (ne : i ≠ j) (a b : Bool) :
    let S := g.fibre i j a b
    ¬ (restrict g.c S).HasCap (4-((if a=true then 1 else 0)+(if b=true then 1 else 0))+2) ∧
    ¬ (restrict g.c S).HasCup (6-((if a=false then 1 else 0)+(if b=false then 1 else 0))+2) := by
  classical
  let S := g.fibre i j a b
  let emb : Fin S.card ↪o Fin n := S.orderEmbOfFin rfl
  let data (v : Fin S.card) := g.bit (emb v)
  let W := slots (mask i j a b) data
  have weq (v : Fin S.card) : word W v = g.full (emb v) := by
    rw [← bit_path, ← show word W v = List.ofFn (data v) from ?_]
    apply word_slots
    intro k o h
    have mem : emb v ∈ g.fibre i j a b := S.orderEmbOfFin_mem rfl v
    obtain ⟨ha,hb⟩ := (Finset.mem_filter.mp mem).2
    by_cases ki : k=i <;> by_cases kj : k=j <;> simp_all [mask, data]
  have assignment : Admissible (· < ·) (fun u v w : Fin S.card ↦ (restrict g.c S).cup u v w = false)
      (fun u v w : Fin S.card ↦ (restrict g.c S).cup u v w = true) (word W) 4 6
      (fun u v ↦ g.labels (emb u) (emb v)) := by
    refine ⟨fun v ↦ weq v ▸ g.counts (emb v), ?_, ?_, ?_⟩
    · intro u v uv
      have eq : word W = (fun v ↦ g.full (emb v)) := funext weq
      rw [eq]
      have e := g.assignment.edge (emb.strictMono uv)
      exact ⟨e.xpos,e.xbound,e.ypos,e.ybound,e.source,e.target⟩
    · intro u v w uv vw turn
      apply g.assignment.cap_growth (emb.strictMono uv) (emb.strictMono vw)
      simpa only [cup_eq g.c S u v w u.isLt v.isLt w.isLt, enum_eq S u u.isLt,
        enum_eq S v v.isLt, enum_eq S w w.isLt] using turn
    · intro u v w uv vw turn
      apply g.assignment.cup_growth (emb.strictMono uv) (emb.strictMono vw)
      simpa only [cup_eq g.c S u v w u.isLt v.isLt w.isLt, enum_eq S u u.isLt,
        enum_eq S v v.isLt, enum_eq S w w.isLt] using turn
  have reduced := delete_prescribed assignment
  have free := And.intro (cap_free reduced) (cup_free reduced)
  simpa only [W, dimensions data i j ne] using free

theorem mixed_capacity {C : Nat} (hC : N857Bound C) (g : Residual n) (i j : Fin 10)
    (ne : i ≠ j) (a b : Bool) (mix : a ≠ b) : (g.fibre i j a b).card ≤ C := by
  have ab := g.avoids i j ne a b
  apply hC _ _ _ _ (restrict_no_octagon g.c _ g.noOct)
  · cases a <;> cases b <;> simp_all
  · cases a <;> cases b <;> simp_all

theorem dd_capacity {M : Nat} (hM : N66Bound M) (g : Residual n) :
    (g.fibre 0 1 false false).card ≤ M := by
  have ab := g.avoids 0 1 (by decide) false false
  exact hM _ _ ab.1 ab.2 (restrict_no_octagon g.c _ g.noOct)

end Residual
end L13.WordOwners
