import Std.Data.HashMap
import HT.Text

/-!
# A streaming RUP checker with its soundness proof (Std-only)

`St G` is the state of the checker for the clause list `G`. Its proof fields say that every live clause is implied by `G`
and that `done` implies that `G` is unsatisfiable, so whatever actions are fed to `St.add` and `St.del`, a state with
`done = true` yields a proof of `¬DimacsSatisfiable G` (`St.unsat`). Only RUP steps (nonnegative hints) are accepted.
-/

namespace LratS
open EncB

/-- The clause has a literal that holds under `ν`. -/
def ClSat (ν : Nat → Bool) (D : Array Int) : Prop := ∃ j, j < D.size ∧ LitSat ν (D.getD j 0)

theorem not_litSat_zero (ν : Nat → Bool) : ¬LitSat ν 0 := by
  rintro (⟨h, -⟩ | ⟨h, -⟩) <;> omega

theorem litSat_neg {ν : Nat → Bool} {l : Int} (h : LitSat ν l) : ¬LitSat ν (-l) := by
  rintro (⟨h1, h2⟩ | ⟨h1, h2⟩) <;> rcases h with ⟨h3, h4⟩ | ⟨h3, h4⟩ <;> rw [Int.natAbs_neg] at h2
  · omega
  · rw [h4] at h2; exact absurd h2 (by simp)
  · rw [h4] at h2; exact absurd h2 (by simp)
  · omega

theorem litSat_of_not {ν : Nat → Bool} {l : Int} (h0 : l ≠ 0) (h : ¬LitSat ν l) : LitSat ν (-l) := by
  unfold LitSat at *
  rw [Int.natAbs_neg]
  rcases Int.lt_trichotomy l 0 with hl | hl | hl
  · left
    refine ⟨by omega, ?_⟩
    cases hv : ν l.natAbs
    · exact absurd (Or.inr ⟨hl, hv⟩) h
    · rfl
  · exact absurd hl h0
  · right
    refine ⟨by omega, ?_⟩
    cases hv : ν l.natAbs
    · rfl
    · exact absurd (Or.inl ⟨hl, hv⟩) h

/-! ## Marks -/

/-- The index of a literal in the array of marks. -/
def litIx : Int → Nat
  | .ofNat n => 2 * n
  | .negSucc n => 2 * n + 3

theorem litIx_inj {a b : Int} (h : litIx a = litIx b) : a = b := by
  cases a <;> cases b <;> simp only [litIx] at h <;> first | omega | (congr 1; omega)

/-- The literal is marked true in the current check (`s`: number of the check). -/
def marked (A : Array Nat) (s : Nat) (l : Int) : Bool := A.getD (litIx l) 0 == s

/-- Mark a literal. -/
def mark (A : Array Nat) (s : Nat) (l : Int) : Array Nat := A.setIfInBounds (litIx l) s

theorem getD_set {A : Array Nat} {i j s : Nat} (h : (A.setIfInBounds i s).getD j 0 ≠ A.getD j 0) : i = j := by
  refine Classical.byContradiction fun hij => h ?_
  simp [Array.getD_eq_getD_getElem?, hij]

theorem getD_set_le {A : Array Nat} {i j s : Nat} : (A.setIfInBounds i s).getD j 0 ≤ max s (A.getD j 0) := by
  simp only [Array.getD_eq_getD_getElem?, Array.getElem?_setIfInBounds]
  split
  · split
    · exact Nat.le_max_left _ _
    · exact Nat.zero_le _
  · exact Nat.le_max_right _ _

theorem marked_mark {A : Array Nat} {s : Nat} {l l' : Int} (h : marked (mark A s l) s l' = true) :
    l' = l ∨ marked A s l' = true := by
  by_cases hd : (A.setIfInBounds (litIx l) s).getD (litIx l') 0 = A.getD (litIx l') 0
  · right
    rw [marked, mark, hd] at h
    exact h
  · exact Or.inl (litIx_inj (getD_set hd)).symm

/-- All marks are at most `s`. -/
def Bd (A : Array Nat) (s : Nat) : Prop := ∀ i, A.getD i 0 ≤ s

