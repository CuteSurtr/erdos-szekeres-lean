import Cluster8.Polygon

/-!
# The clauses for 15 cluster points and `m = 8` (`PRIMEFOLD/cluster/clsat2.py`), and their truth

The points are `p 0, …, p 14`, sorted by `x`. Variables: `L i j v`: the slope from `i` to `j` is below `ct 8 (v+1)`; `T i j k`: left turn; `U i j l` (`A i j l`): a cup (cap) of at least `l`
points ends with `i, j`; `G x a`: a cup of at least `a` points has all slopes below `ct 8 x`; `H x a`: a cap of at least `a` points has all slopes above `ct 8 (8 - x)`.
-/

namespace Cluster8

open ErdosSzekeres ErdosSzekeres.LowerBound CatalanSets

/-! ## Variables and literals -/

inductive Var
  | L (i j v : ℕ) | T (i j k : ℕ) | U (i j l : ℕ) | A (i j l : ℕ) | G (x a : ℕ) | H (x a : ℕ)
  deriving DecidableEq

/-- The index of a pair. -/
def pr (i j : ℕ) : ℕ := j * (j - 1) / 2 + i

/-- The number of a variable. -/
def code : Var → ℕ
  | .L i j v => 5 * pr i j + v
  | .T i j k => 526 + (k * (k - 1) * (k - 2) / 6 + pr i j)
  | .U i j l => 978 + 6 * pr i j + l
  | .A i j l => 1608 + 6 * pr i j + l
  | .G x a => 2232 + 7 * x + a
  | .H x a => 2281 + 7 * x + a

/-- All variables, in the order of their numbers. -/
def allVars : List Var :=
  ((List.range 15).flatMap fun j => (List.range j).flatMap fun i => (List.range 5).map fun v => Var.L i j (v + 1)) ++
  ((List.range 15).flatMap fun k => (List.range k).flatMap fun j => (List.range j).map fun i => Var.T i j k) ++
  ((List.range 15).flatMap fun j => (List.range j).flatMap fun i => (List.range 6).map fun l => Var.U i j (l + 3)) ++
  ((List.range 15).flatMap fun j => (List.range j).flatMap fun i => (List.range 6).map fun l => Var.A i j (l + 3)) ++
  ((List.range 7).flatMap fun x => (List.range 7).map fun a => Var.G (x + 1) (a + 2)) ++
  ((List.range 7).flatMap fun x => (List.range 7).map fun a => Var.H (x + 1) (a + 2))

theorem codes : allVars.map code = List.range' 1 2338 := by decide +kernel

theorem mem_L {i j v : ℕ} (hij : i < j) (hj : j < 15) (h1 : 1 ≤ v) (h2 : v ≤ 5) : Var.L i j v ∈ allVars := by
  simp only [allVars, List.mem_append, List.mem_flatMap, List.mem_map, List.mem_range]
  exact Or.inl (Or.inl (Or.inl (Or.inl (Or.inl ⟨j, hj, i, hij, v - 1, by omega, by rw [Nat.sub_add_cancel h1]⟩))))

theorem mem_T {i j k : ℕ} (hij : i < j) (hjk : j < k) (hk : k < 15) : Var.T i j k ∈ allVars := by
  simp only [allVars, List.mem_append, List.mem_flatMap, List.mem_map, List.mem_range]
  exact Or.inl (Or.inl (Or.inl (Or.inl (Or.inr ⟨k, hk, j, hjk, i, hij, rfl⟩))))

theorem mem_U {i j l : ℕ} (hij : i < j) (hj : j < 15) (h1 : 3 ≤ l) (h2 : l ≤ 8) : Var.U i j l ∈ allVars := by
  simp only [allVars, List.mem_append, List.mem_flatMap, List.mem_map, List.mem_range]
  exact Or.inl (Or.inl (Or.inl (Or.inr ⟨j, hj, i, hij, l - 3, by omega, by rw [Nat.sub_add_cancel h1]⟩)))

theorem mem_A {i j l : ℕ} (hij : i < j) (hj : j < 15) (h1 : 3 ≤ l) (h2 : l ≤ 8) : Var.A i j l ∈ allVars := by
  simp only [allVars, List.mem_append, List.mem_flatMap, List.mem_map, List.mem_range]
  exact Or.inl (Or.inl (Or.inr ⟨j, hj, i, hij, l - 3, by omega, by rw [Nat.sub_add_cancel h1]⟩))

theorem mem_G {x a : ℕ} (hx1 : 1 ≤ x) (hx2 : x ≤ 7) (h1 : 2 ≤ a) (h2 : a ≤ 8) : Var.G x a ∈ allVars := by
  simp only [allVars, List.mem_append, List.mem_flatMap, List.mem_map, List.mem_range]
  exact Or.inl (Or.inr ⟨x - 1, by omega, a - 2, by omega, by rw [Nat.sub_add_cancel hx1, Nat.sub_add_cancel h1]⟩)

theorem mem_H {x a : ℕ} (hx1 : 1 ≤ x) (hx2 : x ≤ 7) (h1 : 2 ≤ a) (h2 : a ≤ 8) : Var.H x a ∈ allVars := by
  simp only [allVars, List.mem_append, List.mem_flatMap, List.mem_map, List.mem_range]
  exact Or.inr ⟨x - 1, by omega, a - 2, by omega, by rw [Nat.sub_add_cancel hx1, Nat.sub_add_cancel h1]⟩

/-- The positive and the negative literal of a variable. -/
def pos (x : Var) : ℕ := 2 * code x
def neg (x : Var) : ℕ := 2 * code x + 1

