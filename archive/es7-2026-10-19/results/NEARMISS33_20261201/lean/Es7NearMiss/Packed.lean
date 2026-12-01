import Es7NearMiss.Check

/-!
# Packed arithmetic: the numbers of `Check.lean` as relations on the list of points

`leftMask_eq`: the packed evaluation of one pair of points gives the mask of the points to the left.
This file uses the core library of Lean only.
-/

namespace NearMiss

variable {α β : Type}

theorem pkMap_nil (w : Nat) (f : α → Nat) : pkMap w f [] = 0 := rfl

theorem pkMap_cons (w : Nat) (f : α → Nat) (a : α) (l : List α) :
    pkMap w f (a :: l) = f a + w * pkMap w f l := rfl

theorem pkMap_add (w : Nat) (f g : α → Nat) :
    ∀ l : List α, pkMap w f l + pkMap w g l = pkMap w (fun a => f a + g a) l
  | [] => rfl
  | a :: l => by
    rw [pkMap_cons, pkMap_cons, pkMap_cons, ← pkMap_add w f g l, Nat.mul_add]; omega

theorem pkMap_mul (w c : Nat) (f : α → Nat) :
    ∀ l : List α, pkMap w f l * c = pkMap w (fun a => f a * c) l
  | [] => by simp [pkMap_nil]
  | a :: l => by
    rw [pkMap_cons, pkMap_cons, ← pkMap_mul w c f l, Nat.add_mul, Nat.mul_assoc]

theorem pkMap_congr (w : Nat) {f g : α → Nat} :
    ∀ {l : List α}, (∀ a ∈ l, f a = g a) → pkMap w f l = pkMap w g l
  | [], _ => rfl
  | a :: l, h => by
    rw [pkMap_cons, pkMap_cons, h a (by simp), pkMap_congr w fun x hx => h x (by simp [hx])]

theorem pkMap_map (w : Nat) (f : β → Nat) (g : α → β) :
    ∀ l : List α, pkMap w f (l.map g) = pkMap w (fun a => f (g a)) l
  | [] => rfl
  | a :: l => by rw [List.map_cons, pkMap_cons, pkMap_cons, pkMap_map w f g l]

/-- A function that is zero on the second part. -/
theorem pkMap_prefix (w : Nat) {f : α → Nat} {k : List α} (h : ∀ a ∈ k, f a = 0) :
    ∀ l : List α, pkMap w f (l ++ k) = pkMap w f l
  | [] => by
    induction k with
    | nil => rfl
    | cons a k ih =>
      rw [List.nil_append] at ih ⊢
      rw [pkMap_cons, h a (by simp), ih fun x hx => h x (by simp [hx]), pkMap_nil]
      rfl
  | a :: l => by rw [List.cons_append, pkMap_cons, pkMap_cons, pkMap_prefix w h l]

theorem pkMap_lt {w : Nat} {f : α → Nat} :
    ∀ {l : List α}, (∀ a ∈ l, f a < w) → pkMap w f l < w ^ l.length
  | [], _ => by simp [pkMap_nil]
  | a :: l, h => by
    have h1 := h a (by simp)
    have h2 : pkMap w f l + 1 ≤ w ^ l.length := pkMap_lt fun x hx => h x (by simp [hx])
    rw [pkMap_cons, List.length_cons, Nat.pow_succ, Nat.mul_comm _ w]
    have h3 := Nat.mul_le_mul_left w h2
    rw [Nat.mul_add] at h3
    omega

theorem pkMap_eq_zero {w : Nat} (hw : 0 < w) {f : α → Nat} :
    ∀ {l : List α}, pkMap w f l = 0 → ∀ a ∈ l, f a = 0
  | [], _, a, ha => by simp at ha
  | b :: l, h, a, ha => by
    rw [pkMap_cons] at h
    have h1 : f b = 0 := by omega
    have h2 : w * pkMap w f l = 0 := by omega
    rcases List.mem_cons.mp ha with rfl | ha
    · exact h1
    · exact pkMap_eq_zero hw ((Nat.mul_eq_zero.mp h2).resolve_left (by omega)) a ha

