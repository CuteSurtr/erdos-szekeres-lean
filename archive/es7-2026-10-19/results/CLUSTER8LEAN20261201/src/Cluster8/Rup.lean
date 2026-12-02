import Cluster8.Encode
import Cluster8.DataF
import Cluster8.DataL
import Cluster8.DataH

/-!
# Unit propagation in the kernel: the refutation of the clauses

A clause is packed in base `2^13` (literals `2 v` and `2 v + 1`), a list of hints in base `2^14`. The clause numbers `0, …, nF - 1` are clauses of the formula (given by their
descriptors), `nF + k` is the `k`-th learned clause. A step is checked by propagating the negation of its clause through the hinted clauses until one of them is false.
-/

namespace Cluster8

open ErdosSzekeres

/-- The entry of a list. -/
@[reducible] noncomputable def nth (l : List ℕ) : ℕ → ℕ :=
  List.rec (fun _ => 0) (fun a _ ih n => bif Nat.beq n 0 then a else ih (n - 1)) l

@[reducible] noncomputable def descAt (i : ℕ) : ℕ := nth (dsC (i / 32)) (i % 32)
@[reducible] noncomputable def fcAt (i : ℕ) : ℕ := nth (fcC (i / 32)) (i % 32)
@[reducible] noncomputable def lcAt (i : ℕ) : ℕ := nth (lcC (i / 32)) (i % 32)
@[reducible] noncomputable def hcAt (i : ℕ) : ℕ := nth (hcC (i / 16)) (i % 16)

/-- The clause with a given number. -/
@[reducible] noncomputable def clauseAt (i : ℕ) : ℕ := bif Nat.ble (Nat.succ i) nF then fcAt i else lcAt (i - nF)

/-- The literals of a packed clause. -/
@[reducible] noncomputable def digs (f : ℕ) : ℕ → List ℕ :=
  Nat.rec (fun _ => []) (fun _ ih n => bif Nat.beq n 0 then [] else (n % 8192) :: ih (n / 8192)) f

/-- Bit `l` of `A`. -/
@[reducible] noncomputable def bitB (A l : ℕ) : Bool := Nat.beq (Nat.land (Nat.shiftRight A l) 1) 1

/-- Evaluate a packed clause under the assignment `A` (the bits of the true literals): `0` if all literals are false, the only literal that is not false, or `1`. -/
@[reducible] noncomputable def ev (A f : ℕ) : ℕ → ℕ → ℕ :=
  Nat.rec (fun _ _ => 1) (fun _ ih n u => bif Nat.beq n 0 then u else
    bif bitB A (Nat.xor (n % 8192) 1) then ih (n / 8192) u else
      bif (bif Nat.beq u 0 then true else Nat.beq u (n % 8192)) then ih (n / 8192) (n % 8192) else 1) f

/-- Propagate the hinted clauses. -/
@[reducible] noncomputable def rup (lim f : ℕ) : ℕ → ℕ → Bool :=
  Nat.rec (fun _ _ => false) (fun _ ih A hs => bif Nat.beq hs 0 then false else
    bif Nat.ble (Nat.succ (hs % 16384 - 1)) lim then
      (bif Nat.beq (ev A 64 (clauseAt (hs % 16384 - 1)) 0) 0 then true else
        bif Nat.beq (ev A 64 (clauseAt (hs % 16384 - 1)) 0) 1 then false else
          ih (Nat.lor A (Nat.shiftLeft 1 (ev A 64 (clauseAt (hs % 16384 - 1)) 0))) (hs / 16384))
    else false) f

/-- The negation of a packed clause, as an assignment. -/
@[reducible] noncomputable def negM (f : ℕ) : ℕ → ℕ → ℕ :=
  Nat.rec (fun _ A => A) (fun _ ih n A => bif Nat.beq n 0 then A else ih (n / 8192) (Nat.lor A (Nat.shiftLeft 1 (Nat.xor (n % 8192) 1)))) f