/-- A clause is a list of literals. The descriptor `(f, i, j, k, v)` names a clause of the family `f`. -/
def clause : ℕ × ℕ × ℕ × ℕ × ℕ → List ℕ
  | (1, i, j, _, v) => [neg (.L i j v), pos (.L i j (v + 1))]
  | (2, i, j, k, v) => [neg (.L i j v), pos (.L j k v), pos (.T i j k)]
  | (3, i, j, k, v) => [neg (.L j k v), pos (.L i j v), neg (.T i j k)]
  | (4, i, j, k, v) => [pos (.L i j v), pos (.L j k v), neg (.L i k v)]
  | (5, i, j, k, v) => [neg (.L i j v), neg (.L j k v), pos (.L i k v)]
  | (6, i, j, k, _) => [neg (.T i j k), pos (.U j k 3)]
  | (7, i, j, k, _) => [pos (.T i j k), pos (.A j k 3)]
  | (8, i, j, k, l) => [neg (.U i j l), neg (.T i j k), pos (.U j k (l + 1))]
  | (9, i, j, k, l) => [neg (.A i j l), pos (.T i j k), pos (.A j k (l + 1))]
  | (10, i, j, _, v) => [neg (.L i j v), pos (.G (v + 1) 2)]
  | (11, i, j, _, v) => [pos (.L i j v), pos (.H (7 - v) 2)]
  | (12, _, _, _, _) => [pos (.G 7 2)]
  | (13, _, _, _, _) => [pos (.H 7 2)]
  | (14, i, j, a, v) => [neg (.U i j a), neg (.L i j v), pos (.G (v + 1) a)]
  | (15, i, j, a, v) => [neg (.A i j a), pos (.L i j v), pos (.H (7 - v) a)]
  | (16, i, j, a, _) => [neg (.U i j a), pos (.G 7 a)]
  | (17, i, j, a, _) => [neg (.A i j a), pos (.H 7 a)]
  | (18, x, a, _, _) => [neg (.G x (a + 1)), pos (.G x a)]
  | (19, x, a, _, _) => [neg (.H x (a + 1)), pos (.H x a)]
  | (20, x, a, _, _) => [neg (.G x a)]
  | (21, x, a, _, _) => [neg (.H x a)]
  | (22, x, a, b, _) => [neg (.G x a), neg (.H x b)]
  | _ => []

/-- The ranges of the descriptors. -/
def okD : ℕ × ℕ × ℕ × ℕ × ℕ → Bool
  | (1, i, j, _, v) => decide (i < j) && decide (j < 15) && decide (1 ≤ v) && decide (v ≤ 4)
  | (2, i, j, k, v) => decide (i < j) && decide (j < k) && decide (k < 15) && decide (1 ≤ v) && decide (v ≤ 5)
  | (3, i, j, k, v) => decide (i < j) && decide (j < k) && decide (k < 15) && decide (1 ≤ v) && decide (v ≤ 5)
  | (4, i, j, k, v) => decide (i < j) && decide (j < k) && decide (k < 15) && decide (1 ≤ v) && decide (v ≤ 5)
  | (5, i, j, k, v) => decide (i < j) && decide (j < k) && decide (k < 15) && decide (1 ≤ v) && decide (v ≤ 5)
  | (6, i, j, k, _) => decide (i < j) && decide (j < k) && decide (k < 15)
  | (7, i, j, k, _) => decide (i < j) && decide (j < k) && decide (k < 15)
  | (8, i, j, k, l) => decide (i < j) && decide (j < k) && decide (k < 15) && decide (3 ≤ l) && decide (l ≤ 7)
  | (9, i, j, k, l) => decide (i < j) && decide (j < k) && decide (k < 15) && decide (3 ≤ l) && decide (l ≤ 7)
  | (10, i, j, _, v) => decide (i < j) && decide (j < 15) && decide (1 ≤ v) && decide (v ≤ 5)
  | (11, i, j, _, v) => decide (i < j) && decide (j < 15) && decide (1 ≤ v) && decide (v ≤ 5)
  | (12, _, _, _, _) => true
  | (13, _, _, _, _) => true
  | (14, i, j, a, v) => decide (i < j) && decide (j < 15) && decide (3 ≤ a) && decide (a ≤ 8) && decide (1 ≤ v) && decide (v ≤ 5)
  | (15, i, j, a, v) => decide (i < j) && decide (j < 15) && decide (3 ≤ a) && decide (a ≤ 8) && decide (1 ≤ v) && decide (v ≤ 5)
  | (16, i, j, a, _) => decide (i < j) && decide (j < 15) && decide (3 ≤ a) && decide (a ≤ 8)
  | (17, i, j, a, _) => decide (i < j) && decide (j < 15) && decide (3 ≤ a) && decide (a ≤ 8)
  | (18, x, a, _, _) => decide (1 ≤ x) && decide (x ≤ 7) && decide (2 ≤ a) && decide (a ≤ 7)
  | (19, x, a, _, _) => decide (1 ≤ x) && decide (x ≤ 7) && decide (2 ≤ a) && decide (a ≤ 7)
  | (20, x, a, _, _) => decide (1 ≤ x) && decide (x ≤ 7) && decide (2 ≤ a) && decide (a ≤ 8) && decide (x < a)
  | (21, x, a, _, _) => decide (1 ≤ x) && decide (x ≤ 7) && decide (2 ≤ a) && decide (a ≤ 8) && decide (x < a)
  | (22, x, a, b, _) => decide (1 ≤ x) && decide (x ≤ 7) && decide (2 ≤ a) && decide (a ≤ 8) && decide (2 ≤ b) && decide (b ≤ 8) && decide (x + 1 < a + b)
  | _ => false

/-! ## The meaning -/

section Sem

variable (p : ℕ → Point)

/-- A cup of indices. -/
def CupI (T : Finset ℕ) : Prop := ∀ a ∈ T, ∀ b ∈ T, ∀ c ∈ T, a < b → b < c → 0 < orient (p a) (p b) (p c)

/-- A cap of indices. -/
def CapI (T : Finset ℕ) : Prop := ∀ a ∈ T, ∀ b ∈ T, ∀ c ∈ T, a < b → b < c → orient (p a) (p b) (p c) < 0

/-- The slope from `i` to `j` is below `s`. -/
def Bel (s : ℝ) (i j : ℕ) : Prop := p j 1 - p i 1 < s * (p j 0 - p i 0)

/-- The slope from `i` to `j` is above `s`. -/
def Abo (s : ℝ) (i j : ℕ) : Prop := s * (p j 0 - p i 0) < p j 1 - p i 1

/-- The meaning of a variable. -/
def sem : Var → Prop
  | .L i j v => Bel p (ct 8 (v + 1)) i j
  | .T i j k => 0 < orient (p i) (p j) (p k)
  | .U i j l => ∃ T ⊆ Finset.range 15, l ≤ T.card ∧ CupI p T ∧ i ∈ T ∧ j ∈ T ∧ ∀ t ∈ T, t ≤ i ∨ t = j
  | .A i j l => ∃ T ⊆ Finset.range 15, l ≤ T.card ∧ CapI p T ∧ i ∈ T ∧ j ∈ T ∧ ∀ t ∈ T, t ≤ i ∨ t = j
  | .G x a => ∃ T ⊆ Finset.range 15, a ≤ T.card ∧ CupI p T ∧ ∀ s ∈ T, ∀ t ∈ T, s < t → Bel p (ct 8 x) s t
  | .H x a => ∃ T ⊆ Finset.range 15, a ≤ T.card ∧ CapI p T ∧ ∀ s ∈ T, ∀ t ∈ T, s < t → Abo p (ct 8 (8 - x)) s t

