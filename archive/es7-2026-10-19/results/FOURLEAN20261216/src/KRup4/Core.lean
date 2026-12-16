/-!
# Optimized unit propagation in the kernel (generic)

A clause is a natural number whose `bb`-bit chunks (`Nat.land n bmask`, `Nat.shiftRight n bb`) are literals
(`2 v`: variable `v`; `2 v + 1`: its negation; `v ≥ 1`), and a hint list is a natural number whose `db`-bit chunks
are clause numbers plus one. Clauses `0, …, nF - 1` are formula clauses, `nF + k` is the `k`-th learned clause.

Compared to `KRup.Core` (`FIVELEAN20261201`), this checker:
- uses bit shifts and masks (`Nat.shiftRight`, `Nat.land`) instead of Euclidean division/modulo;
- uses `Nat.casesOn` so each clause lookup, literal unpack, and clause evaluation `ev` is reduced once per step
  instead of three times.

Everything is written with recursors and kernel-reduced `Nat` operations.
-/

namespace KRup4

/-- The entry of a list. -/
@[reducible] noncomputable def nth (l : List Nat) : Nat → Nat :=
  List.rec (fun _ => 0) (fun a _ ih n => bif Nat.beq n 0 then a else ih (n - 1)) l

/-- The `bb`-bit digits of a number (with `mask = (1 <<< bb) - 1`). -/
@[reducible] noncomputable def digs (bb mask f : Nat) : Nat → List Nat :=
  Nat.rec (fun _ => []) (fun _ ih n => bif Nat.beq n 0 then [] else (Nat.land n mask) :: ih (Nat.shiftRight n bb)) f

/-- Bit `l` of `A`. -/
@[reducible] noncomputable def bitB (A l : Nat) : Bool := Nat.beq (Nat.land (Nat.shiftRight A l) 1) 1

/-- Process one unpacked literal `l` in clause evaluation. -/
@[reducible] noncomputable def evLit (A u l : Nat) (k : Nat → Nat) : Nat :=
  bif bitB A (Nat.xor l 1) then k u else
    bif (bif Nat.beq u 0 then true else Nat.beq u l) then k l else 1

/-- Evaluate a clause under the assignment `A` (the bits of the true literals): `0` if all literals are false,
the only literal that is not false, or `1`. -/
@[reducible] noncomputable def ev (bb mask A f : Nat) : Nat → Nat → Nat :=
  Nat.rec (fun _ _ => 1) (fun _ ih n u => bif Nat.beq n 0 then u else
    Nat.casesOn (Nat.land n mask) 1 (fun l' => evLit A u (Nat.succ l') (ih (Nat.shiftRight n bb)))) f

/-- The clause with a given number. -/
@[reducible] noncomputable def clauseAt (fc lc : Nat → Nat) (nF i : Nat) : Nat :=
  bif Nat.ble (Nat.succ i) nF then fc i else lc (i - nF)

/-- Dispatch on the result `u` of `ev`: `0` = conflict (done), `1` = not unit (fail), `u'' + 2` = propagate unit. -/
@[reducible] noncomputable def rupCase (ih : Nat → Nat → Bool) (A hsNext u : Nat) : Bool :=
  Nat.casesOn u true (fun u' => Nat.casesOn u' false (fun u'' =>
    ih (Nat.lor A (Nat.shiftLeft 1 (Nat.add u'' 2))) hsNext))

/-- Propagate the hinted clauses. -/
@[reducible] noncomputable def rup (bb bmask db dmask : Nat) (cl : Nat → Nat) (lim f : Nat) : Nat → Nat → Bool :=
  Nat.rec (fun _ _ => false) (fun _ ih A hs => bif Nat.beq hs 0 then false else
    Nat.casesOn (Nat.land hs dmask) false (fun idx =>
      bif Nat.ble (Nat.succ idx) lim then
        rupCase ih A (Nat.shiftRight hs db) (ev bb bmask A 512 (cl idx) 0)
      else false)) f

/-- The negation of a clause, as an assignment. -/
@[reducible] noncomputable def negM (bb bmask f : Nat) : Nat → Nat → Nat :=
  Nat.rec (fun _ A => A) (fun _ ih n A => bif Nat.beq n 0 then A else
    ih (Nat.shiftRight n bb) (Nat.lor A (Nat.shiftLeft 1 (Nat.xor (Nat.land n bmask) 1)))) f

/-- Check the step `k`. -/
@[reducible] noncomputable def stepOk (bb bmask db dmask : Nat) (fc lc hc : Nat → Nat) (nF k : Nat) : Bool :=
  rup bb bmask db dmask (clauseAt fc lc nF) (nF + k) 1024 (negM bb bmask 512 (lc k) 0) (hc k)

