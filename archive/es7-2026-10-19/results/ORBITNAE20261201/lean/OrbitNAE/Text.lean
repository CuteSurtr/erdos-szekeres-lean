import OrbitNAE.Rank

/-!
# Eleven orbits: the clause list is the file of 990 clauses

`clause_file`: the text `dimacs (clauses 11)` is the file `c3_area_balance_m11.clauses` (18,315 bytes,
SHA-256 `34b2e01ddfd11fad7bd351861a4601123464f087448472564ef78e96376b6717`), which is read when this module is
compiled (`clauseFile`). The equality is evaluated by the kernel (`text_check`); to make this cheap the characters
are compared by their codes and the decimal digits of the literals, which all have four digits, are written out.
Core Lean only.
-/

namespace OrbitNAE

set_option maxRecDepth 100000

/-! ### Four-digit numbers -/

/-- The character codes of the decimal digits of a number below 10000. -/
def digits4 (n : Nat) : List Nat := [48 + n / 1000, 48 + n / 100 % 10, 48 + n / 10 % 10, 48 + n % 10]

theorem digitChar_code : ∀ k, k < 10 → (Nat.digitChar k).toNat = 48 + k := by decide

theorem toDigits4 {n : Nat} (h1 : 1000 ≤ n) (h2 : n < 10000) :
    (Nat.toDigits 10 n).map Char.toNat = digits4 n := by
  obtain ⟨f, hf⟩ : ∃ f, n + 1 = f + 1 + 1 + 1 + 1 := ⟨n - 3, by omega⟩
  have e : Nat.toDigits 10 n = [Nat.digitChar (n / 10 / 10 / 10 % 10), Nat.digitChar (n / 10 / 10 % 10),
      Nat.digitChar (n / 10 % 10), Nat.digitChar (n % 10)] := by
    show Nat.toDigitsCore 10 (n + 1) n [] = _
    rw [hf]
    have c1 : ¬ n / 10 = 0 := by omega
    have c2 : ¬ n / 10 / 10 = 0 := by omega
    have c3 : ¬ n / 10 / 10 / 10 = 0 := by omega
    have c4 : n / 10 / 10 / 10 / 10 = 0 := by omega
    simp only [Nat.toDigitsCore, if_neg c1, if_neg c2, if_neg c3, if_pos c4]
  rw [e]
  simp only [List.map_cons, List.map_nil]
  rw [digitChar_code _ (by omega), digitChar_code _ (by omega), digitChar_code _ (by omega),
    digitChar_code _ (by omega)]
  unfold digits4
  have e1 : n / 10 / 10 / 10 % 10 = n / 1000 := by omega
  have e2 : n / 10 / 10 % 10 = n / 100 % 10 := by omega
  rw [e1, e2]

/-! ### The codes of a clause -/

def litCodes : Int → List Nat
  | Int.ofNat n => digits4 n
  | Int.negSucc n => 45 :: digits4 (n + 1)

def clauseCodes (c : List Int) : List Nat := (c.flatMap fun l => litCodes l ++ [32]) ++ [48, 10]

theorem litChars_codes {l : Int} (h1 : 1000 ≤ l.natAbs) (h2 : l.natAbs < 10000) :
    (litChars l).map Char.toNat = litCodes l := by
  cases l with
  | ofNat n => exact toDigits4 h1 h2
  | negSucc n =>
    show 45 :: (Nat.toDigits 10 (n + 1)).map Char.toNat = 45 :: digits4 (n + 1)
    rw [toDigits4 (n := n + 1) h1 h2]

theorem clauseChars_codes {c : List Int} (h : ∀ l ∈ c, 1000 ≤ l.natAbs ∧ l.natAbs < 10000) :
    (clauseChars c).map Char.toNat = clauseCodes c := by
  unfold clauseChars clauseCodes
  rw [List.map_append, List.map_flatMap]
  have e : (c.flatMap fun l => (litChars l ++ [' ']).map Char.toNat) =
      c.flatMap fun l => litCodes l ++ [32] := by
    rw [List.flatMap_def, List.flatMap_def]
    refine congrArg List.flatten (List.map_congr_left fun l hl => ?_)
    rw [List.map_append, litChars_codes (h l hl).1 (h l hl).2]
    rfl
  rw [e]
  rfl

theorem text_codes {cs : List (List Int)} (h : ∀ c ∈ cs, ∀ l ∈ c, 1000 ≤ l.natAbs ∧ l.natAbs < 10000) :
    (cs.flatMap clauseChars).map Char.toNat = cs.flatMap clauseCodes := by
  rw [List.map_flatMap, List.flatMap_def, List.flatMap_def]
  exact congrArg List.flatten (List.map_congr_left fun c hc => clauseChars_codes (h c hc))

/-! ### All variables of the clauses have four digits -/

