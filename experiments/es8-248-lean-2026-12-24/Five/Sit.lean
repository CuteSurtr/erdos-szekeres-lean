import Five.Sound

/-! # Six blocks and two 6-caps of a configuration satisfy every list of rows -/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks ES8H3 EncB TwoCase TwoCase.B5M
open LockPts (Ch F E mx lit lit_sat tag_spec no_cap no_cup)
open SixPts (code t f)

namespace Five

variable {n : ℕ} {c : Configuration n}

/-- `nl` blocks and then `6 - nl` reflected blocks with their 7-cups `B i`, a 6-cap `R` that starts with the last block and a 6-cap `Z` that ends with the first
reflected block. -/
structure Sit (c : Configuration n) (nl : ℕ) (B : ℕ → ℕ → Fin n) (R Z : ℕ → Fin n) : Prop where
  pos : 1 ≤ nl
  lt6 : nl < 6
  cup : ∀ i < 6, Ch c true (B i) 6
  next : ∀ i j, i < j → j < 6 → B i 6 < B j 0
  capR : Ch c false R 5
  R0 : R 0 = B (nl - 1) 0
  R1 : R 1 = B (nl - 1) 6
  capZ : Ch c false Z 5
  Z4 : Z 4 = B nl 0
  Z5 : Z 5 = B nl 6
  lock : ∀ i < nl, ∀ y z, B i 0 ≤ y → y < B i 6 → B i 6 < z → c.cup y (B i 6) z = false
  lock' : ∀ i, nl ≤ i → i < 6 → ∀ y z, B i 0 < y → y ≤ B i 6 → z < B i 0 → c.cup z (B i 0) y = false
  cap : ∀ i < nl, ∃ g, Ch c false g 5 ∧ g 1 = B i 6
  cap' : ∀ i, nl ≤ i → i < 6 → ∃ g, Ch c false g 5 ∧ g 4 = B i 0
  cup6 : ∀ i < nl, ∃ g, Ch c true g 5 ∧ g 5 = B i 0
  cup6' : ∀ i, nl ≤ i → i < 6 → ∃ g, Ch c true g 5 ∧ g 0 = B i 6

/-- the point of a name -/
def pt (B : ℕ → ℕ → Fin n) (R Z : ℕ → Fin n) (x : ℕ) : Fin n :=
  if x < 43 then B ((x - 1) / 7) ((x - 1) % 7) else if x < 47 then R (x - 41) else Z (50 - x)

variable {nl : ℕ} {B : ℕ → ℕ → Fin n} {R Z : ℕ → Fin n}

theorem pt_block {i b : ℕ} (hi : i < 6) (hb : b < 7) : pt B R Z (7 * i + 1 + b) = B i b := by
  rw [pt, if_pos (by omega), show (7 * i + 1 + b - 1) / 7 = i by omega, show (7 * i + 1 + b - 1) % 7 = b by omega]

namespace Sit

variable (S : Sit c nl B R Z)
include S

theorem fixed {i j a b : ℕ} (hj : j < 6) (ha : a < 7) (hb : b < 7) (h : i < j ∨ i = j ∧ a < b) : B i a < B j b := by
  rcases h with h | ⟨rfl, h⟩
  · have h1 : B i a ≤ B i 6 := by
      rcases Nat.lt_or_ge a 6 with h | h
      · exact ((S.cup i (by omega)).mono h le_rfl).le
      · rw [show a = 6 by omega]
    have h2 : B j 0 ≤ B j b := by
      rcases Nat.eq_zero_or_pos b with rfl | h
      · rfl
      · exact ((S.cup j hj).mono h (by omega)).le
    exact lt_of_le_of_lt h1 (lt_of_lt_of_le (S.next i j h hj) h2)
  · exact (S.cup i hj).mono h (by omega)

