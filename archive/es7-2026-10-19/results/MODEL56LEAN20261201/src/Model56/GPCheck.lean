import Model56.Main
import Model56.RowData

/-!
# The sign table satisfies all three-term Grassmann–Plücker relations: the program and its soundness

For a label `a` the signs `(a, b, e)` are 56 rows of bits; for `b < c < d` the relations of all `e > d` are checked together.
-/

namespace Model56

/-- 56 ones. -/
def full : ℕ := 2 ^ 56 - 1

/-- The labels `e > d` other than `a`. -/
def mask (a d : ℕ) : ℕ := if d < a then (full ^^^ (2 ^ (d + 1) - 1)) ^^^ 2 ^ a else full ^^^ (2 ^ (d + 1) - 1)

/-- The relations `(a; b, c, d, e)` for all `e > d`, `e ≠ a`. -/
def chk (a rb c rc d rd : ℕ) : Bool :=
  let s1 := if rb.testBit c then rd else full ^^^ rd
  let s2 := if rb.testBit d then full ^^^ rc else rc
  let s3 := if rc.testBit d then rb else full ^^^ rb
  (s1 &&& s2 &&& s3 &&& mask a d == 0) && ((full ^^^ s1) &&& (full ^^^ s2) &&& (full ^^^ s3) &&& mask a d == 0)

def loopD (a rb c rc : ℕ) : ℕ → List ℕ → Bool
  | _, [] => true
  | d, rd :: l => (d == a || chk a rb c rc d rd) && loopD a rb c rc (d + 1) l

def loopC (a rb : ℕ) : ℕ → List ℕ → Bool
  | _, [] => true
  | c, rc :: l => (c == a || loopD a rb c rc (c + 1) l) && loopC a rb (c + 1) l

def loopB (a : ℕ) : ℕ → List ℕ → Bool
  | _, [] => true
  | b, rb :: l => (b == a || loopC a rb (b + 1) l) && loopB a (b + 1) l

/-- The rows have the signs of the table. -/
def rowsOk (a : Fin 56) (rows : List ℕ) : Bool :=
  rows.length == 56 && (List.finRange 56).all fun b => b == a || (List.finRange 56).all fun e => e == a || e == b ||
    (rows.getD b.val 0).testBit e.val == decide (chi a b e = 1)

/-- The whole check for the label `a`. -/
def gpOk (a : Fin 56) : Bool := rowsOk a (rowTab.getD a.val []) && loopB a.val 0 (rowTab.getD a.val [])

theorem loopD_sound {a rb c rc : ℕ} : ∀ (l : List ℕ) (d : ℕ), loopD a rb c rc d l = true → ∀ i < l.length, d + i = a ∨
    chk a rb c rc (d + i) (l.getD i 0) = true
  | [], _, _, i, hi => absurd hi (Nat.not_lt_zero i)
  | rd :: l, d, h, i, hi => by
    simp only [loopD, Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq] at h
    cases i with
    | zero => simpa using h.1
    | succ i =>
      have := loopD_sound l (d + 1) h.2 i (by simpa using hi)
      rw [show d + (i + 1) = d + 1 + i by omega]
      simpa using this

theorem loopC_sound {a rb : ℕ} : ∀ (l : List ℕ) (c : ℕ), loopC a rb c l = true → ∀ i < l.length, c + i = a ∨
    loopD a rb (c + i) (l.getD i 0) (c + i + 1) (l.drop (i + 1)) = true
  | [], _, _, i, hi => absurd hi (Nat.not_lt_zero i)
  | rc :: l, c, h, i, hi => by
    simp only [loopC, Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq] at h
    cases i with
    | zero => simpa using h.1
    | succ i =>
      have := loopC_sound l (c + 1) h.2 i (by simpa using hi)
      rw [show c + (i + 1) = c + 1 + i by omega]
      simpa using this

theorem loopB_sound {a : ℕ} : ∀ (l : List ℕ) (b : ℕ), loopB a b l = true → ∀ i < l.length, b + i = a ∨
    loopC a (l.getD i 0) (b + i + 1) (l.drop (i + 1)) = true
  | [], _, _, i, hi => absurd hi (Nat.not_lt_zero i)
  | rb :: l, b, h, i, hi => by
    simp only [loopB, Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq] at h
    cases i with
    | zero => simpa using h.1
    | succ i =>
      have := loopB_sound l (b + 1) h.2 i (by simpa using hi)
      rw [show b + (i + 1) = b + 1 + i by omega]
      simpa using this

theorem getD_drop (l : List ℕ) (i j : ℕ) : (l.drop i).getD j 0 = l.getD (i + j) 0 := by
  simp [List.getD_eq_getElem?_getD, List.getElem?_drop]

/-- Every triple of rows was checked. -/
theorem triple_sound {a : ℕ} {rows : List ℕ} (hlen : rows.length = 56) (h : loopB a 0 rows = true) {b c d : ℕ} (hbc : b < c) (hcd : c < d) (hd : d < 56)
    (hb : b ≠ a) (hc : c ≠ a) (hda : d ≠ a) : chk a (rows.getD b 0) c (rows.getD c 0) d (rows.getD d 0) = true := by
  have h1 := (loopB_sound rows 0 h b (by omega)).resolve_left (by omega)
  have h2 := (loopC_sound _ _ h1 (c - (b + 1)) (by rw [List.length_drop]; omega)).resolve_left (by omega)
  have e1 : 0 + b + 1 + (c - (b + 1)) = c := by omega
  rw [e1, getD_drop, show b + 1 + (c - (b + 1)) = c by omega] at h2
  have h3 := (loopD_sound _ _ h2 (d - (c + 1)) (by rw [List.length_drop, List.length_drop]; omega)).resolve_left (by omega)
  have e2 : c + 1 + (d - (c + 1)) = d := by omega
  rw [e2, getD_drop, getD_drop, show b + 1 + (c - (b + 1) + 1 + (d - (c + 1))) = d by omega] at h3
  exact h3