theorem ccw_natAbs (m x y z : Nat) :
    (ccw m x y z).natAbs = tVar m (code (3 * m) (firstCopy m x y z).1) := by
  unfold ccw
  by_cases h : (firstCopy m x y z).2 = true
  · rw [if_pos h, Int.natAbs_neg]; rfl
  · rw [if_neg h]; rfl

theorem tVar_bound {m n v : Nat} (hl : (firstCodes m).length = n) (hv : tBase m + 1 = v) {k : Nat}
    (hk : k ∈ firstCodes m) : v ≤ tVar m k ∧ tVar m k < v + n := by
  have hlt : (firstCodes m).idxOf k < (firstCodes m).length := List.idxOf_lt_length_of_mem hk
  unfold tVar
  rw [hl] at hlt
  rw [hv]
  omega

theorem phase_bound {a b c : Nat} (hab : a < b) (hbc : b < c) (hc : c < 11) (s : Nat) :
    ∀ l ∈ phase 11 a b c s, 1000 ≤ l.natAbs ∧ l.natAbs < 10000 := by
  intro l hl
  obtain ⟨j, hj, rfl⟩ := List.mem_map.1 hl
  have hj3 : j < 3 := by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hj
    omega
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ :=
    label_ne hab hbc hc hj3 (Nat.mod_lt (s + (3 - j)) (by decide : 3 > 0))
  have hmem := (firstCopy_spec h1 h2 h3 h4 h5 h6).1
  have hb := tVar_bound firstCodes_length tBase_succ hmem
  rw [ccw_natAbs]
  omega

theorem clauses_bound : ∀ cl ∈ clauses 11, ∀ l ∈ cl, 1000 ≤ l.natAbs ∧ l.natAbs < 10000 := by
  intro cl hcl
  unfold clauses at hcl
  rw [List.mem_flatMap] at hcl
  obtain ⟨⟨a, b, c⟩, ht, hcl⟩ := hcl
  rw [List.mem_flatMap] at hcl
  obtain ⟨s, -, hcl⟩ := hcl
  dsimp only at hcl
  obtain ⟨hab, hbc, hc⟩ := mem_triples.1 ht
  rw [List.mem_cons, List.mem_singleton] at hcl
  rcases hcl with rfl | rfl
  · exact phase_bound hab hbc hc s
  · intro l hl
    obtain ⟨l', hl', rfl⟩ := List.mem_map.1 hl
    have h := phase_bound hab hbc hc s l' hl'
    rw [Int.natAbs_neg]
    exact h

/-! ### The text -/

/-- Comparison of a list of character codes with a list of characters. -/
def eqCodes : List Nat → List Char → Bool
  | [], [] => true
  | a :: as, b :: bs => bif Nat.beq a b.toNat then eqCodes as bs else false
  | _, _ => false

theorem eq_of_eqCodes : ∀ {as : List Nat} {bs : List Char}, eqCodes as bs = true → as = bs.map Char.toNat
  | [], [], _ => rfl
  | [], _ :: _, h => by simp [eqCodes] at h
  | _ :: _, [], h => by simp [eqCodes] at h
  | a :: as, b :: bs, h => by
    unfold eqCodes at h
    cases hab : Nat.beq a b.toNat with
    | true =>
      rw [hab, cond_true] at h
      rw [Nat.eq_of_beq_eq_true hab, eq_of_eqCodes h]
      rfl
    | false =>
      rw [hab, cond_false] at h
      exact absurd h (by decide)

theorem char_toNat_inj {a b : Char} (h : a.toNat = b.toNat) : a = b :=
  Char.ext (UInt32.toNat_inj.1 h)

theorem map_toNat_inj : ∀ {as bs : List Char}, as.map Char.toNat = bs.map Char.toNat → as = bs
  | [], [], _ => rfl
  | [], _ :: _, h => by simp at h
  | _ :: _, [], h => by simp at h
  | a :: as, b :: bs, h => by
    rw [List.map_cons, List.map_cons, List.cons.injEq] at h
    rw [char_toNat_inj h.1, map_toNat_inj h.2]

/-- The text of the file `c3_area_balance_m11.clauses`, read when this module is compiled. -/
def clauseFile : String := include_str "c3_area_balance_m11.clauses"

theorem text_check : eqCodes (clausesFast.flatMap clauseCodes) clauseFile.data = true := by
  decide +kernel

/-- **The clause list is the clause file**, byte for byte. -/
theorem clause_file : dimacs (clauses 11) = clauseFile := by
  have h1 := text_codes clauses_bound
  have h2 := eq_of_eqCodes text_check
  rw [← clauses_fast, ← h1] at h2
  unfold dimacs
  rw [map_toNat_inj h2]

/-- There are 990 clauses. -/
theorem clause_count : (clauses 11).length = 990 := by
  decide +kernel

end OrbitNAE