/-- A check of the numbers `a, …, a + n - 1`. -/
@[reducible] noncomputable def allOk (g : Nat → Bool) (a n : Nat) : Bool :=
  Nat.rec true (fun i ih => bif g (a + i) then ih else false) n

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
def holdsL (σ : Nat → Prop) (l : Nat) : Prop :=
  if l = 0 then False else if l = 1 then True else if l % 2 = 0 then σ (l / 2) else ¬σ (l / 2)

section Sound

variable {bb bmask : Nat} {σ : Nat → Prop}

theorem holds_xor (l : Nat) : holdsL σ (Nat.xor l 1) ↔ ¬holdsL σ l := by
  rw [xor_one]
  unfold holdsL
  rcases Nat.lt_or_ge l 2 with h | h
  · rcases (by omega : l = 0 ∨ l = 1) with rfl | rfl <;> simp
  · by_cases he : l % 2 = 0
    · rw [if_pos he, if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega),
        if_neg (by omega), if_pos he, show (l + 1) / 2 = l / 2 by omega]
    · rw [if_neg he, if_neg (by omega), if_neg (by omega), if_pos (by omega), if_neg (by omega),
        if_neg (by omega), if_neg he, show (l - 1) / 2 = l / 2 by omega]
      exact ⟨fun h1 h2 => h2 h1, fun h1 => Classical.byContradiction fun h2 => h1 h2⟩

/-- A packed clause holds. -/
def HoldsC (bb bmask : Nat) (σ : Nat → Prop) (n : Nat) : Prop :=
  ∃ l, l ∈ digs bb bmask 512 n ∧ holdsL σ l

