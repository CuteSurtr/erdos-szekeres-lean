import GeoAng.EdgeSem
import Ang.Compose

/-!
# Shifts, reflections and supporting edges
-/

namespace Ang.Geo
open ErdosSzekeres Real HT.Geo
open ErdosSzekeres.Omission EncB

namespace Conf
variable {n t m : ℕ} (C : Conf n t m)

/-- General position in terms of residues. -/
theorem orient_ne_of_mod {a b d : ℕ} (hab : a % n ≠ b % n) (had : a % n ≠ d % n) (hbd : b % n ≠ d % n) :
    orient (C.P a) (C.P b) (C.P d) ≠ 0 := by
  have hn := C.npos
  have h := C.gp' (Nat.mod_lt a hn) (Nat.mod_lt b hn) (Nat.mod_lt d hn) hab had hbd
  rwa [C.P_mod, C.P_mod, C.P_mod] at h

theorem mod_add_ne {a b s : ℕ} (ha : a < n) (hb : b < n) (hab : a ≠ b) : (a + s) % n ≠ (b + s) % n := by
  intro he
  have h1 := Nat.mod_add_div (a + s) n
  have h2 := Nat.mod_add_div (b + s) n
  rw [he] at h1
  rcases Nat.lt_trichotomy ((a + s) / n) ((b + s) / n) with hlt | heq | hgt
  · have := Nat.mul_le_mul_left n (Nat.succ_le_of_lt hlt)
    rw [Nat.mul_succ] at this
    omega
  · rw [heq] at h1; omega
  · have := Nat.mul_le_mul_left n (Nat.succ_le_of_lt hgt)
    rw [Nat.mul_succ] at this
    omega

/-- Start the labels at `s`. -/
noncomputable def shift (s : ℕ) : Conf n t m where
  θ := fun q => C.θ (q + s)
  r := fun q => C.r (q + s)
  rpos := fun q => C.rpos _
  mono := fun a b h => C.mono (by omega)
  θt := fun q => by rw [show q + (t : ℤ) + s = (q + s) + t by ring, C.θt]
  rt := fun q => by rw [show q + (t : ℤ) + s = (q + s) + t by ring, C.rt]
  nt := C.nt
  mpos := C.mpos
  tpos := C.tpos
  gp := by
    intro a b d ha hb hd hab had hbd
    have h := C.orient_ne_of_mod (a := a + s) (b := b + s) (d := d + s) (mod_add_ne ha hb hab) (mod_add_ne ha hd had)
      (mod_add_ne hb hd hbd)
    unfold P at h
    push_cast at h
    exact h

theorem shift_P (s : ℕ) (q : ℤ) : (C.shift s).P q = C.P (q + s) := rfl

theorem shift_T (s : ℕ) {a b d : ℕ} : (C.shift s).T a b d ↔ C.T (a + s) (b + s) (d + s) := by
  unfold T
  rw [shift_P, shift_P, shift_P]
  push_cast
  exact Iff.rfl

theorem θ_sub_t (q : ℤ) : C.θ (q - t) = C.θ q - 2 * π / m := by
  have := C.θt (q - t)
  rw [sub_add_cancel] at this
  linarith

theorem r_sub_t (q : ℤ) : C.r (q - t) = C.r q := by
  have := C.rt (q - t)
  rw [sub_add_cancel] at this
  exact this.symm

theorem P_sub (a x : ℕ) (hx : x ≤ n) : C.P ((a : ℤ) - x) = C.P ((a + n - x : ℕ) : ℤ) := by
  have h := C.P_add_n ((a : ℤ) - x)
  rw [← h]
  congr 1
  rw [Nat.cast_sub (by omega)]
  push_cast
  ring

theorem orient_neg_angle (r₁ r₂ r₃ x y z : ℝ) :
    orient (pol r₁ (-x)) (pol r₂ (-y)) (pol r₃ (-z)) = -orient (pol r₁ x) (pol r₂ y) (pol r₃ z) := by
  rw [orient_eq, orient_eq]
  simp only [br_pol, neg_sub_neg]
  have e : ∀ u v : ℝ, sin (u - v) = -sin (v - u) := fun u v => by rw [← sin_neg, neg_sub]
  rw [e x y, e y z, e z x]
  ring

