/-!
# Unit propagation in the kernel (generic)

A clause is a number whose digits in base `B` are literals (`2 v`: the variable `v`; `2 v + 1`: its negation; `v ≥ 1`), a list of hints a number whose digits in base `D` are clause
numbers plus one. The clauses `0, …, nF - 1` are clauses of the formula, `nF + k` is the `k`-th learned clause. A step is checked by propagating the negation of its clause through the hinted
clauses until one of them is false. Everything is written with recursors and the natural-number operations that the kernel evaluates.
-/

namespace KRup

/-- The entry of a list. -/
@[reducible] noncomputable def nth (l : List Nat) : Nat → Nat :=
  List.rec (fun _ => 0) (fun a _ ih n => bif Nat.beq n 0 then a else ih (n - 1)) l

/-- The digits of a number. -/
@[reducible] noncomputable def digs (B f : Nat) : Nat → List Nat :=
  Nat.rec (fun _ => []) (fun _ ih n => bif Nat.beq n 0 then [] else (n % B) :: ih (n / B)) f

/-- Bit `l` of `A`. -/
@[reducible] noncomputable def bitB (A l : Nat) : Bool := Nat.beq (Nat.land (Nat.shiftRight A l) 1) 1

/-- Evaluate a clause under the assignment `A` (the bits of the true literals): `0` if all literals are false, the only literal that is not false, or `1`. -/
@[reducible] noncomputable def ev (B A f : Nat) : Nat → Nat → Nat :=
  Nat.rec (fun _ _ => 1) (fun _ ih n u => bif Nat.beq n 0 then u else
    bif bitB A (Nat.xor (n % B) 1) then ih (n / B) u else
      bif (bif Nat.beq u 0 then true else Nat.beq u (n % B)) then ih (n / B) (n % B) else 1) f

/-- The clause with a given number. -/
@[reducible] noncomputable def clauseAt (fc lc : Nat → Nat) (nF i : Nat) : Nat := bif Nat.ble (Nat.succ i) nF then fc i else lc (i - nF)

/-- Propagate the hinted clauses. -/
@[reducible] noncomputable def rup (B D : Nat) (cl : Nat → Nat) (lim f : Nat) : Nat → Nat → Bool :=
  Nat.rec (fun _ _ => false) (fun _ ih A hs => bif Nat.beq hs 0 then false else
    bif Nat.ble (Nat.succ (hs % D - 1)) lim then
      (bif Nat.beq (ev B A 512 (cl (hs % D - 1)) 0) 0 then true else
        bif Nat.beq (ev B A 512 (cl (hs % D - 1)) 0) 1 then false else
          ih (Nat.lor A (Nat.shiftLeft 1 (ev B A 512 (cl (hs % D - 1)) 0))) (hs / D))
    else false) f

/-- The negation of a clause, as an assignment. -/
@[reducible] noncomputable def negM (B f : Nat) : Nat → Nat → Nat :=
  Nat.rec (fun _ A => A) (fun _ ih n A => bif Nat.beq n 0 then A else ih (n / B) (Nat.lor A (Nat.shiftLeft 1 (Nat.xor (n % B) 1)))) f

/-- Check the step `k`. -/
@[reducible] noncomputable def stepOk (B D : Nat) (fc lc hc : Nat → Nat) (nF k : Nat) : Bool :=
  rup B D (clauseAt fc lc nF) (nF + k) 4096 (negM B 512 (lc k) 0) (hc k)

/-- A check of the numbers `a, …, a + n - 1`. -/
@[reducible] noncomputable def allOk (g : Nat → Bool) (a n : Nat) : Bool := Nat.rec true (fun i ih => bif g (a + i) then ih else false) n

theorem allOk_sound {g : Nat → Bool} {a : Nat} : ∀ {n : Nat}, allOk g a n = true → ∀ i, i < n → g (a + i) = true
  | 0, _, i, hi => absurd hi (Nat.not_lt_zero i)
  | n + 1, h, i, hi => by
    have h' : (bif g (a + n) then allOk g a n else false) = true := h
    cases hs : g (a + n) with
    | false => rw [hs] at h'; exact absurd h' (by simp)
    | true =>
      rw [hs] at h'
      rcases Nat.lt_or_ge i n with hi' | hi'
      · exact allOk_sound h' i hi'
      · rw [show i = n by omega]; exact hs

