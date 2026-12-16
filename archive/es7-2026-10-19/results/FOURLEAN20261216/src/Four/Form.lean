import Four.Desc
import Four.Data_ds
import Four.Data_fc
import Four.Data_vc
import Four.Data_lc
import Four.Data_hc

/-!
# The check of the formula clauses and the refutation (Std-only)
-/

namespace Four
open EncB EncB.Cut4 KRup4

/-- The packed literal `l` represents the code literal `x`. -/
@[reducible] noncomputable def isLit (x : Int) (l : Nat) : Bool :=
  bif Nat.ble 2 l then
    Int.casesOn x (fun n => bif Nat.beq (l % 2) 0 then Nat.beq n (vcAt (l / 2)) else false)
      (fun n => bif Nat.beq (l % 2) 0 then false else Nat.beq (n + 1) (vcAt (l / 2)))
  else false

@[reducible] noncomputable def anyL (g : Nat → Bool) (l : List Nat) : Bool :=
  List.rec false (fun a _ ih => bif g a then true else ih) l

@[reducible] noncomputable def allI (g : Int → Bool) (l : List Int) : Bool :=
  List.rec true (fun a _ ih => bif g a then ih else false) l

/-- Field `k` (6-bit chunk) of a packed descriptor. -/
@[reducible] def dg (d k : Nat) : Nat := Nat.land (Nat.shiftRight d (6 * k)) 63

/-- Formula clause `i`: its descriptor produces a valid clause whose every literal appears in packed `fcAt i`. -/
@[reducible] noncomputable def formOk (i : Nat) : Bool :=
  match descCl (dg (dsAt i) 6) (dg (dsAt i) 5) (dg (dsAt i) 4) (dg (dsAt i) 3) (dg (dsAt i) 2) (dg (dsAt i) 1) (dg (dsAt i) 0) with
  | none => false
  | some cls => allI (fun x => anyL (isLit x) (digs bb bmask 512 (fcAt i))) cls

/-- Proof step `k`. -/
@[reducible] noncomputable def stOk (k : Nat) : Bool := stepOk bb bmask db dmask fcAt lcAt hcAt nF k

theorem anyL_mem {g : Nat → Bool} : ∀ {l : List Nat}, anyL g l = true → ∃ a, a ∈ l ∧ g a = true
  | [], h => absurd h (by simp [anyL])
  | a :: l, h => by
    have h' : (bif g a then true else anyL g l) = true := h
    cases hg : g a with
    | true => exact ⟨a, by simp, hg⟩
    | false =>
      rw [hg] at h'
      obtain ⟨b, hb, hgb⟩ := anyL_mem h'
      exact ⟨b, List.mem_cons_of_mem _ hb, hgb⟩

theorem allI_mem {g : Int → Bool} : ∀ {l : List Int}, allI g l = true → ∀ x, x ∈ l → g x = true
  | [], _, x, hx => absurd hx (by simp)
  | a :: l, h, x, hx => by
    have h' : (bif g a then allI g l else false) = true := h
    cases hg : g a with
    | false => rw [hg] at h'; exact absurd h' (by simp)
    | true =>
      rw [hg] at h'
      rcases List.mem_cons.1 hx with rfl | hx
      · exact hg
      · exact allI_mem h' x hx

/-- A checked formula clause holds under `fun v => M.τc (vcAt v)`. -/
theorem form_sound (M : Model 4 7 8)
    (hcut : ∀ C : Cut, C.ok = true → ∃ x ∈ C.clause, CodeLitHolds M.τc x)
    {i : Nat} (h : formOk i = true) :
    HoldsC bb bmask (fun v => M.τc (vcAt v)) (fcAt i) := by
  unfold formOk at h
  generalize hcl : descCl (dg (dsAt i) 6) (dg (dsAt i) 5) (dg (dsAt i) 4) (dg (dsAt i) 3) (dg (dsAt i) 2) (dg (dsAt i) 1) (dg (dsAt i) 0) = o at h
  cases o with
  | none => simp at h
  | some cls =>
    dsimp only at h
    obtain ⟨x, hx, hh⟩ := descCl_sound M hcut hcl
    have h3 : anyL (isLit x) (digs bb bmask 512 (fcAt i)) = true := allI_mem h x hx
    obtain ⟨l, hl, hlit⟩ := anyL_mem h3
    refine ⟨l, hl, ?_⟩
    unfold isLit at hlit
    cases h2l : Nat.ble 2 l with
    | false => rw [h2l] at hlit; exact absurd hlit (by simp)
    | true =>
      rw [h2l] at hlit
      have hl2 : 2 ≤ l := Nat.le_of_ble_eq_true h2l
      unfold holdsL
      rw [if_neg (by omega), if_neg (by omega)]
      cases x with
      | ofNat n =>
        have hlit' : (bif Nat.beq (l % 2) 0 then Nat.beq n (vcAt (l / 2)) else false) = true := hlit
        cases he : Nat.beq (l % 2) 0 with
        | false => rw [he] at hlit'; exact absurd hlit' (by simp)
        | true =>
          rw [he] at hlit'
          rw [if_pos (Nat.eq_of_beq_eq_true he)]
          have hn : n = vcAt (l / 2) := Nat.eq_of_beq_eq_true hlit'
          rcases hh with ⟨-, ht⟩ | ⟨hneg', -⟩
          · have e : (Int.ofNat n).natAbs = n := rfl
            rw [e] at ht
            change M.τc (vcAt (l / 2))
            rw [← hn]
            exact ht
          · exact absurd hneg' (Int.not_lt.2 (Int.natCast_nonneg n))
      | negSucc n =>
        have hlit' : (bif Nat.beq (l % 2) 0 then false else Nat.beq (n + 1) (vcAt (l / 2))) = true := hlit
        cases he : Nat.beq (l % 2) 0 with
        | true => rw [he] at hlit'; exact absurd hlit' (by simp)
        | false =>
          rw [he] at hlit'
          have hodd : ¬l % 2 = 0 := fun h0 => by rw [h0] at he; exact absurd he (by decide)
          rw [if_neg hodd]
          have hn : n + 1 = vcAt (l / 2) := Nat.eq_of_beq_eq_true hlit'
          rcases hh with ⟨hpos, -⟩ | ⟨-, ht⟩
          · exact absurd hpos (by have := Int.negSucc_lt_zero n; omega)
          · have e : (Int.negSucc n).natAbs = n + 1 := rfl
            rw [e] at ht
            change ¬M.τc (vcAt (l / 2))
            rw [← hn]
            exact ht

end Four