/-- Check the step `k`. -/
@[reducible] noncomputable def stepOk (k : ℕ) : Bool := rup (nF + k) 256 (negM 64 (lcAt k) 0) (hcAt k)

/-- Check the steps `a, …, a + n - 1`. -/
@[reducible] noncomputable def stepsOk (a n : ℕ) : Bool := Nat.rec true (fun i ih => bif stepOk (a + i) then ih else false) n

/-- The descriptor with a given number. -/
@[reducible] def unD (d : ℕ) : ℕ × ℕ × ℕ × ℕ × ℕ := (d / 65536, d / 4096 % 16, d / 256 % 16, d / 16 % 16, d % 16)

/-- Equal lists. -/
@[reducible] noncomputable def eqL (l : List ℕ) : List ℕ → Bool :=
  List.rec (fun l' => l'.isEmpty) (fun a _ ih l' => List.casesOn l' false fun b l'' => bif Nat.beq a b then ih l'' else false) l

/-- Check the formula clause `i`: its descriptor is in range and its packed form is the clause of the descriptor. -/
@[reducible] noncomputable def formOk (i : ℕ) : Bool := bif okD (unD (descAt i)) then eqL (digs 64 (fcAt i)) (clause (unD (descAt i))) else false

@[reducible] noncomputable def formsOk (a n : ℕ) : Bool := Nat.rec true (fun i ih => bif formOk (a + i) then ih else false) n

/-! ## Soundness -/

