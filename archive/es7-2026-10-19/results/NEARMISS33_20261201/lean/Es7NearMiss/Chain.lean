import Es7NearMiss.Packed

/-!
# From the packed programme to sets in convex position (combinatorial part)

`runs_sound`: if `runs` succeeds on the whole list, then every seven-point subset of the list that
satisfies the four-point sign condition contains all vertices of one of the listed polygons.
This file uses the core library of Lean only. The definitions of `oz` and of the four-point condition
are those of the public record `LEANLB7_20261126` of the same repository.
-/

namespace NearMiss

/-! ## Integer orientation -/

/-- The orientation determinant of three lattice points, over the integers. -/
def oz (a b c : NP) : Int :=
  ((b.1 : Int) - a.1) * ((c.2 : Int) - a.2) - ((b.2 : Int) - a.2) * ((c.1 : Int) - a.1)

theorem oz_eq (a b c : NP) :
    oz a b c = ((a.1 * b.2 + b.1 * c.2 + c.1 * a.2 : Nat) : Int) -
      ((a.2 * b.1 + b.2 * c.1 + c.2 * a.1 : Nat) : Int) := by
  unfold oz
  simp only [Int.natCast_add, Int.natCast_mul]
  grind

theorem opos_iff (a b c : NP) : opos a b c = true ↔ 0 < oz a b c := by
  rw [oz_eq]; unfold opos; rw [Nat.blt_eq]; omega

theorem oz_swap12 (a b c : NP) : oz b a c = -oz a b c := by unfold oz; grind
theorem oz_swap23 (a b c : NP) : oz a c b = -oz a b c := by unfold oz; grind
theorem oz_cycle (a b c : NP) : oz b c a = oz a b c := by unfold oz; grind
theorem oz_self12 (a c : NP) : oz a a c = 0 := by unfold oz; grind
theorem oz_self23 (a b : NP) : oz a b b = 0 := by unfold oz; grind

theorem opos_cycle (a b c : NP) : opos b c a = opos a b c := by
  rw [Bool.eq_iff_iff, opos_iff, opos_iff, oz_cycle]

theorem opos_irrefl (p a : NP) : opos p a a = false := by
  rw [← Bool.not_eq_true, opos_iff, oz_self23]; omega

theorem ne_of_opos {p a b : NP} (h : opos p a b = true) : p ≠ a ∧ p ≠ b ∧ a ≠ b := by
  rw [opos_iff] at h
  refine ⟨?_, ?_, ?_⟩
  · rintro rfl; rw [oz_self12] at h; omega
  · rintro rfl; rw [oz_swap23, oz_self12] at h; omega
  · rintro rfl; rw [oz_self23] at h; omega

theorem eqp_iff (a b : NP) : eqp a b = true ↔ a = b := by
  unfold eqp
  rw [Bool.and_eq_true, Nat.beq_eq, Nat.beq_eq, Prod.ext_iff]

theorem eqp_false (a b : NP) : eqp a b = false ↔ a ≠ b := by
  rw [← Bool.not_eq_true, eqp_iff]

theorem above_iff (p q : NP) : above p q = true ↔ p.2 < q.2 ∨ (p.2 = q.2 ∧ p.1 < q.1) := by
  unfold above
  rw [Bool.or_eq_true, Bool.and_eq_true, Nat.blt_eq, Nat.blt_eq, Nat.beq_eq]

theorem above_irrefl (p : NP) : above p p = false := by
  rw [← Bool.not_eq_true, above_iff]; omega

