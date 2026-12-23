import TwoCase.Lock
import ES8H3.HorizReflect

/-!
# Typed deletion

`X` = the points of `c`, in the root box (no 7-cap) without convex octagon. A point `v` has an outgoing word `rootWord c v`
and an incoming word `inWord c v`, the outgoing word of the mirror image. In heights (`hgt w i`, column `i = 0, …, 4`):

* `hgt (rootWord c v) i < b` iff some edge `v y` starts a cap with `≥ 5 - i` edges and a cup with `≥ 7 - b` edges;
* `hgt (inWord c v) i < b` iff some edge `x v` ends a cap with `≥ 5 - i` edges and a cup with `≥ 7 - b` edges.

(`lt_out`; ranks count points, not edges.) So `g_r(v) = 6 - hgt (rootWord c v) (5 - r)` and `h_r(v) = 6 - hgt (inWord c v) (5 - r)`.

A rule may *apply* to a point (then columns or rows of its outgoing down-set are deleted, that is, heights are raised) and
may *delete* a point. `deletion`: the points that no rule of `P` deletes, with the labels and colours of `X` and the reduced
words, are a labelled system of the root box. Rule `H` is the hybrid system of Theorem B (`TwoCase/Lock.lean`).
-/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.Subsets ErdosSzekeres.Omission.ResidualRanks
  L13.WordDeletion ES301Rows ES8H3

namespace TwoCase.Typed

variable {n : ℕ}

/-- The incoming word: the outgoing word in the mirror image. -/
noncomputable def inWord (c : Configuration n) (v : Fin n) : List ℕ := rootWord (horizReflect c) v.rev

/-- The label of the root system. -/
noncomputable def lab (c : Configuration n) (u v : Fin n) : ℕ × ℕ := ((outLabel c u v).1 - 1, (outLabel c u v).2)

theorem lt_out (c : Configuration n) (v : Fin n) {i b : ℕ} (hi : i < 5) (h1 : 1 ≤ b) (h6 : b ≤ 6) :
    hgt (rootWord c v) i < b ↔
      ∃ y, v.val < y ∧ y < n ∧ 6 - i ≤ rank n c.cup false v y ∧ 8 - b ≤ rank n c.cup true v y := by
  rw [hgt_rootWord, if_pos hi, ← not_le, ← outCol_iff c v i b h1 h6]
  simp only [OutState, outLabel, not_forall, not_not, exists_prop]
  constructor
  · rintro ⟨y, vy, yn, a, b⟩; exact ⟨y, vy, yn, by omega, by omega⟩
  · rintro ⟨y, vy, yn, a, b⟩; exact ⟨y, vy, yn, by omega, by omega⟩

/-! ### Joining a chain that ends at `v` with a chain that starts at `v` -/

/-- Points `q' = n-1-q < v = n-1-p < y`: a chain that ends with the edge `q' v`, a chain that starts with `v y`. -/
theorem glue (c : Configuration n) {col : Bool} {p q m : ℕ} (h : StartingPath n (horizReflect c).cup col p q m) :
    ∀ {y k : ℕ}, StartingPath n c.cup col (n - 1 - p) y k → c.cup (n - 1 - q) (n - 1 - p) y = col →
      ∃ a b, StartingPath n c.cup col a b (k + m - 1) := by
  induction h with
  | pair pq qn => intro y k P same; exact ⟨_, _, .step P (by omega) same⟩
  | @step p q w len path pq sm ih =>
    intro y k P same
    have b := path_bounds path
    rw [horizReflect_cup_nat c (by omega) (by omega) (by omega)] at sm
    obtain ⟨a, d, h⟩ := ih (.step P (by omega) same) sm
    exact ⟨a, d, by rwa [show k + 1 + len - 1 = k + (len + 1) - 1 by omega] at h⟩

theorem rank_two {cup : ℕ → ℕ → ℕ → Bool} {col : Bool} {u v : ℕ} (uv : u < v) (vn : v < n) : 2 ≤ rank n cup col u v :=
  rank_ge (.pair uv vn)