/-- Reflect the labels: `q ↦ a - q`. -/
noncomputable def reflect (a : ℕ) : Conf n t m where
  θ := fun q => -C.θ (a - q)
  r := fun q => C.r (a - q)
  rpos := fun q => C.rpos _
  mono := fun u v h => neg_lt_neg (C.mono (by omega))
  θt := fun q => by
    rw [show (a : ℤ) - (q + t) = (a - q) - t by ring, C.θ_sub_t]
    ring
  rt := fun q => by rw [show (a : ℤ) - (q + t) = (a - q) - t by ring, C.r_sub_t]
  nt := C.nt
  mpos := C.mpos
  tpos := C.tpos
  gp := by
    intro x y z hx hy hz hxy hxz hyz
    rw [orient_neg_angle, neg_ne_zero]
    change orient (C.P ((a : ℤ) - x)) (C.P ((a : ℤ) - y)) (C.P ((a : ℤ) - z)) ≠ 0
    rw [C.P_sub a x hx.le, C.P_sub a y hy.le, C.P_sub a z hz.le]
    have key : ∀ {u v : ℕ}, u < n → v < n → u ≠ v → (a + n - u) % n ≠ (a + n - v) % n := by
      intro u v hu hv huv he
      have h1 := Nat.mod_add_div (a + n - u) n
      have h2 := Nat.mod_add_div (a + n - v) n
      rw [he] at h1
      rcases Nat.lt_trichotomy ((a + n - u) / n) ((a + n - v) / n) with hlt | heq | hgt
      · have := Nat.mul_le_mul_left n (Nat.succ_le_of_lt hlt)
        rw [Nat.mul_succ] at this
        omega
      · rw [heq] at h1; omega
      · have := Nat.mul_le_mul_left n (Nat.succ_le_of_lt hgt)
        rw [Nat.mul_succ] at this
        omega
    exact C.orient_ne_of_mod (key hx hy hxy) (key hx hz hxz) (key hy hz hyz)

theorem reflect_T (a : ℕ) {x y z : ℕ} (hx : x ≤ n) (hy : y ≤ n) (hz : z ≤ n) :
    (C.reflect a).T x y z ↔ C.T (a + n - y) (a + n - x) (a + n - z) := by
  unfold T
  change 0 < orient (pol _ (-C.θ (a - x))) (pol _ (-C.θ (a - y))) (pol _ (-C.θ (a - z))) ↔ _
  rw [orient_neg_angle]
  change 0 < -orient (C.P ((a : ℤ) - x)) (C.P ((a : ℤ) - y)) (C.P ((a : ℤ) - z)) ↔ _
  rw [C.P_sub a x hx, C.P_sub a y hy, C.P_sub a z hz]
  have e : ∀ u v w : Point, -orient u v w = orient v u w := fun u v w => by unfold orient; ring
  rw [e]

/-- The points of the reflected configuration. -/
theorem reflect_P (a : ℕ) (q : ℕ) (hq : q ≤ n) :
    (C.reflect a).P q = ![C.P ((a + n - q : ℕ) : ℤ) 0, -C.P ((a + n - q : ℕ) : ℤ) 1] := by
  rw [← C.P_sub a q hq]
  ext i
  fin_cases i
  · change C.r (a - q) * cos (-C.θ (a - q)) = C.r (a - q) * cos (C.θ (a - q))
    rw [cos_neg]
  · change C.r (a - q) * sin (-C.θ (a - q)) = -(C.r (a - q) * sin (C.θ (a - q)))
    rw [sin_neg]; ring

end Conf

/-! ## The half-turn parameters -/

