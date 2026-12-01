import OrbitNAE.Family
import OrbitNAE.Labels

/-!
# Every realizable family satisfies the clauses

`p : Fin m → ZMod 3 → Point` is a family in general position with shift-invariant signs. The label `x < 3m`
is the point `pt p x`; `pt p (label m b j) = p b j`. An assignment of truth values to the variables *reads*
`p` if the literal `ccw m x y z` is true exactly when the labels `x, y, z` are counterclockwise
(`Reads`). `geoVal p` is such an assignment (`geoVal_reads`), and every assignment that reads `p`
satisfies all clauses (`clauses_true`). Everything here is for every `m ≥ 1`.
-/

namespace OrbitNAE

open ErdosSzekeres (orient)

/-! ### Sorting -/

/-- The parity flag is the sign of the orientation after sorting. -/
theorem orient_sort3 (f : ℕ → Point) (x y z : ℕ) :
    orient (f (sort3 x y z).1.1) (f (sort3 x y z).1.2.1) (f (sort3 x y z).1.2.2) =
      (if (sort3 x y z).2 then -1 else 1) * orient (f x) (f y) (f z) := by
  rcases sort3_cases x y z with ⟨_, _, e⟩ | ⟨_, _, _, e⟩ | ⟨_, _, _, e⟩ | ⟨_, _, e⟩ | ⟨_, _, _, e⟩ |
    ⟨_, _, _, e⟩ <;> rw [e] <;>
    simp only [Bool.false_eq_true, if_true, if_false] <;> unfold orient <;> ring

/-! ### The points of a family by labels -/

/-- The point with label `x`: orbit `x mod m`, index `-(x / m)`. -/
noncomputable def pt {m : ℕ} [NeZero m] (p : Fin m → ZMod 3 → Point) (x : ℕ) : Point :=
  p ⟨x % m, Nat.mod_lt x (NeZero.pos m)⟩ (-((x / m : ℕ) : ZMod 3))

theorem pt_eq {m : ℕ} [NeZero m] (p : Fin m → ZMod 3 → Point) (b : Fin m) (w : ℕ) :
    pt p (b + m * w) = p b (-(w : ZMod 3)) := by
  have e1 : ((b : ℕ) + m * w) % m = b := by rw [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt b.2]
  have e2 : ((b : ℕ) + m * w) / m = w := by
    rw [Nat.add_mul_div_left _ _ (NeZero.pos m), Nat.div_eq_of_lt b.2, Nat.zero_add]
  unfold pt
  rw [e2]
  exact congrArg (fun a => p a (-(w : ZMod 3))) (Fin.ext e1)

/-- Every label has the form `b + m w` with `b < m`. -/
theorem label_form {m : ℕ} [NeZero m] (x : ℕ) : ∃ (b : Fin m) (w : ℕ), x = b + m * w :=
  ⟨⟨x % m, Nat.mod_lt x (NeZero.pos m)⟩, x / m, (Nat.mod_add_div x m).symm⟩

theorem pt_rot {m : ℕ} [NeZero m] (p : Fin m → ZMod 3 → Point) (b : Fin m) {w : ℕ} :
    pt p (rot m (b + m * w)) = p b (-(w : ZMod 3) + 1) := by
  have hb := b.2
  cases w with
  | zero =>
    have e : rot m ((b : ℕ) + m * 0) = b + m * 2 := by
      unfold rot
      rw [if_pos (by omega)]
      omega
    rw [e, pt_eq]
    have h : -((2 : ℕ) : ZMod 3) = -((0 : ℕ) : ZMod 3) + 1 := by decide
    rw [h]
  | succ w =>
    have e : rot m ((b : ℕ) + m * (w + 1)) = b + m * w := by
      unfold rot
      rw [Nat.mul_add, Nat.mul_one, if_neg (by omega)]
      omega
    rw [e, pt_eq]
    congr 1
    push_cast
    ring

variable {m : ℕ} [NeZero m] {p : Fin m → ZMod 3 → Point}

theorem sign_orient_rot (hinv : ShiftInvariant p) (x y z : ℕ) :
    SignType.sign (orient (pt p (rot m x)) (pt p (rot m y)) (pt p (rot m z))) =
      SignType.sign (orient (pt p x) (pt p y) (pt p z)) := by
  obtain ⟨a, u, rfl⟩ := label_form (m := m) x
  obtain ⟨b, v, rfl⟩ := label_form (m := m) y
  obtain ⟨c, w, rfl⟩ := label_form (m := m) z
  rw [pt_rot, pt_rot, pt_rot, pt_eq, pt_eq, pt_eq]
  exact hinv _ _ _ _ _ _