theorem glue_rank (c : Configuration n) {col : Bool} {v : Fin n} {q y : ℕ} (vq : v.rev.val < q) (qn : q < n)
    (vy : v.val < y) (yn : y < n) (same : c.cup (n - 1 - q) v y = col) :
    ∃ a b, a < b ∧ b < n ∧
      rank n (horizReflect c).cup col v.rev q + rank n c.cup col v y ≤ rank n c.cup col a b + 1 := by
  have e : n - 1 - v.rev.val = v.val := by simp only [Fin.val_rev]; omega
  have := rank_two (cup := (horizReflect c).cup) (col := col) vq qn
  obtain ⟨a, b, P⟩ := glue c (rank_attained n _ col _ _ vq qn) (y := y) (k := rank n c.cup col v y)
    (by rw [e]; exact rank_attained n _ col _ _ vy yn) (by rw [e]; exact same)
  have g := rank_ge P
  have bd := path_bounds P
  exact ⟨a, b, bd.2.2.1, bd.2.2.2, by omega⟩

theorem seam_cap (c : Configuration n) (nc : ¬ c.HasCap 7) {v : Fin n} {q y : ℕ} (vq : v.rev.val < q) (qn : q < n)
    (vy : v.val < y) (yn : y < n) (same : c.cup (n - 1 - q) v y = false) :
    rank n (horizReflect c).cup false v.rev q + rank n c.cup false v y ≤ 7 := by
  obtain ⟨a, b, ab, bn, h⟩ := glue_rank c vq qn vy yn same
  have := start_rank_lt_cap7 c nc ab bn; omega

theorem seam_cup (c : Configuration n) (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) {v : Fin n} {q y : ℕ}
    (vq : v.rev.val < q) (qn : q < n) (vy : v.val < y) (yn : y < n) (same : c.cup (n - 1 - q) v y = true) :
    rank n (horizReflect c).cup true v.rev q + rank n c.cup true v y ≤ 8 := by
  obtain ⟨a, b, ab, bn, h⟩ := glue_rank c vq qn vy yn same
  have := start_rank_lt_cup8 c oct ab bn; omega

/-- A chain that starts with `u v` goes on from `v`. -/
theorem next {cup : ℕ → ℕ → ℕ → Bool} {col : Bool} {u v m : ℕ} (uv : u < v) (vn : v < n) (hm : 2 ≤ m)
    (h : m + 1 ≤ rank n cup col u v) : ∃ z, v < z ∧ z < n ∧ m ≤ rank n cup col v z := by
  have p := truncate (rank_attained n cup col u v uv vn) (m + 1) (by omega) h
  generalize hl : m + 1 = l at p
  cases p with
  | pair => omega
  | @step _ _ w len path _ _ =>
    have b := path_bounds path
    exact ⟨w, b.2.2.1, b.2.2.2, by have := rank_ge path; omega⟩

/-! ### Kinds -/

/-- Kind of a point: ordinary, or in `K`, `V`, `L` (Theorem B). -/
inductive Kind where
  | o | K | V | L

/-- What rule `H` needs: every 6-cap that starts in `K ∪ V` has its second point in `L`; `L` is disjoint from `K ∪ V`. -/
structure Lock (c : Configuration n) (kd : Fin n → Kind) : Prop where
  seam {u v : Fin n} : u < v → (lab c u v).1 = 0 → kd u = .K ∨ kd u = .V → kd v = .L

/-- No special points. -/
theorem Lock.trivial (c : Configuration n) : Lock c fun _ => .o := ⟨fun _ _ h => by simp at h⟩

/-! ### Rules -/

inductive Rule where
  /-- `('c', r, x)` -/
  | c (r x : ℕ)
  /-- `('w', t, x)` -/
  | w (t x : ℕ)
  /-- the hybrid system -/
  | H

namespace Rule

def ok : Rule → Bool
  | .c r x => decide (1 ≤ r ∧ r ≤ 5 ∧ 1 ≤ x ∧ x ≤ 5)
  | .w t x => decide (1 ≤ t ∧ t ≤ 6 ∧ 1 ≤ x ∧ x ≤ 4)
  | .H => true

/-- The rule applies to a point of kind `k` with incoming word `i`.
`c`: `h_(6-r) ≥ x`, some `x' v` ends a cap with `≥ 6-r` and a cup with `≥ x` edges. `w`: `h_x ≥ 7-t`. -/
def app (k : Kind) (i : List ℕ) : Rule → Bool
  | .c r x => Nat.ble (hgt i (r - 1) + x) 6
  | .w t x => Nat.blt (hgt i (5 - x)) t
  | .H => match k with | .K | .V => true | _ => false