theorem fits_half (C : Conf 34 17 2) : Fits half C := by
  have hθ17 : ∀ q : ℤ, C.θ (q + 17) = C.θ q + π := by
    intro q
    have := C.θt q
    push_cast at this
    rw [this]
    ring
  have key : ∀ a b : ℕ, a < b → b < 34 → (b - a < 17 → 0 < br (C.P a) (C.P b)) ∧ (b - a = 17 → br (C.P a) (C.P b) = 0) ∧
      (17 < b - a → br (C.P a) (C.P b) < 0) := by
    intro a b hab hb
    refine ⟨fun h => ?_, fun h => ?_, fun h => ?_⟩
    · refine C.br_pos_of _ _ (by exact_mod_cast hab) ?_
      have : C.θ b < C.θ ((a : ℤ) + 17) := C.mono (by omega)
      rw [hθ17] at this
      linarith
    · rw [C.br_P]
      have : (b : ℤ) = (a : ℤ) + 17 := by omega
      rw [this, hθ17, add_sub_cancel_left, sin_pi, mul_zero]
    · by_contra hn
      have h0 : br (C.P a) (C.P b) ≠ 0 := by
        intro h0
        rw [C.br_P] at h0
        have h1 : C.θ ((a : ℤ) + 17) < C.θ b := C.mono (by omega)
        have h2 : C.θ b < C.θ ((a : ℤ) + (34 : ℕ)) := C.mono (by push_cast; omega)
        rw [hθ17] at h1
        rw [C.θ_add_n] at h2
        have hs : sin (C.θ b - C.θ a) < 0 := by
          have e : sin (C.θ b - C.θ a) = -sin (C.θ b - C.θ a - π) := by rw [sin_sub_pi, neg_neg]
          rw [e, neg_neg_iff_pos]
          exact sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
        have := mul_neg_of_pos_of_neg (mul_pos (C.rpos a) (C.rpos b)) hs
        linarith
      have hpos : 0 < br (C.P a) (C.P b) := lt_of_le_of_ne (not_lt.1 hn) (Ne.symm h0)
      have hgap := C.gap_lt_pi a b (by push_cast; omega) hpos
      have h1 : C.θ ((a : ℤ) + 17) < C.θ b := C.mono (by omega)
      rw [hθ17] at h1
      linarith
  refine ⟨?_⟩
  intro a b ha hb
  change a < 34 at ha
  change b < 34 at hb
  simp only [half, Bool.and_eq_true, decide_eq_true_eq]
  rcases Nat.lt_trichotomy a b with hab | rfl | hab
  · obtain ⟨k1, k2, k3⟩ := key a b hab hb
    have hd : (b + 34 - a) % 34 = b - a := by
      rw [show b + 34 - a = (b - a) + 34 by omega, Nat.add_mod_right, Nat.mod_eq_of_lt (by omega)]
    rw [hd]
    constructor
    · rintro ⟨h1, h2⟩
      exact k1 h2
    · intro h
      refine ⟨by omega, ?_⟩
      by_contra hn
      rcases Nat.lt_or_ge 17 (b - a) with h17 | h17
      · linarith [k3 h17]
      · linarith [k2 (by omega)]
  · have : br (C.P a) (C.P a) = 0 := by unfold br; ring
    rw [this]
    simp
  · obtain ⟨k1, k2, k3⟩ := key b a hab ha
    have hd : (b + 34 - a) % 34 = 34 - (a - b) := by
      rw [show b + 34 - a = 34 - (a - b) by omega, Nat.mod_eq_of_lt (by omega)]
    rw [hd, br_swap]
    constructor
    · rintro ⟨h1, h2⟩
      have := k3 (by omega)
      linarith
    · intro h
      refine ⟨by omega, ?_⟩
      by_contra hn
      rcases Nat.lt_or_ge (a - b) 17 with h17 | h17
      · linarith [k1 h17]
      · linarith [k2 (by omega)]

/-- A supporting pair of the points outside the used orbits (labels modulo `34`). -/
structure Sup (C : Conf 34 17 2) (U : List ℕ) (x y : ℕ) : Prop where
  hx : x % 34 ∈ half.free U
  hy : y % 34 ∈ half.free U
  ne : x % 34 ≠ y % 34
  h : ∀ z ∈ half.free U, z ≠ x % 34 → z ≠ y % 34 → C.T x y z