theorem ev_sound {A : Nat} (hA : ∀ l, bitB A l = true → holdsL σ l) :
    ∀ (f n u : Nat), ((∃ l, l ∈ digs bb bmask f n ∧ holdsL σ l) ∨ (u ≠ 0 ∧ holdsL σ u)) →
      ev bb bmask A f n u ≠ 0 ∧ (ev bb bmask A f n u ≠ 1 → holdsL σ (ev bb bmask A f n u))
  | 0, _, _, _ => ⟨by simp [ev], fun h => absurd rfl h⟩
  | f + 1, n, u, h => by
    have e : ev bb bmask A (f + 1) n u = bif Nat.beq n 0 then u else
      Nat.casesOn (Nat.land n bmask) 1 (fun l' => evLit A u (Nat.succ l') (ev bb bmask A f (Nat.shiftRight n bb))) := rfl
    have ed : digs bb bmask (f + 1) n = bif Nat.beq n 0 then [] else (Nat.land n bmask) :: digs bb bmask f (Nat.shiftRight n bb) := rfl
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
      cases hl0 : Nat.land n bmask with
      | zero => exact ⟨by simp, fun h1 => absurd rfl h1⟩
      | succ l' =>
        simp only [evLit]
        rw [hl0] at h
        cases hb : bitB A (Nat.xor (Nat.succ l') 1) with
        | true =>
          have hfalse : ¬holdsL σ (Nat.succ l') := (holds_xor _).1 (hA _ hb)
          refine ev_sound hA f (Nat.shiftRight n bb) u ?_
          rcases h with ⟨l, hl, hh⟩ | h
          · rcases List.mem_cons.1 hl with rfl | hl
            · exact absurd hh hfalse
            · exact Or.inl ⟨l, hl, hh⟩
          · exact Or.inr h
        | false =>
          simp only [cond_false]
          cases hu : (bif Nat.beq u 0 then true else Nat.beq u (Nat.succ l')) with
          | false => exact ⟨by simp, fun h1 => absurd rfl h1⟩
          | true =>
            simp only [cond_true]
            refine ev_sound hA f (Nat.shiftRight n bb) (Nat.succ l') ?_
            rcases h with ⟨l, hl, hh⟩ | ⟨h1, h2⟩
            · rcases List.mem_cons.1 hl with rfl | hl
              · exact Or.inr ⟨Nat.succ_ne_zero l', hh⟩
              · exact Or.inl ⟨l, hl, hh⟩
            · right
              cases h0 : Nat.beq u 0 with
              | true => exact absurd (Nat.eq_of_beq_eq_true h0) h1
              | false =>
                rw [h0] at hu
                have hul : u = Nat.succ l' := Nat.eq_of_beq_eq_true hu
                rw [← hul]
                exact ⟨h1, h2⟩

theorem rup_sound {db dmask lim : Nat} {cl : Nat → Nat} (hlim : ∀ i, i < lim → HoldsC bb bmask σ (cl i)) :
    ∀ (f A hs : Nat), (∀ l, bitB A l = true → holdsL σ l) →
      rup bb bmask db dmask cl lim f A hs = true → False
  | 0, _, _, _, h => by simp [rup] at h
  | f + 1, A, hs, hA, h => by
    have e : rup bb bmask db dmask cl lim (f + 1) A hs = bif Nat.beq hs 0 then false else
      Nat.casesOn (Nat.land hs dmask) false (fun idx =>
        bif Nat.ble (Nat.succ idx) lim then
          rupCase (rup bb bmask db dmask cl lim f) A (Nat.shiftRight hs db) (ev bb bmask A 512 (cl idx) 0)
        else false) := rfl
    rw [e] at h
    cases h1 : Nat.beq hs 0 with
    | true => rw [h1] at h; simp at h
    | false =>
      rw [h1] at h
      simp only [cond_false] at h
      cases hidx : Nat.land hs dmask with
      | zero => rw [hidx] at h; simp at h
      | succ idx =>
        rw [hidx] at h
        dsimp only at h
        cases h2 : Nat.ble (Nat.succ idx) lim with
        | false => rw [h2] at h; simp at h
        | true =>
          rw [h2] at h
          simp only [cond_true] at h
          have hid : idx < lim := Nat.le_of_ble_eq_true h2
          have hev := ev_sound hA 512 (cl idx) 0 (Or.inl (hlim idx hid))
          generalize hu : ev bb bmask A 512 (cl idx) 0 = u at h hev
          cases u with
          | zero => exact hev.1 rfl
          | succ u' =>
            cases u' with
            | zero => simp [rupCase] at h
            | succ u'' =>
              simp only [rupCase] at h
              refine rup_sound hlim f _ (Nat.shiftRight hs db) ?_ h
              intro l hl
              rcases (bitB_or A (Nat.add u'' 2) l).1 hl with h' | h'
              · exact hA l h'
              · rw [h']
                exact hev.2 (by omega)

theorem negM_sound : ∀ (f n A : Nat), (∀ l, bitB A l = true → holdsL σ l) →
    (∀ l, l ∈ digs bb bmask f n → ¬holdsL σ l) → ∀ l, bitB (negM bb bmask f n A) l = true → holdsL σ l
  | 0, _, _, hA, _ => hA
  | f + 1, n, A, hA, hn => by
    have e : negM bb bmask (f + 1) n A = bif Nat.beq n 0 then A else
      negM bb bmask f (Nat.shiftRight n bb) (Nat.lor A (Nat.shiftLeft 1 (Nat.xor (Nat.land n bmask) 1))) := rfl
    have ed : digs bb bmask (f + 1) n = bif Nat.beq n 0 then [] else
      (Nat.land n bmask) :: digs bb bmask f (Nat.shiftRight n bb) := rfl
    rw [e]
    rw [ed] at hn
    cases h1 : Nat.beq n 0 with
    | true => exact hA
    | false =>
      rw [h1] at hn
      simp only [cond_false] at hn ⊢
      refine negM_sound f (Nat.shiftRight n bb) _ ?_ fun l hl => hn l (List.mem_cons_of_mem _ hl)
      intro l hl
      rcases (bitB_or A _ l).1 hl with h' | h'
      · exact hA l h'
      · rw [h']
        exact (holds_xor _).2 (hn _ List.mem_cons_self)

/-- A checked step follows from the clauses before it. -/
theorem step_sound {db dmask : Nat} {fc lc hc : Nat → Nat} {nF k : Nat}
    (h : stepOk bb bmask db dmask fc lc hc nF k = true)
    (hprev : ∀ i, i < nF + k → HoldsC bb bmask σ (clauseAt fc lc nF i)) :
    HoldsC bb bmask σ (lc k) := by
  refine Classical.byContradiction fun hno => ?_
  refine rup_sound hprev 1024 (negM bb bmask 512 (lc k) 0) (hc k) ?_ h
  exact negM_sound 512 (lc k) 0 (fun l hl => by rw [bitB_zero] at hl; exact absurd hl (by simp))
    fun l hl hh => hno ⟨l, hl, hh⟩

/-- **The refutation:** the formula clauses do not all hold. -/
theorem refute {db dmask : Nat} {fc lc hc : Nat → Nat} {nF nS : Nat}
    (hF : ∀ i, i < nF → HoldsC bb bmask σ (fc i))
    (hS : ∀ k, k < nS → stepOk bb bmask db dmask fc lc hc nF k = true)
    (hlast : ∃ k, k < nS ∧ lc k = 0) : False := by
  have hcl : ∀ i, i < nF + nS → HoldsC bb bmask σ (clauseAt fc lc nF i) := by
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
  have : digs bb bmask 512 0 = [] := rfl
  rw [this] at hl
  exact absurd hl (by simp)

end Sound

end KRup4