theorem fixed_le {i j a b : ℕ} (hj : j < 6) (ha : a < 7) (hb : b < 7) (h : i < j ∨ i = j ∧ a ≤ b) : B i a ≤ B j b := by
  by_cases e : i = j ∧ a = b
  · rw [e.1, e.2]
  · exact (S.fixed hj ha hb (by omega)).le

theorem known_lt (a b : ℕ) (h : known (7 * nl) a b = true) : pt B R Z a < pt B R Z b := by
  have h1 := S.pos
  have h2 := S.lt6
  obtain ⟨h0, h | h | h | h | h⟩ := of_decide_eq_true h
  · rw [pt, pt, if_pos (by omega), if_pos h.2]
    exact S.fixed (by omega) (by omega) (by omega) (by omega)
  · rw [pt, pt, if_neg (by omega), if_pos (by omega), if_neg (by omega), if_pos h.2.2]
    exact S.capR.mono (by omega) (by omega)
  · rw [pt, pt, if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega)]
    exact S.capZ.mono (by omega) (by omega)
  · rw [pt, pt, if_pos (by omega), if_neg (by omega), if_pos h.2.2]
    refine lt_of_le_of_lt ?_ (S.capR.mono (show 1 < b - 41 by omega) (by omega))
    rw [S.R1]; exact S.fixed_le (by omega) (by omega) (by omega) (by omega)
  · rw [pt, pt, if_neg (by omega), if_neg (by omega), if_pos h.2.2.2]
    refine lt_of_lt_of_le (S.capZ.mono (show 50 - a < 4 by omega) (by omega)) ?_
    rw [S.Z4]; exact S.fixed_le (by omega) (by omega) (by omega) (by omega)

theorem rn_pt {i : ℕ} (hi : i < 6) : rn (7 * nl) i < 51 ∧ pt B R Z (rn (7 * nl) i) = R i := by
  have h1 := S.pos
  have h2 := S.lt6
  unfold rn
  split
  · refine ⟨by omega, ?_⟩
    subst i; rw [S.R0, show 7 * nl - 6 = 7 * (nl - 1) + 1 + 0 by omega, pt_block (by omega) (by omega)]
  split
  · refine ⟨by omega, ?_⟩
    subst i; rw [S.R1, show 7 * nl = 7 * (nl - 1) + 1 + 6 by omega, pt_block (by omega) (by omega)]
  · refine ⟨by omega, ?_⟩
    rw [pt, if_neg (by omega), if_pos (by omega), Nat.add_sub_cancel_left]

theorem zn_pt {i : ℕ} (hi : i < 6) : zn (7 * nl) i < 51 ∧ pt B R Z (zn (7 * nl) i) = Z i := by
  have h1 := S.pos
  have h2 := S.lt6
  unfold zn
  split
  · refine ⟨by omega, ?_⟩
    rw [pt, if_neg (by omega), if_neg (by omega), show 50 - (50 - i) = i by omega]
  split
  · refine ⟨by omega, ?_⟩
    subst i; rw [S.Z4, show 7 * nl + 1 = 7 * nl + 1 + 0 by omega, pt_block (by omega) (by omega)]
  · refine ⟨by omega, ?_⟩
    obtain rfl : i = 5 := by omega
    rw [S.Z5, show 7 * nl + 7 = 7 * nl + 1 + 6 by omega, pt_block (by omega) (by omega)]

/-! ### Chains at the blocks -/

theorem five {i b : ℕ} (hi : i < nl) (hb : b < 6) : HP c false 5 (B i b) (B i 6) := by
  have h2 := S.lt6
  obtain ⟨g, C, g1⟩ := S.cap i hi
  have lt := S.fixed (i := i) (j := i) (a := b) (b := 6) (by omega) (by omega) (by omega) (by omega)
  have h12 := C.1 1 (by omega)
  refine HP.next (j := 4) (w := g 2) (by omega) ⟨_, SixPts.Ch.shift 1 C, by simpa using g1, by simp⟩ lt (S.lock i hi _ _ ?_ lt (g1 ▸ h12))
  exact S.fixed_le (by omega) (by omega) (by omega) (by omega)

