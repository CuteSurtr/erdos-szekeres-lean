import Typed.Count

/-!
# The kernel computation

The weight of a type depends on the incoming word `i` only through finitely many tests (`same`). So the incoming words fall
into a few classes with representatives `reps`. The table has one entry `(w, a, R, s)` for every word: `a` is the class of
`w`, digit `b` of `R` is a lower bound for the weight of outgoing word `w` with an incoming word of class `b`, over all kinds
(`entryOK`), and `s` is the slack. `rowOK` then runs over all pairs of words.
-/

open ErdosSzekeres ErdosSzekeres.Omission ES301Rows ES8H3

namespace TwoCase.Typed

/-- Two incoming words that rule `q` cannot distinguish. -/
def sameR (i r : List ℕ) : Rule → Bool
  | .c q x => (Nat.ble (hgt i (q - 1) + x) 6 == Nat.ble (hgt r (q - 1) + x) 6) &&
      (Nat.ble (hgt i 4 + x + 1) 6 == Nat.ble (hgt r 4 + x + 1) 6)
  | .w t x => (Nat.blt (hgt i (5 - x)) t == Nat.blt (hgt r (5 - x)) t) && (Nat.blt (hgt i (4 - x)) 6 == Nat.blt (hgt r (4 - x)) 6)
  | .H => true

/-- The same for all rules and for the conditions of the kinds. -/
def same (rs : List Rule) (i r : List ℕ) : Bool := Nat.beq (min (hgt i 4) 2) (min (hgt r 4) 2) && rs.all (sameR i r)

theorem sameR_app {i r : List ℕ} {q : Rule} (h : sameR i r q = true) (k : Kind) : q.app k i = q.app k r := by
  cases q <;> simp only [sameR, Bool.and_eq_true, beq_iff_eq] at h
  exacts [h.1, h.1, rfl]

theorem sameR_del {i r : List ℕ} {q : Rule} (h : sameR i r q = true) (k : Kind) (o : List ℕ) : q.del k i o = q.del k r o := by
  cases q <;> simp only [sameR, Bool.and_eq_true, beq_iff_eq] at h
  · simp only [Rule.del, h.2]
  · simp only [Rule.del, h.2]
  · rfl

theorem same_lam {i r : List ℕ} {P : List Rule} (h : ∀ q ∈ P, sameR i r q = true) (k : Kind) (o : List ℕ) :
    lam P k i o = lam P k r o := by
  induction P with
  | nil => rfl
  | cons q P ih =>
    simp only [lam, List.any_cons] at ih ⊢
    rw [sameR_del (h q (by simp)), ih fun q' h' => h q' (by simp [h'])]

theorem same_red {i r : List ℕ} {P : List Rule} (h : ∀ q ∈ P, sameR i r q = true) (k : Kind) (o : List ℕ) :
    red P k i o = red P k r o := by
  induction P generalizing o with
  | nil => rfl
  | cons q P ih =>
    simp only [red, List.foldl_cons] at ih ⊢
    rw [sameR_app (h q (by simp)), ih fun q' h' => h q' (by simp [h'])]

theorem same_wt {i r : List ℕ} {l : List (List Rule × ℕ)} (h : ∀ q ∈ l.flatMap Prod.fst, sameR i r q = true) (k : Kind)
    (o : List ℕ) : Side.wt k i o l = Side.wt k r o l := by
  induction l with
  | nil => rfl
  | cons x l ih =>
    obtain ⟨P, T⟩ := x
    have hP : ∀ q ∈ P, sameR i r q = true := fun q hq => h q (by simp [hq])
    simp only [Side.wt, same_lam hP, same_red hP, ih fun q hq => h q (by
      simp only [List.flatMap_cons, List.mem_append]; exact Or.inr hq)]

theorem same_kind {rs : List Rule} {i r : List ℕ} (h : same rs i r = true) (k : Kind) (o : List ℕ) :
    kindOK k i o = kindOK k r o := by
  simp only [same, Bool.and_eq_true, Nat.beq_eq] at h
  have h := h.1
  have e1 : Nat.ble 2 (hgt i 4) = Nat.ble 2 (hgt r 4) := by rw [Bool.eq_iff_iff]; simp only [Nat.ble_eq]; omega
  have e2 : Nat.ble (hgt i 4) 1 = Nat.ble (hgt r 4) 1 := by rw [Bool.eq_iff_iff]; simp only [Nat.ble_eq]; omega
  have e3 : Nat.beq (hgt i 4) 0 = Nat.beq (hgt r 4) 0 := by rw [Bool.eq_iff_iff]; simp only [Nat.beq_eq]; omega
  cases k <;> simp only [kindOK, e1, e2, e3]

