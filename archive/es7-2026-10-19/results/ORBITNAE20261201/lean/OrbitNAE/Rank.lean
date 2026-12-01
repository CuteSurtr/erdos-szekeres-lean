import OrbitNAE.Labels

/-!
# Eleven orbits: the position of a triple in the list of first members

Only to make the comparison with the clause file cheap. `rank_table` (evaluated by the kernel) says that the closed
formula `rankCode` gives the position in the list `firstCodes 11`; `ccw_fast` is the closed form of the literals that
occur in the clauses. Core Lean only.
-/

namespace OrbitNAE

set_option maxRecDepth 100000

/-! ### The formula -/

def cum (u : Nat) : Nat := (u + 1) * (3 * u * (u + 1) + 2) / 2

def tri (u k : Nat) : Nat := k * u - k * (k + 1) / 2

/-- Position of `(a, b, c)` among the first members that start with `a`; `u = m - 1 - a`. -/
def rankIn (m a b c u : Nat) : Nat :=
  if b < m then
    tri u (b - a - 1) + 2 * (b - a - 1) * (u + 1) +
      (if c < m then c - b - 1
       else if c < 2 * m then (m - 1 - b) + (c - a - m)
       else (m - 1 - b) + (u + 1) + (c - a - 2 * m))
  else
    tri u u + 2 * u * (u + 1) +
      (if b = a + m then c - a - 2 * m
       else if b < 2 * m then
         (u + 1) + tri u (b - m - a - 1) + (b - m - a - 1) * u +
          (if c < 2 * m then c - b - 1 else (2 * m - 1 - b) + (c - a - 2 * m - 1))
       else
         (u + 1) + tri u u + u * u + tri u (b - 2 * m - a - 1) + (c - b - 1))

def rank (m a b c : Nat) : Nat := cum (m - 1) - cum (m - 1 - a) + rankIn m a b c (m - 1 - a)

def rankCode (m k : Nat) : Nat := rank m (decode (3 * m) k).1 (decode (3 * m) k).2.1 (decode (3 * m) k).2.2

/-! ### The formula agrees with the list -/