/-- The rule deletes a point of kind `k` with incoming word `i` and outgoing word `o`.
`c`: ends a cup with `≥ x+1` edges and starts a cap with `≥ r-1` edges. `w`: ends a cap with `≥ x+1` edges and starts a cup
with `≥ t-1` edges. -/
def del (k : Kind) (i o : List ℕ) : Rule → Bool
  | .c r x => Nat.ble (hgt i 4 + x + 1) 6 && Nat.blt (hgt o (6 - r)) 6
  | .w t x => Nat.blt (hgt i (4 - x)) 6 && Nat.ble (hgt o 4 + t) 7
  | .H => match k with | .L => true | _ => false

/-- The new word. `c`: the columns `≥ r` of the down-set are deleted. `w`: the rows `≥ t`. -/
def lift (o : List ℕ) : Rule → List ℕ
  | .c r _ => raise (6 - r) 6 o
  | .w t _ => o.map fun h => max h (7 - t)
  | .H => raise 1 6 o

/-- Heights of the deleted cells. -/
def top (j : ℕ) : Rule → ℕ
  | .c r _ => if j < 6 - r then 6 else 0
  | .w t _ => 7 - t
  | .H => if j < 1 then 6 else 0

theorem hgt_lift {q : Rule} (hq : q.ok = true) {o : List ℕ} (h : IsWord 5 6 o) {j : ℕ} (hj : j < 5) :
    hgt (q.lift o) j = max (hgt o j) (q.top j) := by
  have := h.le j
  cases q with
  | c r x => simp only [lift, top, hgt_raise]; split <;> omega
  | w t x =>
    have hl : j < o.length := h.len ▸ hj
    simp only [lift, top, hgt, List.getD_eq_getElem?_getD, List.getElem?_map, List.getElem?_eq_getElem hl, Option.map_some,
      Option.getD_some]
  | H => simp only [lift, top, hgt_raise]; split <;> omega

theorem isWord_lift {q : Rule} (hq : q.ok = true) {o : List ℕ} (h : IsWord 5 6 o) : IsWord 5 6 (q.lift o) := by
  have len : (q.lift o).length = 5 := by
    cases q with
    | c r x => simp only [ok, decide_eq_true_eq] at hq; simp [lift, TwoCase.raise, h.len]; omega
    | w t x => simp [lift, h.len]
    | H => simp [lift, TwoCase.raise, h.len]
  have out {j : ℕ} (hj : ¬ j < 5) : hgt (q.lift o) j = 0 := by rw [hgt, List.getD_eq_default _ _ (by omega)]
  have top_le (j) : q.top j ≤ 6 := by
    cases q with
    | c => simp only [top]; split <;> omega
    | w => simp only [ok, decide_eq_true_eq] at hq; simp only [top]; omega
    | H => simp only [top]; split <;> omega
  have top_anti {i j : ℕ} (ij : i ≤ j) : q.top j ≤ q.top i := by
    cases q with
    | c => simp only [top]; split <;> split <;> omega
    | w => exact le_rfl
    | H => simp only [top]; split <;> split <;> omega
  refine ⟨len, fun i j ij => ?_, fun j => ?_⟩
  · by_cases hj : j < 5
    · rw [hgt_lift hq h hj, hgt_lift hq h (by omega)]; exact max_le_max (h.anti i j ij) (top_anti ij)
    · rw [out hj]; exact Nat.zero_le _
  · by_cases hj : j < 5
    · rw [hgt_lift hq h hj]; exact max_le (h.le j) (top_le j)
    · rw [out hj]; exact Nat.zero_le _

end Rule

/-- The point is deleted by one of the rules. -/
def lam (P : List Rule) (k : Kind) (i o : List ℕ) : Bool := P.any fun q => q.del k i o

/-- The reduced word. -/
def red (P : List Rule) (k : Kind) (i o : List ℕ) : List ℕ := P.foldl (fun a q => bif q.app k i then q.lift a else a) o