theorem same_G {A : Side} {i r : List ℕ} (h : same (A.sys.flatMap Prod.fst) i r = true) (k : Kind) (o : List ℕ) :
    A.G k i o = A.G k r o := by
  simp only [same, Bool.and_eq_true, List.all_eq_true] at h
  simp only [Side.G, same_wt h.2]

/-- Entry of the table: word, class, weights, slack. -/
abbrev Ent := List ℕ × ℕ × ℕ × ℕ

/-- One class `b` with representative `r`. -/
def cellOK (A : Side) (w r : List ℕ) (g : ℕ) (k : Kind) : Bool := bif kindOK k r w then Nat.ble g (A.G k r w) else true

/-- The digits of `R` from `b` on are lower bounds. -/
def digsOK (A : Side) (w : List ℕ) (R : ℕ) : ℕ → List (List ℕ) → Bool
  | _, [] => true
  | b, r :: rs => bif cellOK A w r (dg R b) .o && cellOK A w r (dg R b) .K && cellOK A w r (dg R b) .V &&
      cellOK A w r (dg R b) .L then digsOK A w R (b + 1) rs else false

def entryOK (A : Side) (rules : List Rule) (reps : List (List ℕ)) (e : Ent) : Bool :=
  bif Nat.blt e.2.1 reps.length && same rules e.1 (reps.getD e.2.1 []) then digsOK A e.1 e.2.2.1 0 reps else false

/-- Outgoing word `w` of class `a` with weights `R` and slack `s`, against all incoming words. -/
def rowOK (need : ℕ) (w : List ℕ) (a R s : ℕ) : List Ent → Bool
  | [] => true
  | (i, b, R', _) :: l => bif (bif Nat.ble need (dg R b + dg R' a + s) then true else !compat i w) then rowOK need w a R s l
      else false

theorem digsOK_spec {A : Side} {w : List ℕ} {R : ℕ} {rs : List (List ℕ)} {b : ℕ} (h : digsOK A w R b rs = true) {j : ℕ}
    (hj : j < rs.length) (k : Kind) (hk : kindOK k (rs.getD j []) w = true) : dg R (b + j) ≤ A.G k (rs.getD j []) w := by
  induction rs generalizing b j with
  | nil => simp at hj
  | cons r rs ih =>
    simp only [digsOK, Bool.cond_eq_ite, Bool.ite_eq_true_distrib, Bool.and_eq_true] at h
    split at h
    · next h1 =>
      cases j with
      | zero =>
        simp only [List.getD_cons_zero] at hk ⊢
        have : cellOK A w r (dg R b) k = true := by cases k; exacts [h1.1.1.1, h1.1.1.2, h1.1.2, h1.2]
        simpa only [cellOK, hk, cond_true, Nat.ble_eq] using this
      | succ j =>
        have := ih h (j := j) (by simpa using hj) (by simpa using hk)
        simpa [Nat.add_assoc, Nat.add_comm 1 j] using this
    · exact absurd h (by simp)