/-- The ascending triples of labels below 33 that start with `a`. -/
def row (a : Nat) : List (Nat × Nat × Nat) :=
  (List.range' (a + 1) (33 - (a + 1))).flatMap fun b =>
    (List.range' (b + 1) (33 - (b + 1))).map fun c => (a, b, c)

theorem triples_rows : triples 33 = (List.range 33).flatMap row := rfl

/-- The positions of the first members that start with `a`. -/
def rowRange (a : Nat) : List Nat :=
  if a < 10 then List.range' (cum 10 - cum (10 - a)) (cum (10 - a) - cum (9 - a))
  else if a = 10 then [1825] else []

def rowCheck (a : Nat) : Bool :=
  ((row a).filter (isFirst 11)).map (fun t => rankCode 11 (code 33 t)) == rowRange a

theorem row0 : rowCheck 0 = true := by decide +kernel
theorem row1 : rowCheck 1 = true := by decide +kernel
theorem row2 : rowCheck 2 = true := by decide +kernel
theorem row3 : rowCheck 3 = true := by decide +kernel
theorem row4 : rowCheck 4 = true := by decide +kernel
theorem row5 : rowCheck 5 = true := by decide +kernel
theorem row6 : rowCheck 6 = true := by decide +kernel
theorem row7 : rowCheck 7 = true := by decide +kernel
theorem row8 : rowCheck 8 = true := by decide +kernel
theorem row9 : rowCheck 9 = true := by decide +kernel
theorem row10 : rowCheck 10 = true := by decide +kernel
theorem row11 : (List.range' 11 3).all rowCheck = true := by decide +kernel
theorem row14 : (List.range' 14 4).all rowCheck = true := by decide +kernel
theorem row18 : (List.range' 18 15).all rowCheck = true := by decide +kernel

theorem row_ok {a : Nat} (ha : a < 33) :
    ((row a).filter (isFirst 11)).map (fun t => rankCode 11 (code 33 t)) = rowRange a := by
  apply eq_of_beq
  show rowCheck a = true
  have h : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 ∨ a = 4 ∨ a = 5 ∨ a = 6 ∨ a = 7 ∨ a = 8 ∨ a = 9 ∨ a = 10 ∨
      (11 ≤ a ∧ a < 14) ∨ (14 ≤ a ∧ a < 18) ∨ (18 ≤ a ∧ a < 33) := by omega
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | h | h | h
  · exact row0
  · exact row1
  · exact row2
  · exact row3
  · exact row4
  · exact row5
  · exact row6
  · exact row7
  · exact row8
  · exact row9
  · exact row10
  · exact List.all_eq_true.1 row11 a (List.mem_range'_1.2 (by omega))
  · exact List.all_eq_true.1 row14 a (List.mem_range'_1.2 (by omega))
  · exact List.all_eq_true.1 row18 a (List.mem_range'_1.2 (by omega))

theorem rows_range : ((List.range 33).flatMap rowRange == List.range 1826) = true := by decide +kernel

/-- **The closed formula is the position in the list of first members** (eleven orbits). -/
theorem rank_table : (firstCodes 11).map (rankCode 11) = List.range 1826 := by
  have h1 : (firstCodes 11).map (rankCode 11) =
      ((triples 33).filter (isFirst 11)).map (fun t => rankCode 11 (code 33 t)) := by
    unfold firstCodes
    rw [List.map_map]
    rfl
  rw [h1, triples_rows, List.filter_flatMap, List.map_flatMap, ← eq_of_beq rows_range]
  rw [List.flatMap_def, List.flatMap_def]
  refine congrArg List.flatten (List.map_congr_left fun a ha => ?_)
  exact row_ok (List.mem_range.1 ha)

theorem firstCodes_length : (firstCodes 11).length = 1826 := by
  have := congrArg List.length rank_table
  rwa [List.length_map, List.length_range] at this

theorem tBase_of_length {m n : Nat} (h : (firstCodes m).length = n) :
    tBase m = n + m + 3 * m * (3 * m - 1) := by
  unfold tBase
  rw [h]

theorem tBase_eleven : tBase 11 = 2893 := tBase_of_length firstCodes_length

/-- The position in a list that a function maps to `0, 1, 2, …`. -/
theorem idxOf_of_table {l : List Nat} {f : Nat → Nat} {n : Nat} (h : l.map f = List.range n) {k : Nat}
    (hk : k ∈ l) : l.idxOf k = f k := by
  have h1 : (l.map f)[l.idxOf k]? = some (f k) := by
    rw [List.getElem?_map, getElem?_idxOf hk, Option.map_some]
  rw [h] at h1
  obtain ⟨hlt, h2⟩ := List.getElem?_eq_some_iff.1 h1
  rwa [List.getElem_range] at h2

theorem tVar_of_table {m n v : Nat} {f : Nat → Nat} (h : (firstCodes m).map f = List.range n)
    (hv : tBase m + 1 = v) {k : Nat} (hk : k ∈ firstCodes m) : tVar m k = v + f k := by
  unfold tVar
  rw [hv, idxOf_of_table h hk]

theorem tBase_succ : tBase 11 + 1 = 2894 := congrArg (· + 1) tBase_eleven

theorem tVar_eq {k : Nat} (hk : k ∈ firstCodes 11) : tVar 11 k = 2894 + rankCode 11 k :=
  tVar_of_table rank_table tBase_succ hk

/-! ### The literals of the clauses in closed form -/

theorem code_lt {n : Nat} {t u : Nat × Nat × Nat} (h : t.1 < u.1) (h1 : t.2.1 < n) (h2 : t.2.2 < n) :
    code n t < code n u := by
  unfold code
  have e1 : t.1 * n + t.2.1 + 1 ≤ u.1 * n := by
    have : (t.1 + 1) * n ≤ u.1 * n := Nat.mul_le_mul_right n h
    rw [Nat.add_mul, Nat.one_mul] at this
    omega
  have e2 : (t.1 * n + t.2.1 + 1) * n ≤ (u.1 * n + u.2.1) * n := Nat.mul_le_mul_right n (by omega)
  rw [Nat.add_mul (t.1 * n + t.2.1) 1 n, Nat.one_mul] at e2
  omega

theorem rot_gt {m a b j : Nat} (hab : a < b) (hb : b < m) (hj : j < 3) :
    a < rot m (label m b j) ∧ a < rot m (rot m (label m b j)) := by
  have h1 : ∀ u, u < m → rot m u = u + 2 * m := fun u h => by unfold rot; rw [if_pos h]
  have h2 : ∀ u, ¬ u < m → rot m u = u - m := fun u h => by unfold rot; rw [if_neg h]
  have hj' : j = 0 ∨ j = 1 ∨ j = 2 := by omega
  rcases hj' with rfl | rfl | rfl
  · rw [label_zero hb, h1 b hb, h2 _ (by omega)]; omega
  · rw [label_one hb, h2 _ (by omega), h2 _ (by omega)]; omega
  · rw [label_two hb, h2 _ (by omega), h1 _ (by omega)]; omega

/-- For the labels of a phase (the orbit `a` is the smallest one and its label is `a` itself) no rotation is
needed: the first copy is the sorted triple. -/
theorem firstCopy_phase {m a b c j k : Nat} (hab : a < b) (hbc : b < c) (hc : c < m) (hj : j < 3)
    (hk : k < 3) : firstCopy m a (label m b j) (label m c k) = sort3 a (label m b j) (label m c k) := by
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := label_ne hab hbc hc hj hk
  obtain ⟨rb1, rb2⟩ := rot_gt hab (by omega : b < m) hj
  obtain ⟨rc1, rc2⟩ := rot_gt (by omega : a < c) hc hk
  have ra1 : a < rot m a := by unfold rot; rw [if_pos (by omega)]; omega
  have ra2 : a < rot m (rot m a) := by
    have e1 : rot m a = a + 2 * m := by unfold rot; rw [if_pos (by omega)]
    have e2 : rot m (a + 2 * m) = a + 2 * m - m := by unfold rot; rw [if_neg (by omega)]
    rw [e1, e2]; omega
  have hb := sort3_bound h1 h2 h3
  have h0 : (sort3 a (label m b j) (label m c k)).1.1 ≤ a := by
    rcases sort3_cases a (label m b j) (label m c k) with ⟨_, _, h⟩ | ⟨_, _, _, h⟩ | ⟨_, _, _, h⟩ |
      ⟨_, _, h⟩ | ⟨_, _, _, h⟩ | ⟨_, _, _, h⟩ <;> rw [h] <;> dsimp only <;> omega
  have hgt : ∀ x y z, a < x → a < y → a < z → a < (sort3 x y z).1.1 := by
    intro x y z hx hy hz
    rcases arr_sort3 x y z with h | h | h | h | h | h <;> omega
  have c1 := code_lt (n := 3 * m) (t := (sort3 a (label m b j) (label m c k)).1)
    (u := (copy1 m a (label m b j) (label m c k)).1)
    (Nat.lt_of_le_of_lt h0 (hgt _ _ _ ra1 rb1 rc1)) hb.1 hb.2
  have c2 := code_lt (n := 3 * m) (t := (sort3 a (label m b j) (label m c k)).1)
    (u := (copy2 m a (label m b j) (label m c k)).1)
    (Nat.lt_of_le_of_lt h0 (hgt _ _ _ ra2 rb2 rc2)) hb.1 hb.2
  unfold firstCopy earlier copy0
  rw [if_neg (Nat.lt_asymm c1), if_neg (Nat.lt_asymm c2)]

/-- The closed form of the literal of `a, x, y` when `a` is the smallest label and its orbit is the smallest. -/
def ccwFast (a x y : Nat) : Int :=
  if x < y then ((2894 + rank 11 a x y : Nat) : Int) else -((2894 + rank 11 a y x : Nat) : Int)

theorem ccw_fast {a b c j k : Nat} (hab : a < b) (hbc : b < c) (hc : c < 11) (hj : j < 3) (hk : k < 3) :
    ccw 11 a (label 11 b j) (label 11 c k) = ccwFast a (label 11 b j) (label 11 c k) := by
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := label_ne hab hbc hc hj hk
  obtain ⟨hmem, hb, hcc⟩ := firstCopy_spec h1 h2 h3 h4 h5 h6
  have hv := tVar_eq hmem
  rw [rankCode, decode_code hb hcc] at hv
  unfold ccw
  rw [hv]
  have hax : a < label 11 b j := by
    have hj' : j = 0 ∨ j = 1 ∨ j = 2 := by omega
    rcases hj' with rfl | rfl | rfl
    · rw [label_zero (by omega)]; omega
    · rw [label_one (by omega)]; omega
    · rw [label_two (by omega)]; omega
  have hay : a < label 11 c k := by
    have hk' : k = 0 ∨ k = 1 ∨ k = 2 := by omega
    rcases hk' with rfl | rfl | rfl
    · rw [label_zero (by omega)]; omega
    · rw [label_one (by omega)]; omega
    · rw [label_two (by omega)]; omega
  rw [firstCopy_phase hab hbc hc hj hk]
  unfold ccwFast
  by_cases hxy : label 11 b j < label 11 c k
  · have e : sort3 a (label 11 b j) (label 11 c k) = ((a, label 11 b j, label 11 c k), false) := by
      unfold sort3
      rw [if_pos hax, if_pos hxy]
    rw [e]
    simp only [Bool.false_eq_true, if_false, if_pos hxy]
  · have e : sort3 a (label 11 b j) (label 11 c k) = ((a, label 11 c k, label 11 b j), true) := by
      unfold sort3
      rw [if_pos hax, if_neg hxy, if_pos hay]
    rw [e]
    simp only [if_true, if_neg hxy]

def phaseFast (a b c s : Nat) : List Int :=
  [0, 1, 2].map fun j => ccwFast a (label 11 b j) (label 11 c ((s + (3 - j)) % 3))

def clausesFast : List (List Int) :=
  (triples 11).flatMap fun t => [0, 1, 2].flatMap fun s =>
    [phaseFast t.1 t.2.1 t.2.2 s, (phaseFast t.1 t.2.1 t.2.2 s).map fun l => -l]

theorem phase_fast {a b c : Nat} (hab : a < b) (hbc : b < c) (hc : c < 11) (s : Nat) :
    phase 11 a b c s = phaseFast a b c s := by
  unfold phase phaseFast
  refine List.map_congr_left fun j hj => ?_
  have hj3 : j < 3 := by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hj
    omega
  exact ccw_fast hab hbc hc hj3 (Nat.mod_lt _ (by decide))

theorem clauses_fast : clauses 11 = clausesFast := by
  unfold clauses clausesFast
  rw [List.flatMap_def, List.flatMap_def]
  refine congrArg List.flatten (List.map_congr_left ?_)
  rintro ⟨a, b, c⟩ ht
  obtain ⟨hab, hbc, hc⟩ := mem_triples.1 ht
  rw [List.flatMap_def, List.flatMap_def]
  refine congrArg List.flatten (List.map_congr_left fun s _ => ?_)
  simp only [phase_fast hab hbc hc s]

end OrbitNAE