theorem pkMap_inj {w : Nat} {f g : α → Nat} :
    ∀ {l : List α}, (∀ a ∈ l, f a < w) → (∀ a ∈ l, g a < w) → pkMap w f l = pkMap w g l →
      ∀ a ∈ l, f a = g a
  | [], _, _, _, a, ha => by simp at ha
  | b :: l, hf, hg, h, a, ha => by
    rw [pkMap_cons, pkMap_cons] at h
    have h1 := hf b (by simp)
    have h2 := hg b (by simp)
    have hmod := congrArg (· % w) h
    simp only [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt h1, Nat.mod_eq_of_lt h2] at hmod
    rcases List.mem_cons.mp ha with rfl | ha
    · exact hmod
    · have h3 : w * pkMap w f l = w * pkMap w g l := by omega
      exact pkMap_inj (fun x hx => hf x (by simp [hx])) (fun x hx => hg x (by simp [hx]))
        (Nat.eq_of_mul_eq_mul_left (by omega) h3) a ha

theorem land_split {k a b : Nat} (A B : Nat) (ha : a < 2 ^ k) (hb : b < 2 ^ k) :
    (a + 2 ^ k * A) &&& (b + 2 ^ k * B) = (a &&& b) + 2 ^ k * (A &&& B) := by
  apply Nat.eq_of_testBit_eq
  intro i
  have hab : a &&& b < 2 ^ k := Nat.lt_of_le_of_lt Nat.and_le_left ha
  rw [Nat.testBit_and, Nat.add_comm a, Nat.add_comm b, Nat.add_comm (a &&& b),
    Nat.testBit_two_pow_mul_add _ ha, Nat.testBit_two_pow_mul_add _ hb,
    Nat.testBit_two_pow_mul_add _ hab]
  split <;> simp [Nat.testBit_and]

theorem lor_split {k a b : Nat} (A B : Nat) (ha : a < 2 ^ k) (hb : b < 2 ^ k) :
    (a + 2 ^ k * A) ||| (b + 2 ^ k * B) = (a ||| b) + 2 ^ k * (A ||| B) := by
  apply Nat.eq_of_testBit_eq
  intro i
  have hab : a ||| b < 2 ^ k := Nat.or_lt_two_pow ha hb
  rw [Nat.testBit_or, Nat.add_comm a, Nat.add_comm b, Nat.add_comm (a ||| b),
    Nat.testBit_two_pow_mul_add _ ha, Nat.testBit_two_pow_mul_add _ hb,
    Nat.testBit_two_pow_mul_add _ hab]
  split <;> simp [Nat.testBit_or]

theorem pkMap_land (k : Nat) {f g : α → Nat} :
    ∀ {l : List α}, (∀ a ∈ l, f a < 2 ^ k) → (∀ a ∈ l, g a < 2 ^ k) →
      pkMap (2 ^ k) f l &&& pkMap (2 ^ k) g l = pkMap (2 ^ k) (fun a => f a &&& g a) l
  | [], _, _ => by simp [pkMap_nil]
  | a :: l, hf, hg => by
    rw [pkMap_cons, pkMap_cons, pkMap_cons, land_split _ _ (hf a (by simp)) (hg a (by simp)),
      pkMap_land k (fun x hx => hf x (by simp [hx])) (fun x hx => hg x (by simp [hx]))]

theorem pkMap_lor (k : Nat) {f g : α → Nat} :
    ∀ {l : List α}, (∀ a ∈ l, f a < 2 ^ k) → (∀ a ∈ l, g a < 2 ^ k) →
      pkMap (2 ^ k) f l ||| pkMap (2 ^ k) g l = pkMap (2 ^ k) (fun a => f a ||| g a) l
  | [], _, _ => by simp [pkMap_nil]
  | a :: l, hf, hg => by
    rw [pkMap_cons, pkMap_cons, pkMap_cons, lor_split _ _ (hf a (by simp)) (hg a (by simp)),
      pkMap_lor k (fun x hx => hf x (by simp [hx])) (fun x hx => hg x (by simp [hx]))]

/-! ## Masks -/

theorem cond_lt (b : Bool) : cond b 1 0 < 2 ^ 1 := by cases b <;> decide

theorem maskOf_lt (f : NP → Bool) (l : List NP) : maskOf f l < 2 ^ l.length :=
  pkMap_lt fun a _ => cond_lt (f a)

theorem maskOf_congr {f g : NP → Bool} {l : List NP} (h : ∀ a ∈ l, f a = g a) :
    maskOf f l = maskOf g l :=
  pkMap_congr 2 fun a ha => by rw [h a ha]