theorem rowOK_spec {need : ℕ} {w : List ℕ} {a R s : ℕ} {l : List Ent} (h : rowOK need w a R s l = true) {e : Ent} (he : e ∈ l)
    (hc : compat e.1 w = true) : need ≤ dg R e.2.1 + dg e.2.2.1 a + s := by
  induction l with
  | nil => simp at he
  | cons x l ih =>
    obtain ⟨i, b, R', s'⟩ := x
    rw [rowOK] at h
    cases h1 : (bif Nat.ble need (dg R b + dg R' a + s) then true else !compat i w) with
    | false => rw [h1] at h; simp at h
    | true =>
      rw [h1, cond_true] at h
      rcases List.mem_cons.mp he with rfl | he
      · cases h2 : Nat.ble need (dg R b + dg R' a + s) with
        | true => exact Nat.le_of_ble_eq_true h2
        | false => rw [h2, cond_false] at h1; dsimp only at hc; rw [hc] at h1; simp at h1
      · exact ih h he

/-- The checks for a block of outgoing words. -/
def blockE (A : Side) (rules : List Rule) (reps : List (List ℕ)) (l : List Ent) : Bool := l.all (entryOK A rules reps)
def blockP (need : ℕ) (tab : List Ent) (l : List Ent) : Bool := l.all fun e => rowOK need e.1 e.2.1 e.2.2.1 e.2.2.2 tab

/-- **The checker.** Everything on the right is a computation. -/
theorem bound_of_check {A : Side} {rules : List Rule} {reps : List (List ℕ)} {tab : List Ent} {C D2 S N : ℕ}
    (hC : SysOK A.sys C) (hr : A.sys.flatMap Prod.fst = rules) (hw : tab.map Prod.fst = words 5 6)
    (hE : blockE A rules reps tab = true) (hP : blockP (D2 + 2 * A.M) tab tab = true)
    (hS : (tab.map fun e => e.2.2.2).sum = S)
    (num : 2 * (C + 54 * A.yI + 94 * A.yY) + S < (N + 1) * D2)
    (h66 : N66Bound 54) (h67 : N67Bound 94) : AsymmetricBound N := by
  subst hr
  simp only [blockE, blockP, List.all_eq_true] at hE hP
  refine bound_of_types hC (ent := tab.map fun e => (e.1, e.2.2.2)) (by rw [List.map_map]; exact hw)
    (le_of_eq (by rw [List.map_map]; exact hS)) ?_ num h66 h67
  intro i o s ho hi hc k k' hk hk'
  obtain ⟨e, he, e1⟩ := List.mem_map.mp ho
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj e1
  have hi' := mem_words hi
  rw [← hw, List.mem_map] at hi'
  obtain ⟨f, hf, rfl⟩ := hi'
  have ent {x : Ent} (hx : x ∈ tab) : x.2.1 < reps.length ∧ same (A.sys.flatMap Prod.fst) x.1 (reps.getD x.2.1 []) = true ∧
      digsOK A x.1 x.2.2.1 0 reps = true := by
    have h := hE x hx
    rw [entryOK] at h
    cases h1 : Nat.blt x.2.1 reps.length && same (A.sys.flatMap Prod.fst) x.1 (reps.getD x.2.1 []) with
    | false => rw [h1] at h; simp at h
    | true =>
      rw [h1, cond_true] at h
      simp only [Bool.and_eq_true, Nat.blt_eq] at h1
      exact ⟨h1.1, h1.2, h⟩
  have he' := ent he
  have hf' := ent hf
  have a1 := digsOK_spec he'.2.2 hf'.1 k (by rw [← same_kind hf'.2.1]; exact hk)
  have a2 := digsOK_spec hf'.2.2 he'.1 k' (by rw [← same_kind he'.2.1]; exact hk')
  rw [← same_G hf'.2.1, Nat.zero_add] at a1
  rw [← same_G he'.2.1, Nat.zero_add] at a2
  have := rowOK_spec (hP e he) hf hc
  omega

/-! ### The capacity of a system, with untrusted bit masks for the rows -/

open Tree (Fam)

/-- `cap` without the families B5. -/
def cap0 : Fam → Option ℕ
  | .win st l => capOf 6 l st 5 6
  | _ => none

theorem cap0_valid (H : Inputs 6) (r : Fam) (m : ℕ) (h : cap0 r = some m) : Valid 5 6 (Tree.mem r) m := by
  cases r with
  | win st l => exact capOf_valid H h
  | b5 D => simp [cap0] at h
  | b5r D => simp [cap0] at h

/-- What the weights exceed the rows by. -/
def exc (T : ℕ) (X : List (Fam × ℕ)) : List (List ℕ × ℕ) → ℕ
  | [] => 0
  | (w, R) :: l => (dig T w - Tree.covH w R X) + exc T X l

theorem exc_ge (T : ℕ) (X : List (Fam × ℕ)) (l : List (List ℕ × ℕ)) :
    ((l.map Prod.fst).map fun w => dig T w - Tree.cov Tree.mem w X).sum ≤ exc T X l := by
  induction l with
  | nil => exact le_rfl
  | cons x l ih =>
    obtain ⟨w, R⟩ := x
    simp only [List.map_cons, List.sum_cons, exc]
    have := Tree.covH_le w R X
    omega

theorem exc_append (T : ℕ) (X : List (Fam × ℕ)) (l l' : List (List ℕ × ℕ)) : exc T X (l ++ l') = exc T X l + exc T X l' := by
  induction l with
  | nil => simp [exc]
  | cons x l ih => obtain ⟨w, R⟩ := x; simp only [List.cons_append, exc, ih]; omega

theorem wvalid_of_exc {cp : Fam → Option ℕ} (hv : ∀ r m, cp r = some m → Valid 5 6 (Tree.mem r) m) {T : ℕ} {X : List (Fam × ℕ)}
    {l : List (List ℕ × ℕ)} {s e : ℕ} (hs : Tree.capSum cp X = some s) (hl : l.map Prod.fst = words 5 6) (he : exc T X l = e) :
    WValid (dig T) (s + e) :=
  wvalid_of hv hs (by rw [← hl, ← he]; exact exc_ge T X l)

theorem blockE_append (A : Side) (rules : List Rule) (reps : List (List ℕ)) (l l' : List Ent) :
    blockE A rules reps (l ++ l') = (blockE A rules reps l && blockE A rules reps l') := List.all_append
theorem blockP_append (need : ℕ) (tab l l' : List Ent) : blockP need tab (l ++ l') = (blockP need tab l && blockP need tab l') :=
  List.all_append

end TwoCase.Typed

#print axioms TwoCase.Typed.bound_of_check
#print axioms TwoCase.Typed.wvalid_of_exc