namespace Sup
variable {C : Conf 34 17 2} {U U' : List ℕ} {x y x' y' : ℕ}

theorem congr (h : Sup C U x y) (hx : x % 34 = x' % 34) (hy : y % 34 = y' % 34) : Sup C U x' y' := by
  refine ⟨hx ▸ h.hx, hy ▸ h.hy, by rw [← hx, ← hy]; exact h.ne, ?_⟩
  intro z hz hzx hzy
  have hz34 : z % 34 = z := Nat.mod_eq_of_lt (mem_free.1 hz).1
  have := h.h z hz (by rw [hx]; exact hzx) (by rw [hy]; exact hzy)
  rw [← C.T_mod, hx, hy, C.T_mod] at this
  exact this

theorem rot (h : Sup C U x y) : Sup C U (x + 17) (y + 17) := by
  have fr : ∀ w : ℕ, (w + 17) % 34 ∈ half.free U ↔ w % 34 ∈ half.free U := by
    intro w
    have := free_shift half_ok (U := U) (z := w % 34) (Nat.mod_lt _ (by decide))
    rw [show (w + 17) % 34 = (w % 34 + half.t) % half.n by rw [show half.t = 17 from rfl, show half.n = 34 from rfl]; omega]
    exact this
  refine ⟨(fr x).2 h.hx, (fr y).2 h.hy, ?_, ?_⟩
  · have := h.ne; omega
  · intro z hz hzx hzy
    have hz34 : z < 34 := (mem_free.1 hz).1
    have hz' : (z + 17) % 34 ∈ half.free U := (fr z).2 (by rw [Nat.mod_eq_of_lt hz34]; exact hz)
    have hT := h.h _ hz' (by omega) (by omega)
    have h2 := C.T_shift (a := x) (b := y) (d := (z + 17) % 34)
    rw [← h2, C.T_mod] at hT
    rw [← C.T_mod]
    rw [← C.T_mod] at hT
    rwa [show ((z + 17) % 34 + 17) % 34 = z % 34 by omega] at hT

theorem shift {s : ℕ} (h : Sup C U (x + s) (y + s)) (hf : ∀ z, z < 34 → (z ∈ half.free U' ↔ (z + s) % 34 ∈ half.free U)) :
    Sup (C.shift s) U' x y := by
  have e : ∀ w : ℕ, (w % 34 + s) % 34 = (w + s) % 34 := fun w => by omega
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [hf _ (Nat.mod_lt _ (by decide)), e]; exact h.hx
  · rw [hf _ (Nat.mod_lt _ (by decide)), e]; exact h.hy
  · have := h.ne; omega
  · intro z hz hzx hzy
    have hz34 : z < 34 := (mem_free.1 hz).1
    rw [C.shift_T]
    have hT := h.h _ ((hf z hz34).1 hz) (by omega) (by omega)
    rw [← C.T_mod] at hT ⊢
    rwa [Nat.mod_mod] at hT

theorem reflect {a : ℕ} (hxl : x ≤ 34) (hyl : y ≤ 34) (h : Sup C U (a + 34 - y) (a + 34 - x))
    (hf : ∀ z, z < 34 → (z ∈ half.free U' ↔ (a + 34 - z) % 34 ∈ half.free U)) : Sup (C.reflect a) U' x y := by
  have e : ∀ w : ℕ, w ≤ 34 → (a + 34 - w % 34) % 34 = (a + 34 - w) % 34 := fun w hw => by omega
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [hf _ (Nat.mod_lt _ (by decide)), e x hxl]; exact h.hy
  · rw [hf _ (Nat.mod_lt _ (by decide)), e y hyl]; exact h.hx
  · have := h.ne; omega
  · intro z hz hzx hzy
    have hz34 : z < 34 := (mem_free.1 hz).1
    rw [C.reflect_T a hxl hyl hz34.le]
    have hT := h.h _ ((hf z hz34).1 hz) (by omega) (by omega)
    rw [← C.T_mod] at hT ⊢
    rwa [Nat.mod_mod] at hT

end Sup
end Ang.Geo