theorem bitB_eq (A l : Nat) : bitB A l = A.testBit l := by
  unfold bitB Nat.testBit
  have e : Nat.land (Nat.shiftRight A l) 1 = 1 &&& (A >>> l) := Nat.and_comm _ _
  rw [e, Nat.one_and_eq_mod_two]
  rcases Nat.mod_two_eq_zero_or_one (A >>> l) with h | h <;> rw [h] <;> rfl

theorem bitB_or (A u l : Nat) : bitB (Nat.lor A (Nat.shiftLeft 1 u)) l = true ↔ bitB A l = true ∨ l = u := by
  rw [bitB_eq, bitB_eq]
  change (A ||| (1 <<< u)).testBit l = true ↔ _
  rw [Nat.testBit_or, Nat.one_shiftLeft, Nat.testBit_two_pow, Bool.or_eq_true, decide_eq_true_eq]
  exact or_congr Iff.rfl eq_comm

theorem bitB_zero (l : Nat) : bitB 0 l = false := by
  rw [bitB_eq, Nat.zero_testBit]

theorem xor_one (l : Nat) : Nat.xor l 1 = if l % 2 = 0 then l + 1 else l - 1 := by
  change l ^^^ 1 = _
  split
  · rename_i h
    obtain ⟨k, rfl⟩ : ∃ k, l = 2 * k := ⟨l / 2, by omega⟩
    rw [Nat.xor_comm]
    apply Nat.eq_of_testBit_eq
    intro i
    cases i with
    | zero => simp [Nat.testBit_zero]
    | succ i =>
      rw [Nat.testBit_xor, Nat.testBit_succ, Nat.testBit_succ, Nat.testBit_succ]
      simp [show (2 * k + 1) / 2 = k by omega]
  · rename_i h
    obtain ⟨k, rfl⟩ : ∃ k, l = 2 * k + 1 := ⟨l / 2, by omega⟩
    rw [Nat.xor_comm]
    apply Nat.eq_of_testBit_eq
    intro i
    cases i with
    | zero => simp [Nat.testBit_zero]
    | succ i =>
      rw [Nat.testBit_xor, Nat.testBit_succ, Nat.testBit_succ, Nat.testBit_succ]
      simp [show (2 * k + 1) / 2 = k by omega]

/-- The literal `l` holds under the assignment `σ` of the variables (`0` never, `1` always). -/
def holdsL (σ : Nat → Prop) (l : Nat) : Prop := if l = 0 then False else if l = 1 then True else if l % 2 = 0 then σ (l / 2) else ¬σ (l / 2)

section Sound

variable {B : Nat} {σ : Nat → Prop}

theorem holds_xor (l : Nat) : holdsL σ (Nat.xor l 1) ↔ ¬holdsL σ l := by
  rw [xor_one]
  unfold holdsL
  rcases Nat.lt_or_ge l 2 with h | h
  · rcases (by omega : l = 0 ∨ l = 1) with rfl | rfl <;> simp
  · by_cases he : l % 2 = 0
    · rw [if_pos he, if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_pos he, show (l + 1) / 2 = l / 2 by omega]
    · rw [if_neg he, if_neg (by omega), if_neg (by omega), if_pos (by omega), if_neg (by omega), if_neg (by omega), if_neg he, show (l - 1) / 2 = l / 2 by omega]
      exact ⟨fun h1 h2 => h2 h1, fun h1 => Classical.byContradiction fun h2 => h1 h2⟩

/-- A packed clause holds. -/
def HoldsC (B : Nat) (σ : Nat → Prop) (n : Nat) : Prop := ∃ l, l ∈ digs B 512 n ∧ holdsL σ l