theorem five' {i b : ℕ} (h : nl ≤ i) (hi : i < 6) (h1 : 1 ≤ b) (hb : b < 7) : GP c false 5 (B i 0) (B i b) := by
  obtain ⟨g, C, g4⟩ := S.cap' i h hi
  have lt := S.fixed (i := i) (j := i) (a := 0) (b := b) hi (by omega) hb (by omega)
  have h34 := C.1 3 (by omega)
  refine GP.next (j := 4) (u := g 3) (by omega) ⟨g, SixPts.Ch.sub C (by omega), rfl, g4⟩ lt (S.lock' i h hi _ _ lt ?_ (g4 ▸ h34))
  exact S.fixed_le hi (by omega) (by omega) (by omega)

theorem six {i : ℕ} (hi : i < nl) {w : Fin n} (lt : B i 0 < w) : GP c true 6 (B i 0) w ∨ GP c false 2 (B i 0) w := by
  obtain ⟨g, C, g5⟩ := S.cup6 i hi
  have h := C.1 4 (by omega)
  rw [g5] at h
  cases e : c.cup (g 4) (B i 0) w
  · exact .inr (GP.first h lt e)
  · exact .inl (GP.next (j := 5) (by omega) ⟨g, C, rfl, g5⟩ lt e)

theorem six' {i : ℕ} (h : nl ≤ i) (hi : i < 6) {w : Fin n} (lt : w < B i 6) : HP c true 6 w (B i 6) ∨ HP c false 2 w (B i 6) := by
  obtain ⟨g, C, g0⟩ := S.cup6' i h hi
  have h := C.1 0 (by omega)
  rw [g0] at h
  cases e : c.cup w (B i 6) (g 1)
  · exact .inr (HP.first lt h e)
  · exact .inl (HP.next (j := 5) (by omega) ⟨g, C, g0, rfl⟩ lt e)

end Sit

/-! ### Every row -/

theorem sat1 {ν : ℕ → Bool} {x : ℤ} (h : LitSat ν x) : Sat ν [x] := sat_cons.mpr (.inl h)

theorem cl2 {ν : ℕ → Bool} {x y : ℤ} (h : ¬ LitSat ν x → LitSat ν y) : Sat ν [x, y] := by
  simp only [sat_cons, sat_nil, or_false]; exact or_iff_not_imp_left.mpr h
theorem cl3 {ν : ℕ → Bool} {x y z : ℤ} (h : ¬ LitSat ν x → ¬ LitSat ν y → LitSat ν z) : Sat ν [x, y, z] := by
  simp only [sat_cons, sat_nil, or_false]; tauto
/-- the last literal is absent at the end of a chain -/
theorem cl3' {ν : ℕ → Bool} {x y z : ℤ} {p : Prop} [Decidable p] (h : ¬ LitSat ν x → ¬ LitSat ν y → p ∧ LitSat ν z) :
    Sat ν ([x, y] ++ if p then [z] else []) := by
  by_cases hx : LitSat ν x
  · exact (sat_cons.mpr (.inl hx)).left
  by_cases hy : LitSat ν y
  · exact (sat_cons.mpr (.inr (sat1 hy))).left
  · obtain ⟨hp, hz⟩ := h hx hy
    rw [if_pos hp]; exact (sat1 hz).right

section
variable {φ : ℕ → Fin n} {q : Bool} {j a b d : ℕ}
theorem tn (ha : a < 51) (hb : b < 51) (hd : d < 51) (h : ¬ LitSat (ν c φ) (t (!q) a b d)) : c.cup (φ a) (φ b) (φ d) = q := by
  rw [t_sat ha hb hd] at h; cases q <;> simpa using h
theorem tn' (ha : a < 51) (hb : b < 51) (hd : d < 51) (h : ¬ LitSat (ν c φ) (t q a b d)) : c.cup (φ a) (φ b) (φ d) = !q := by
  rw [t_sat ha hb hd] at h; cases q <;> simpa using h
theorem Gn (hj : j < 51) (ha : a < 51) (hb : b < 51) (h : ¬ LitSat (ν c φ) (G false q j a b)) : GP c q j (φ a) (φ b) := by
  rw [G_sat hj ha hb] at h; simpa using h
theorem Hn (hj : j < 51) (ha : a < 51) (hb : b < 51) (h : ¬ LitSat (ν c φ) (H false q j a b)) : HP c q j (φ a) (φ b) := by
  rw [H_sat hj ha hb] at h; simpa using h
theorem Gt (hj : j < 51) (ha : a < 51) (hb : b < 51) (h : GP c q j (φ a) (φ b)) : LitSat (ν c φ) (G true q j a b) := (G_sat hj ha hb).mpr (iff_of_true h rfl)
theorem Ht (hj : j < 51) (ha : a < 51) (hb : b < 51) (h : HP c q j (φ a) (φ b)) : LitSat (ν c φ) (H true q j a b) := (H_sat hj ha hb).mpr (iff_of_true h rfl)
end

theorem Sit.row_true (S : Sit c nl B R Z) (nc : ¬ c.HasCap 7) (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    ∀ r : Row, r.good nl = true → Sat (ν c (pt B R Z)) (r.clause nl) := by
  have K := S.known_lt
  have pos := S.pos
  have lt6 := S.lt6
  rintro ⟨k, a, b, d, e, q, j⟩ hr
  simp only [Row.good, Bool.and_eq_true, decide_eq_true_eq] at hr
  obtain ⟨⟨a5, b5, d5, e5⟩, hr⟩ := hr
  have m6 : mx q ≤ 6 := by cases q <;> decide
  generalize hφ : pt B R Z = φ at K ⊢
  match k, hr with
  | 0, _ =>
    simp only [Row.clause]
    refine gd K d5 e5 fun h3 => gd K b5 d5 fun h2 => gd K a5 b5 fun h1 => ?_
    have s := (OneLetter.orientation c).sig h1 h2 h3
    split <;> simp only [sat_cons, sat_nil, or_false, t_sat, a5, b5, d5, e5] <;>
      revert s <;> generalize c.cup (φ a) (φ b) (φ d) = x1 <;> generalize c.cup (φ a) (φ b) (φ e) = x2 <;>
      generalize c.cup (φ a) (φ d) (φ e) = x3 <;> generalize c.cup (φ b) (φ d) (φ e) = x4 <;>
      cases x1 <;> cases x2 <;> cases x3 <;> cases x4 <;> cases q <;> simp [OneLetter.sigOk]
  | 1, _ =>
    simp only [Row.clause]
    by_cases h1 : φ a < φ b
    · by_cases h2 : φ b < φ d
      · refine Sat.right ?_
        split
        · exact absurd (K _ _ ‹_›) (h1.trans h2).asymm
        · exact sat1 ((L_sat a5 d5).mpr (iff_of_true (h1.trans h2) rfl))
      · exact (no_sat K b5 d5 h2).right.left
    · exact (no_sat K a5 b5 h1).left.left
  | 2, _ =>
    simp only [Row.clause]
    rcases lt_trichotomy (φ a) (φ b) with h | h | h
    · exact Sat.right (sat_cons.mpr (.inl ((L_sat a5 b5).mpr (iff_of_true h rfl))))
    · refine Sat.left ?_
      split <;> simp only [sat_cons, sat_nil, or_false, t_sat, a5, b5, d5, e5, h] <;>
        exact (Bool.eq_or_eq_not _ _)
    · exact Sat.right (sat_cons.mpr (.inr (sat1 ((L_sat b5 a5).mpr (iff_of_true h rfl)))))
  | 3, hr =>
    have m2 : 2 ≤ mx q := by cases q <;> decide
    exact gd K b5 d5 fun h2 => gd K a5 b5 fun h1 => cl2 fun h =>
      (f_sat le_rfl m2 a5 b5 d5 (of_decide_eq_true hr)).mpr (iff_of_true (LockPts.F.first h1 h2 (tn a5 b5 d5 h)) rfl)
  | 4, hr =>
    obtain ⟨b0, -, j2, jm⟩ := of_decide_eq_true hr
    refine cl2 fun h => (g_sat j2 jm a5 d5).mpr ?_
    rw [f_sat j2 jm a5 b5 d5 b0] at h
    obtain ⟨g, C, g0, -, g2⟩ : F c φ q j a b d := by simpa using h
    exact iff_of_true ⟨g, C, g0, g2⟩ rfl
  | 5, hr =>
    obtain ⟨b0, d0, j2, jm⟩ := of_decide_eq_true hr
    refine gd K d5 e5 fun h3 => cl3' fun h h' => ?_
    rw [f_sat j2 jm a5 b5 d5 b0] at h
    obtain ⟨g, C, g0, g1, g2⟩ := LockPts.F.next j2 (show F c φ q j a b d by simpa using h) h3 (tn b5 d5 e5 h')
    have hm : j < mx q := lt_of_le_of_ne jm fun e => top nc oct (e ▸ C)
    exact ⟨hm, (f_sat (by omega) hm a5 d5 e5 d0).mpr (iff_of_true ⟨g, C, g0, g1, g2⟩ rfl)⟩
  | 6, hr =>
    obtain ⟨j2, j5⟩ := of_decide_eq_true hr
    refine cl2 fun h => (g_sat (by omega) (by simp only [mx]; simp; omega) a5 b5).mpr (iff_of_false (fun h2 => ?_) (by simp))
    rw [g_sat j2 (by simpa [mx] using j5) a5 b5] at h
    obtain ⟨g, C, g0, g1⟩ : E c φ false j a b := by simpa using h
    obtain ⟨h, D, h0, h1⟩ := h2
    exact oct (octagon_of_chains c j2 (by omega) (by omega) C D (g0.trans h0.symm) (g1.trans h1.symm))
  | 7, hr =>
    obtain ⟨j2, jm⟩ := of_decide_eq_true hr
    exact cl2 fun h => (H_sat (by omega) a5 b5).mpr (iff_of_false (join nc oct j2 jm (Gn (by omega) a5 b5 h)) (by simp))
  | 8, _ => exact gd K b5 d5 fun h2 => gd K a5 b5 fun h1 => cl2 fun h => Gt (by omega) b5 d5 (GP.first h1 h2 (tn a5 b5 d5 h))
  | 9, _ => exact gd K b5 d5 fun h2 => gd K a5 b5 fun h1 => cl2 fun h => Ht (by omega) a5 b5 (HP.first h1 h2 (tn a5 b5 d5 h))
  | 10, hr =>
    obtain ⟨j2, jm⟩ := of_decide_eq_true hr
    refine gd K b5 d5 fun h2 => cl3' fun h h' => ?_
    have N := GP.next (by omega) (Gn (by omega) a5 b5 h') h2 (tn a5 b5 d5 h)
    exact ⟨lt_of_le_of_ne jm fun e => by obtain ⟨g, C, -⟩ := N; exact top nc oct (e ▸ C), Gt (by omega) b5 d5 N⟩
  | 11, hr =>
    obtain ⟨j2, jm⟩ := of_decide_eq_true hr
    refine gd K a5 b5 fun h1 => cl3' fun h h' => ?_
    have N := HP.next (by omega) (Hn (by omega) b5 d5 h') h1 (tn a5 b5 d5 h)
    exact ⟨lt_of_le_of_ne jm fun e => by obtain ⟨g, C, -⟩ := N; exact top nc oct (e ▸ C), Ht (by omega) a5 b5 N⟩
  | 12, hr =>
    obtain ⟨j2, jm⟩ := of_decide_eq_true hr
    exact gd K b5 d5 fun h2 => gd K a5 b5 fun h1 => cl3 fun h h' => Gt (by omega) a5 d5 (GP.up j2 (Gn (by omega) a5 b5 h') h1 h2 (tn a5 b5 d5 h))
  | 13, hr =>
    obtain ⟨j2, jm⟩ := of_decide_eq_true hr
    exact gd K b5 d5 fun h2 => gd K a5 b5 fun h1 => cl3 fun h h' => Ht (by omega) a5 d5 (HP.up j2 (Hn (by omega) b5 d5 h') h1 h2 (tn a5 b5 d5 h))
  | 14, hr =>
    obtain ⟨j2, jm⟩ := of_decide_eq_true hr
    exact gd K b5 d5 fun h2 => gd K a5 b5 fun h1 => cl3 fun h h' => Ht (by omega) b5 d5 (HP.down j2 (Hn (by omega) a5 d5 h') h1 h2 (tn' a5 b5 d5 h))
  | 15, hr =>
    obtain ⟨j2, jm⟩ := of_decide_eq_true hr
    exact gd K b5 d5 fun h2 => gd K a5 b5 fun h1 => cl3 fun h h' => Gt (by omega) a5 b5 (GP.down j2 (Gn (by omega) a5 d5 h') h1 h2 (tn' a5 b5 d5 h))
  | 16, hr =>
    obtain ⟨a1, a40, am⟩ := of_decide_eq_true hr
    subst hφ
    refine sat1 ((t_sat (by omega) (by omega) (by omega)).mpr ?_)
    have h := (S.cup ((a - 1) / 7) (by omega)).2 ((a - 1) % 7) (by omega)
    rw [← pt_block (B := B) (R := R) (Z := Z) (i := (a - 1) / 7) (b := (a - 1) % 7) (by omega) (by omega),
      ← pt_block (B := B) (R := R) (Z := Z) (i := (a - 1) / 7) (b := (a - 1) % 7 + 1) (by omega) (by omega),
      ← pt_block (B := B) (R := R) (Z := Z) (i := (a - 1) / 7) (b := (a - 1) % 7 + 2) (by omega) (by omega)] at h
    rwa [show 7 * ((a - 1) / 7) + 1 + (a - 1) % 7 = a by omega, show 7 * ((a - 1) / 7) + 1 + ((a - 1) % 7 + 1) = a + 1 by omega,
      show 7 * ((a - 1) / 7) + 1 + ((a - 1) % 7 + 2) = a + 2 by omega] at h
  | 17, hr =>
    have a4 := of_decide_eq_true hr
    subst hφ
    obtain ⟨h0, e0⟩ := S.rn_pt (i := a) (by omega)
    obtain ⟨h1, e1⟩ := S.rn_pt (i := a + 1) (by omega)
    obtain ⟨h2, e2⟩ := S.rn_pt (i := a + 2) (by omega)
    exact sat1 ((t_sat h0 h1 h2).mpr (by rw [e0, e1, e2]; exact S.capR.2 a (by omega)))
  | 18, hr =>
    have a4 := of_decide_eq_true hr
    subst hφ
    obtain ⟨h0, e0⟩ := S.zn_pt (i := a) (by omega)
    obtain ⟨h1, e1⟩ := S.zn_pt (i := a + 1) (by omega)
    obtain ⟨h2, e2⟩ := S.zn_pt (i := a + 2) (by omega)
    exact sat1 ((t_sat h0 h1 h2).mpr (by rw [e0, e1, e2]; exact S.capZ.2 a (by omega)))
  | 19, hr =>
    obtain ⟨ha, hb⟩ := of_decide_eq_true hr
    subst hφ
    refine gd K (by omega) d5 fun h => sat1 ((t_sat (by omega) (by omega) d5).mpr ?_)
    rw [pt_block (by omega) (by omega)] at h ⊢
    rw [pt_block (by omega) (by omega)]
    exact S.lock a ha _ _ (S.fixed_le (by omega) (by omega) (by omega) (by omega)) (S.fixed (by omega) (by omega) (by omega) (by omega)) h
  | 20, hr =>
    obtain ⟨ha, ha6, hb, hb7⟩ := of_decide_eq_true hr
    subst hφ
    refine gd K d5 (by omega) fun h => sat1 ((t_sat d5 (by omega) (by omega)).mpr ?_)
    have e0 : pt B R Z (7 * a + 1) = B a 0 := pt_block (b := 0) ha6 (by omega)
    rw [e0] at h ⊢
    rw [pt_block (by omega) (by omega)]
    exact S.lock' a ha ha6 _ _ (S.fixed ha6 (by omega) (by omega) (by omega)) (S.fixed_le ha6 (by omega) (by omega) (by omega)) h
  | 21, hr =>
    obtain ⟨ha, hb⟩ := of_decide_eq_true hr
    subst hφ
    refine sat1 (Ht (by omega) (by omega) (by omega) ?_)
    rw [pt_block (by omega) (by omega), pt_block (by omega) (by omega)]
    exact S.five ha hb
  | 22, hr =>
    obtain ⟨ha, ha6, hb, hb7⟩ := of_decide_eq_true hr
    subst hφ
    refine sat1 (Gt (by omega) (by omega) (by omega) ?_)
    have e0 : pt B R Z (7 * a + 1) = B a 0 := pt_block (b := 0) ha6 (by omega)
    rw [e0, pt_block (by omega) (by omega)]
    exact S.five' ha ha6 hb hb7
  | 23, hr =>
    have ha := of_decide_eq_true hr
    subst hφ
    have e0 : pt B R Z (7 * a + 1) = B a 0 := pt_block (b := 0) (by omega) (by omega)
    refine gd K (by omega) d5 fun h => sat_cons.mpr ?_
    rcases S.six ha (e0 ▸ h) with h | h
    · exact .inl (Gt (by omega) (by omega) d5 (e0.symm ▸ h))
    · exact .inr (sat1 (Gt (by omega) (by omega) d5 (e0.symm ▸ h)))
  | 24, hr =>
    obtain ⟨ha, ha6⟩ := of_decide_eq_true hr
    subst hφ
    have e0 : pt B R Z (7 * a + 1 + 6) = B a 6 := pt_block (by omega) (by omega)
    refine gd K d5 (by omega) fun h => sat_cons.mpr ?_
    rcases S.six' ha ha6 (e0 ▸ h) with h | h
    · exact .inl (Ht (by omega) d5 (by omega) (e0.symm ▸ h))
    · exact .inr (sat1 (Ht (by omega) d5 (by omega) (e0.symm ▸ h)))
  | k + 25, hr => simp at hr

/-- The text parses to the clauses. -/
theorem parse_text (nl : ℕ) (rows : List Row) : parseDimacs (text nl rows) = some (nv, clauses nl rows) :=
  parseDimacs_render nv (clauses nl rows) fun cl h l hl => by
    simpa using List.all_eq_true.mp (List.mem_filter.mp h).2 l hl

/-- **If the text with `nl` blocks is unsatisfiable for some list of rows, no configuration without 7-cap and convex octagon has `nl` blocks and then `6 - nl`
reflected blocks.** The list of rows is arbitrary. -/
theorem no_sit {rows : List Row} (V : N857Enc.TextUnsat (text nl rows)) (nc : ¬ c.HasCap 7)
    (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) : ¬ Sit c nl B R Z := fun S => by
  refine V nv (clauses nl rows) (parse_text nl rows) ⟨ν c (pt B R Z), fun cl h => ?_⟩
  obtain ⟨r, hr, rfl⟩ := List.mem_map.mp (List.mem_filter.mp h).1
  exact S.row_true nc oct r (List.mem_filter.mp hr).2

end Five

#print axioms Five.no_sit