theorem full_bit {e : ℕ} (he : e < 56) : full.testBit e = true := by
  rw [full, Nat.testBit_two_pow_sub_one]
  simpa using he

theorem mask_bit {a d e : ℕ} (hde : d < e) (he : e < 56) (hea : e ≠ a) : (mask a d).testBit e = true := by
  have h1 : (full ^^^ (2 ^ (d + 1) - 1)).testBit e = true := by
    rw [Nat.testBit_xor, full_bit he, Nat.testBit_two_pow_sub_one]
    have : ¬e < d + 1 := by omega
    simp [this]
  unfold mask
  split
  · rw [Nat.testBit_xor, h1, Nat.testBit_two_pow]
    have : ¬a = e := fun h => hea h.symm
    simp [this]
  · exact h1

/-- What the check says about one `e`. -/
theorem chk_bit {a rb c rc d rd e : ℕ} (h : chk a rb c rc d rd = true) (hde : d < e) (he : e < 56) (hea : e ≠ a) :
    ¬((rb.testBit c = rd.testBit e) ∧ (rb.testBit d ≠ rc.testBit e) ∧ (rc.testBit d = rb.testBit e)) ∧
    ¬((rb.testBit c ≠ rd.testBit e) ∧ (rb.testBit d = rc.testBit e) ∧ (rc.testBit d ≠ rb.testBit e)) := by
  simp only [chk, Bool.and_eq_true, beq_iff_eq] at h
  have hF := full_bit he
  have hm := mask_bit (a := a) hde he hea
  have e1 := congrArg (fun x => Nat.testBit x e) h.1
  have e2 := congrArg (fun x => Nat.testBit x e) h.2
  simp only [Nat.testBit_and, Nat.testBit_xor, hF, hm, Nat.zero_testBit, Bool.and_true] at e1 e2
  revert e1 e2
  cases h1 : rb.testBit c <;> cases h2 : rb.testBit d <;> cases h3 : rc.testBit d <;>
    simp only [if_true, if_false, Bool.false_eq_true, Nat.testBit_xor, hF] <;>
    cases rd.testBit e <;> cases rc.testBit e <;> cases rb.testBit e <;> simp

theorem chi_cases (i j k : Fin 56) : chi i j k = 1 ∨ chi i j k = -1 := by
  have h := chi_ne i j k
  revert h
  cases chi i j k
  · intro h; exact absurd rfl h
  · intro _; exact Or.inr rfl
  · intro _; exact Or.inl rfl

/-- The relations of the label `a`. -/
theorem gp_sound {a : Fin 56} (h : gpOk a = true) {b c d e : Fin 56} (hbc : b < c) (hcd : c < d) (hde : d < e) (hb : b ≠ a) (hc : c ≠ a) (hd : d ≠ a)
    (he : e ≠ a) (s : SignType) : ¬(chi a b c * chi a d e = s ∧ -(chi a b d * chi a c e) = s ∧ chi a b e * chi a c d = s) := by
  simp only [gpOk, rowsOk, Bool.and_eq_true, beq_iff_eq, List.all_eq_true, Bool.or_eq_true] at h
  obtain ⟨⟨hlen, hrows⟩, hloop⟩ := h
  have val : ∀ x y : Fin 56, x ≠ a → y ≠ a → y ≠ x → ((rowTab.getD a.val []).getD x.val 0).testBit y.val = decide (chi a x y = 1) := by
    intro x y hx hy hyx
    have h1 := (hrows x (List.mem_finRange x)).resolve_left hx
    have h2 := h1 y (List.mem_finRange y)
    rcases h2 with (h2 | h2) | h2
    · exact absurd h2 hy
    · exact absurd h2 hyx
    · exact h2
  have hne : ∀ {x y : Fin 56}, x < y → y ≠ x := fun hxy e => by rw [e] at hxy; exact lt_irrefl _ hxy
  have hchk := triple_sound hlen hloop (show b.val < c.val from hbc) (show c.val < d.val from hcd) d.isLt (fun e => hb (Fin.ext e)) (fun e => hc (Fin.ext e))
    (fun e => hd (Fin.ext e))
  have hbit := chk_bit hchk (show d.val < e.val from hde) e.isLt (fun e' => he (Fin.ext e'))
  rw [val b c hb hc (hne hbc), val d e hd he (hne hde), val b d hb hd (hne (hbc.trans hcd)), val c e hc he (hne (hcd.trans hde)),
    val c d hc hd (hne hcd), val b e hb he (hne (hbc.trans (hcd.trans hde)))] at hbit
  revert hbit
  rcases chi_cases a b c with h1 | h1 <;> rcases chi_cases a d e with h2 | h2 <;> rcases chi_cases a b d with h3 | h3 <;>
    rcases chi_cases a c e with h4 | h4 <;> rcases chi_cases a b e with h5 | h5 <;> rcases chi_cases a c d with h6 | h6 <;>
    rw [h1, h2, h3, h4, h5, h6] <;> revert s <;> decide

end Model56