theorem orient_pt_ne_zero (hgp : GenPos p) {x y z : ℕ} (hx : x < 3 * m) (hy : y < 3 * m)
    (hz : z < 3 * m) (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z) :
    orient (pt p x) (pt p y) (pt p z) ≠ 0 := by
  have hm : 0 < m := NeZero.pos m
  have key : ∀ u v : ℕ, u < 3 * m → v < 3 * m → u ≠ v →
      ((⟨u % m, Nat.mod_lt u hm⟩, -((u / m : ℕ) : ZMod 3)) : Fin m × ZMod 3) ≠
        (⟨v % m, Nat.mod_lt v hm⟩, -((v / m : ℕ) : ZMod 3)) := by
    intro u v hu hv huv h
    apply huv
    have h1 : u % m = v % m := congrArg Fin.val (congrArg Prod.fst h)
    have h2 : ((u / m : ℕ) : ZMod 3) = ((v / m : ℕ) : ZMod 3) := neg_injective (congrArg Prod.snd h)
    have hu3 : u / m < 3 := Nat.div_lt_of_lt_mul (by omega)
    have hv3 : v / m < 3 := Nat.div_lt_of_lt_mul (by omega)
    have h3 : u / m = v / m := by
      have := (ZMod.natCast_eq_natCast_iff' _ _ _).1 h2
      rwa [Nat.mod_eq_of_lt hu3, Nat.mod_eq_of_lt hv3] at this
    calc u = m * (u / m) + u % m := (Nat.div_add_mod u m).symm
      _ = m * (v / m) + v % m := by rw [h1, h3]
      _ = v := Nat.div_add_mod v m
  exact hgp _ _ _ (key x y hx hy hxy) (key x z hx hz hxz) (key y z hy hz hyz)

/-! ### The first copy -/

/-- `c` is a sorted copy of the ordered triple `x, y, z` up to rotation, with the right parity. -/
def Good (p : Fin m → ZMod 3 → Point) (x y z : ℕ) (c : (ℕ × ℕ × ℕ) × Bool) : Prop :=
  SignType.sign (orient (pt p c.1.1) (pt p c.1.2.1) (pt p c.1.2.2)) =
    (if c.2 then -1 else 1) * SignType.sign (orient (pt p x) (pt p y) (pt p z))

theorem sign_ite_mul (b : Bool) (r : ℝ) :
    SignType.sign ((if b then -1 else 1) * r) = (if b then -1 else 1) * SignType.sign r := by
  rw [sign_mul]
  cases b
  · simp
  · simp

theorem good_copy0 (x y z : ℕ) : Good p x y z (copy0 x y z) := by
  unfold Good copy0
  rw [orient_sort3 (pt p) x y z, sign_ite_mul]

theorem good_copy1 (hinv : ShiftInvariant p) (x y z : ℕ) : Good p x y z (copy1 m x y z) := by
  unfold Good copy1
  rw [orient_sort3 (pt p), sign_ite_mul, sign_orient_rot hinv]

theorem good_copy2 (hinv : ShiftInvariant p) (x y z : ℕ) : Good p x y z (copy2 m x y z) := by
  unfold Good copy2
  rw [orient_sort3 (pt p), sign_ite_mul, sign_orient_rot hinv, sign_orient_rot hinv]

theorem good_firstCopy (hinv : ShiftInvariant p) (x y z : ℕ) :
    Good p x y z (firstCopy m x y z) := by
  have he : ∀ (n : ℕ) (u v : (ℕ × ℕ × ℕ) × Bool), Good p x y z u → Good p x y z v →
      Good p x y z (earlier n u v) := by
    intro n u v hu hv
    unfold earlier
    by_cases h : code n v.1 < code n u.1
    · rw [if_pos h]; exact hv
    · rw [if_neg h]; exact hu
  exact he _ _ _ (he _ _ _ (good_copy0 x y z) (good_copy1 hinv x y z)) (good_copy2 hinv x y z)

/-! ### Assignments -/

/-- The truth value of a DIMACS literal under an assignment of truth values to the variables. -/
def LitTrue (val : ℕ → Prop) (l : ℤ) : Prop := if 0 < l then val l.natAbs else ¬ val l.natAbs

theorem litTrue_pos (val : ℕ → Prop) {v : ℕ} (hv : 0 < v) : LitTrue val (v : ℤ) ↔ val v := by
  have h : (0 : ℤ) < (v : ℤ) := by exact_mod_cast hv
  unfold LitTrue
  rw [if_pos h, Int.natAbs_natCast]

theorem litTrue_neg (val : ℕ → Prop) (v : ℕ) : LitTrue val (-(v : ℤ)) ↔ ¬ val v := by
  have h : ¬ (0 : ℤ) < -(v : ℤ) := by omega
  unfold LitTrue
  rw [if_neg h, Int.natAbs_neg, Int.natAbs_natCast]

/-- **The geometric valuation**: the variable `v` of the `T` block is true when the first member of its
orbit, in ascending order, is counterclockwise. -/
def geoVal (p : Fin m → ZMod 3 → Point) (v : ℕ) : Prop :=
  0 < orient (pt p (varTriple m v).1) (pt p (varTriple m v).2.1) (pt p (varTriple m v).2.2)

/-- An assignment reads `p`: for every three different labels, the literal `ccw m x y z` is true exactly when
the points with these labels are in counterclockwise order. -/
def Reads (p : Fin m → ZMod 3 → Point) (val : ℕ → Prop) : Prop :=
  ∀ x y z, x < 3 * m → y < 3 * m → z < 3 * m → x ≠ y → x ≠ z → y ≠ z →
    (LitTrue val (ccw m x y z) ↔ 0 < orient (pt p x) (pt p y) (pt p z))

/-- The geometric valuation gives every literal `ccw m x y z` the meaning "counterclockwise". -/
theorem geoVal_reads (hgp : GenPos p) (hinv : ShiftInvariant p) : Reads p (geoVal p) := by
  intro x y z hx hy hz hxy hxz hyz
  obtain ⟨hmem, hb, hc⟩ := firstCopy_spec hx hy hz hxy hxz hyz
  have hgood := good_firstCopy hinv x y z
  have hvt := varTriple_tVar hmem hb hc
  have hne := orient_pt_ne_zero hgp hx hy hz hxy hxz hyz
  have hval : geoVal p (tVar m (code (3 * m) (firstCopy m x y z).1)) ↔
      0 < orient (pt p (firstCopy m x y z).1.1) (pt p (firstCopy m x y z).1.2.1)
        (pt p (firstCopy m x y z).1.2.2) := by
    unfold geoVal
    rw [hvt]
  unfold Good at hgood
  unfold ccw
  by_cases hpar : (firstCopy m x y z).2 = true
  · rw [if_pos hpar] at hgood ⊢
    rw [litTrue_neg, hval, not_lt]
    constructor
    · intro hle
      by_contra hcon
      have hneg : orient (pt p x) (pt p y) (pt p z) < 0 := lt_of_le_of_ne (not_lt.1 hcon) hne
      rw [sign_neg hneg] at hgood
      have h1 : SignType.sign (orient (pt p (firstCopy m x y z).1.1) (pt p (firstCopy m x y z).1.2.1)
          (pt p (firstCopy m x y z).1.2.2)) = 1 := by rw [hgood]; decide
      exact absurd (sign_eq_one_iff.1 h1) (not_lt.2 hle)
    · intro hpos
      rw [sign_pos hpos] at hgood
      have h1 : SignType.sign (orient (pt p (firstCopy m x y z).1.1) (pt p (firstCopy m x y z).1.2.1)
          (pt p (firstCopy m x y z).1.2.2)) = -1 := by rw [hgood]; decide
      exact (sign_eq_neg_one_iff.1 h1).le
  · rw [if_neg hpar] at hgood ⊢
    rw [one_mul] at hgood
    rw [litTrue_pos _ (tVar_pos m _), hval]
    exact pos_iff_of_sign_eq hgood

/-! ### The clauses -/

/-- The point with label `label m b j` is the `j`-th point of the orbit `b`. -/
theorem pt_label (p : Fin m → ZMod 3 → Point) (b : Fin m) {j : ℕ} (hj : j < 3) :
    pt p (label m b j) = p b (j : ZMod 3) := by
  have hj' : j = 0 ∨ j = 1 ∨ j = 2 := by omega
  rcases hj' with rfl | rfl | rfl
  · rw [label_zero b.2]
    have h := pt_eq p b 0
    rw [Nat.mul_zero, Nat.add_zero] at h
    rw [h]
    have e : -((0 : ℕ) : ZMod 3) = ((0 : ℕ) : ZMod 3) := by decide
    rw [e]
  · rw [label_one b.2, pt_eq]
    have e : -((2 : ℕ) : ZMod 3) = ((1 : ℕ) : ZMod 3) := by decide
    rw [e]
  · rw [label_two b.2, pt_eq]
    have e : -((1 : ℕ) : ZMod 3) = ((2 : ℕ) : ZMod 3) := by decide
    rw [e]

/-- The meaning of a literal of a phase under an assignment that reads `p`. -/
theorem phase_litTrue (val : ℕ → Prop) (hval : Reads p val) {a b c : Fin m}
    (hab : (a : ℕ) < b) (hbc : (b : ℕ) < c) (s : ℕ) {j : ℕ} (hj : j < 3) :
    LitTrue val (ccw m a (label m b j) (label m c ((s + (3 - j)) % 3))) ↔
      0 < orient (p a 0) (p b (j : ZMod 3)) (p c ((s : ZMod 3) - (j : ZMod 3))) := by
  have hk : (s + (3 - j)) % 3 < 3 := Nat.mod_lt _ (by norm_num)
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := label_ne hab hbc c.2 hj hk
  rw [hval a _ _ h1 h2 h3 h4 h5 h6, pt_label p b hj, pt_label p c hk]
  have ea : pt p a = p a 0 := by
    have h := pt_label p a (j := 0) (by norm_num)
    rw [label_zero a.2] at h
    rw [h, Nat.cast_zero]
  have ec : (((s + (3 - j)) % 3 : ℕ) : ZMod 3) = (s : ZMod 3) - (j : ZMod 3) := by
    rw [ZMod.natCast_mod, Nat.cast_add, Nat.cast_sub (le_of_lt hj)]
    have key : ∀ u v : ZMod 3, u + (((3 : ℕ) : ZMod 3) - v) = u - v := by decide
    exact key _ _
  rw [ea, ec]

theorem litTrue_neg_int (val : ℕ → Prop) {l : ℤ} (hl : l ≠ 0) :
    LitTrue val (-l) ↔ ¬ LitTrue val l := by
  unfold LitTrue
  rcases lt_or_gt_of_ne hl with h | h
  · have h1 : 0 < -l := by omega
    have h2 : ¬ 0 < l := by omega
    rw [if_pos h1, if_neg h2, Int.natAbs_neg, not_not]
  · have h1 : ¬ 0 < -l := by omega
    rw [if_neg h1, if_pos h, Int.natAbs_neg]

/-- **Every realizable family satisfies the clauses.** -/
theorem clauses_true (hgp : GenPos p) (hinv : ShiftInvariant p) (val : ℕ → Prop) (hval : Reads p val) :
    ∀ cl ∈ clauses m, ∃ l ∈ cl, LitTrue val l := by
  intro cl hcl
  unfold clauses at hcl
  rw [List.mem_flatMap] at hcl
  obtain ⟨⟨a, b, c⟩, ht, hcl⟩ := hcl
  rw [List.mem_flatMap] at hcl
  obtain ⟨s, -, hcl⟩ := hcl
  dsimp only at hcl
  obtain ⟨hab, hbc, hc⟩ := mem_triples.1 ht
  have hfin : ∀ j : ZMod 3, ∃ n : ℕ, n < 3 ∧ n ∈ [0, 1, 2] ∧ (n : ZMod 3) = j := fun j =>
    ⟨j.val, ZMod.val_lt j, by
      have := ZMod.val_lt j
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      omega, ZMod.natCast_zmod_val j⟩
  let a' : Fin m := ⟨a, by omega⟩
  let b' : Fin m := ⟨b, by omega⟩
  let c' : Fin m := ⟨c, hc⟩
  have hab' : (a' : ℕ) < b' := hab
  have hbc' : (b' : ℕ) < c' := hbc
  have nab : a' ≠ b' := fun h => by have := congrArg Fin.val h; omega
  have nac : a' ≠ c' := fun h => by have := congrArg Fin.val h; omega
  have nbc : b' ≠ c' := fun h => by have := congrArg Fin.val h; omega
  obtain ⟨⟨j, hj⟩, j', hj'⟩ := both_signs p hgp hinv nab nac nbc 0 (s : ZMod 3)
  rw [List.mem_cons, List.mem_singleton] at hcl
  rcases hcl with rfl | rfl
  · obtain ⟨n, hn, hmem, rfl⟩ := hfin j
    refine ⟨ccw m a (label m b n) (label m c ((s + (3 - n)) % 3)), ?_, ?_⟩
    · exact List.mem_map.2 ⟨n, hmem, rfl⟩
    · exact (phase_litTrue val hval hab' hbc' s hn).2 hj
  · obtain ⟨n, hn, hmem, rfl⟩ := hfin j'
    refine ⟨-ccw m a (label m b n) (label m c ((s + (3 - n)) % 3)), ?_, ?_⟩
    · exact List.mem_map.2 ⟨_, List.mem_map.2 ⟨n, hmem, rfl⟩, rfl⟩
    · rw [litTrue_neg_int val (ccw_ne_zero _ _ _ _)]
      intro h
      exact absurd ((phase_litTrue val hval hab' hbc' s hn).1 h) (not_lt.2 hj'.le)

/-- The geometric valuation satisfies every clause. -/
theorem geoVal_clauses (hgp : GenPos p) (hinv : ShiftInvariant p) :
    ∀ cl ∈ clauses m, ∃ l ∈ cl, LitTrue (geoVal p) l :=
  clauses_true hgp hinv (geoVal p) (geoVal_reads hgp hinv)

end OrbitNAE