/-- The assignment of the numbers. -/
def tau (c : ℕ) : Prop := ∃ x ∈ allVars, code x = c ∧ sem p x

theorem tau_code {x : Var} (hx : x ∈ allVars) : tau p (code x) ↔ sem p x := by
  have hnd : (allVars.map code).Nodup := by
    rw [codes]
    exact List.nodup_range'
  constructor
  · rintro ⟨y, hy, hc, hs⟩
    rwa [← List.inj_on_of_nodup_map hnd hy hx hc]
  · intro hs
    exact ⟨x, hx, rfl, hs⟩

/-- A literal holds. -/
def holdsL (l : ℕ) : Prop := if l % 2 = 0 then tau p (l / 2) else ¬tau p (l / 2)

theorem holds_pos {x : Var} (hx : x ∈ allVars) (h : sem p x) : holdsL p (pos x) := by
  unfold holdsL pos
  rw [if_pos (by omega), show 2 * code x / 2 = code x by omega]
  exact (tau_code p hx).2 h

theorem holds_neg {x : Var} (hx : x ∈ allVars) (h : ¬sem p x) : holdsL p (neg x) := by
  unfold holdsL neg
  rw [if_neg (by omega), show (2 * code x + 1) / 2 = code x by omega]
  exact fun ht => h ((tau_code p hx).1 ht)

end Sem

/-! ## Four points -/

theorem cup4_left (p0 p1 p2 p3 : Point) (h01 : p0 0 < p1 0) (h12 : p1 0 < p2 0) (h23 : p2 0 < p3 0) (h1 : 0 < orient p0 p1 p2) (h2 : 0 < orient p1 p2 p3) :
    0 < orient p0 p1 p3 := by
  have e : (p2 0 - p1 0) * orient p0 p1 p3 = (p3 0 - p1 0) * orient p0 p1 p2 + (p1 0 - p0 0) * orient p1 p2 p3 := by simp only [orient]; ring
  have : 0 < (p2 0 - p1 0) * orient p0 p1 p3 := by
    rw [e]
    exact add_pos (mul_pos (by linarith) h1) (mul_pos (by linarith) h2)
  exact (mul_pos_iff_of_pos_left (by linarith)).1 this

theorem cup4_right (p0 p1 p2 p3 : Point) (h01 : p0 0 < p1 0) (h12 : p1 0 < p2 0) (h23 : p2 0 < p3 0) (h1 : 0 < orient p0 p1 p2) (h2 : 0 < orient p1 p2 p3) :
    0 < orient p0 p2 p3 := by
  have e : (p2 0 - p1 0) * orient p0 p2 p3 = (p3 0 - p2 0) * orient p0 p1 p2 + (p2 0 - p0 0) * orient p1 p2 p3 := by simp only [orient]; ring
  have : 0 < (p2 0 - p1 0) * orient p0 p2 p3 := by
    rw [e]
    exact add_pos (mul_pos (by linarith) h1) (mul_pos (by linarith) h2)
  exact (mul_pos_iff_of_pos_left (by linarith)).1 this

theorem cap4_left (p0 p1 p2 p3 : Point) (h01 : p0 0 < p1 0) (h12 : p1 0 < p2 0) (h23 : p2 0 < p3 0) (h1 : orient p0 p1 p2 < 0) (h2 : orient p1 p2 p3 < 0) :
    orient p0 p1 p3 < 0 := by
  have e : (p2 0 - p1 0) * orient p0 p1 p3 = (p3 0 - p1 0) * orient p0 p1 p2 + (p1 0 - p0 0) * orient p1 p2 p3 := by simp only [orient]; ring
  have : (p2 0 - p1 0) * orient p0 p1 p3 < 0 := by
    rw [e]
    exact add_neg (mul_neg_of_pos_of_neg (by linarith) h1) (mul_neg_of_pos_of_neg (by linarith) h2)
  by_contra hge
  exact absurd this (not_lt.2 (mul_nonneg (by linarith) (not_lt.1 hge)))

theorem cap4_right (p0 p1 p2 p3 : Point) (h01 : p0 0 < p1 0) (h12 : p1 0 < p2 0) (h23 : p2 0 < p3 0) (h1 : orient p0 p1 p2 < 0) (h2 : orient p1 p2 p3 < 0) :
    orient p0 p2 p3 < 0 := by
  have e : (p2 0 - p1 0) * orient p0 p2 p3 = (p3 0 - p2 0) * orient p0 p1 p2 + (p2 0 - p0 0) * orient p1 p2 p3 := by simp only [orient]; ring
  have : (p2 0 - p1 0) * orient p0 p2 p3 < 0 := by
    rw [e]
    exact add_neg (mul_neg_of_pos_of_neg (by linarith) h1) (mul_neg_of_pos_of_neg (by linarith) h2)
  by_contra hge
  exact absurd this (not_lt.2 (mul_nonneg (by linarith) (not_lt.1 hge)))

/-! ## A real cluster -/

/-- Fifteen cluster points, sorted by `x`, generic, with slopes between `ct 8 1` and `ct 8 7`, and no pair of a cup and a cap that gives a convex 9-gon. -/
structure Real15 (p : ℕ → Point) : Prop where
  mono : ∀ i j, i < j → j < 15 → p i 0 < p j 0
  gp : ∀ i j k, i < j → j < k → k < 15 → orient (p i) (p j) (p k) ≠ 0
  gen : ∀ i j, i < j → j < 15 → ∀ e, 1 ≤ e → e ≤ 7 → p j 1 - p i 1 ≠ ct 8 e * (p j 0 - p i 0)
  lo : ∀ i j, i < j → j < 15 → Abo p (ct 8 1) i j
  hi : ∀ i j, i < j → j < 15 → Bel p (ct 8 7) i j
  poly : ∀ x, 1 ≤ x → x ≤ 7 → ∀ Z ⊆ Finset.range 15, ∀ W ⊆ Finset.range 15, CupI p Z → CapI p W → (∀ s ∈ Z, ∀ t ∈ Z, s < t → Bel p (ct 8 x) s t) →
    (∀ s ∈ W, ∀ t ∈ W, s < t → Abo p (ct 8 (8 - x)) s t) → 1 ≤ Z.card → Z.card + W.card ≤ x + 1