theorem above_trans {p q r : NP} (h : above p q = true) (h' : above q r = true) :
    above p r = true := by
  rw [above_iff] at *; omega

theorem above_total {p q : NP} (h : p ≠ q) : above p q = true ∨ above q p = true := by
  rw [above_iff, above_iff]
  rw [ne_eq, Prod.ext_iff] at h
  omega

/-- The counterclockwise order around `p` is transitive on the points above `p`. -/
theorem opos_trans {p a b c : NP} (ha : above p a = true) (hb : above p b = true)
    (hc : above p c = true) (hab : opos p a b = true) (hbc : opos p b c = true) :
    opos p a c = true := by
  rw [above_iff] at ha hb hc
  rw [opos_iff] at *
  unfold oz at *
  have hay : (0 : Int) ≤ (a.2 : Int) - p.2 := by omega
  have hby : (0 : Int) ≤ (b.2 : Int) - p.2 := by omega
  have hcy : (0 : Int) ≤ (c.2 : Int) - p.2 := by omega
  have hbx : (b.2 : Int) - p.2 = 0 → (0 : Int) < (b.1 : Int) - p.1 := by omega
  have hcx : (c.2 : Int) - p.2 = 0 → (0 : Int) < (c.1 : Int) - p.1 := by omega
  generalize (a.1 : Int) - p.1 = a1 at *
  generalize (a.2 : Int) - p.2 = a2 at *
  generalize (b.1 : Int) - p.1 = b1 at *
  generalize (b.2 : Int) - p.2 = b2 at *
  generalize (c.1 : Int) - p.1 = c1 at *
  generalize (c.2 : Int) - p.2 = c2 at *
  have key : (a1 * c2 - a2 * c1) * b2 = (a1 * b2 - a2 * b1) * c2 + (b1 * c2 - b2 * c1) * a2 := by
    grind
  by_cases hb0 : b2 = 0
  · exfalso
    have h1 := Int.mul_nonneg hay (Int.le_of_lt (hbx hb0))
    rw [hb0, Int.mul_zero] at hab
    omega
  · have hbpos : 0 < b2 := by omega
    have hrhs : 0 < (a1 * b2 - a2 * b1) * c2 + (b1 * c2 - b2 * c1) * a2 := by
      by_cases hc0 : c2 = 0
      · have h1 := Int.mul_pos hbpos (hcx hc0)
        rw [hc0, Int.mul_zero] at hbc
        omega
      · have h1 := Int.mul_pos hab (show 0 < c2 by omega)
        have h2 := Int.mul_nonneg (Int.le_of_lt hbc) hay
        omega
    rw [← key] at hrhs
    exact Int.pos_of_mul_pos_left hrhs hbpos

/-- The four-point condition: a point `b` that lies counterclockwise between `a` and `c` around `p`
(with `a, c` counterclockwise around `p`) is not inside the triangle `p a c`, i.e. `a, b, c` turn
left. It holds for every set in convex position (`Geometry.lean`). -/
def ConvexSigns (U : List NP) : Prop :=
  ∀ p ∈ U, ∀ a ∈ U, ∀ b ∈ U, ∀ c ∈ U,
    opos p a b = true → opos p a c = true → opos p b c = true → opos a b c = true

theorem exists_bottom : ∀ U : List NP, U ≠ [] →
    ∃ p ∈ U, ∀ q ∈ U, q ≠ p → above p q = true
  | [], h => absurd rfl h
  | [a], _ => ⟨a, by simp, fun q hq hne => absurd (by simpa using hq) hne⟩
  | a :: b :: l, _ => by
    obtain ⟨p, hp, hbot⟩ := exists_bottom (b :: l) (by simp)
    by_cases hap : a = p
    · subst hap
      refine ⟨a, by simp, fun q hq hne => ?_⟩
      rcases List.mem_cons.mp hq with rfl | hq
      · exact absurd rfl hne
      · exact hbot q hq hne
    · rcases above_total hap with h | h
      · refine ⟨a, by simp, fun q hq hne => ?_⟩
        rcases List.mem_cons.mp hq with rfl | hq
        · exact absurd rfl hne
        · by_cases hqp : q = p
          · rw [hqp]; exact h
          · exact above_trans h (hbot q hq hqp)
      · refine ⟨p, List.mem_cons_of_mem _ hp, fun q hq hne => ?_⟩
        rcases List.mem_cons.mp hq with rfl | hq
        · exact h
        · exact hbot q hq hne

/-- The last point in the counterclockwise order around `p`. -/
theorem exists_last {p : NP} : ∀ F : List NP, F ≠ [] → (∀ x ∈ F, above p x = true) →
    (∀ x ∈ F, ∀ y ∈ F, x ≠ y → opos p x y = true ∨ opos p y x = true) →
    ∃ c ∈ F, ∀ x ∈ F, x ≠ c → opos p x c = true
  | [], h, _, _ => absurd rfl h
  | [a], _, _, _ => ⟨a, by simp, fun q hq hne => absurd (by simpa using hq) hne⟩
  | a :: b :: l, _, habove, hcomp => by
    obtain ⟨c, hc, hmax⟩ := exists_last (b :: l) (by simp)
      (fun x hx => habove x (List.mem_cons_of_mem _ hx))
      (fun x hx y hy => hcomp x (List.mem_cons_of_mem _ hx) y (List.mem_cons_of_mem _ hy))
    by_cases hac : a = c
    · subst hac
      refine ⟨a, by simp, fun q hq hne => ?_⟩
      rcases List.mem_cons.mp hq with rfl | hq
      · exact absurd rfl hne
      · exact hmax q hq hne
    · rcases hcomp a (by simp) c (List.mem_cons_of_mem _ hc) hac with h | h
      · refine ⟨c, List.mem_cons_of_mem _ hc, fun q hq hne => ?_⟩
        rcases List.mem_cons.mp hq with rfl | hq
        · exact h
        · exact hmax q hq hne
      · refine ⟨a, by simp, fun q hq hne => ?_⟩
        rcases List.mem_cons.mp hq with rfl | hq
        · exact absurd rfl hne
        · by_cases hqc : q = c
          · rw [hqc]; exact h
          · exact opos_trans (habove q (List.mem_cons_of_mem _ hq))
              (habove c (List.mem_cons_of_mem _ hc)) (habove a (by simp)) (hmax q hq hqc) h

/-! ## Levels -/

/-- One step of the programme on relations. -/
def next (L : List NP) (S2 S : NP → NP → Bool) : NP → NP → Bool :=
  fun c b => S2 c b && L.any fun x => S b x && opos b c x

/-- Level `k + 2`. -/
def lev (L : List NP) (S2 : NP → NP → Bool) : Nat → NP → NP → Bool
  | 0 => S2
  | k + 1 => next L S2 (lev L S2 k)

/-- Level 2 for the anchor `p` and the allowed points `f`. -/
def lev2 (p : NP) (f : NP → Bool) : NP → NP → Bool := fun c b => opos c p b && (f c && f b)

theorem lev_false {L : List NP} {S2 : NP → NP → Bool} {c : NP} (h : ∀ b ∈ L, S2 c b = false) :
    ∀ k, ∀ b ∈ L, lev L S2 k c b = false
  | 0, b, hb => h b hb
  | k + 1, b, hb => by unfold lev next; rw [h b hb]; rfl

/-- **The chain lemma.** -/
theorem chain {L : List NP} {p : NP} {f : NP → Bool} (hf : ∀ x ∈ L, f x = true → above p x = true) :
    ∀ (k : Nat) (F : List NP), F.Nodup → (∀ x ∈ F, x ∈ L) → (∀ x ∈ F, f x = true) →
      (∀ x ∈ F, ∀ y ∈ F, x ≠ y → opos p x y = true ∨ opos p y x = true) →
      (∀ a ∈ F, ∀ b ∈ F, ∀ c ∈ F,
        opos p a b = true → opos p a c = true → opos p b c = true → opos a b c = true) →
      F.length = k + 2 →
      ∃ c ∈ F, ∃ b ∈ F, b ≠ c ∧ (∀ x ∈ F, x ≠ c → opos p x c = true) ∧
        (∀ x ∈ F, x ≠ c → x ≠ b → opos p x b = true) ∧ lev L (lev2 p f) k c b = true
  | 0, F, hnd, hFL, hFf, hcomp, _, hcard => by
    have hne : F ≠ [] := by rintro rfl; simp at hcard
    obtain ⟨c, hc, hmax⟩ := exists_last F hne (fun x hx => hf x (hFL x hx) (hFf x hx)) hcomp
    have hcard' : (F.erase c).length = 1 := by rw [List.length_erase_of_mem hc]; omega
    obtain ⟨b, hb⟩ := List.length_eq_one_iff.mp hcard'
    have hbF : b ∈ F.erase c := by rw [hb]; simp
    rw [hnd.mem_erase_iff] at hbF
    refine ⟨c, hc, b, hbF.2, hbF.1, hmax, ?_, ?_⟩
    · intro x hx hxc hxb
      exfalso
      have : x ∈ F.erase c := hnd.mem_erase_iff.mpr ⟨hxc, hx⟩
      rw [hb, List.mem_singleton] at this
      exact hxb this
    · have h3 : opos c p b = true := by rw [← opos_cycle c p b]; exact hmax b hbF.2 hbF.1
      unfold lev lev2
      rw [hFf c hc, hFf b hbF.2, h3]
      rfl
  | k + 1, F, hnd, hFL, hFf, hcomp, hconv, hcard => by
    have hne : F ≠ [] := by rintro rfl; simp at hcard
    obtain ⟨c, hc, hmax⟩ := exists_last F hne (fun x hx => hf x (hFL x hx) (hFf x hx)) hcomp
    have hcard' : (F.erase c).length = k + 2 := by rw [List.length_erase_of_mem hc]; omega
    have hsub : ∀ x ∈ F.erase c, x ∈ F := fun x hx => List.mem_of_mem_erase hx
    obtain ⟨b, hb, a, ha, hab, hmaxb, _, hlev⟩ := chain hf k (F.erase c) (hnd.erase c)
      (fun x hx => hFL x (hsub x hx)) (fun x hx => hFf x (hsub x hx))
      (fun x hx y hy => hcomp x (hsub x hx) y (hsub y hy))
      (fun x hx y hy z hz => hconv x (hsub x hx) y (hsub y hy) z (hsub z hz)) hcard'
    have hbF := hsub b hb
    have haF := hsub a ha
    have hbc : b ≠ c := (hnd.mem_erase_iff.mp hb).1
    have hac : a ≠ c := (hnd.mem_erase_iff.mp ha).1
    refine ⟨c, hc, b, hbF, hbc, hmax, ?_, ?_⟩
    · intro x hx hxc hxb
      exact hmaxb x (hnd.mem_erase_iff.mpr ⟨hxc, hx⟩) hxb
    · have h1 : opos p a b = true := hmaxb a ha hab
      have h2 : opos p a c = true := hmax a haF hac
      have h3 : opos p b c = true := hmax b hbF hbc
      have h4 : opos a b c = true := hconv a haF b hbF c hc h1 h2 h3
      have h5 : opos b c a = true := by rw [opos_cycle]; exact h4
      have h6 : opos c p b = true := by rw [← opos_cycle c p b]; exact h3
      unfold lev next
      rw [Bool.and_eq_true, List.any_eq_true]
      refine ⟨?_, a, hFL a haF, ?_⟩
      · unfold lev2
        rw [h6, hFf c hc, hFf b hbF]
        rfl
      · rw [hlev, h5]
        rfl

/-! ## The packed programme computes the levels -/

/-- The relation `S` as a number: one mask over `L` for every member of `pre`. -/
noncomputable def enc (m : Nat) (L pre : List NP) (S : NP → NP → Bool) : Nat :=
  pkMap (2 ^ (m + 1)) (fun c => maskOf (S c) L) pre

/-- The column of `c`. -/
noncomputable def colM (m : Nat) (L : List NP) (c : NP) : Nat :=
  pkMap (2 ^ (m + 1)) (fun b => maskOf (fun x => opos b c x) L) L

theorem mask_lt_field {m : Nat} {L : List NP} (hlen : L.length + 1 < m) (f : NP → Bool) :
    maskOf f L < 2 ^ m :=
  Nat.lt_of_lt_of_le (maskOf_lt f L) (Nat.pow_le_pow_right (by decide) (by omega))

theorem mask_lt_w {m : Nat} {L : List NP} (hlen : L.length + 1 < m) (f : NP → Bool) :
    maskOf f L < 2 ^ (m + 1) :=
  Nat.lt_trans (mask_lt_field hlen f) (Nat.pow_lt_pow_right (by decide) (by omega))

theorem enc_prefix {m : Nat} {L pre rest : List NP} (hL : L = pre ++ rest)
    {S : NP → NP → Bool} (hS : ∀ c ∈ rest, ∀ b ∈ L, S c b = false) : enc m L L S = enc m L pre S := by
  unfold enc
  conv => lhs; arg 3; rw [hL]
  exact pkMap_prefix _ (fun a ha => maskOf_false fun b hb => hS a ha b hb) pre

theorem step_eq {m : Nat} {L pre rest : List NP} (hL : L = pre ++ rest) (hlen : L.length + 1 < m)
    (S2 S : NP → NP → Bool) (hS : ∀ c ∈ rest, ∀ b ∈ L, S c b = false) :
    step (2 ^ (m + 1)) (pkMap (2 ^ (m + 1)) (fun _ => 2 ^ m) L) (2 ^ m - 1)
      (pkMap (2 ^ (m + 1)) (fun _ => 2 ^ m - 1) L) (enc m L pre S2) (pre.map (colM m L))
      (enc m L pre S) = enc m L pre (next L S2 S) := by
  have hpos := Nat.two_pow_pos m
  have hw2 : 2 ^ (m + 1) = 2 * 2 ^ m := by rw [Nat.pow_succ, Nat.mul_comm]
  have hfield : ∀ c, flags (pkMap (2 ^ (m + 1)) (fun _ => 2 ^ m) L) (2 ^ m - 1)
      (Nat.add (Nat.land (enc m L pre S) (colM m L c)) (pkMap (2 ^ (m + 1)) (fun _ => 2 ^ m - 1) L)) =
      maskOf (fun b => L.any fun x => S b x && opos b c x) L := by
    intro c
    have h1 : Nat.add (Nat.land (enc m L pre S) (colM m L c))
        (pkMap (2 ^ (m + 1)) (fun _ => 2 ^ m - 1) L) =
        pkMap (2 ^ (m + 1)) (fun b => maskOf (fun x => S b x && opos b c x) L + (2 ^ m - 1)) L := by
      change (enc m L pre S &&& colM m L c) + pkMap (2 ^ (m + 1)) (fun _ => 2 ^ m - 1) L = _
      rw [← enc_prefix hL hS]
      unfold enc colM
      rw [pkMap_land (m + 1) (fun a _ => mask_lt_w hlen _) (fun a _ => mask_lt_w hlen _), pkMap_add]
      exact pkMap_congr _ fun b _ => by rw [maskOf_land]
    rw [h1, flags_eq hlen]
    · unfold maskOf
      apply pkMap_congr
      intro b _
      have hlt := mask_lt_field hlen (fun x => S b x && opos b c x)
      change cond (Nat.testBit (maskOf (fun x => S b x && opos b c x) L + (2 ^ m - 1)) m) 1 0 = _
      rw [testBit_top (by omega)]
      dsimp only
      cases hany : L.any fun x => S b x && opos b c x
      · rw [List.any_eq_false] at hany
        have h0 : maskOf (fun x => S b x && opos b c x) L = 0 :=
          maskOf_false fun a ha => by simpa using hany a ha
        rw [h0, decide_eq_false (by omega)]
      · have h0 : maskOf (fun x => S b x && opos b c x) L ≠ 0 := by
          intro h0
          obtain ⟨x, hx, hxx⟩ := List.any_eq_true.mp hany
          rw [maskOf_eq_zero h0 x hx] at hxx
          exact absurd hxx (by decide)
        rw [decide_eq_true (by omega)]
    · intro b _
      have hlt := mask_lt_field hlen (fun x => S b x && opos b c x)
      omega
  unfold step
  rw [pkMap_map, pkMap_congr _ (fun c _ => hfield c)]
  unfold enc
  change pkMap _ _ pre &&& pkMap _ _ pre = _
  rw [pkMap_land (m + 1) (fun a _ => mask_lt_w hlen _) (fun a _ => mask_lt_w hlen _)]
  exact pkMap_congr _ fun b _ => by rw [maskOf_land]; rfl

theorem base_eq {m : Nat} {L pre rest : List NP} (hL : L = pre ++ rest) (hlen : L.length + 1 < m)
    (p : NP) (f : NP → Bool) (hf : ∀ c ∈ rest, f c = false) :
    base (2 ^ (m + 1)) (colM m L p) f pre = enc m L pre (lev2 p f) := by
  have h1 : pkMap (2 ^ (m + 1)) (fun c => cond (f c) (maskOf f pre) 0) pre =
      pkMap (2 ^ (m + 1)) (fun c => maskOf (fun b => f c && f b) L) L := by
    conv => rhs; arg 3; rw [hL]
    rw [pkMap_prefix _ (fun c hc => maskOf_false fun b _ => by rw [hf c hc]; rfl) pre]
    apply pkMap_congr
    intro c _
    cases hc : f c
    · exact (maskOf_false fun b _ => rfl).symm
    · rw [hL]
      exact (maskOf_prefix (f := fun b => true && f b) (fun b hb => by dsimp only; rw [hf b hb]; rfl)).symm
  unfold base
  rw [h1]
  have h2 : Nat.land (colM m L p) (pkMap (2 ^ (m + 1)) (fun c => maskOf (fun b => f c && f b) L) L) =
      enc m L L (lev2 p f) := by
    unfold colM enc
    change pkMap _ _ L &&& pkMap _ _ L = _
    rw [pkMap_land (m + 1) (fun a _ => mask_lt_w hlen _) (fun a _ => mask_lt_w hlen _)]
    exact pkMap_congr _ fun b _ => by rw [maskOf_land]; rfl
  rw [h2]
  exact enc_prefix hL fun c hc b _ => by unfold lev2; rw [hf c hc]; simp

theorem run4_sound {m : Nat} {L pre rest : List NP} (hL : L = pre ++ rest) (hlen : L.length + 1 < m)
    (p : NP) (f : NP → Bool) (hf : ∀ c ∈ rest, f c = false)
    (h : run4 (2 ^ (m + 1)) (pkMap (2 ^ (m + 1)) (fun _ => 2 ^ m) L) (2 ^ m - 1)
      (pkMap (2 ^ (m + 1)) (fun _ => 2 ^ m - 1) L) (pre.map (colM m L))
      (base (2 ^ (m + 1)) (colM m L p) f pre) = true) :
    ∀ c ∈ pre, ∀ b ∈ L, lev L (lev2 p f) 4 c b = false := by
  have hS : ∀ k, ∀ c ∈ rest, ∀ b ∈ L, lev L (lev2 p f) k c b = false := fun k c hc =>
    lev_false (fun b _ => by unfold lev2; rw [hf c hc]; simp) k
  unfold run4 at h
  rw [base_eq hL hlen p f hf] at h
  rw [show enc m L pre (lev2 p f) = enc m L pre (lev L (lev2 p f) 0) from rfl] at h
  have e : ∀ k, step (2 ^ (m + 1)) (pkMap (2 ^ (m + 1)) (fun _ => 2 ^ m) L) (2 ^ m - 1)
      (pkMap (2 ^ (m + 1)) (fun _ => 2 ^ m - 1) L) (enc m L pre (lev L (lev2 p f) 0))
      (pre.map (colM m L)) (enc m L pre (lev L (lev2 p f) k)) =
      enc m L pre (lev L (lev2 p f) (k + 1)) := fun k =>
    step_eq hL hlen (lev2 p f) (lev L (lev2 p f) k) (hS k)
  rw [e 0, e 1, e 2, e 3, Nat.beq_eq] at h
  intro c hc
  exact maskOf_eq_zero (pkMap_eq_zero (Nat.two_pow_pos _) h c hc)

/-! ## All anchors -/

/-- Any two distinct points are comparable around a third one. -/
def Comparable (L : List NP) : Prop :=
  ∀ p ∈ L, ∀ a ∈ L, ∀ b ∈ L, p ≠ a → p ≠ b → a ≠ b → opos p a b = true ∨ opos p b a = true

theorem runAll_sound {m : Nat} {L pre rest : List NP} (hL : L = pre ++ rest)
    (hlen : L.length + 1 < m) (hcomp : Comparable L) (p : NP) (hp : p ∈ L) :
    ∀ (Hs : List (List NP)) (f : NP → Bool), (∀ x ∈ L, f x = true → above p x = true) →
      (∀ c ∈ rest, f c = false) →
      runAll (2 ^ (m + 1)) (pkMap (2 ^ (m + 1)) (fun _ => 2 ^ m) L) (2 ^ m - 1)
        (pkMap (2 ^ (m + 1)) (fun _ => 2 ^ m - 1) L) pre (pre.map (colM m L)) (colM m L p) p f Hs
        = true →
      ∀ T : List NP, T.Nodup → (∀ x ∈ T, x ∈ L) → p ∈ T → (∀ x ∈ T, x ≠ p → f x = true) →
        ConvexSigns T → T.length = 7 → ∃ H ∈ Hs, ∀ v ∈ H, v ∈ T
  | [], f, hfa, hfr, hrun, T, hnd, hTL, hpT, hTf, hconv, hcard => by
    exfalso
    have hrun' := run4_sound hL hlen p f hfr (by simpa only [runAll] using hrun)
    have hsub : ∀ x ∈ T.erase p, x ∈ T := fun x hx => List.mem_of_mem_erase hx
    have hne : ∀ x ∈ T.erase p, x ≠ p := fun x hx => (hnd.mem_erase_iff.mp hx).1
    obtain ⟨c, hc, b, hb, _, _, _, hlev⟩ := chain (L := L) (p := p) (f := f) hfa 4 (T.erase p)
      (hnd.erase p) (fun x hx => hTL x (hsub x hx)) (fun x hx => hTf x (hsub x hx) (hne x hx))
      (fun x hx y hy hxy => hcomp p hp x (hTL x (hsub x hx)) y (hTL y (hsub y hy))
        (hne x hx).symm (hne y hy).symm hxy)
      (fun a ha b hb c hc => hconv p hpT a (hsub a ha) b (hsub b hb) c (hsub c hc))
      (by rw [List.length_erase_of_mem hpT]; omega)
    have hcL := hTL c (hsub c hc)
    have hcpre : c ∈ pre := by
      rw [hL] at hcL
      rcases List.mem_append.mp hcL with h | h
      · exact h
      · have h1 := hfr c h
        rw [hTf c (hsub c hc) (hne c hc)] at h1
        exact absurd h1 (by decide)
    rw [hrun' c hcpre b (hTL b (hsub b hb))] at hlev
    exact absurd hlev (by decide)
  | H :: Hs, f, hfa, hfr, hrun, T, hnd, hTL, hpT, hTf, hconv, hcard => by
    by_cases hall : ∀ v ∈ H, v ∈ T
    · exact ⟨H, by simp, hall⟩
    · have hex : ∃ v ∈ H, v ∉ T := by
        apply Classical.byContradiction
        intro hno
        exact hall fun v hv => Classical.byContradiction fun hvT => hno ⟨v, hv, hvT⟩
      obtain ⟨v, hvH, hvT⟩ := hex
      unfold runAll at hrun
      have hv := (List.all_eq_true.mp hrun) v hvH
      rw [Bool.or_eq_true] at hv
      rcases hv with hv | hv
      · rw [eqp_iff] at hv
        rw [hv] at hvT
        exact absurd hpT hvT
      · obtain ⟨K, hK, hKT⟩ := runAll_sound hL hlen hcomp p hp Hs (fun x => f x && !(eqp x v))
          (fun x hx hxf => hfa x hx (Bool.and_eq_true_iff.mp hxf).1)
          (fun c hc => by dsimp only; rw [hfr c hc]; rfl) hv T hnd hTL hpT
          (fun x hx hxp => by
            have hxv : eqp x v = false := by
              rw [eqp_false]
              rintro rfl
              exact hvT hx
            dsimp only
            rw [hTf x hx hxp, hxv]
            rfl) hconv hcard
        exact ⟨K, List.mem_cons_of_mem _ hK, hKT⟩

theorem runs_sound {m : Nat} {L : List NP} (hlen : L.length + 1 < m) (hcomp : Comparable L)
    (Hs : List (List NP)) :
    ∀ (ps pre : List NP), L = pre ++ ps →
      runs (2 ^ (m + 1)) (pkMap (2 ^ (m + 1)) (fun _ => 2 ^ m) L) (2 ^ m - 1)
        (pkMap (2 ^ (m + 1)) (fun _ => 2 ^ m - 1) L) L (L.map (colM m L)) Hs pre.length ps
        (ps.map (colM m L)) = true →
      ∀ T : List NP, T.Nodup → (∀ x ∈ T, x ∈ L) → ConvexSigns T → T.length = 7 →
        ∀ p ∈ ps, p ∈ T → (∀ q ∈ T, q ≠ p → above p q = true) → ∃ H ∈ Hs, ∀ v ∈ H, v ∈ T
  | [], _, _, _, _, _, _, _, _, p, hp, _, _ => by simp at hp
  | a :: ps, pre, hL, hrun, T, hnd, hTL, hconv, hcard, p, hp, hpT, hbot => by
    rw [List.map_cons] at hrun
    unfold runs at hrun
    rw [Bool.and_eq_true, Bool.and_eq_true] at hrun
    obtain ⟨hbelow, hanchor, hrest⟩ := hrun
    rcases List.mem_cons.mp hp with rfl | hp
    · have htake : L.take pre.length = pre := by rw [hL]; simp
      rw [← List.map_take, htake] at hanchor
      obtain ⟨H, hH, hHT⟩ := runAll_sound hL hlen hcomp p (by rw [hL]; simp) _ (above p)
        (fun x _ hx => hx)
        (fun c hc => by simpa using (List.all_eq_true.mp hbelow) c hc) hanchor T hnd hTL hpT hbot
        hconv hcard
      exact ⟨H, (List.mem_filter.mp hH).1, hHT⟩
    · have hL' : L = (pre ++ [a]) ++ ps := by rw [hL]; simp
      exact runs_sound hlen hcomp Hs ps (pre ++ [a]) hL' (by simpa using hrest) T hnd hTL hconv hcard
        p hp hpT hbot

/-! ## General position -/

theorem gp_sound {one hi md cc px py : Nat} {L : List NP}
    (hleft : ∀ b ∈ L, ∀ c ∈ L, leftMask one hi md cc px py c b = maskOf (fun x => opos b c x) L) :
    ∀ l : List NP, (∀ x ∈ l, x ∈ L) →
      gp one hi md cc px py L (maskOf (fun _ => true) L) l = true →
      l.Pairwise fun b c => b ≠ c ∧
        ∀ x ∈ L, opos b c x = true ∨ opos c b x = true ∨ x = b ∨ x = c
  | [], _, _ => List.Pairwise.nil
  | b :: l, hl, h => by
    unfold gp at h
    rw [Bool.and_eq_true, List.all_eq_true] at h
    refine List.Pairwise.cons (fun c hc => ?_)
      (gp_sound hleft l (fun x hx => hl x (List.mem_cons_of_mem _ hx)) h.2)
    have hb := hl b (by simp)
    have hcL := hl c (List.mem_cons_of_mem _ hc)
    have h1 := h.1 c hc
    rw [Bool.and_eq_true, Nat.beq_eq] at h1
    refine ⟨?_, ?_⟩
    · have h2 := h1.1
      rw [Bool.not_eq_true', eqp_false] at h2
      exact h2
    · intro x hx
      have h2 := h1.2
      rw [hleft b hb c hcL, hleft c hcL b hb] at h2
      have h4 : ((maskOf (fun x => opos b c x) L ||| maskOf (fun x => opos c b x) L) |||
          (maskOf (eqp b) L ||| maskOf (eqp c) L)) = maskOf (fun _ => true) L := h2
      rw [maskOf_lor, maskOf_lor, maskOf_lor] at h4
      have h3 := maskOf_inj h4 x hx
      simp only [Bool.or_eq_true, eqp_iff] at h3
      rcases h3 with (h3 | h3) | (h3 | h3)
      · exact Or.inl h3
      · exact Or.inr (Or.inl h3)
      · exact Or.inr (Or.inr (Or.inl h3.symm))
      · exact Or.inr (Or.inr (Or.inr h3.symm))

theorem comparable_of_gp {L : List NP}
    (h : L.Pairwise fun b c => b ≠ c ∧
      ∀ x ∈ L, opos b c x = true ∨ opos c b x = true ∨ x = b ∨ x = c) :
    L.Nodup ∧ Comparable L := by
  refine ⟨h.imp fun hbc => hbc.1, ?_⟩
  intro p hp a ha b hb hpa hpb hab
  have hsym : ∀ b ∈ L, ∀ c ∈ L, b ≠ c →
      ∀ x ∈ L, opos b c x = true ∨ opos c b x = true ∨ x = b ∨ x = c := by
    intro b hb c hc hbc x hx
    obtain ⟨i, hi, rfl⟩ := List.getElem_of_mem hb
    obtain ⟨j, hj, rfl⟩ := List.getElem_of_mem hc
    rw [List.pairwise_iff_getElem] at h
    rcases Nat.lt_trichotomy i j with hij | hij | hij
    · exact (h i j hi hj hij).2 x hx
    · exact absurd (by simp [hij]) hbc
    · rcases (h j i hj hi hij).2 x hx with h1 | h1 | h1 | h1
      · exact Or.inr (Or.inl h1)
      · exact Or.inl h1
      · exact Or.inr (Or.inr (Or.inr h1))
      · exact Or.inr (Or.inr (Or.inl h1))
  rcases hsym a ha b hb hab p hp with h1 | h1 | h1 | h1
  · left; rw [← opos_cycle p a b]; exact h1
  · right; rw [← opos_cycle p b a]; exact h1
  · exact absurd h1 hpa
  · exact absurd h1 hpb

end NearMiss