theorem maskOf_land (f g : NP → Bool) (l : List NP) :
    maskOf f l &&& maskOf g l = maskOf (fun a => f a && g a) l := by
  have h := pkMap_land 1 (f := fun a => cond (f a) 1 0) (g := fun a => cond (g a) 1 0) (l := l)
    (fun a _ => cond_lt (f a)) (fun a _ => cond_lt (g a))
  rw [Nat.pow_one] at h
  unfold maskOf
  rw [h]
  exact pkMap_congr 2 fun a _ => by dsimp only; cases f a <;> cases g a <;> rfl

theorem maskOf_lor (f g : NP → Bool) (l : List NP) :
    maskOf f l ||| maskOf g l = maskOf (fun a => f a || g a) l := by
  have h := pkMap_lor 1 (f := fun a => cond (f a) 1 0) (g := fun a => cond (g a) 1 0) (l := l)
    (fun a _ => cond_lt (f a)) (fun a _ => cond_lt (g a))
  rw [Nat.pow_one] at h
  unfold maskOf
  rw [h]
  exact pkMap_congr 2 fun a _ => by dsimp only; cases f a <;> cases g a <;> rfl

theorem maskOf_eq_zero {f : NP → Bool} {l : List NP} (h : maskOf f l = 0) :
    ∀ a ∈ l, f a = false := by
  intro a ha
  have h1 := pkMap_eq_zero (by decide) h a ha
  revert h1
  cases f a <;> simp

theorem maskOf_false {f : NP → Bool} {l : List NP} (h : ∀ a ∈ l, f a = false) :
    maskOf f l = 0 := by
  have h1 : maskOf f ([] ++ l) = maskOf f [] :=
    pkMap_prefix 2 (fun a ha => by rw [h a ha]; rfl) []
  simpa [maskOf, pkMap_nil] using h1

theorem maskOf_inj {f g : NP → Bool} {l : List NP} (h : maskOf f l = maskOf g l) :
    ∀ a ∈ l, f a = g a := by
  intro a ha
  have h1 := pkMap_inj (fun x _ => cond_lt (f x)) (fun x _ => cond_lt (g x)) h a ha
  revert h1
  cases f a <;> cases g a <;> simp

/-- A predicate that is false on the second part. -/
theorem maskOf_prefix {f : NP → Bool} {l k : List NP} (h : ∀ a ∈ k, f a = false) :
    maskOf f (l ++ k) = maskOf f l :=
  pkMap_prefix 2 (fun a ha => by rw [h a ha]; rfl) l

/-! ## The flags -/

theorem pkMap_mod (N : Nat) (f : α → Nat) :
    ∀ l : List α, pkMap (2 * (N + 1)) (fun a => f a * (N + 1)) l % N = pkMap 2 f l % N
  | [] => rfl
  | a :: l => by
    have ih := pkMap_mod N f l
    rw [pkMap_cons, pkMap_cons]
    generalize pkMap (2 * (N + 1)) (fun a => f a * (N + 1)) l = X at ih ⊢
    generalize pkMap 2 f l = Y at ih ⊢
    have e : f a * (N + 1) + 2 * (N + 1) * X = (f a + 2 * X) + N * (f a + 2 * X) := by
      rw [Nat.mul_add, Nat.mul_add, Nat.add_mul, Nat.mul_add N, Nat.mul_comm N (f a),
        Nat.mul_comm 2 N, Nat.mul_assoc N 2 X]
      omega
    rw [e, Nat.add_mul_mod_self_left, Nat.add_mod, Nat.mul_mod, ih, ← Nat.mul_mod, ← Nat.add_mod]

theorem land_two_pow (v m : Nat) : v &&& 2 ^ m = cond (v.testBit m) 1 0 * 2 ^ m := by
  apply Nat.eq_of_testBit_eq
  intro i
  rw [Nat.testBit_and, Nat.testBit_two_pow]
  by_cases h : m = i
  · subst h
    cases v.testBit m <;> simp
  · cases v.testBit m <;> simp [h]