theorem ev_sound {A : Nat} (hA : ∀ l, bitB A l = true → holdsL σ l) : ∀ (f n u : Nat), ((∃ l, l ∈ digs B f n ∧ holdsL σ l) ∨ (u ≠ 0 ∧ holdsL σ u)) →
    ev B A f n u ≠ 0 ∧ (ev B A f n u ≠ 1 → holdsL σ (ev B A f n u))
  | 0, n, u, _ => ⟨by simp [ev], fun h => absurd rfl h⟩
  | f + 1, n, u, h => by
    have e : ev B A (f + 1) n u = bif Nat.beq n 0 then u else
      bif bitB A (Nat.xor (n % B) 1) then ev B A f (n / B) u else
        bif (bif Nat.beq u 0 then true else Nat.beq u (n % B)) then ev B A f (n / B) (n % B) else 1 := rfl
    have ed : digs B (f + 1) n = bif Nat.beq n 0 then [] else (n % B) :: digs B f (n / B) := rfl
    rw [e]
    rw [ed] at h
    cases hn : Nat.beq n 0 with
    | true =>
      rw [hn] at h
      rcases h with ⟨l, hl, -⟩ | h
      · exact absurd hl (by simp)
      · exact ⟨h.1, fun _ => h.2⟩
    | false =>
      rw [hn] at h
      simp only [cond_false] at h ⊢
      cases hb : bitB A (Nat.xor (n % B) 1) with
      | true =>
        have hfalse : ¬holdsL σ (n % B) := (holds_xor _).1 (hA _ hb)
        refine ev_sound hA f (n / B) u ?_
        rcases h with ⟨l, hl, hh⟩ | h
        · rcases List.mem_cons.1 hl with rfl | hl
          · exact absurd hh hfalse
          · exact Or.inl ⟨l, hl, hh⟩
        · exact Or.inr h
      | false =>
        simp only [cond_false]
        cases hu : (bif Nat.beq u 0 then true else Nat.beq u (n % B)) with
        | false => exact ⟨by simp, fun h => absurd rfl h⟩
        | true =>
          simp only [cond_true]
          refine ev_sound hA f (n / B) (n % B) ?_
          have hz : holdsL σ (n % B) → n % B ≠ 0 ∧ holdsL σ (n % B) := fun hh => ⟨fun h0 => by rw [h0] at hh; exact (by unfold holdsL at hh; simp at hh), hh⟩
          rcases h with ⟨l, hl, hh⟩ | ⟨h1, h2⟩
          · rcases List.mem_cons.1 hl with rfl | hl
            · exact Or.inr (hz hh)
            · exact Or.inl ⟨l, hl, hh⟩
          · right
            cases h0 : Nat.beq u 0 with
            | true => exact absurd (Nat.eq_of_beq_eq_true h0) h1
            | false =>
              rw [h0] at hu
              have hul : u = n % B := Nat.eq_of_beq_eq_true hu
              rw [← hul]
              exact ⟨h1, h2⟩