theorem Bd.mark {A : Array Nat} {s : Nat} (h : Bd A s) (l : Int) : Bd (mark A s l) s := fun i =>
  Nat.le_trans getD_set_le (Nat.max_le.2 ⟨Nat.le_refl _, h i⟩)

/-- Every marked literal holds. -/
def Good (ν : Nat → Bool) (A : Array Nat) (s : Nat) : Prop := ∀ l, marked A s l = true → LitSat ν l

/-- A new check starts without marks. -/
theorem good_start {ν : Nat → Bool} {A : Array Nat} {s : Nat} (h : Bd A s) : Good ν A (s + 1) := by
  intro l hl
  have h1 := h (litIx l)
  have h2 : A.getD (litIx l) 0 = s + 1 := by simpa [marked] using hl
  omega

theorem Good.mark {ν : Nat → Bool} {A : Array Nat} {s : Nat} {l : Int} (h : Good ν A s) (hl : LitSat ν l) :
    Good ν (mark A s l) s := by
  intro l' h'
  rcases marked_mark h' with rfl | h'
  · exact hl
  · exact h l' h'

/-- Mark the negations of the first `i` literals of `C`. -/
def markNeg (s : Nat) (C : Array Int) : Nat → Array Nat → Array Nat
  | 0, A => A
  | i + 1, A =>
    let l := C.getD i 0
    if l = 0 then markNeg s C i A else markNeg s C i (mark A s (-l))

theorem markNeg_bd {s : Nat} {C : Array Int} : ∀ (i : Nat) {A : Array Nat}, Bd A s → Bd (markNeg s C i A) s
  | 0, _, h => h
  | i + 1, A, h => by
    unfold markNeg
    dsimp only
    split
    · exact markNeg_bd i h
    · exact markNeg_bd i (h.mark _)

theorem markNeg_good {ν : Nat → Bool} {s : Nat} {C : Array Int} (hC : ¬ClSat ν C) :
    ∀ (i : Nat) {A : Array Nat}, i ≤ C.size → Good ν A s → Good ν (markNeg s C i A) s
  | 0, _, _, h => h
  | i + 1, A, hi, h => by
    unfold markNeg
    dsimp only
    split
    · exact markNeg_good hC i (by omega) h
    · rename_i h0
      exact markNeg_good hC i (by omega) (h.mark (litSat_of_not h0 fun hl => hC ⟨i, by omega, hl⟩))

/-! ## Unit propagation -/

/-- Scan the first `i` literals: `some u` if all are false except possibly the literal `u` (`u = 0`: all are false). -/
def scan (A : Array Nat) (s : Nat) (D : Array Int) : Nat → Int → Option Int
  | 0, u => some u
  | i + 1, u =>
    let l := D.getD i 0
    if marked A s (-l) then scan A s D i u
    else if u = 0 then scan A s D i l
    else none

theorem scan_spec {A : Array Nat} {s : Nat} {D : Array Int} : ∀ (i : Nat) {u v : Int}, scan A s D i u = some v →
    (u ≠ 0 → v = u) ∧ ∀ j, j < i → marked A s (-(D.getD j 0)) = true ∨ D.getD j 0 = v ∨ D.getD j 0 = 0
  | 0, u, v, h => by
    simp only [scan, Option.some.injEq] at h
    exact ⟨fun _ => h.symm, fun j hj => absurd hj (Nat.not_lt_zero j)⟩
  | i + 1, u, v, h => by
    unfold scan at h
    dsimp only at h
    split at h
    · rename_i hm
      obtain ⟨h1, h2⟩ := scan_spec i h
      refine ⟨h1, fun j hj => ?_⟩
      by_cases hji : j = i
      · rw [hji]; exact Or.inl hm
      · exact h2 j (by omega)
    · split at h
      · rename_i hm hu
        obtain ⟨h1, h2⟩ := scan_spec i h
        refine ⟨fun h0 => absurd hu h0, fun j hj => ?_⟩
        by_cases hji : j = i
        · rw [hji]
          by_cases hl : D.getD i 0 = 0
          · exact Or.inr (Or.inr hl)
          · exact Or.inr (Or.inl (h1 hl).symm)
        · exact h2 j (by omega)
      · exact absurd h (by simp)