section Truth

variable {p : ℕ → Point} (hp : Real15 p)

include hp

theorem bel_of_not_abo {i j e : ℕ} (hij : i < j) (hj : j < 15) (h1 : 1 ≤ e) (h2 : e ≤ 7) (h : ¬Bel p (ct 8 e) i j) : Abo p (ct 8 e) i j := by
  rcases lt_or_gt_of_ne (hp.gen i j hij hj e h1 h2) with h' | h'
  · exact absurd h' h
  · exact h'

omit hp in
theorem ct8_lt {i j : ℕ} (h1 : 1 ≤ i) (hij : i < j) (hj : j < 8) : ct 8 i < ct 8 j := ct_lt (by norm_num) h1 hij hj

/-- A cup ending with `i, j` is extended by a left turn. -/
theorem cup_extend {i j k : ℕ} (hij : i < j) (hjk : j < k) (hk : k < 15) (ht : 0 < orient (p i) (p j) (p k)) {T : Finset ℕ} (hc : CupI p T)
    (hi : i ∈ T) (hj : j ∈ T) (hlast : ∀ t ∈ T, t ≤ i ∨ t = j) : CupI p (insert k T) := by
  have hlt : ∀ t ∈ T, t ≤ j := fun t h => by
    rcases hlast t h with h' | h' <;> omega
  have hm := hp.mono
  -- a left turn `a, j, k`
  have step1 : ∀ a ∈ T, a < j → 0 < orient (p a) (p j) (p k) := by
    intro a ha haj
    rcases hlast a ha with h' | h'
    · rcases Nat.eq_or_lt_of_le h' with h'' | h''
      · rw [h'']; exact ht
      · exact cup4_right _ _ _ _ (hm a i h'' (by omega)) (hm i j hij (by omega)) (hm j k hjk hk) (hc a ha i hi j hj h'' hij) ht
    · omega
  have step2 : ∀ a ∈ T, ∀ b ∈ T, a < b → 0 < orient (p a) (p b) (p k) := by
    intro a ha b hb hab
    rcases Nat.eq_or_lt_of_le (hlt b hb) with h' | h'
    · rw [h']; exact step1 a ha (by omega)
    · exact cup4_left _ _ _ _ (hm a b hab (by omega)) (hm b j h' (by omega)) (hm j k hjk hk) (hc a ha b hb j hj hab h') (step1 b hb h')
  intro a ha b hb c hcc hab hbc
  rw [Finset.mem_insert] at ha hb hcc
  rcases hcc with rfl | hcc
  · rcases hb with rfl | hb
    · omega
    · rcases ha with rfl | ha
      · omega
      · exact step2 a ha b hb hab
  · have := hlt c hcc
    rcases hb with rfl | hb
    · omega
    · rcases ha with rfl | ha
      · omega
      · exact hc a ha b hb c hcc hab hbc

/-- A cap ending with `i, j` is extended by a right turn. -/
theorem cap_extend {i j k : ℕ} (hij : i < j) (hjk : j < k) (hk : k < 15) (ht : orient (p i) (p j) (p k) < 0) {T : Finset ℕ} (hc : CapI p T)
    (hi : i ∈ T) (hj : j ∈ T) (hlast : ∀ t ∈ T, t ≤ i ∨ t = j) : CapI p (insert k T) := by
  have hlt : ∀ t ∈ T, t ≤ j := fun t h => by
    rcases hlast t h with h' | h' <;> omega
  have hm := hp.mono
  have step1 : ∀ a ∈ T, a < j → orient (p a) (p j) (p k) < 0 := by
    intro a ha haj
    rcases hlast a ha with h' | h'
    · rcases Nat.eq_or_lt_of_le h' with h'' | h''
      · rw [h'']; exact ht
      · exact cap4_right _ _ _ _ (hm a i h'' (by omega)) (hm i j hij (by omega)) (hm j k hjk hk) (hc a ha i hi j hj h'' hij) ht
    · omega
  have step2 : ∀ a ∈ T, ∀ b ∈ T, a < b → orient (p a) (p b) (p k) < 0 := by
    intro a ha b hb hab
    rcases Nat.eq_or_lt_of_le (hlt b hb) with h' | h'
    · rw [h']; exact step1 a ha (by omega)
    · exact cap4_left _ _ _ _ (hm a b hab (by omega)) (hm b j h' (by omega)) (hm j k hjk hk) (hc a ha b hb j hj hab h') (step1 b hb h')
  intro a ha b hb c hcc hab hbc
  rw [Finset.mem_insert] at ha hb hcc
  rcases hcc with rfl | hcc
  · rcases hb with rfl | hb
    · omega
    · rcases ha with rfl | ha
      · omega
      · exact step2 a ha b hb hab
  · have := hlt c hcc
    rcases hb with rfl | hb
    · omega
    · rcases ha with rfl | ha
      · omega
      · exact hc a ha b hb c hcc hab hbc

omit hp in
/-- The slope of the first edge of a left turn is smaller than that of the second. -/
theorem bel_of_turn {a b c : Point} (hab : a 0 < b 0) (hbc : b 0 < c 0) (ht : 0 < orient a b c) {s : ℝ} (h : c 1 - b 1 < s * (c 0 - b 0)) : b 1 - a 1 < s * (b 0 - a 0) := by
  simp only [orient] at ht
  have h1 : 0 < c 0 - b 0 := by linarith
  have h2 : 0 < b 0 - a 0 := by linarith
  have h3 := mul_lt_mul_of_pos_left h h2
  have h4 : (c 0 - b 0) * (b 1 - a 1) < (c 0 - b 0) * (s * (b 0 - a 0)) := by nlinarith
  exact lt_of_mul_lt_mul_left h4 h1.le

omit hp in
theorem abo_of_turn {a b c : Point} (hab : a 0 < b 0) (hbc : b 0 < c 0) (ht : orient a b c < 0) {s : ℝ} (h : s * (c 0 - b 0) < c 1 - b 1) : s * (b 0 - a 0) < b 1 - a 1 := by
  simp only [orient] at ht
  have h1 : 0 < c 0 - b 0 := by linarith
  have h2 : 0 < b 0 - a 0 := by linarith
  have h3 := mul_lt_mul_of_pos_left h h2
  have h4 : (c 0 - b 0) * (s * (b 0 - a 0)) < (c 0 - b 0) * (b 1 - a 1) := by nlinarith
  exact lt_of_mul_lt_mul_left h4 h1.le

omit hp in
theorem bel_add {a b c : Point} {s : ℝ} (h1 : b 1 - a 1 < s * (b 0 - a 0)) (h2 : c 1 - b 1 < s * (c 0 - b 0)) : c 1 - a 1 < s * (c 0 - a 0) := by
  have e : s * (c 0 - a 0) = s * (b 0 - a 0) + s * (c 0 - b 0) := by ring
  linarith

/-- All slopes of a cup are below the bound of its last slope. -/
theorem cup_slopes {i j : ℕ} (hj15 : j < 15) {T : Finset ℕ} (hc : CupI p T) (hi : i ∈ T) (hj : j ∈ T) (hij : i < j) (hlast : ∀ t ∈ T, t ≤ i ∨ t = j) {s : ℝ}
    (h : Bel p s i j) : ∀ a ∈ T, ∀ b ∈ T, a < b → Bel p s a b := by
  have hm := hp.mono
  have toj : ∀ a ∈ T, a < j → Bel p s a j := by
    intro a ha haj
    rcases hlast a ha with h' | h'
    · rcases Nat.eq_or_lt_of_le h' with h'' | h''
      · rw [h'']; exact h
      · exact bel_add (bel_of_turn (hm a i h'' (by omega)) (hm i j hij hj15) (hc a ha i hi j hj h'' hij) h) h
    · omega
  intro a ha b hb hab
  rcases hlast b hb with h' | h'
  · exact bel_of_turn (hm a b hab (by omega)) (hm b j (by omega) hj15) (hc a ha b hb j hj hab (by omega)) (toj b hb (by omega))
  · rw [h']; exact toj a ha (by omega)

theorem cap_slopes {i j : ℕ} (hj15 : j < 15) {T : Finset ℕ} (hc : CapI p T) (hi : i ∈ T) (hj : j ∈ T) (hij : i < j) (hlast : ∀ t ∈ T, t ≤ i ∨ t = j) {s : ℝ}
    (h : Abo p s i j) : ∀ a ∈ T, ∀ b ∈ T, a < b → Abo p s a b := by
  have hm := hp.mono
  have toj : ∀ a ∈ T, a < j → Abo p s a j := by
    intro a ha haj
    rcases hlast a ha with h' | h'
    · rcases Nat.eq_or_lt_of_le h' with h'' | h''
      · rw [h'']; exact h
      · have h1 := abo_of_turn (hm a i h'' (by omega)) (hm i j hij hj15) (hc a ha i hi j hj h'' hij) h
        have e : s * (p j 0 - p a 0) = s * (p i 0 - p a 0) + s * (p j 0 - p i 0) := by ring
        unfold Abo at h ⊢
        linarith
    · omega
  intro a ha b hb hab
  rcases hlast b hb with h' | h'
  · exact abo_of_turn (hm a b hab (by omega)) (hm b j (by omega) hj15) (hc a ha b hb j hj hab (by omega)) (toj b hb (by omega))
  · rw [h']; exact toj a ha (by omega)

omit hp in
theorem pair_cup {i j : ℕ} (_ : i < j) : CupI p {i, j} := by
  intro a ha b hb c hc hab hbc
  simp only [Finset.mem_insert, Finset.mem_singleton] at ha hb hc
  omega

omit hp in
theorem pair_cap {i j : ℕ} (_ : i < j) : CapI p {i, j} := by
  intro a ha b hb c hc hab hbc
  simp only [Finset.mem_insert, Finset.mem_singleton] at ha hb hc
  omega

omit hp in
theorem triple_sub {i j k : ℕ} (hij : i < j) (hjk : j < k) (hk : k < 15) : ({i, j, k} : Finset ℕ) ⊆ Finset.range 15 := by
  intro t ht
  simp only [Finset.mem_insert, Finset.mem_singleton] at ht
  rw [Finset.mem_range]
  omega

omit hp in
theorem pair_sub {i j : ℕ} (hij : i < j) (hj : j < 15) : ({i, j} : Finset ℕ) ⊆ Finset.range 15 := by
  intro t ht
  simp only [Finset.mem_insert, Finset.mem_singleton] at ht
  rw [Finset.mem_range]
  omega

/-- **Every clause is true.** -/
theorem clause_true (d : ℕ × ℕ × ℕ × ℕ × ℕ) (hd : okD d = true) : ∃ l ∈ clause d, holdsL p l := by
  have hm := hp.mono
  obtain ⟨f, i, j, k, v⟩ := d
  unfold okD at hd
  split at hd
  · -- 1
    rename_i i j _ v heq
    simp only [Prod.mk.injEq] at heq
    obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := heq
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hd
    obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd
    simp only [clause, List.mem_cons, List.not_mem_nil, or_false, exists_eq_or_imp, exists_eq_left]
    by_cases hs : sem p (.L i j v)
    · right
      refine holds_pos p (mem_L h1 h2 (by omega) (by omega)) ?_
      have e := mul_lt_mul_of_pos_right (ct8_lt (show 1 ≤ v + 1 by omega) (show v + 1 < v + 1 + 1 by omega) (by omega)) (sub_pos.2 (hm i j h1 h2))
      exact lt_trans hs e
    · exact Or.inl (holds_neg p (mem_L h1 h2 (by omega) (by omega)) hs)
  · -- 2
    rename_i i j k v heq
    simp only [Prod.mk.injEq] at heq
    obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := heq
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hd
    obtain ⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩ := hd
    simp only [clause, List.mem_cons, List.not_mem_nil, or_false, exists_eq_or_imp, exists_eq_left]
    by_cases hs : sem p (.L i j v)
    · by_cases hs2 : sem p (.L j k v)
      · exact Or.inr (Or.inl (holds_pos p (mem_L h2 h3 h4 h5) hs2))
      · refine Or.inr (Or.inr (holds_pos p (mem_T h1 h2 h3) ?_))
        have e1 : p j 1 - p i 1 < ct 8 (v + 1) * (p j 0 - p i 0) := hs
        have e2 : ct 8 (v + 1) * (p k 0 - p j 0) ≤ p k 1 - p j 1 := not_lt.1 hs2
        have x1 := sub_pos.2 (hm i j h1 (by omega))
        have x2 := sub_pos.2 (hm j k h2 h3)
        change 0 < orient (p i) (p j) (p k)
        have f1 := mul_lt_mul_of_pos_left e1 x2
        have f2 := mul_le_mul_of_nonneg_left e2 x1.le
        simp only [orient]
        nlinarith
    · exact Or.inl (holds_neg p (mem_L h1 (by omega) h4 h5) hs)
  · -- 3
    rename_i i j k v heq
    simp only [Prod.mk.injEq] at heq
    obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := heq
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hd
    obtain ⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩ := hd
    simp only [clause, List.mem_cons, List.not_mem_nil, or_false, exists_eq_or_imp, exists_eq_left]
    by_cases hs : sem p (.L j k v)
    · by_cases hs2 : sem p (.L i j v)
      · exact Or.inr (Or.inl (holds_pos p (mem_L h1 (by omega) h4 h5) hs2))
      · refine Or.inr (Or.inr (holds_neg p (mem_T h1 h2 h3) ?_))
        have e1 : p k 1 - p j 1 < ct 8 (v + 1) * (p k 0 - p j 0) := hs
        have e2 : ct 8 (v + 1) * (p j 0 - p i 0) ≤ p j 1 - p i 1 := not_lt.1 hs2
        have x1 := sub_pos.2 (hm i j h1 (by omega))
        have x2 := sub_pos.2 (hm j k h2 h3)
        change ¬(0 < orient (p i) (p j) (p k))
        rw [not_lt]
        have f1 := mul_lt_mul_of_pos_left e1 x1
        have f2 := mul_le_mul_of_nonneg_left e2 x2.le
        simp only [orient]
        nlinarith
    · exact Or.inl (holds_neg p (mem_L h2 h3 h4 h5) hs)
  · -- 4
    rename_i i j k v heq
    simp only [Prod.mk.injEq] at heq
    obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := heq
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hd
    obtain ⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩ := hd
    simp only [clause, List.mem_cons, List.not_mem_nil, or_false, exists_eq_or_imp, exists_eq_left]
    by_cases hs : sem p (.L i j v)
    · exact Or.inl (holds_pos p (mem_L h1 (by omega) h4 h5) hs)
    · by_cases hs2 : sem p (.L j k v)
      · exact Or.inr (Or.inl (holds_pos p (mem_L h2 h3 h4 h5) hs2))
      · refine Or.inr (Or.inr (holds_neg p (mem_L (by omega) h3 h4 h5) ?_))
        have e1 : ct 8 (v + 1) * (p j 0 - p i 0) ≤ p j 1 - p i 1 := not_lt.1 hs
        have e2 : ct 8 (v + 1) * (p k 0 - p j 0) ≤ p k 1 - p j 1 := not_lt.1 hs2
        change ¬(p k 1 - p i 1 < ct 8 (v + 1) * (p k 0 - p i 0))
        rw [not_lt]
        have e : ct 8 (v + 1) * (p k 0 - p i 0) = ct 8 (v + 1) * (p j 0 - p i 0) + ct 8 (v + 1) * (p k 0 - p j 0) := by ring
        linarith
  · -- 5
    rename_i i j k v heq
    simp only [Prod.mk.injEq] at heq
    obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := heq
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hd
    obtain ⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩ := hd
    simp only [clause, List.mem_cons, List.not_mem_nil, or_false, exists_eq_or_imp, exists_eq_left]
    by_cases hs : sem p (.L i j v)
    · by_cases hs2 : sem p (.L j k v)
      · exact Or.inr (Or.inr (holds_pos p (mem_L (by omega) h3 h4 h5) (bel_add hs hs2)))
      · exact Or.inr (Or.inl (holds_neg p (mem_L h2 h3 h4 h5) hs2))
    · exact Or.inl (holds_neg p (mem_L h1 (by omega) h4 h5) hs)
  · -- 6
    rename_i i j k _ heq
    simp only [Prod.mk.injEq] at heq
    obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := heq
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hd
    obtain ⟨⟨h1, h2⟩, h3⟩ := hd
    simp only [clause, List.mem_cons, List.not_mem_nil, or_false, exists_eq_or_imp, exists_eq_left]
    by_cases hs : sem p (.T i j k)
    · refine Or.inr (holds_pos p (mem_U h2 h3 le_rfl (by omega)) ⟨{i, j, k}, triple_sub h1 h2 h3, ?_, ?_, by simp, by simp, ?_⟩)
      · rw [Finset.card_eq_three.2 ⟨i, j, k, by omega, by omega, by omega, rfl⟩]
      · have := cup_extend hp h1 h2 h3 hs (pair_cup h1) (by simp) (by simp) (by intro t ht; simp only [Finset.mem_insert, Finset.mem_singleton] at ht; omega)
        intro a ha b hb c hc
        refine this a ?_ b ?_ c ?_ <;> (simp only [Finset.mem_insert, Finset.mem_singleton] at *; omega)
      · intro t ht
        simp only [Finset.mem_insert, Finset.mem_singleton] at ht
        omega
    · exact Or.inl (holds_neg p (mem_T h1 h2 h3) hs)
  · -- 7
    rename_i i j k _ heq
    simp only [Prod.mk.injEq] at heq
    obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := heq
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hd
    obtain ⟨⟨h1, h2⟩, h3⟩ := hd
    simp only [clause, List.mem_cons, List.not_mem_nil, or_false, exists_eq_or_imp, exists_eq_left]
    by_cases hs : sem p (.T i j k)
    · exact Or.inl (holds_pos p (mem_T h1 h2 h3) hs)
    · have hneg : orient (p i) (p j) (p k) < 0 := lt_of_le_of_ne (not_lt.1 hs) (hp.gp i j k h1 h2 h3)
      refine Or.inr (holds_pos p (mem_A h2 h3 le_rfl (by omega)) ⟨{i, j, k}, triple_sub h1 h2 h3, ?_, ?_, by simp, by simp, ?_⟩)
      · rw [Finset.card_eq_three.2 ⟨i, j, k, by omega, by omega, by omega, rfl⟩]
      · have := cap_extend hp h1 h2 h3 hneg (pair_cap h1) (by simp) (by simp) (by intro t ht; simp only [Finset.mem_insert, Finset.mem_singleton] at ht; omega)
        intro a ha b hb c hc
        refine this a ?_ b ?_ c ?_ <;> (simp only [Finset.mem_insert, Finset.mem_singleton] at *; omega)
      · intro t ht
        simp only [Finset.mem_insert, Finset.mem_singleton] at ht
        omega
  · -- 8
    rename_i i j k l heq
    simp only [Prod.mk.injEq] at heq
    obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := heq
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hd
    obtain ⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩ := hd
    simp only [clause, List.mem_cons, List.not_mem_nil, or_false, exists_eq_or_imp, exists_eq_left]
    by_cases hs : sem p (.U i j v)
    · by_cases hs2 : sem p (.T i j k)
      · obtain ⟨T, hT, hc, hcup, hi, hj, hlast⟩ := hs
        have hkT : k ∉ T := fun h => by rcases hlast k h with h' | h' <;> omega
        refine Or.inr (Or.inr (holds_pos p (mem_U h2 h3 (by omega) (by omega)) ⟨insert k T, ?_, ?_, cup_extend hp h1 h2 h3 hs2 hcup hi hj hlast, ?_, ?_, ?_⟩))
        · exact Finset.insert_subset (Finset.mem_range.2 h3) hT
        · rw [Finset.card_insert_of_notMem hkT]
          omega
        · exact Finset.mem_insert_of_mem hj
        · exact Finset.mem_insert_self _ _
        · intro t ht
          rcases Finset.mem_insert.1 ht with rfl | ht
          · exact Or.inr rfl
          · left
            rcases hlast t ht with h' | h' <;> omega
      · exact Or.inr (Or.inl (holds_neg p (mem_T h1 h2 h3) hs2))
    · exact Or.inl (holds_neg p (mem_U h1 (by omega) h4 (by omega)) hs)
  · -- 9
    rename_i i j k l heq
    simp only [Prod.mk.injEq] at heq
    obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := heq
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hd
    obtain ⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩ := hd
    simp only [clause, List.mem_cons, List.not_mem_nil, or_false, exists_eq_or_imp, exists_eq_left]
    by_cases hs : sem p (.A i j v)
    · by_cases hs2 : sem p (.T i j k)
      · exact Or.inr (Or.inl (holds_pos p (mem_T h1 h2 h3) hs2))
      · have hneg : orient (p i) (p j) (p k) < 0 := lt_of_le_of_ne (not_lt.1 hs2) (hp.gp i j k h1 h2 h3)
        obtain ⟨T, hT, hc, hcup, hi, hj, hlast⟩ := hs
        have hkT : k ∉ T := fun h => by rcases hlast k h with h' | h' <;> omega
        refine Or.inr (Or.inr (holds_pos p (mem_A h2 h3 (by omega) (by omega)) ⟨insert k T, ?_, ?_, cap_extend hp h1 h2 h3 hneg hcup hi hj hlast, ?_, ?_, ?_⟩))
        · exact Finset.insert_subset (Finset.mem_range.2 h3) hT
        · rw [Finset.card_insert_of_notMem hkT]
          omega
        · exact Finset.mem_insert_of_mem hj
        · exact Finset.mem_insert_self _ _
        · intro t ht
          rcases Finset.mem_insert.1 ht with rfl | ht
          · exact Or.inr rfl
          · left
            rcases hlast t ht with h' | h' <;> omega
    · exact Or.inl (holds_neg p (mem_A h1 (by omega) h4 (by omega)) hs)
  · -- 10
    rename_i i j _ v heq
    simp only [Prod.mk.injEq] at heq
    obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := heq
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hd
    obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd
    simp only [clause, List.mem_cons, List.not_mem_nil, or_false, exists_eq_or_imp, exists_eq_left]
    by_cases hs : sem p (.L i j v)
    · refine Or.inr (holds_pos p (mem_G (by omega) (by omega) le_rfl (by omega)) ⟨{i, j}, pair_sub h1 h2, ?_, pair_cup h1, ?_⟩)
      · rw [Finset.card_pair (by omega)]
      · exact cup_slopes hp h2 (pair_cup h1) (by simp) (by simp) h1 (by intro t ht; simp only [Finset.mem_insert, Finset.mem_singleton] at ht; omega) hs
    · exact Or.inl (holds_neg p (mem_L h1 h2 h3 h4) hs)
  · -- 11
    rename_i i j _ v heq
    simp only [Prod.mk.injEq] at heq
    obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := heq
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hd
    obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd
    simp only [clause, List.mem_cons, List.not_mem_nil, or_false, exists_eq_or_imp, exists_eq_left]
    by_cases hs : sem p (.L i j v)
    · exact Or.inl (holds_pos p (mem_L h1 h2 h3 h4) hs)
    · refine Or.inr (holds_pos p (mem_H (by omega) (by omega) le_rfl (by omega)) ⟨{i, j}, pair_sub h1 h2, ?_, pair_cap h1, ?_⟩)
      · rw [Finset.card_pair (by omega)]
      · rw [show 8 - (7 - v) = v + 1 by omega]
        exact cap_slopes hp h2 (pair_cap h1) (by simp) (by simp) h1 (by intro t ht; simp only [Finset.mem_insert, Finset.mem_singleton] at ht; omega) (bel_of_not_abo hp h1 h2 (by omega) (by omega) hs)
  · -- 12
    rename_i heq
    simp only [Prod.mk.injEq] at heq
    obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := heq
    simp only [clause, List.mem_singleton, exists_eq_left]
    refine holds_pos p (mem_G (by omega) le_rfl le_rfl (by omega)) ⟨{0, 1}, pair_sub (by omega) (by omega), by decide, pair_cup (by omega), ?_⟩
    exact cup_slopes hp (i := 0) (j := 1) (by omega) (pair_cup (by omega)) (by simp) (by simp) (by omega) (by simp) (hp.hi 0 1 (by omega) (by omega))
  · -- 13
    rename_i heq
    simp only [Prod.mk.injEq] at heq
    obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := heq
    simp only [clause, List.mem_singleton, exists_eq_left]
    refine holds_pos p (mem_H (by omega) le_rfl le_rfl (by omega)) ⟨{0, 1}, pair_sub (by omega) (by omega), by decide, pair_cap (by omega), ?_⟩
    exact cap_slopes hp (i := 0) (j := 1) (by omega) (pair_cap (by omega)) (by simp) (by simp) (by omega) (by simp) (hp.lo 0 1 (by omega) (by omega))
  · -- 14
    rename_i i j a v heq
    simp only [Prod.mk.injEq] at heq
    obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := heq
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hd
    obtain ⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩ := hd
    simp only [clause, List.mem_cons, List.not_mem_nil, or_false, exists_eq_or_imp, exists_eq_left]
    by_cases hs : sem p (.U i j k)
    · by_cases hs2 : sem p (.L i j v)
      · obtain ⟨T, hT, hc, hcup, hi, hj, hlast⟩ := hs
        exact Or.inr (Or.inr (holds_pos p (mem_G (by omega) (by omega) (by omega) h4) ⟨T, hT, hc, hcup, cup_slopes hp h2 hcup hi hj h1 hlast hs2⟩))
      · exact Or.inr (Or.inl (holds_neg p (mem_L h1 h2 h5 h6) hs2))
    · exact Or.inl (holds_neg p (mem_U h1 h2 h3 h4) hs)
  · -- 15
    rename_i i j a v heq
    simp only [Prod.mk.injEq] at heq
    obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := heq
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hd
    obtain ⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩ := hd
    simp only [clause, List.mem_cons, List.not_mem_nil, or_false, exists_eq_or_imp, exists_eq_left]
    by_cases hs : sem p (.A i j k)
    · by_cases hs2 : sem p (.L i j v)
      · exact Or.inr (Or.inl (holds_pos p (mem_L h1 h2 h5 h6) hs2))
      · obtain ⟨T, hT, hc, hcap, hi, hj, hlast⟩ := hs
        refine Or.inr (Or.inr (holds_pos p (mem_H (by omega) (by omega) (by omega) h4) ⟨T, hT, hc, hcap, ?_⟩))
        rw [show 8 - (7 - v) = v + 1 by omega]
        exact cap_slopes hp h2 hcap hi hj h1 hlast (bel_of_not_abo hp h1 h2 (by omega) (by omega) hs2)
    · exact Or.inl (holds_neg p (mem_A h1 h2 h3 h4) hs)
  · -- 16
    rename_i i j a _ heq
    simp only [Prod.mk.injEq] at heq
    obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := heq
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hd
    obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd
    simp only [clause, List.mem_cons, List.not_mem_nil, or_false, exists_eq_or_imp, exists_eq_left]
    by_cases hs : sem p (.U i j k)
    · obtain ⟨T, hT, hc, hcup, hi, hj, hlast⟩ := hs
      exact Or.inr (holds_pos p (mem_G (by omega) le_rfl (by omega) h4) ⟨T, hT, hc, hcup, cup_slopes hp h2 hcup hi hj h1 hlast (hp.hi i j h1 h2)⟩)
    · exact Or.inl (holds_neg p (mem_U h1 h2 h3 h4) hs)
  · -- 17
    rename_i i j a _ heq
    simp only [Prod.mk.injEq] at heq
    obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := heq
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hd
    obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd
    simp only [clause, List.mem_cons, List.not_mem_nil, or_false, exists_eq_or_imp, exists_eq_left]
    by_cases hs : sem p (.A i j k)
    · obtain ⟨T, hT, hc, hcap, hi, hj, hlast⟩ := hs
      exact Or.inr (holds_pos p (mem_H (by omega) le_rfl (by omega) h4) ⟨T, hT, hc, hcap, cap_slopes hp h2 hcap hi hj h1 hlast (hp.lo i j h1 h2)⟩)
    · exact Or.inl (holds_neg p (mem_A h1 h2 h3 h4) hs)
  · -- 18
    rename_i x a _ _ heq
    simp only [Prod.mk.injEq] at heq
    obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := heq
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hd
    obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd
    simp only [clause, List.mem_cons, List.not_mem_nil, or_false, exists_eq_or_imp, exists_eq_left]
    by_cases hs : sem p (.G i (j + 1))
    · obtain ⟨T, hT, hc, h⟩ := hs
      exact Or.inr (holds_pos p (mem_G h1 h2 h3 (by omega)) ⟨T, hT, by omega, h⟩)
    · exact Or.inl (holds_neg p (mem_G h1 h2 (by omega) (by omega)) hs)
  · -- 19
    rename_i x a _ _ heq
    simp only [Prod.mk.injEq] at heq
    obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := heq
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hd
    obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd
    simp only [clause, List.mem_cons, List.not_mem_nil, or_false, exists_eq_or_imp, exists_eq_left]
    by_cases hs : sem p (.H i (j + 1))
    · obtain ⟨T, hT, hc, h⟩ := hs
      exact Or.inr (holds_pos p (mem_H h1 h2 h3 (by omega)) ⟨T, hT, by omega, h⟩)
    · exact Or.inl (holds_neg p (mem_H h1 h2 (by omega) (by omega)) hs)
  · -- 20
    rename_i x a _ _ heq
    simp only [Prod.mk.injEq] at heq
    obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := heq
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hd
    obtain ⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩ := hd
    simp only [clause, List.mem_singleton, exists_eq_left]
    refine holds_neg p (mem_G h1 h2 h3 h4) ?_
    rintro ⟨T, hT, hc, hcup, hsl⟩
    have := hp.poly i h1 h2 T hT {0} (by simp) hcup (by intro a ha b hb c hc; simp only [Finset.mem_singleton] at *; omega) hsl
      (by intro s hs t ht; simp only [Finset.mem_singleton] at *; omega) (by omega)
    rw [Finset.card_singleton] at this
    omega
  · -- 21
    rename_i x a _ _ heq
    simp only [Prod.mk.injEq] at heq
    obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := heq
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hd
    obtain ⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩ := hd
    simp only [clause, List.mem_singleton, exists_eq_left]
    refine holds_neg p (mem_H h1 h2 h3 h4) ?_
    rintro ⟨T, hT, hc, hcap, hsl⟩
    have := hp.poly i h1 h2 {0} (by simp) T hT (by intro a ha b hb c hc; simp only [Finset.mem_singleton] at *; omega) hcap
      (by intro s hs t ht; simp only [Finset.mem_singleton] at *; omega) hsl (by rw [Finset.card_singleton])
    rw [Finset.card_singleton] at this
    omega
  · -- 22
    rename_i x a b _ heq
    simp only [Prod.mk.injEq] at heq
    obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := heq
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hd
    obtain ⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩ := hd
    simp only [clause, List.mem_cons, List.not_mem_nil, or_false, exists_eq_or_imp, exists_eq_left]
    by_cases hs : sem p (.G i j)
    · by_cases hs2 : sem p (.H i k)
      · exfalso
        obtain ⟨Z, hZ, hc, hcup, hsl⟩ := hs
        obtain ⟨W, hW, hc', hcap, hsl'⟩ := hs2
        have := hp.poly i h1 h2 Z hZ W hW hcup hcap hsl hsl' (by omega)
        omega
      · exact Or.inr (holds_neg p (mem_H h1 h2 h5 h6) hs2)
    · exact Or.inl (holds_neg p (mem_G h1 h2 h3 h4) hs)
  · exact absurd hd (by simp)

end Truth

end Cluster8