theorem rup_sound {D lim : Nat} {cl : Nat → Nat} (hlim : ∀ i, i < lim → HoldsC B σ (cl i)) : ∀ (f A hs : Nat), (∀ l, bitB A l = true → holdsL σ l) →
    rup B D cl lim f A hs = true → False
  | 0, _, _, _, h => by simp [rup] at h
  | f + 1, A, hs, hA, h => by
    have e : rup B D cl lim (f + 1) A hs = bif Nat.beq hs 0 then false else
      bif Nat.ble (Nat.succ (hs % D - 1)) lim then
        (bif Nat.beq (ev B A 512 (cl (hs % D - 1)) 0) 0 then true else
          bif Nat.beq (ev B A 512 (cl (hs % D - 1)) 0) 1 then false else
            rup B D cl lim f (Nat.lor A (Nat.shiftLeft 1 (ev B A 512 (cl (hs % D - 1)) 0))) (hs / D))
      else false := rfl
    rw [e] at h
    cases h1 : Nat.beq hs 0 with
    | true => rw [h1] at h; simp at h
    | false =>
      rw [h1] at h
      simp only [cond_false] at h
      cases h2 : Nat.ble (Nat.succ (hs % D - 1)) lim with
      | false => rw [h2] at h; simp at h
      | true =>
        rw [h2] at h
        simp only [cond_true] at h
        have hid : hs % D - 1 < lim := Nat.le_of_ble_eq_true h2
        have hev := ev_sound hA 512 (cl (hs % D - 1)) 0 (Or.inl (hlim _ hid))
        generalize hu : ev B A 512 (cl (hs % D - 1)) 0 = u at h hev
        cases h3 : Nat.beq u 0 with
        | true => exact hev.1 (Nat.eq_of_beq_eq_true h3)
        | false =>
          rw [h3] at h
          simp only [cond_false] at h
          cases h4 : Nat.beq u 1 with
          | true => rw [h4] at h; simp at h
          | false =>
            rw [h4] at h
            simp only [cond_false] at h
            have hu1 : u ≠ 1 := fun hh => by rw [hh] at h4; simp at h4
            refine rup_sound hlim f _ (hs / D) ?_ h
            intro l hl
            rcases (bitB_or A u l).1 hl with h' | h'
            · exact hA l h'
            · rw [h']; exact hev.2 hu1

theorem negM_sound : ∀ (f n A : Nat), (∀ l, bitB A l = true → holdsL σ l) → (∀ l, l ∈ digs B f n → ¬holdsL σ l) → ∀ l, bitB (negM B f n A) l = true → holdsL σ l
  | 0, _, _, hA, _ => hA
  | f + 1, n, A, hA, hn => by
    have e : negM B (f + 1) n A = bif Nat.beq n 0 then A else negM B f (n / B) (Nat.lor A (Nat.shiftLeft 1 (Nat.xor (n % B) 1))) := rfl
    have ed : digs B (f + 1) n = bif Nat.beq n 0 then [] else (n % B) :: digs B f (n / B) := rfl
    rw [e]
    rw [ed] at hn
    cases h1 : Nat.beq n 0 with
    | true => exact hA
    | false =>
      rw [h1] at hn
      simp only [cond_false] at hn ⊢
      refine negM_sound f (n / B) _ ?_ fun l hl => hn l (List.mem_cons_of_mem _ hl)
      intro l hl
      rcases (bitB_or A _ l).1 hl with h' | h'
      · exact hA l h'
      · rw [h']
        exact (holds_xor _).2 (hn _ (List.mem_cons_self))

/-- A checked step follows from the clauses before it. -/
theorem step_sound {D : Nat} {fc lc hc : Nat → Nat} {nF k : Nat} (h : stepOk B D fc lc hc nF k = true) (hprev : ∀ i, i < nF + k → HoldsC B σ (clauseAt fc lc nF i)) :
    HoldsC B σ (lc k) := by
  refine Classical.byContradiction fun hno => ?_
  refine rup_sound hprev 4096 (negM B 512 (lc k) 0) (hc k) ?_ h
  exact negM_sound 512 (lc k) 0 (fun l hl => by rw [bitB_zero] at hl; exact absurd hl (by simp)) fun l hl hh => hno ⟨l, hl, hh⟩

/-- **The refutation:** the formula clauses do not all hold. -/
theorem refute {D : Nat} {fc lc hc : Nat → Nat} {nF nS : Nat} (hF : ∀ i, i < nF → HoldsC B σ (fc i)) (hS : ∀ k, k < nS → stepOk B D fc lc hc nF k = true)
    (hlast : ∃ k, k < nS ∧ lc k = 0) : False := by
  have hcl : ∀ i, i < nF + nS → HoldsC B σ (clauseAt fc lc nF i) := by
    intro i
    induction i using Nat.strongRecOn with
    | _ i ih =>
      intro hi
      have ec : clauseAt fc lc nF i = bif Nat.ble (Nat.succ i) nF then fc i else lc (i - nF) := rfl
      rw [ec]
      cases h1 : Nat.ble (Nat.succ i) nF with
      | true => exact hF i (Nat.le_of_ble_eq_true h1)
      | false =>
        have hge : nF ≤ i := by
          refine Classical.byContradiction fun hlt => ?_
          have : Nat.ble (Nat.succ i) nF = true := Nat.ble_eq_true_of_le (by omega)
          rw [this] at h1
          exact absurd h1 (by simp)
        simp only [cond_false]
        exact step_sound (hS (i - nF) (by omega)) fun k hk => ih k (by omega) (by omega)
  obtain ⟨k, hk, h0⟩ := hlast
  have ec : clauseAt fc lc nF (nF + k) = bif Nat.ble (Nat.succ (nF + k)) nF then fc (nF + k) else lc (nF + k - nF) := rfl
  have h1 : Nat.ble (Nat.succ (nF + k)) nF = false := by
    cases hh : Nat.ble (Nat.succ (nF + k)) nF with
    | false => rfl
    | true => have := Nat.le_of_ble_eq_true hh; omega
  have h2 := hcl (nF + k) (by omega)
  rw [ec, h1] at h2
  simp only [cond_false] at h2
  rw [Nat.add_sub_cancel_left, h0] at h2
  obtain ⟨l, hl, -⟩ := h2
  have : digs B 512 0 = [] := rfl
  rw [this] at hl
  exact absurd hl (by simp)

end Sound

end KRup
