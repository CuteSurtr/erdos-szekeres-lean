import OrbitNAE.Sound

/-!
# The hypotheses can be satisfied, and they are needed

* `example_family`: an explicit family of eleven orbits (33 points with integer coordinates) in general
  position with shift-invariant signs. It is not symmetric under any affine map that carries every `p a i` to
  `p a (i + 1)`: one point of an exact configuration was moved. So the hypotheses of the main theorem are
  not empty, and they hold for this labelled family although its shift is not an affine map. This does not give an
  order type without a symmetric realization.
* `needs_symmetry`: nine points in general position with a monochromatic phase. Without the invariance of the
  signs the conclusion fails.
-/

namespace OrbitNAE

open ErdosSzekeres (orient)

set_option maxRecDepth 100000

/-! ### Points with natural coordinates -/

/-- The point with label `l` of two coordinate lists. -/
noncomputable def natPt (X Y : List ℕ) (l : ℕ) : Point := ![(X.getD l 0 : ℝ), (Y.getD l 0 : ℝ)]

/-- The positive and the negative part of the determinant. -/
def posPart (X Y : List ℕ) (a b c : ℕ) : ℕ :=
  X.getD a 0 * Y.getD b 0 + X.getD b 0 * Y.getD c 0 + X.getD c 0 * Y.getD a 0

def negPart (X Y : List ℕ) (a b c : ℕ) : ℕ :=
  X.getD b 0 * Y.getD a 0 + X.getD c 0 * Y.getD b 0 + X.getD a 0 * Y.getD c 0

theorem orient_natPt (X Y : List ℕ) (a b c : ℕ) :
    orient (natPt X Y a) (natPt X Y b) (natPt X Y c) =
      (posPart X Y a b c : ℝ) - (negPart X Y a b c : ℝ) := by
  have h0 : ∀ l, natPt X Y l 0 = (X.getD l 0 : ℝ) := fun _ => rfl
  have h1 : ∀ l, natPt X Y l 1 = (Y.getD l 0 : ℝ) := fun _ => rfl
  unfold orient posPart negPart
  rw [h0, h0, h0, h1, h1, h1]
  push_cast
  ring

theorem natPt_ne_zero {X Y : List ℕ} {a b c : ℕ} (h : posPart X Y a b c ≠ negPart X Y a b c) :
    orient (natPt X Y a) (natPt X Y b) (natPt X Y c) ≠ 0 := by
  rw [orient_natPt, sub_ne_zero]
  exact_mod_cast h