theorem red_spec {P : List Rule} (hP : ∀ q ∈ P, q.ok = true) (k : Kind) (i : List ℕ) {o : List ℕ} (h : IsWord 5 6 o) :
    IsWord 5 6 (red P k i o) ∧ (∀ j, hgt o j ≤ hgt (red P k i o) j) ∧
      ∀ j < 5, ∀ b, hgt o j < b → (∀ q ∈ P, q.app k i = true → q.top j < b) → hgt (red P k i o) j < b := by
  induction P generalizing o with
  | nil => exact ⟨h, fun _ => le_rfl, fun _ _ _ hb _ => hb⟩
  | cons q P ih =>
    have hq := hP q (by simp)
    have hP' : ∀ q ∈ P, q.ok = true := fun q' h' => hP q' (by simp [h'])
    simp only [red, List.foldl_cons]
    cases ha : q.app k i with
    | false =>
      obtain ⟨a, b, d⟩ := ih hP' h
      exact ⟨a, b, fun j hj b' hb ht => d j hj b' hb fun q' h' => ht q' (by simp [h'])⟩
    | true =>
      have hw := Rule.isWord_lift hq h
      obtain ⟨a, b, d⟩ := ih hP' hw
      refine ⟨a, fun j => ?_, fun j hj b' hb ht => d j hj b' ?_ fun q' h' => ht q' (by simp [h'])⟩
      · by_cases hj : j < 5
        · refine le_trans ?_ (b j); rw [Rule.hgt_lift hq h hj]; exact le_max_left _ _
        · rw [hgt, List.getD_eq_default _ _ (by have := h.len; omega)]; exact Nat.zero_le _
      · rw [Rule.hgt_lift hq h hj]; exact max_lt hb (ht q (by simp) ha)

/-! ### The deletion theorem -/

section Main