theorem eqL_eq : ∀ l l' : List ℕ, eqL l l' = true → l = l'
  | [], l', h => by
    cases l' with
    | nil => rfl
    | cons b l'' => exact absurd h (by simp [eqL])
  | a :: l, l', h => by
    cases l' with
    | nil => exact absurd h (by simp [eqL])
    | cons b l'' =>
      have h' : (bif Nat.beq a b then eqL l l'' else false) = true := h
      cases hab : Nat.beq a b with
      | false => rw [hab] at h'; exact absurd h' (by simp)
      | true =>
        rw [hab] at h'
        rw [Nat.eq_of_beq_eq_true hab, eqL_eq l l'' h']

theorem stepsOk_sound {a : ℕ} : ∀ {n : ℕ}, stepsOk a n = true → ∀ i < n, stepOk (a + i) = true
  | 0, _, i, hi => absurd hi (Nat.not_lt_zero i)
  | n + 1, h, i, hi => by
    have h' : (bif stepOk (a + n) then stepsOk a n else false) = true := h
    cases hs : stepOk (a + n) with
    | false => rw [hs] at h'; exact absurd h' (by simp)
    | true =>
      rw [hs] at h'
      rcases Nat.lt_or_ge i n with hi' | hi'
      · exact stepsOk_sound h' i hi'
      · rw [show i = n by omega]; exact hs

theorem formsOk_sound {a : ℕ} : ∀ {n : ℕ}, formsOk a n = true → ∀ i < n, formOk (a + i) = true
  | 0, _, i, hi => absurd hi (Nat.not_lt_zero i)
  | n + 1, h, i, hi => by
    have h' : (bif formOk (a + n) then formsOk a n else false) = true := h
    cases hs : formOk (a + n) with
    | false => rw [hs] at h'; exact absurd h' (by simp)
    | true =>
      rw [hs] at h'
      rcases Nat.lt_or_ge i n with hi' | hi'
      · exact formsOk_sound h' i hi'
      · rw [show i = n by omega]; exact hs

theorem bitB_eq (A l : ℕ) : bitB A l = A.testBit l := by
  unfold bitB Nat.testBit
  have e : Nat.land (Nat.shiftRight A l) 1 = 1 &&& (A >>> l) := Nat.and_comm _ _
  rw [e, Nat.one_and_eq_mod_two]
  rcases Nat.mod_two_eq_zero_or_one (A >>> l) with h | h <;> rw [h] <;> rfl

theorem bitB_or (A u l : ℕ) : bitB (Nat.lor A (Nat.shiftLeft 1 u)) l = true ↔ bitB A l = true ∨ l = u := by
  rw [bitB_eq, bitB_eq]
  change (A ||| (1 <<< u)).testBit l = true ↔ _
  rw [Nat.testBit_or, Nat.one_shiftLeft, Nat.testBit_two_pow, Bool.or_eq_true, decide_eq_true_eq]
  exact or_congr Iff.rfl eq_comm

section Sound

variable (p : ℕ → Point)

theorem holds_xor (l : ℕ) : holdsL p (Nat.xor l 1) ↔ ¬holdsL p l := by
  have e : Nat.xor l 1 = if l % 2 = 0 then l + 1 else l - 1 := by
    change l ^^^ 1 = _
    split_ifs with h
    · obtain ⟨k, rfl⟩ : ∃ k, l = 2 * k := ⟨l / 2, by omega⟩
      rw [Nat.xor_comm]
      apply Nat.eq_of_testBit_eq
      intro i
      cases i with
      | zero => simp [Nat.testBit_zero]
      | succ i =>
        rw [Nat.testBit_xor, Nat.testBit_succ, Nat.testBit_succ, Nat.testBit_succ]
        simp [show (2 * k + 1) / 2 = k by omega]
    · obtain ⟨k, rfl⟩ : ∃ k, l = 2 * k + 1 := ⟨l / 2, by omega⟩
      rw [Nat.xor_comm]
      apply Nat.eq_of_testBit_eq
      intro i
      cases i with
      | zero => simp [Nat.testBit_zero]
      | succ i =>
        rw [Nat.testBit_xor, Nat.testBit_succ, Nat.testBit_succ, Nat.testBit_succ]
        simp [show (2 * k + 1) / 2 = k by omega]
  rw [e]
  unfold holdsL
  split_ifs with h1 h2 h3 <;> try omega
  · rw [show (l + 1) / 2 = l / 2 by omega]
  · rw [show (l - 1) / 2 = l / 2 by omega, not_not]

theorem not_holds_zero : ¬holdsL p 0 := by
  unfold holdsL
  rw [if_pos (by norm_num)]
  rintro ⟨x, hx, hc, -⟩
  have : code x ∈ allVars.map code := List.mem_map_of_mem hx
  rw [codes, List.mem_range'_1, hc] at this
  omega

/-- A packed clause holds. -/
def HoldsC (n : ℕ) : Prop := ∃ l ∈ digs 64 n, holdsL p l

theorem ev_sound {A : ℕ} (hA : ∀ l, bitB A l = true → holdsL p l) : ∀ (f n u : ℕ), ((∃ l ∈ digs f n, holdsL p l) ∨ (u ≠ 0 ∧ holdsL p u)) →
    ev A f n u ≠ 0 ∧ (ev A f n u ≠ 1 → holdsL p (ev A f n u))
  | 0, n, u, _ => ⟨by simp [ev], fun h => absurd rfl h⟩
  | f + 1, n, u, h => by
    have e : ev A (f + 1) n u = bif Nat.beq n 0 then u else
      bif bitB A (Nat.xor (n % 8192) 1) then ev A f (n / 8192) u else
        bif (bif Nat.beq u 0 then true else Nat.beq u (n % 8192)) then ev A f (n / 8192) (n % 8192) else 1 := rfl
    have ed : digs (f + 1) n = bif Nat.beq n 0 then [] else (n % 8192) :: digs f (n / 8192) := rfl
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
      cases hb : bitB A (Nat.xor (n % 8192) 1) with
      | true =>
        have hfalse : ¬holdsL p (n % 8192) := (holds_xor p _).1 (hA _ hb)
        refine ev_sound hA f (n / 8192) u ?_
        rcases h with ⟨l, hl, hh⟩ | h
        · rcases List.mem_cons.1 hl with rfl | hl
          · exact absurd hh hfalse
          · exact Or.inl ⟨l, hl, hh⟩
        · exact Or.inr h
      | false =>
        simp only [cond_false]
        cases hu : (bif Nat.beq u 0 then true else Nat.beq u (n % 8192)) with
        | false => exact ⟨by simp, fun h => absurd rfl h⟩
        | true =>
          simp only [cond_true]
          refine ev_sound hA f (n / 8192) (n % 8192) ?_
          have hz : holdsL p (n % 8192) → n % 8192 ≠ 0 ∧ holdsL p (n % 8192) := fun hh => ⟨fun h0 => not_holds_zero p (h0 ▸ hh), hh⟩
          rcases h with ⟨l, hl, hh⟩ | ⟨h1, h2⟩
          · rcases List.mem_cons.1 hl with rfl | hl
            · exact Or.inr (hz hh)
            · exact Or.inl ⟨l, hl, hh⟩
          · right
            cases h0 : Nat.beq u 0 with
            | true => exact absurd (Nat.eq_of_beq_eq_true h0) h1
            | false =>
              rw [h0] at hu
              have hul : u = n % 8192 := Nat.eq_of_beq_eq_true hu
              rw [← hul]
              exact ⟨h1, h2⟩

theorem rup_sound {lim : ℕ} (hlim : ∀ i < lim, HoldsC p (clauseAt i)) : ∀ (f A hs : ℕ), (∀ l, bitB A l = true → holdsL p l) → rup lim f A hs = true → False
  | 0, _, _, _, h => by simp [rup] at h
  | f + 1, A, hs, hA, h => by
    have e : rup lim (f + 1) A hs = bif Nat.beq hs 0 then false else
      bif Nat.ble (Nat.succ (hs % 16384 - 1)) lim then
        (bif Nat.beq (ev A 64 (clauseAt (hs % 16384 - 1)) 0) 0 then true else
          bif Nat.beq (ev A 64 (clauseAt (hs % 16384 - 1)) 0) 1 then false else
            rup lim f (Nat.lor A (Nat.shiftLeft 1 (ev A 64 (clauseAt (hs % 16384 - 1)) 0))) (hs / 16384))
      else false := rfl
    rw [e] at h
    cases h1 : Nat.beq hs 0 with
    | true => rw [h1] at h; simp at h
    | false =>
      rw [h1] at h
      simp only [cond_false] at h
      cases h2 : Nat.ble (Nat.succ (hs % 16384 - 1)) lim with
      | false => rw [h2] at h; simp at h
      | true =>
        rw [h2] at h
        simp only [cond_true] at h
        have hid : hs % 16384 - 1 < lim := Nat.le_of_ble_eq_true h2
        have hev := ev_sound p hA 64 (clauseAt (hs % 16384 - 1)) 0 (Or.inl (hlim _ hid))
        generalize hu : ev A 64 (clauseAt (hs % 16384 - 1)) 0 = u at h hev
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
            refine rup_sound hlim f _ (hs / 16384) ?_ h
            intro l hl
            rcases (bitB_or A u l).1 hl with h' | h'
            · exact hA l h'
            · rw [h']; exact hev.2 hu1

theorem negM_sound : ∀ (f n A : ℕ), (∀ l, bitB A l = true → holdsL p l) → (∀ l ∈ digs f n, ¬holdsL p l) → ∀ l, bitB (negM f n A) l = true → holdsL p l
  | 0, _, _, hA, _ => hA
  | f + 1, n, A, hA, hn => by
    have e : negM (f + 1) n A = bif Nat.beq n 0 then A else negM f (n / 8192) (Nat.lor A (Nat.shiftLeft 1 (Nat.xor (n % 8192) 1))) := rfl
    have ed : digs (f + 1) n = bif Nat.beq n 0 then [] else (n % 8192) :: digs f (n / 8192) := rfl
    rw [e]
    rw [ed] at hn
    cases h1 : Nat.beq n 0 with
    | true => exact hA
    | false =>
      rw [h1] at hn
      simp only [cond_false] at hn ⊢
      refine negM_sound f (n / 8192) _ ?_ fun l hl => hn l (List.mem_cons_of_mem _ hl)
      intro l hl
      rcases (bitB_or A _ l).1 hl with h' | h'
      · exact hA l h'
      · rw [h']
        exact (holds_xor p _).2 (hn _ (List.mem_cons_self))

theorem bitB_zero (l : ℕ) : bitB 0 l = false := by
  rw [bitB_eq, Nat.zero_testBit]

/-- A checked step follows from the clauses before it. -/
theorem step_sound {k : ℕ} (h : stepOk k = true) (hprev : ∀ i < nF + k, HoldsC p (clauseAt i)) : HoldsC p (lcAt k) := by
  by_contra hno
  refine rup_sound p hprev 256 (negM 64 (lcAt k) 0) (hcAt k) ?_ h
  refine negM_sound p 64 (lcAt k) 0 (fun l hl => by rw [bitB_zero] at hl; exact absurd hl (by simp)) fun l hl hh => hno ⟨l, hl, hh⟩

/-- A checked formula clause holds for a real cluster. -/
theorem form_sound (hp : Real15 p) {i : ℕ} (h : formOk i = true) : HoldsC p (fcAt i) := by
  have e : formOk i = bif okD (unD (descAt i)) then eqL (digs 64 (fcAt i)) (clause (unD (descAt i))) else false := rfl
  rw [e] at h
  cases h1 : okD (unD (descAt i)) with
  | false => rw [h1] at h; simp at h
  | true =>
    rw [h1] at h
    simp only [cond_true] at h
    obtain ⟨l, hl, hh⟩ := clause_true hp _ h1
    exact ⟨l, by rw [eqL_eq _ _ h]; exact hl, hh⟩

/-- **The refutation.** -/
theorem refute (hp : Real15 p) (hF : ∀ i < nF, formOk i = true) (hS : ∀ k < nS, stepOk k = true) (hlast : ∃ k < nS, lcAt k = 0) : False := by
  have hcl : ∀ i, i < nF + nS → HoldsC p (clauseAt i) := by
    intro i
    induction i using Nat.strong_induction_on with
    | _ i ih =>
      intro hi
      have ec : clauseAt i = bif Nat.ble (Nat.succ i) nF then fcAt i else lcAt (i - nF) := rfl
      rw [ec]
      cases h1 : Nat.ble (Nat.succ i) nF with
      | true => exact form_sound p hp (hF i (Nat.le_of_ble_eq_true h1))
      | false =>
        have hge : nF ≤ i := by
          by_contra hlt
          have : Nat.ble (Nat.succ i) nF = true := Nat.ble_eq_true_of_le (by omega)
          rw [this] at h1
          exact absurd h1 (by simp)
        simp only [cond_false]
        refine step_sound p (hS (i - nF) (by omega)) fun k hk => ih k (by omega) (by omega)
  obtain ⟨k, hk, h0⟩ := hlast
  have ec : clauseAt (nF + k) = bif Nat.ble (Nat.succ (nF + k)) nF then fcAt (nF + k) else lcAt (nF + k - nF) := rfl
  have h1 : Nat.ble (Nat.succ (nF + k)) nF = false := by
    cases hh : Nat.ble (Nat.succ (nF + k)) nF with
    | false => rfl
    | true => have := Nat.le_of_ble_eq_true hh; omega
  have h2 := hcl (nF + k) (by omega)
  rw [ec, h1] at h2
  simp only [cond_false] at h2
  rw [Nat.add_sub_cancel_left, h0] at h2
  obtain ⟨l, hl, -⟩ := h2
  have : digs 64 0 = [] := rfl
  rw [this] at hl
  exact absurd hl (by simp)

end Sound

end Cluster8
