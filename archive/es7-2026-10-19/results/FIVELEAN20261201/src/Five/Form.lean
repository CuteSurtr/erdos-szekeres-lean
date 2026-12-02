import Five.Desc
import Five.Data_ds
import Five.Data_fc
import Five.Data_vc
import Five.Data_lc
import Five.Data_hc

/-!
# The check of the formula clauses and the refutation
-/

namespace Five
open EncB HT Tri KRup

/-- The packed literal `l` is the literal `x` (a code or its negation). -/
@[reducible] noncomputable def isLit (x : Int) (l : Nat) : Bool :=
  bif Nat.ble 2 l then
    Int.casesOn x (fun n => bif Nat.beq (l % 2) 0 then Nat.beq n (vcAt (l / 2)) else false)
      (fun n => bif Nat.beq (l % 2) 0 then false else Nat.beq (n + 1) (vcAt (l / 2)))
  else false

/-- `x` is the negated constant. -/
@[reducible] noncomputable def isNegOne (x : Int) : Bool := Int.casesOn x (fun _ => false) (fun n => Nat.beq n 0)

@[reducible] noncomputable def anyL (g : Nat → Bool) (l : List Nat) : Bool := List.rec false (fun a _ ih => bif g a then true else ih) l

@[reducible] noncomputable def allI (g : Int → Bool) (l : List Int) : Bool := List.rec true (fun a _ ih => bif g a then ih else false) l

/-- The digits of a descriptor. -/
@[reducible] def dg (d k : Nat) : Nat := d / 64 ^ k % 64

/-- The formula clause `i`: its descriptor is in range, and its packed form contains all literals of the clause of the descriptor except the negated constant. -/
@[reducible] noncomputable def formOk (i : Nat) : Bool :=
  bif okD (dg (dsAt i) 6) (dg (dsAt i) 5) (dg (dsAt i) 4) (dg (dsAt i) 3) (dg (dsAt i) 2) (dg (dsAt i) 1) (dg (dsAt i) 0) then
    allI (fun x => bif isNegOne x then true else anyL (isLit x) (digs base 512 (fcAt i)))
      (cl (dg (dsAt i) 6) (dg (dsAt i) 5) (dg (dsAt i) 4) (dg (dsAt i) 3) (dg (dsAt i) 2) (dg (dsAt i) 1) (dg (dsAt i) 0))
  else false

/-- The step `k`. -/
@[reducible] noncomputable def stOk (k : Nat) : Bool := stepOk base hbase fcAt lcAt hcAt nF k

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

/-- A checked formula clause holds when every clause of the formula holds. -/
theorem form_sound {τ : Nat → Prop} (h1 : τ 1) (hτ : ∀ cl ∈ fiveAll, ∃ x ∈ cl, CodeLitHolds τ x) {i : Nat} (h : formOk i = true) :
    HoldsC base (fun v => τ (vcAt v)) (fcAt i) := by
  unfold formOk at h
  generalize hd6 : dg (dsAt i) 6 = f at h
  generalize hd5 : dg (dsAt i) 5 = a at h
  generalize hd4 : dg (dsAt i) 4 = b at h
  generalize hd3 : dg (dsAt i) 3 = c at h
  generalize hd2 : dg (dsAt i) 2 = d at h
  generalize hd1 : dg (dsAt i) 1 = e at h
  generalize hd0 : dg (dsAt i) 0 = g at h
  have h' : (bif okD f a b c d e g then allI (fun x => bif isNegOne x then true else anyL (isLit x) (digs base 512 (fcAt i))) (cl f a b c d e g) else false) = true := h
  cases hok : okD f a b c d e g with
  | false => rw [hok] at h'; exact absurd h' (by simp)
  | true =>
    rw [hok] at h'
    have h2 : allI (fun x => bif isNegOne x then true else anyL (isLit x) (digs base 512 (fcAt i))) (cl f a b c d e g) = true := h'
    obtain ⟨x, hx, hh⟩ := hτ _ (mem_fiveAll hok)
    have h3 : (bif isNegOne x then true else anyL (isLit x) (digs base 512 (fcAt i))) = true := allI_mem h2 x hx
    cases hneg : isNegOne x with
    | true =>
      exfalso
      cases x with
      | ofNat n => exact absurd hneg (by simp [isNegOne])
      | negSucc n =>
        have hn : n = 0 := Nat.eq_of_beq_eq_true hneg
        subst hn
        rcases hh with ⟨hp, -⟩ | ⟨-, hn⟩
        · exact absurd hp (by decide)
        · exact hn h1
    | false =>
      rw [hneg] at h3
      obtain ⟨l, hl, hlit⟩ := anyL_mem (l := digs base 512 (fcAt i)) h3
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
              change τ (vcAt (l / 2))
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
              change ¬τ (vcAt (l / 2))
              rw [← hn]
              exact ht

end Five