variable (c : Configuration n) (nc : ¬ c.HasCap 7) (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
include nc oct

/-- One rule: if it applies to `u` and does not delete the later point `v`, the label of `u v` is not in a deleted cell. -/
theorem label_ok {kd : Fin n → Kind} (Z : Lock c kd) {q : Rule} (hq : q.ok = true) {u v : Fin n} (uv : u < v)
    (ha : q.app (kd u) (inWord c u) = true) (hd : q.del (kd v) (inWord c v) (rootWord c v) = false) :
    q.top (lab c u v).1 < (lab c u v).2 := by
  have uv' : u.val < v.val := uv
  have B := outLabel_bounds c nc oct uv' v.isLt
  have r1 := start_rank_lt_cap7 c nc uv' v.isLt
  have r2 := start_rank_lt_cup8 c oct uv' v.isLt
  have eu : n - 1 - u.rev.val = u.val := by simp only [Fin.val_rev]; omega
  have ev : n - 1 - v.rev.val = v.val := by simp only [Fin.val_rev]; omega
  have vu : v.rev.val < u.rev.val := by simp only [Fin.val_rev]; omega
  -- the edge `u v` read from the right
  have grow {y : ℕ} (hy : u.rev.val < y) (yn : y < n) (col : Bool) (h : c.cup (n - 1 - y) u v = col) :
      rank n (horizReflect c).cup col u.rev y < rank n (horizReflect c).cup col v.rev u.rev := by
    refine rank_growth n _ col _ _ _ vu hy yn ?_
    rw [horizReflect_cup_nat c v.rev.isLt u.rev.isLt yn, eu, ev]; exact h
  have t1 := rank_two (cup := (horizReflect c).cup) (col := false) vu u.rev.isLt
  have t2 := rank_two (cup := (horizReflect c).cup) (col := true) vu u.rev.isLt
  by_contra hlt
  rw [← Bool.not_eq_true] at hd
  apply hd
  cases q with
  | c r x =>
    simp only [Rule.ok, decide_eq_true_eq] at hq
    simp only [Rule.app, Nat.ble_eq] at ha
    simp only [Rule.top, lab, outLabel] at hlt B
    have hr : r + 1 ≤ rank n c.cup false u v := by split at hlt <;> omega
    obtain ⟨y, uy, yn, h1, h2⟩ := (lt_out (horizReflect c) u.rev (i := r - 1) (b := 7 - x) (by omega) (by omega) (by omega)).mp
      (by change hgt (inWord c u) (r - 1) < _; omega)
    have hc : c.cup (n - 1 - y) u v = true := by
      cases h : c.cup (n - 1 - y) u v with
      | true => rfl
      | false => have := seam_cap c nc uy yn uv' v.isLt h; omega
    have g := grow uy yn true hc
    have a1 : hgt (inWord c v) 4 < 6 - x := (lt_out (horizReflect c) v.rev (by omega) (by omega) (by omega)).mpr
      ⟨_, vu, u.rev.isLt, by omega, by omega⟩
    have a2 : hgt (rootWord c v) (6 - r) < 6 := by
      by_cases r1 : r = 1
      · subst r1; rw [hgt_rootWord]; simp
      · obtain ⟨z, vz, zn, hz⟩ := next (m := r) uv' v.isLt (by omega) hr
        exact (lt_out c v (by omega) (by omega) le_rfl).mpr ⟨z, vz, zn, by omega, by have := rank_two (cup := c.cup) (col := true) vz zn; omega⟩
    simp only [Rule.del, Bool.and_eq_true, Nat.ble_eq, Nat.blt_eq]
    exact ⟨by omega, a2⟩
  | w t x =>
    simp only [Rule.ok, decide_eq_true_eq] at hq
    simp only [Rule.app, Nat.blt_eq] at ha
    simp only [Rule.top, lab, outLabel] at hlt B
    have hr : t + 1 ≤ rank n c.cup true u v := by omega
    obtain ⟨y, uy, yn, h1, h2⟩ := (lt_out (horizReflect c) u.rev (i := 5 - x) (b := t) (by omega) (by omega) (by omega)).mp ha
    have hc : c.cup (n - 1 - y) u v = false := by
      cases h : c.cup (n - 1 - y) u v with
      | false => rfl
      | true => have := seam_cup c oct uy yn uv' v.isLt h; omega
    have g := grow uy yn false hc
    have a1 : hgt (inWord c v) (4 - x) < 6 := (lt_out (horizReflect c) v.rev (by omega) (by omega) le_rfl).mpr
      ⟨_, vu, u.rev.isLt, by omega, by omega⟩
    have a2 : hgt (rootWord c v) 4 < 8 - t := by
      by_cases t1 : t = 1
      · subst t1; have := (isWord_rootWord c v).le 4; omega
      · obtain ⟨z, vz, zn, hz⟩ := next (m := t) uv' v.isLt (by omega) hr
        exact (lt_out c v (by omega) (by omega) (by omega)).mpr ⟨z, vz, zn, by have := rank_two (cup := c.cup) (col := false) vz zn; omega, by omega⟩
    simp only [Rule.del, Bool.and_eq_true, Nat.ble_eq, Nat.blt_eq]
    exact ⟨a1, by omega⟩
  | H =>
    simp only [Rule.top] at hlt
    have h0 : (lab c u v).1 = 0 := by
      by_contra h
      rw [if_neg (by omega)] at hlt
      simp only [lab] at hlt; omega
    have hk : kd u = .K ∨ kd u = .V := by
      cases h : kd u <;> simp_all [Rule.app]
    simp only [Rule.del, Z.seam uv h0 hk]

/-- **Typed deletion.** `P` is any list of rules, `T` any set of points that no rule of `P` deletes. Then `T`, with the
points, colours and labels of `X` and the reduced words, is a labelled system of the root box. -/
theorem deletion {kd : Fin n → Kind} (Z : Lock c kd) {P : List Rule} (hP : ∀ q ∈ P, q.ok = true) (T : Finset (Fin n))
    (hT : ∀ v ∈ T, lam P (kd v) (inWord c v) (rootWord c v) = false) :
    LSys (restrict c T) 5 6
      (fun v => (fun x => red P (kd x) (inWord c x) (rootWord c x)) (T.orderEmbOfFin rfl v))
      (fun u v => lab c (T.orderEmbOfFin rfl u) (T.orderEmbOfFin rfl v)) := by
  have S := root_system c nc oct
  have R := S.restrict T
  have m := (T.orderEmbOfFin rfl).strictMono
  have sp (x : Fin n) := red_spec hP (kd x) (inWord c x) (isWord_rootWord c x)
  refine ⟨fun v => (sp _).1, fun {u v} uv => ?_, fun {u v} uv => ?_, R.cap, R.cup⟩
  · have s := S.source (m uv)
    have t := S.target (m uv)
    have hA : (lab c (T.orderEmbOfFin rfl u) (T.orderEmbOfFin rfl v)).1 < 5 :=
      (isWord_rootWord c (T.orderEmbOfFin rfl v)).len ▸ hgt_pos_lt (lt_of_le_of_lt (Nat.zero_le _) (lt_of_lt_of_le s t))
    refine (sp _).2.2 _ hA _ s fun q hq ha => label_ok c nc oct Z (hP q hq) (m uv) ha ?_
    have := hT _ (T.orderEmbOfFin_mem rfl v)
    simp only [lam, List.any_eq_false] at this
    exact Bool.eq_false_iff.mpr (this q hq)
  · exact (S.target (m uv)).trans ((sp _).2.1 _)

end Main

end TwoCase.Typed

#print axioms TwoCase.Typed.deletion