/-- A unit clause under good marks: its literal holds; a falsified clause is impossible. -/
theorem scan_sound {ν : Nat → Bool} {A : Array Nat} {s : Nat} {D : Array Int} {v : Int} (hg : Good ν A s)
    (hD : ClSat ν D) (h : scan A s D D.size 0 = some v) : LitSat ν v := by
  obtain ⟨j, hj, hl⟩ := hD
  rcases (scan_spec D.size h).2 j hj with hm | hv | h0
  · exact absurd (hg _ hm) (litSat_neg hl)
  · rw [← hv]; exact hl
  · rw [h0] at hl; exact absurd hl (not_litSat_zero ν)

/-- The live clauses. -/
abbrev Db := Std.HashMap Nat (Array Int)

/-- Follow the hints; `true` if a falsified clause is reached. -/
def go (db : Db) (s : Nat) : List Nat → Array Nat → Array Nat × Bool
  | [], A => (A, false)
  | h :: hs, A =>
    match db[h]? with
    | none => (A, false)
    | some D =>
      match scan A s D D.size 0 with
      | none => (A, false)
      | some u => if u = 0 then (A, true) else go db s hs (mark A s u)

theorem go_bd {db : Db} {s : Nat} : ∀ (hs : List Nat) {A : Array Nat}, Bd A s → Bd (go db s hs A).1 s
  | [], _, h => h
  | h :: hs, A, hA => by
    unfold go
    split
    · exact hA
    · split
      · exact hA
      · split
        · exact hA
        · exact go_bd hs (hA.mark _)

theorem go_sound {db : Db} {s : Nat} {ν : Nat → Bool} (hdb : ∀ (i : Nat) (D : Array Int), db[i]? = some D → ClSat ν D) :
    ∀ (hs : List Nat) {A : Array Nat}, Good ν A s → (go db s hs A).2 = true → False
  | [], _, _, h => absurd h (by simp [go])
  | h :: hs, A, hA, hgo => by
    unfold go at hgo
    split at hgo
    · exact absurd hgo (by simp)
    · rename_i D hD
      split at hgo
      · exact absurd hgo (by simp)
      · rename_i u hu
        have hlit := scan_sound hA (hdb h D hD) hu
        split at hgo
        · rename_i h0
          rw [h0] at hlit
          exact not_litSat_zero ν hlit
        · exact go_sound hdb hs (hA.mark hlit) hgo

/-! ## States -/

/-- The state of the checker for the clause list `G`. -/
structure St (G : List (List Int)) where
  db : Db
  A : Array Nat
  s : Nat
  done : Bool
  inv : ∀ ν, DimacsSat G ν → ∀ (i : Nat) (D : Array Int), db[i]? = some D → ClSat ν D
  bd : Bd A s
  hd : done = true → ¬DimacsSatisfiable G

/-- **Soundness.** -/
theorem St.unsat {G : List (List Int)} (st : St G) (h : st.done = true) : ¬DimacsSatisfiable G := st.hd h

theorem clSat_of_mem {ν : Nat → Bool} {c : List Int} (h : ∃ l ∈ c, LitSat ν l) : ClSat ν c.toArray := by
  obtain ⟨l, hl, hs⟩ := h
  obtain ⟨j, hj, hjl⟩ := List.getElem_of_mem hl
  refine ⟨j, by simpa using hj, ?_⟩
  have : c.toArray.getD j 0 = l := by
    simp [Array.getD_eq_getD_getElem?, hj, hjl]
  rw [this]
  exact hs

/-- Number the clauses. -/
def initDb : List (List Int) → Nat → Db → Db
  | [], _, db => db
  | c :: l, i, db => initDb l (i + 1) (db.insert i c.toArray)

