import OrbitNAE.Clauses

/-!
# Labels and literals

Facts about the definitions of `Clauses.lean` that do not involve points: sorting, the rotation of the labels, and
that the first copy of an ordered triple is one of the listed first members. Core Lean only.
-/

namespace OrbitNAE

/-! ### Triples -/

theorem mem_triples {n a b c : Nat} : (a, b, c) ∈ triples n ↔ a < b ∧ b < c ∧ c < n := by
  simp only [triples, List.mem_flatMap, List.mem_range, List.mem_range'_1, List.mem_map, Prod.mk.injEq]
  constructor
  · rintro ⟨a', ha', b', hb', c', hc', rfl, rfl, rfl⟩
    omega
  · rintro ⟨h1, h2, h3⟩
    exact ⟨a, by omega, b, by omega, c, by omega, rfl, rfl, rfl⟩

theorem decode_code {n : Nat} {t : Nat × Nat × Nat} (h1 : t.2.1 < n) (h2 : t.2.2 < n) :
    decode n (code n t) = t := by
  obtain ⟨a, b, c⟩ := t
  have h1' : b < n := h1
  have h2' : c < n := h2
  have hn : 0 < n := by omega
  have e1 : ((a * n + b) * n + c) / n = a * n + b := by
    rw [Nat.mul_comm (a * n + b) n, Nat.mul_add_div hn, Nat.div_eq_of_lt h2', Nat.add_zero]
  have e2 : ((a * n + b) * n + c) % n = c := by
    rw [Nat.mul_comm (a * n + b) n, Nat.mul_add_mod, Nat.mod_eq_of_lt h2']
  have e3 : (a * n + b) / n = a := by
    rw [Nat.mul_comm a n, Nat.mul_add_div hn, Nat.div_eq_of_lt h1', Nat.add_zero]
  have e4 : (a * n + b) % n = b := by
    rw [Nat.mul_comm a n, Nat.mul_add_mod, Nat.mod_eq_of_lt h1']
  show (((a * n + b) * n + c) / n / n, ((a * n + b) * n + c) / n % n, ((a * n + b) * n + c) % n) = (a, b, c)
  rw [e1, e2, e3, e4]

/-! ### Sorting -/

theorem sort3_cases (x y z : Nat) :
    (x < y ∧ y < z ∧ sort3 x y z = ((x, y, z), false)) ∨
    (x < y ∧ z ≤ y ∧ x < z ∧ sort3 x y z = ((x, z, y), true)) ∨
    (x < y ∧ z ≤ y ∧ z ≤ x ∧ sort3 x y z = ((z, x, y), false)) ∨
    (y ≤ x ∧ x < z ∧ sort3 x y z = ((y, x, z), true)) ∨
    (y ≤ x ∧ z ≤ x ∧ y < z ∧ sort3 x y z = ((y, z, x), false)) ∨
    (y ≤ x ∧ z ≤ x ∧ z ≤ y ∧ sort3 x y z = ((z, y, x), true)) := by
  unfold sort3
  rcases Nat.lt_or_ge x y with h1 | h1
  · rcases Nat.lt_or_ge y z with h2 | h2
    · left; exact ⟨h1, h2, by rw [if_pos h1, if_pos h2]⟩
    · rcases Nat.lt_or_ge x z with h3 | h3
      · right; left
        exact ⟨h1, h2, h3, by rw [if_pos h1, if_neg (Nat.not_lt.2 h2), if_pos h3]⟩
      · right; right; left
        exact ⟨h1, h2, h3, by rw [if_pos h1, if_neg (Nat.not_lt.2 h2), if_neg (Nat.not_lt.2 h3)]⟩
  · rcases Nat.lt_or_ge x z with h3 | h3
    · right; right; right; left
      exact ⟨h1, h3, by rw [if_neg (Nat.not_lt.2 h1), if_pos h3]⟩
    · rcases Nat.lt_or_ge y z with h2 | h2
      · right; right; right; right; left
        exact ⟨h1, h3, h2, by
          rw [if_neg (Nat.not_lt.2 h1), if_neg (Nat.not_lt.2 h3), if_pos h2]⟩
      · right; right; right; right; right
        exact ⟨h1, h3, h2, by
          rw [if_neg (Nat.not_lt.2 h1), if_neg (Nat.not_lt.2 h3), if_neg (Nat.not_lt.2 h2)]⟩

theorem sort3_lt {x y z : Nat} (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z) :
    (sort3 x y z).1.1 < (sort3 x y z).1.2.1 ∧ (sort3 x y z).1.2.1 < (sort3 x y z).1.2.2 := by
  rcases sort3_cases x y z with ⟨_, _, h⟩ | ⟨_, _, _, h⟩ | ⟨_, _, _, h⟩ | ⟨_, _, h⟩ | ⟨_, _, _, h⟩ |
    ⟨_, _, _, h⟩ <;> rw [h] <;> dsimp only <;> omega

theorem sort3_bound {x y z n : Nat} (hx : x < n) (hy : y < n) (hz : z < n) :
    (sort3 x y z).1.2.1 < n ∧ (sort3 x y z).1.2.2 < n := by
  rcases sort3_cases x y z with ⟨_, _, h⟩ | ⟨_, _, _, h⟩ | ⟨_, _, _, h⟩ | ⟨_, _, h⟩ | ⟨_, _, _, h⟩ |
    ⟨_, _, _, h⟩ <;> rw [h] <;> dsimp only <;> omega

/-- `a, b, c` is an arrangement of `x, y, z`. -/
def Arr (a b c x y z : Nat) : Prop :=
  (a = x ∧ b = y ∧ c = z) ∨ (a = x ∧ b = z ∧ c = y) ∨ (a = y ∧ b = x ∧ c = z) ∨
    (a = y ∧ b = z ∧ c = x) ∨ (a = z ∧ b = x ∧ c = y) ∨ (a = z ∧ b = y ∧ c = x)

theorem arr_sort3 (x y z : Nat) : Arr (sort3 x y z).1.1 (sort3 x y z).1.2.1 (sort3 x y z).1.2.2 x y z := by
  unfold Arr
  rcases sort3_cases x y z with ⟨_, _, h⟩ | ⟨_, _, _, h⟩ | ⟨_, _, _, h⟩ | ⟨_, _, h⟩ | ⟨_, _, _, h⟩ |
    ⟨_, _, _, h⟩ <;> rw [h] <;> dsimp only <;> omega

theorem Arr.map {a b c x y z : Nat} (h : Arr a b c x y z) (f : Nat → Nat) :
    Arr (f a) (f b) (f c) (f x) (f y) (f z) := by
  unfold Arr at *
  rcases h with ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ |
    ⟨rfl, rfl, rfl⟩ <;> omega

theorem sort3_swap12 (x y z : Nat) : (sort3 y x z).1 = (sort3 x y z).1 := by
  rcases sort3_cases x y z with ⟨_, _, h⟩ | ⟨_, _, _, h⟩ | ⟨_, _, _, h⟩ | ⟨_, _, h⟩ | ⟨_, _, _, h⟩ |
    ⟨_, _, _, h⟩ <;> rw [h] <;>
  rcases sort3_cases y x z with ⟨_, _, h'⟩ | ⟨_, _, _, h'⟩ | ⟨_, _, _, h'⟩ | ⟨_, _, h'⟩ | ⟨_, _, _, h'⟩ |
    ⟨_, _, _, h'⟩ <;> rw [h'] <;> simp only [Prod.mk.injEq, and_true, true_and] <;> omega

theorem sort3_swap23 (x y z : Nat) : (sort3 x z y).1 = (sort3 x y z).1 := by
  rcases sort3_cases x y z with ⟨_, _, h⟩ | ⟨_, _, _, h⟩ | ⟨_, _, _, h⟩ | ⟨_, _, h⟩ | ⟨_, _, _, h⟩ |
    ⟨_, _, _, h⟩ <;> rw [h] <;>
  rcases sort3_cases x z y with ⟨_, _, h'⟩ | ⟨_, _, _, h'⟩ | ⟨_, _, _, h'⟩ | ⟨_, _, h'⟩ | ⟨_, _, _, h'⟩ |
    ⟨_, _, _, h'⟩ <;> rw [h'] <;> simp only [Prod.mk.injEq, and_true, true_and] <;> omega

/-- The sorted triple depends only on the three numbers. -/
theorem sort3_arr {a b c x y z : Nat} (h : Arr a b c x y z) : (sort3 a b c).1 = (sort3 x y z).1 := by
  unfold Arr at h
  rcases h with ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ |
    ⟨rfl, rfl, rfl⟩
  · rfl
  · exact sort3_swap23 _ _ _
  · exact sort3_swap12 _ _ _
  · rw [sort3_swap23, sort3_swap12]
  · rw [sort3_swap12, sort3_swap23]
  · rw [sort3_swap12, sort3_swap23, sort3_swap12]

/-- Sorting after a relabelling does not depend on the order before the relabelling. -/
theorem sort3_map (f : Nat → Nat) (x y z : Nat) :
    (sort3 (f (sort3 x y z).1.1) (f (sort3 x y z).1.2.1) (f (sort3 x y z).1.2.2)).1 =
      (sort3 (f x) (f y) (f z)).1 :=
  sort3_arr ((arr_sort3 x y z).map f)

/-! ### The rotation of the labels -/

theorem rot_lt {m x : Nat} (hx : x < 3 * m) : rot m x < 3 * m := by
  unfold rot
  by_cases h : x < m
  · rw [if_pos h]; omega
  · rw [if_neg h]; omega

theorem rot_ne {m x y : Nat} (hx : x < 3 * m) (hy : y < 3 * m) (h : x ≠ y) : rot m x ≠ rot m y := by
  unfold rot
  by_cases h1 : x < m <;> by_cases h2 : y < m <;> simp only [h1, h2, if_true, if_false] <;> omega

theorem rot_rot_rot {m x : Nat} (hx : x < 3 * m) : rot m (rot m (rot m x)) = x := by
  have h1 : ∀ u, u < m → rot m u = u + 2 * m := fun u h => by unfold rot; rw [if_pos h]
  have h2 : ∀ u, ¬ u < m → rot m u = u - m := fun u h => by unfold rot; rw [if_neg h]
  by_cases ha : x < m
  · rw [h1 x ha, h2 (x + 2 * m) (by omega), h2 (x + 2 * m - m) (by omega)]; omega
  · rw [h2 x ha]
    by_cases hb : x - m < m
    · rw [h1 _ hb, h2 _ (by omega)]; omega
    · rw [h2 _ hb, h1 _ (by omega)]; omega

/-- `rot m` is the map `x ↦ (x - m) mod 3m` of the encoder. -/
theorem rot_eq_mod {m x : Nat} (hx : x < 3 * m) : rot m x = (x + 2 * m) % (3 * m) := by
  unfold rot
  by_cases h : x < m
  · rw [if_pos h, Nat.mod_eq_of_lt (by omega)]
  · rw [if_neg h]
    have e : x + 2 * m = x - m + 3 * m := by omega
    rw [e, Nat.add_mod_right, Nat.mod_eq_of_lt (by omega)]

/-! ### The first copy -/

/-- The first copy is one of the first members, so its code is in the list `firstCodes`. -/
theorem firstCopy_spec {m x y z : Nat} (hx : x < 3 * m) (hy : y < 3 * m) (hz : z < 3 * m)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z) :
    code (3 * m) (firstCopy m x y z).1 ∈ firstCodes m ∧
      (firstCopy m x y z).1.2.1 < 3 * m ∧ (firstCopy m x y z).1.2.2 < 3 * m := by
  -- the rotated labels
  have hx1 := rot_lt hx
  have hy1 := rot_lt hy
  have hz1 := rot_lt hz
  have hx2 := rot_lt hx1
  have hy2 := rot_lt hy1
  have hz2 := rot_lt hz1
  have hxy1 := rot_ne hx hy hxy
  have hxz1 := rot_ne hx hz hxz
  have hyz1 := rot_ne hy hz hyz
  have hxy2 := rot_ne hx1 hy1 hxy1
  have hxz2 := rot_ne hx1 hz1 hxz1
  have hyz2 := rot_ne hy1 hz1 hyz1
  have rx := rot_rot_rot hx
  have ry := rot_rot_rot hy
  have rz := rot_rot_rot hz
  -- the copies of the copies
  have c01 : (copy1 m (copy0 x y z).1.1 (copy0 x y z).1.2.1 (copy0 x y z).1.2.2).1 =
      (copy1 m x y z).1 := sort3_map (rot m) x y z
  have c02 : (copy2 m (copy0 x y z).1.1 (copy0 x y z).1.2.1 (copy0 x y z).1.2.2).1 =
      (copy2 m x y z).1 := sort3_map (fun u => rot m (rot m u)) x y z
  have c11 : (copy1 m (copy1 m x y z).1.1 (copy1 m x y z).1.2.1 (copy1 m x y z).1.2.2).1 =
      (copy2 m x y z).1 := sort3_map (rot m) (rot m x) (rot m y) (rot m z)
  have c12 : (copy2 m (copy1 m x y z).1.1 (copy1 m x y z).1.2.1 (copy1 m x y z).1.2.2).1 =
      (copy0 x y z).1 := by
    have h := sort3_map (fun u => rot m (rot m u)) (rot m x) (rot m y) (rot m z)
    rw [rx, ry, rz] at h
    exact h
  have c21 : (copy1 m (copy2 m x y z).1.1 (copy2 m x y z).1.2.1 (copy2 m x y z).1.2.2).1 =
      (copy0 x y z).1 := by
    have h := sort3_map (rot m) (rot m (rot m x)) (rot m (rot m y)) (rot m (rot m z))
    rw [rx, ry, rz] at h
    exact h
  have c22 : (copy2 m (copy2 m x y z).1.1 (copy2 m x y z).1.2.1 (copy2 m x y z).1.2.2).1 =
      (copy1 m x y z).1 := by
    have h := sort3_map (fun u => rot m (rot m u)) (rot m (rot m x)) (rot m (rot m y)) (rot m (rot m z))
    rw [rx, ry, rz] at h
    exact h
  -- a sorted triple with the first-member property is in the list
  have hmem : ∀ t : Nat × Nat × Nat, t.1 < t.2.1 → t.2.1 < t.2.2 → t.2.2 < 3 * m →
      code (3 * m) t ≤ code (3 * m) (copy1 m t.1 t.2.1 t.2.2).1 →
      code (3 * m) t ≤ code (3 * m) (copy2 m t.1 t.2.1 t.2.2).1 →
      code (3 * m) t ∈ firstCodes m := by
    intro t hab hbc hc h1 h2
    have ht : t ∈ triples (3 * m) := by
      obtain ⟨a, b, c⟩ := t
      exact mem_triples.2 ⟨hab, hbc, hc⟩
    refine List.mem_map.2 ⟨t, List.mem_filter.2 ⟨ht, ?_⟩, rfl⟩
    unfold isFirst
    rw [Bool.and_eq_true]
    exact ⟨Nat.ble_eq_true_of_le h1, Nat.ble_eq_true_of_le h2⟩
  have s0 := sort3_lt hxy hxz hyz
  have s1 := sort3_lt hxy1 hxz1 hyz1
  have s2 := sort3_lt hxy2 hxz2 hyz2
  have b0 := sort3_bound hx hy hz
  have b1 := sort3_bound hx1 hy1 hz1
  have b2 := sort3_bound hx2 hy2 hz2
  have m0 := hmem (copy0 x y z).1 s0.1 s0.2 b0.2
  have m1 := hmem (copy1 m x y z).1 s1.1 s1.2 b1.2
  have m2 := hmem (copy2 m x y z).1 s2.1 s2.2 b2.2
  rw [c01, c02] at m0
  rw [c11, c12] at m1
  rw [c21, c22] at m2
  unfold firstCopy earlier
  by_cases h1 : code (3 * m) (copy1 m x y z).1 < code (3 * m) (copy0 x y z).1
  · rw [if_pos h1]
    by_cases h2 : code (3 * m) (copy2 m x y z).1 < code (3 * m) (copy1 m x y z).1
    · rw [if_pos h2]; exact ⟨m2 (by omega) (by omega), b2.1, b2.2⟩
    · rw [if_neg h2]; exact ⟨m1 (by omega) (by omega), b1.1, b1.2⟩
  · rw [if_neg h1]
    by_cases h2 : code (3 * m) (copy2 m x y z).1 < code (3 * m) (copy0 x y z).1
    · rw [if_pos h2]; exact ⟨m2 (by omega) (by omega), b2.1, b2.2⟩
    · rw [if_neg h2]; exact ⟨m0 (by omega) (by omega), b0.1, b0.2⟩

/-! ### Variables and literals -/

theorem getElem?_idxOf {k : Nat} {l : List Nat} (h : k ∈ l) : l[l.idxOf k]? = some k := by
  have hlt : l.idxOf k < l.length := List.idxOf_lt_length_of_mem h
  rw [List.getElem?_eq_getElem hlt]
  have h2 : (l[l.idxOf k] == k) = true := List.findIdx_getElem (p := (· == k)) (xs := l) (w := hlt)
  rw [eq_of_beq h2]

/-- The first member of the orbit of the variable `v`. -/
def varTriple (m v : Nat) : Nat × Nat × Nat := decode (3 * m) ((firstCodes m).getD (v - (tBase m + 1)) 0)

theorem varTriple_tVar {m : Nat} {t : Nat × Nat × Nat} (h : code (3 * m) t ∈ firstCodes m)
    (h1 : t.2.1 < 3 * m) (h2 : t.2.2 < 3 * m) : varTriple m (tVar m (code (3 * m) t)) = t := by
  unfold varTriple tVar
  rw [Nat.add_sub_cancel_left, List.getD_eq_getElem?_getD, getElem?_idxOf h, Option.getD_some,
    decode_code h1 h2]

theorem tVar_pos (m k : Nat) : 0 < tVar m k := by unfold tVar; omega

theorem ccw_ne_zero (m x y z : Nat) : ccw m x y z ≠ 0 := by
  have h := tVar_pos m (code (3 * m) (firstCopy m x y z).1)
  unfold ccw
  by_cases hp : (firstCopy m x y z).2 = true
  · rw [if_pos hp]; omega
  · rw [if_neg hp]; omega

/-! ### The labels of an orbit -/

theorem label_zero {m b : Nat} (hb : b < m) : label m b 0 = b := by
  unfold label
  rw [Nat.sub_zero, Nat.add_mod_right, Nat.mod_eq_of_lt (by omega)]

theorem label_one {m b : Nat} (hb : b < m) : label m b 1 = b + m * 2 := by
  unfold label
  rw [Nat.mod_eq_of_lt (by omega)]
  omega

theorem label_two {m b : Nat} (hb : b < m) : label m b 2 = b + m * 1 := by
  unfold label
  rw [Nat.mod_eq_of_lt (by omega)]
  omega

/-- The label `(b - j m) mod 3m` in the usual form: adding `j m` to it gives `b` modulo `3m`. -/
theorem label_spec {m b j : Nat} (hb : b < m) (hj : j < 3) :
    label m b j < 3 * m ∧ (label m b j + j * m) % (3 * m) = b := by
  have hj' : j = 0 ∨ j = 1 ∨ j = 2 := by omega
  rcases hj' with rfl | rfl | rfl
  · rw [label_zero hb]
    exact ⟨by omega, by rw [Nat.zero_mul, Nat.add_zero, Nat.mod_eq_of_lt (by omega)]⟩
  · rw [label_one hb]
    refine ⟨by omega, ?_⟩
    have e : b + m * 2 + 1 * m = b + 3 * m := by omega
    rw [e, Nat.add_mod_right, Nat.mod_eq_of_lt (by omega)]
  · rw [label_two hb]
    refine ⟨by omega, ?_⟩
    have e : b + m * 1 + 2 * m = b + 3 * m := by omega
    rw [e, Nat.add_mod_right, Nat.mod_eq_of_lt (by omega)]

/-- The three labels of a literal are different labels below `3m`. -/
theorem label_ne {m a b c : Nat} (hab : a < b) (hbc : b < c) (hc : c < m) {j k : Nat} (hj : j < 3)
    (hk : k < 3) : a < 3 * m ∧ label m b j < 3 * m ∧ label m c k < 3 * m ∧
      a ≠ label m b j ∧ a ≠ label m c k ∧ label m b j ≠ label m c k := by
  have hb : b < m := by omega
  have hj' : j = 0 ∨ j = 1 ∨ j = 2 := by omega
  have hk' : k = 0 ∨ k = 1 ∨ k = 2 := by omega
  rcases hj' with rfl | rfl | rfl <;> rcases hk' with rfl | rfl | rfl <;>
    simp only [label_zero hb, label_one hb, label_two hb, label_zero hc, label_one hc, label_two hc] <;>
    omega

/-! ### Counting -/

/-- Every clause has three literals. -/
theorem clause_width (m : Nat) : ∀ cl ∈ clauses m, cl.length = 3 := by
  intro cl hcl
  unfold clauses at hcl
  rw [List.mem_flatMap] at hcl
  obtain ⟨t, -, hcl⟩ := hcl
  rw [List.mem_flatMap] at hcl
  obtain ⟨s, -, hcl⟩ := hcl
  rw [List.mem_cons, List.mem_singleton] at hcl
  rcases hcl with rfl | rfl <;> rfl

end OrbitNAE