theorem flags_eq {m : Nat} {l : List α} {f : α → Nat} (hlen : l.length + 1 < m)
    (hf : ∀ a ∈ l, f a < 2 ^ (m + 1)) :
    flags (pkMap (2 ^ (m + 1)) (fun _ => 2 ^ m) l) (2 ^ m - 1) (pkMap (2 ^ (m + 1)) f l) =
      pkMap 2 (fun a => cond ((f a).testBit m) 1 0) l := by
  change (pkMap (2 ^ (m + 1)) f l &&& pkMap (2 ^ (m + 1)) (fun _ => 2 ^ m) l) % (2 ^ m - 1) = _
  have hpow : 2 ^ m < 2 ^ (m + 1) := Nat.pow_lt_pow_right (by decide) (by omega)
  rw [pkMap_land (m + 1) hf fun _ _ => hpow]
  rw [pkMap_congr (2 ^ (m + 1)) (fun a _ => land_two_pow (f a) m)]
  have hpos := Nat.two_pow_pos m
  obtain ⟨N, hN⟩ : ∃ N, 2 ^ m = N + 1 := ⟨2 ^ m - 1, by omega⟩
  have hw : 2 ^ (m + 1) = 2 * (N + 1) := by rw [Nat.pow_succ, hN, Nat.mul_comm]
  have hmod := pkMap_mod N (fun a => cond ((f a).testBit m) 1 0) l
  have hlt : pkMap 2 (fun a => cond ((f a).testBit m) 1 0) l < N := by
    have h1 : pkMap 2 (fun a => cond ((f a).testBit m) 1 0) l < 2 ^ l.length :=
      pkMap_lt fun a _ => cond_lt ((f a).testBit m)
    have h2 : 2 ^ l.length * 2 ^ 2 ≤ 2 ^ m := by
      rw [← Nat.pow_add]; exact Nat.pow_le_pow_right (by decide) (by omega)
    have h3 := Nat.two_pow_pos l.length
    omega
  rw [hw, hN, Nat.add_sub_cancel]
  rw [Nat.mod_eq_of_lt hlt] at hmod
  exact hmod

/-- The top bit of a field. -/
theorem testBit_top {m v : Nat} (hv : v < 2 ^ (m + 1)) : v.testBit m = decide (2 ^ m ≤ v) := by
  rw [Nat.testBit_eq_decide_div_mod_eq]
  have hpos := Nat.two_pow_pos m
  rw [Nat.pow_succ] at hv
  by_cases h : 2 ^ m ≤ v
  · have h3 : v / 2 ^ m = 1 := Nat.div_eq_of_lt_le (by omega) (by omega)
    simp [h3, h]
  · have h3 : v / 2 ^ m = 0 := Nat.div_eq_of_lt (by omega)
    simp [h3, h]

/-! ## Orientation masks -/

/-- `opos a b c` is `true` iff the orientation determinant of `a, b, c` is positive. -/
def opos (a b c : NP) : Bool :=
  Nat.blt (a.2 * b.1 + b.2 * c.1 + c.2 * a.1) (a.1 * b.2 + b.1 * c.2 + c.1 * a.2)