theorem natPt_sign_eq {X Y : List ℕ} {a b c a' b' c' : ℕ} (h : posPart X Y a b c ≠ negPart X Y a b c)
    (h' : posPart X Y a' b' c' ≠ negPart X Y a' b' c')
    (hs : negPart X Y a b c < posPart X Y a b c ↔ negPart X Y a' b' c' < posPart X Y a' b' c') :
    SignType.sign (orient (natPt X Y a') (natPt X Y b') (natPt X Y c')) =
      SignType.sign (orient (natPt X Y a) (natPt X Y b) (natPt X Y c)) := by
  rw [orient_natPt, orient_natPt]
  rcases Nat.lt_or_gt_of_ne h with h1 | h1
  · have h2 : posPart X Y a' b' c' < negPart X Y a' b' c' := by
      rcases Nat.lt_or_gt_of_ne h' with h2 | h2
      · exact h2
      · exact absurd (hs.2 h2) (Nat.lt_asymm h1)
    have e1 : (posPart X Y a b c : ℝ) - (negPart X Y a b c : ℝ) < 0 := sub_neg.2 (by exact_mod_cast h1)
    have e2 : (posPart X Y a' b' c' : ℝ) - (negPart X Y a' b' c' : ℝ) < 0 :=
      sub_neg.2 (by exact_mod_cast h2)
    rw [sign_neg e1, sign_neg e2]
  · have h2 := hs.1 h1
    have e1 : 0 < (posPart X Y a b c : ℝ) - (negPart X Y a b c : ℝ) := sub_pos.2 (by exact_mod_cast h1)
    have e2 : 0 < (posPart X Y a' b' c' : ℝ) - (negPart X Y a' b' c' : ℝ) :=
      sub_pos.2 (by exact_mod_cast h2)
    rw [sign_pos e1, sign_pos e2]

/-- The next label in the same orbit; the labels of the orbit `a` are `3a, 3a+1, 3a+2`. -/
def nxt (l : ℕ) : ℕ := if l % 3 = 2 then l - 2 else l + 1

/-- All conditions of one ascending triple of labels. -/
def okTriple (X Y : List ℕ) (a b c : ℕ) : Bool :=
  !(Nat.beq (posPart X Y a b c) (negPart X Y a b c)) &&
  (!(Nat.beq (posPart X Y (nxt a) (nxt b) (nxt c)) (negPart X Y (nxt a) (nxt b) (nxt c))) &&
  (Nat.blt (negPart X Y a b c) (posPart X Y a b c) ==
    Nat.blt (negPart X Y (nxt a) (nxt b) (nxt c)) (posPart X Y (nxt a) (nxt b) (nxt c))))

/-- A test of all pairs of a list, in the order of the list. -/
def allPairs (g : ℕ → ℕ → Bool) : List ℕ → Bool
  | [] => true
  | b :: l => l.all (g b) && allPairs g l

/-- A test of all triples of a list, in the order of the list. -/
def allTriples (f : ℕ → ℕ → ℕ → Bool) : List ℕ → Bool
  | [] => true
  | a :: l => allPairs (f a) l && allTriples f l

theorem allPairs_spec {g : ℕ → ℕ → Bool} : ∀ {l : List ℕ}, l.Pairwise (· < ·) → allPairs g l = true →
    ∀ {b c : ℕ}, b ∈ l → c ∈ l → b < c → g b c = true
  | [], _, _, _, _, hb, _, _ => absurd hb List.not_mem_nil
  | x :: l, hl, h, b, c, hb, hc, hbc => by
    rw [List.pairwise_cons] at hl
    unfold allPairs at h
    rw [Bool.and_eq_true, List.all_eq_true] at h
    rcases List.mem_cons.1 hb with rfl | hb'
    · rcases List.mem_cons.1 hc with rfl | hc'
      · omega
      · exact h.1 c hc'
    · rcases List.mem_cons.1 hc with rfl | hc'
      · have := hl.1 b hb'
        omega
      · exact allPairs_spec hl.2 h.2 hb' hc' hbc

theorem allTriples_spec {f : ℕ → ℕ → ℕ → Bool} : ∀ {l : List ℕ}, l.Pairwise (· < ·) →
    allTriples f l = true → ∀ {a b c : ℕ}, a ∈ l → b ∈ l → c ∈ l → a < b → b < c → f a b c = true
  | [], _, _, _, _, _, ha, _, _, _, _ => absurd ha List.not_mem_nil
  | x :: l, hl, h, a, b, c, ha, hb, hc, hab, hbc => by
    rw [List.pairwise_cons] at hl
    unfold allTriples at h
    rw [Bool.and_eq_true] at h
    have hb' : b ∈ l := by
      rcases List.mem_cons.1 hb with rfl | hb'
      · rcases List.mem_cons.1 ha with rfl | ha'
        · omega
        · have := hl.1 a ha'
          omega
      · exact hb'
    have hc' : c ∈ l := by
      rcases List.mem_cons.1 hc with rfl | hc'
      · have := hl.1 b hb'
        omega
      · exact hc'
    rcases List.mem_cons.1 ha with rfl | ha'
    · exact allPairs_spec hl.2 h.1 hb' hc' hbc
    · exact allTriples_spec hl.2 h.2 ha' hb' hc' hab hbc

theorem allTriples_range {f : ℕ → ℕ → ℕ → Bool} {n : ℕ} (h : allTriples f (List.range n) = true)
    {a b c : ℕ} (hab : a < b) (hbc : b < c) (hc : c < n) : f a b c = true :=
  allTriples_spec List.pairwise_lt_range h (List.mem_range.2 (by omega)) (List.mem_range.2 (by omega))
    (List.mem_range.2 hc) hab hbc

theorem okTriple_spec {X Y : List ℕ} {a b c : ℕ} (h : okTriple X Y a b c = true) :
    posPart X Y a b c ≠ negPart X Y a b c ∧
    posPart X Y (nxt a) (nxt b) (nxt c) ≠ negPart X Y (nxt a) (nxt b) (nxt c) ∧
    (negPart X Y a b c < posPart X Y a b c ↔
      negPart X Y (nxt a) (nxt b) (nxt c) < posPart X Y (nxt a) (nxt b) (nxt c)) := by
  unfold okTriple at h
  rw [Bool.and_eq_true, Bool.and_eq_true] at h
  obtain ⟨h1, h2, h3⟩ := h
  refine ⟨?_, ?_, ?_⟩
  · intro e
    rw [e, Nat.beq_refl] at h1
    exact absurd h1 (by decide)
  · intro e
    rw [e, Nat.beq_refl] at h2
    exact absurd h2 (by decide)
  · have h4 := eq_of_beq h3
    rw [← Nat.blt_eq, ← Nat.blt_eq, h4]

/-! ### The family of eleven orbits -/

/-- Abscissas (labels `3a + i`). The points are `2 R^i v_a`, with the linear map `R (u, v) = (-v, u - v)` of
order three, moved by `(200, 200)`; the first point was moved by `(1, 0)`. -/
def exX : List ℕ :=
  [279, 216, 106, 210, 146, 244, 126, 162, 312, 182, 268, 150, 160, 252, 188, 214, 160, 226,
   182, 184, 234, 258, 254, 88, 266, 218, 116, 122, 226, 252, 224, 210, 166]

/-- Ordinates. -/
def exY : List ℕ :=
  [184, 294, 122, 254, 156, 190, 238, 88, 274, 132, 250, 218, 148, 212, 240, 240, 174, 186,
   216, 166, 218, 146, 312, 142, 182, 284, 134, 174, 148, 278, 190, 234, 176]

theorem ex_check : allTriples (okTriple exX exY) (List.range 33) = true := by
  decide +kernel

/-- The family. -/
noncomputable def exFamily (a : Fin 11) (i : ZMod 3) : Point := natPt exX exY (3 * a + i.val)

theorem ex_ok {a b c : ℕ} (hab : a < b) (hbc : b < c) (hc : c < 33) :
    okTriple exX exY a b c = true :=
  allTriples_range ex_check hab hbc hc

theorem ex_ne_zero {x y z : ℕ} (hx : x < 33) (hy : y < 33) (hz : z < 33) (hxy : x ≠ y) (hxz : x ≠ z)
    (hyz : y ≠ z) : orient (natPt exX exY x) (natPt exX exY y) (natPt exX exY z) ≠ 0 := by
  have hs := sort3_lt hxy hxz hyz
  have hb := sort3_bound hx hy hz
  have h := natPt_ne_zero (okTriple_spec (ex_ok hs.1 hs.2 hb.2)).1
  rw [orient_sort3 (natPt exX exY)] at h
  exact right_ne_zero_of_mul h

theorem ex_sign {x y z : ℕ} (hx : x < 33) (hy : y < 33) (hz : z < 33) (hxy : x ≠ y) (hxz : x ≠ z)
    (hyz : y ≠ z) :
    SignType.sign (orient (natPt exX exY (nxt x)) (natPt exX exY (nxt y)) (natPt exX exY (nxt z))) =
      SignType.sign (orient (natPt exX exY x) (natPt exX exY y) (natPt exX exY z)) := by
  have hs := sort3_lt hxy hxz hyz
  have hb := sort3_bound hx hy hz
  obtain ⟨h1, h2, h3⟩ := okTriple_spec (ex_ok hs.1 hs.2 hb.2)
  have h := natPt_sign_eq h1 h2 h3
  have e1 := orient_sort3 (fun l => natPt exX exY (nxt l)) x y z
  have e2 := orient_sort3 (natPt exX exY) x y z
  rw [e1, e2, sign_ite_mul, sign_ite_mul] at h
  have hne : ((if (sort3 x y z).2 then -1 else 1 : SignType)) ≠ 0 := by
    cases (sort3 x y z).2 <;> decide
  have hcancel : ∀ a b c : SignType, a ≠ 0 → a * b = a * c → b = c := by decide
  exact hcancel _ _ _ hne h

theorem label_inj {x y : Fin 11 × ZMod 3} (h : 3 * (x.1 : ℕ) + x.2.val = 3 * (y.1 : ℕ) + y.2.val) :
    x = y := by
  have hx := ZMod.val_lt x.2
  have hy := ZMod.val_lt y.2
  refine Prod.ext (Fin.ext (by omega)) (ZMod.val_injective 3 (by omega))

theorem nxt_label (a : ℕ) (i : ZMod 3) : nxt (3 * a + i.val) = 3 * a + (i + 1).val := by
  have hv : ∀ i : ZMod 3, i.val = 0 ∧ (i + 1).val = 1 ∨ i.val = 1 ∧ (i + 1).val = 2 ∨
      i.val = 2 ∧ (i + 1).val = 0 := by decide
  unfold nxt
  rcases hv i with ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> rw [h1, h2] <;> split_ifs <;> omega

theorem lab_lt (a : Fin 11) (i : ZMod 3) : 3 * (a : ℕ) + i.val < 33 := by
  have h1 := ZMod.val_lt i
  have h2 := a.2
  omega

theorem exFamily_genPos : GenPos exFamily := by
  intro x y z hxy hxz hyz
  exact ex_ne_zero (lab_lt _ _) (lab_lt _ _) (lab_lt _ _) (fun h => hxy (label_inj h))
    (fun h => hxz (label_inj h)) (fun h => hyz (label_inj h))

theorem orient_self (a b : Point) : orient a a b = 0 ∧ orient a b a = 0 ∧ orient b a a = 0 := by
  refine ⟨?_, ?_, ?_⟩ <;> unfold orient <;> ring

theorem exFamily_shiftInvariant : ShiftInvariant exFamily := by
  intro a b c i j k
  show SignType.sign (orient (natPt exX exY (3 * (a : ℕ) + (i + 1).val))
    (natPt exX exY (3 * (b : ℕ) + (j + 1).val)) (natPt exX exY (3 * (c : ℕ) + (k + 1).val))) =
    SignType.sign (orient (natPt exX exY (3 * (a : ℕ) + i.val)) (natPt exX exY (3 * (b : ℕ) + j.val))
    (natPt exX exY (3 * (c : ℕ) + k.val)))
  rw [← nxt_label, ← nxt_label, ← nxt_label]
  by_cases hxy : 3 * (a : ℕ) + i.val = 3 * (b : ℕ) + j.val
  · rw [hxy, (orient_self _ _).1, (orient_self _ _).1]
  by_cases hxz : 3 * (a : ℕ) + i.val = 3 * (c : ℕ) + k.val
  · rw [hxz, (orient_self _ _).2.1, (orient_self _ _).2.1]
  by_cases hyz : 3 * (b : ℕ) + j.val = 3 * (c : ℕ) + k.val
  · rw [hyz, (orient_self _ _).2.2, (orient_self _ _).2.2]
  exact ex_sign (lab_lt _ _) (lab_lt _ _) (lab_lt _ _) hxy hxz hyz

theorem exFamily_not_affine :
    ¬ ∃ α β γ δ e f : ℝ, ∀ a i, exFamily a (i + 1) = affineMap α β γ δ e f (exFamily a i) := by
  rintro ⟨α, β, γ, δ, e, f, h⟩
  -- second coordinates of the images of the three points of the orbit 1 and of the first point of the orbit 0
  have k0 : ((156 : ℕ) : ℝ) = γ * ((210 : ℕ) : ℝ) + δ * ((254 : ℕ) : ℝ) + f := congrFun (h 1 0) 1
  have k1 : ((190 : ℕ) : ℝ) = γ * ((146 : ℕ) : ℝ) + δ * ((156 : ℕ) : ℝ) + f := congrFun (h 1 1) 1
  have k2 : ((254 : ℕ) : ℝ) = γ * ((244 : ℕ) : ℝ) + δ * ((190 : ℕ) : ℝ) + f := congrFun (h 1 2) 1
  have k3 : ((294 : ℕ) : ℝ) = γ * ((279 : ℕ) : ℝ) + δ * ((184 : ℕ) : ℝ) + f := congrFun (h 0 0) 1
  push_cast at k0 k1 k2 k3
  linarith

/-- **The hypotheses are satisfiable and do not imply that the shift of the labelled family is an affine map.** -/
theorem example_family : ∃ p : Fin 11 → ZMod 3 → Point, GenPos p ∧ ShiftInvariant p ∧
    ¬ ∃ α β γ δ e f : ℝ, ∀ a i, p a (i + 1) = affineMap α β γ δ e f (p a i) :=
  ⟨exFamily, exFamily_genPos, exFamily_shiftInvariant, exFamily_not_affine⟩

/-! ### The invariance of the signs is needed -/

/-- Abscissas of nine points in general position with a phase of three positive triples. -/
def ctX : List ℕ := [9, 7, 6, 1, 2, 7, 3, 8, 2]

/-- Ordinates of the nine points. -/
def ctY : List ℕ := [6, 5, 3, 6, 8, 8, 2, 3, 7]

theorem ct_check : allTriples (fun a b c => !(Nat.beq (posPart ctX ctY a b c) (negPart ctX ctY a b c)))
    (List.range 9) = true := by
  decide +kernel

noncomputable def ctFamily (a : Fin 3) (i : ZMod 3) : Point := natPt ctX ctY (3 * a + i.val)

theorem ct_ne_zero {x y z : ℕ} (hx : x < 9) (hy : y < 9) (hz : z < 9) (hxy : x ≠ y) (hxz : x ≠ z)
    (hyz : y ≠ z) : orient (natPt ctX ctY x) (natPt ctX ctY y) (natPt ctX ctY z) ≠ 0 := by
  have hs := sort3_lt hxy hxz hyz
  have hb := sort3_bound hx hy hz
  have hck := allTriples_range ct_check hs.1 hs.2 hb.2
  have h : posPart ctX ctY (sort3 x y z).1.1 (sort3 x y z).1.2.1 (sort3 x y z).1.2.2 ≠
      negPart ctX ctY (sort3 x y z).1.1 (sort3 x y z).1.2.1 (sort3 x y z).1.2.2 := by
    intro e
    rw [e, Nat.beq_refl] at hck
    exact absurd hck (by decide)
  have h' := natPt_ne_zero h
  rw [orient_sort3 (natPt ctX ctY)] at h'
  exact right_ne_zero_of_mul h'

theorem ctFamily_genPos : GenPos ctFamily := by
  intro x y z hxy hxz hyz
  have lt9 : ∀ u : Fin 3 × ZMod 3, 3 * (u.1 : ℕ) + u.2.val < 9 := fun u => by
    have h1 := ZMod.val_lt u.2
    have h2 := u.1.2
    omega
  have inj : ∀ u v : Fin 3 × ZMod 3, 3 * (u.1 : ℕ) + u.2.val = 3 * (v.1 : ℕ) + v.2.val → u = v := by
    intro u v h
    have hu := ZMod.val_lt u.2
    have hv := ZMod.val_lt v.2
    exact Prod.ext (Fin.ext (by omega)) (ZMod.val_injective 3 (by omega))
  exact ct_ne_zero (lt9 x) (lt9 y) (lt9 z) (fun h => hxy (inj _ _ h)) (fun h => hxz (inj _ _ h))
    (fun h => hyz (inj _ _ h))

/-- **Without invariance of the signs the conclusion fails.** -/
theorem needs_symmetry : ∃ p : Fin 3 → ZMod 3 → Point, GenPos p ∧
    ∀ j, 0 < orient (p 0 0) (p 1 j) (p 2 (0 - j)) := by
  refine ⟨ctFamily, ctFamily_genPos, fun j => ?_⟩
  have key : ∀ j : ZMod 3, negPart ctX ctY (3 * ((0 : Fin 3) : ℕ) + (0 : ZMod 3).val)
      (3 * ((1 : Fin 3) : ℕ) + j.val) (3 * ((2 : Fin 3) : ℕ) + (0 - j).val) <
      posPart ctX ctY (3 * ((0 : Fin 3) : ℕ) + (0 : ZMod 3).val)
      (3 * ((1 : Fin 3) : ℕ) + j.val) (3 * ((2 : Fin 3) : ℕ) + (0 - j).val) := by decide
  show 0 < orient (natPt ctX ctY _) (natPt ctX ctY _) (natPt ctX ctY _)
  rw [orient_natPt, sub_pos]
  exact_mod_cast key j

end OrbitNAE