theorem initDb_inv {ν : Nat → Bool} : ∀ (l : List (List Int)) (i : Nat) (db : Db), (∀ c ∈ l, ∃ x ∈ c, LitSat ν x) →
    (∀ (j : Nat) (D : Array Int), db[j]? = some D → ClSat ν D) →
      ∀ (j : Nat) (D : Array Int), (initDb l i db)[j]? = some D → ClSat ν D
  | [], _, _, _, h => h
  | c :: l, i, db, hc, h => by
    unfold initDb
    refine initDb_inv l (i + 1) _ (fun c' h' => hc c' (by simp [h'])) ?_
    intro j D hj
    rw [Std.HashMap.getElem?_insert] at hj
    split at hj
    · rw [Option.some.injEq] at hj
      rw [← hj]
      exact clSat_of_mem (hc c (by simp))
    · exact h j D hj

/-- The initial state (`nv`: size of the marking array in variables). -/
def St.init (G : List (List Int)) (nv : Nat) : St G where
  db := initDb G 1 ∅
  A := Array.replicate (2 * nv + 2) 0
  s := 0
  done := false
  inv := fun _ hν => initDb_inv G 1 ∅ hν (fun j D h => by simp at h)
  bd := fun i => by
    rw [Array.getD_eq_getD_getElem?, Array.getElem?_replicate]
    split <;> simp
  hd := fun h => absurd h (by simp)

/-- The check of a step: the marks and the verdict. -/
def rup (db : Db) (A : Array Nat) (s : Nat) (C : Array Int) (hs : List Nat) : Array Nat × Bool :=
  go db s hs (markNeg s C C.size A)

theorem rup_sound {db : Db} {A : Array Nat} {s : Nat} {C : Array Int} {hs : List Nat} {ν : Nat → Bool}
    (hdb : ∀ (i : Nat) (D : Array Int), db[i]? = some D → ClSat ν D) (hA : Bd A s) (h : (rup db A (s + 1) C hs).2 = true) : ClSat ν C :=
  Classical.byContradiction fun hn =>
    go_sound hdb hs (markNeg_good hn C.size (Nat.le_refl _) (good_start hA)) h

theorem rup_bd {db : Db} {A : Array Nat} {s : Nat} {C : Array Int} {hs : List Nat} (hA : Bd A s) :
    Bd (rup db A (s + 1) C hs).1 (s + 1) :=
  go_bd hs (markNeg_bd C.size fun i => Nat.le_succ_of_le (hA i))

/-- Add a clause that follows by unit propagation along the hints. `none`: the step is not accepted. -/
def St.add {G : List (List Int)} (st : St G) (id : Nat) (C : Array Int) (hs : List Nat) : Option (St G) :=
  match st with
  | ⟨db, A, s, done, inv, bd, hd⟩ =>
    match h : rup db A (s + 1) C hs with
    | (A', ok) =>
      if hok : ok = true then
        some ⟨db.insert id C, A', s + 1, done || C.isEmpty, by
            intro ν hν i D hD
            have hC : ClSat ν C := rup_sound (inv ν hν) bd (by rw [h]; exact hok)
            rw [Std.HashMap.getElem?_insert] at hD
            split at hD
            · rw [Option.some.injEq] at hD
              rw [← hD]; exact hC
            · exact inv ν hν i D hD,
          by
            have := rup_bd (db := db) (C := C) (hs := hs) bd
            rw [h] at this
            exact this,
          by
            intro hdone
            rw [Bool.or_eq_true] at hdone
            rcases hdone with hdone | hempty
            · exact hd hdone
            · rintro ⟨ν, hν⟩
              obtain ⟨j, hj, -⟩ := rup_sound (C := C) (hs := hs) (inv ν hν) bd (by rw [h]; exact hok)
              rw [Array.isEmpty_iff] at hempty
              rw [hempty] at hj
              exact absurd hj (by simp)⟩
      else none

/-- Delete a clause. -/
def St.del {G : List (List Int)} (st : St G) (id : Nat) : St G where
  db := st.db.erase id
  A := st.A
  s := st.s
  done := st.done
  inv := fun ν hν i D hD => by
    rw [Std.HashMap.getElem?_erase] at hD
    split at hD
    · exact absurd hD (by simp)
    · exact st.inv ν hν i D hD
  bd := st.bd
  hd := st.hd

end LratS