theorem leftMask_eq {m M : Nat} {L : List NP} (hlen : L.length + 1 < m) (hM : 3 * (M * M) < 2 ^ m)
    (hL : ∀ x ∈ L, x.1 ≤ M ∧ x.2 ≤ M) {b c : NP} (hb : b.1 ≤ M ∧ b.2 ≤ M)
    (hc : c.1 ≤ M ∧ c.2 ≤ M) :
    leftMask (pkMap (2 ^ (m + 1)) (fun _ => 1) L) (pkMap (2 ^ (m + 1)) (fun _ => 2 ^ m) L)
      (2 ^ m - 1) (pkMap (2 ^ (m + 1)) (fun _ => 2 ^ m - 1) L) (pkMap (2 ^ (m + 1)) Prod.fst L)
      (pkMap (2 ^ (m + 1)) Prod.snd L) c b = maskOf (fun x => opos b c x) L := by
  have hpos := Nat.two_pow_pos m
  have hw2 : 2 ^ (m + 1) = 2 * 2 ^ m := by rw [Nat.pow_succ, Nat.mul_comm]
  have hP : ∀ x ∈ L, x.2 * c.1 + x.1 * b.2 + (1 * (b.1 * c.2) + (2 ^ m - 1)) ≤
      3 * (M * M) + (2 ^ m - 1) := by
    intro x hx
    have h1 := Nat.mul_le_mul (hL x hx).2 hc.1
    have h2 := Nat.mul_le_mul (hL x hx).1 hb.2
    have h3 := Nat.mul_le_mul hb.1 hc.2
    omega
  have hN : ∀ x ∈ L, x.1 * c.2 + x.2 * b.1 + 1 * (b.2 * c.1) ≤ 3 * (M * M) := by
    intro x hx
    have h1 := Nat.mul_le_mul (hL x hx).1 hc.2
    have h2 := Nat.mul_le_mul (hL x hx).2 hb.1
    have h3 := Nat.mul_le_mul hb.2 hc.1
    omega
  have hplus : pkMap (2 ^ (m + 1)) Prod.snd L * c.1 + pkMap (2 ^ (m + 1)) Prod.fst L * b.2 +
      (b.1 * c.2 * pkMap (2 ^ (m + 1)) (fun _ => 1) L +
        pkMap (2 ^ (m + 1)) (fun _ => 2 ^ m - 1) L) =
      pkMap (2 ^ (m + 1))
        (fun x : NP => x.2 * c.1 + x.1 * b.2 + (1 * (b.1 * c.2) + (2 ^ m - 1))) L := by
    rw [Nat.mul_comm (b.1 * c.2), pkMap_mul, pkMap_mul, pkMap_mul, pkMap_add, pkMap_add, pkMap_add]
  have hminus : pkMap (2 ^ (m + 1)) Prod.fst L * c.2 + pkMap (2 ^ (m + 1)) Prod.snd L * b.1 +
      b.2 * c.1 * pkMap (2 ^ (m + 1)) (fun _ => 1) L =
      pkMap (2 ^ (m + 1)) (fun x : NP => x.1 * c.2 + x.2 * b.1 + 1 * (b.2 * c.1)) L := by
    rw [Nat.mul_comm (b.2 * c.1), pkMap_mul, pkMap_mul, pkMap_mul, pkMap_add, pkMap_add]
  have hdiff : pkMap (2 ^ (m + 1))
        (fun x : NP => x.2 * c.1 + x.1 * b.2 + (1 * (b.1 * c.2) + (2 ^ m - 1))) L -
      pkMap (2 ^ (m + 1)) (fun x : NP => x.1 * c.2 + x.2 * b.1 + 1 * (b.2 * c.1)) L =
      pkMap (2 ^ (m + 1)) (fun x : NP => x.2 * c.1 + x.1 * b.2 + (1 * (b.1 * c.2) + (2 ^ m - 1)) -
        (x.1 * c.2 + x.2 * b.1 + 1 * (b.2 * c.1))) L := by
    apply Nat.sub_eq_of_eq_add
    rw [pkMap_add]
    apply pkMap_congr
    intro x hx
    have := hN x hx
    omega
  change flags _ _ (pkMap (2 ^ (m + 1)) Prod.snd L * c.1 + pkMap (2 ^ (m + 1)) Prod.fst L * b.2 +
      (b.1 * c.2 * pkMap (2 ^ (m + 1)) (fun _ => 1) L +
        pkMap (2 ^ (m + 1)) (fun _ => 2 ^ m - 1) L) -
      (pkMap (2 ^ (m + 1)) Prod.fst L * c.2 + pkMap (2 ^ (m + 1)) Prod.snd L * b.1 +
      b.2 * c.1 * pkMap (2 ^ (m + 1)) (fun _ => 1) L)) = _
  rw [hplus, hminus, hdiff, flags_eq hlen]
  · unfold maskOf
    apply pkMap_congr
    intro x hx
    have h1 := hP x hx
    have h2 := hN x hx
    rw [testBit_top (by omega)]
    have hiff : (2 ^ m ≤ x.2 * c.1 + x.1 * b.2 + (1 * (b.1 * c.2) + (2 ^ m - 1)) -
        (x.1 * c.2 + x.2 * b.1 + 1 * (b.2 * c.1))) ↔ opos b c x = true := by
      unfold opos
      rw [Nat.blt_eq]
      have e1 : c.2 * x.1 = x.1 * c.2 := Nat.mul_comm _ _
      have e2 : c.1 * x.2 = x.2 * c.1 := Nat.mul_comm _ _
      rw [e1, e2]
      omega
    dsimp only
    by_cases h : opos b c x = true
    · rw [decide_eq_true (hiff.mpr h), h]
    · rw [decide_eq_false (fun hh => h (hiff.mp hh))]
      rw [Bool.not_eq_true] at h
      rw [h]
  · intro x hx
    have h1 := hP x hx
    omega

end NearMiss
