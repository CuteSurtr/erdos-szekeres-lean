import GeoTri.EdgeTri
import Tri.Compose

/-!
# Supporting pairs of threefold configurations under shifts and reflections
-/

namespace Tri.Geo
open ErdosSzekeres Real HT.Geo Ang.Geo
open ErdosSzekeres.Omission EncB

/-- A generic configuration fits the threefold parameters. -/
theorem fits_tri (C : Conf 33 11 3) (hne : ∀ a b : ℕ, a < 33 → b < 33 → a ≠ b → br (C.P a) (C.P b) ≠ 0) :
    Fits tri33 C := by
  have hθ11 : ∀ q : ℤ, C.θ (q + 11) = C.θ q + 2 * π / 3 := by
    intro q
    have := C.θt q
    push_cast at this
    exact this
  have hθ22 : ∀ q : ℤ, C.θ (q + 22) = C.θ q + 4 * π / 3 := by
    intro q
    rw [show q + 22 = (q + 11) + 11 by ring, hθ11, hθ11]
    ring
  have key : ∀ a b : ℕ, a < b → b < 33 → (b - a ≤ 11 → 0 < br (C.P a) (C.P b)) ∧ (22 ≤ b - a → ¬0 < br (C.P a) (C.P b)) := by
    intro a b hab hb
    refine ⟨fun h => ?_, fun h hpos => ?_⟩
    · refine C.br_pos_of _ _ (by exact_mod_cast hab) ?_
      have : C.θ b ≤ C.θ ((a : ℤ) + 11) := C.mono.monotone (by omega)
      rw [hθ11] at this
      linarith [pi_pos]
    · have hgap := C.gap_lt_pi a b (by push_cast; omega) hpos
      have h1 : C.θ ((a : ℤ) + 22) ≤ C.θ b := C.mono.monotone (by omega)
      rw [hθ22] at h1
      linarith [pi_pos]
  refine ⟨?_, hne⟩
  intro a b v ha hb hk
  change a < 33 at ha
  change b < 33 at hb
  simp only [tri33] at hk
  rcases Nat.lt_trichotomy a b with hab | rfl | hab
  · obtain ⟨k1, k2⟩ := key a b hab hb
    have hd : (b + 33 - a) % 33 = b - a := by
      rw [show b + 33 - a = (b - a) + 33 by omega, Nat.add_mod_right, Nat.mod_eq_of_lt (by omega)]
    rw [hd, if_neg (by omega)] at hk
    split at hk
    · rename_i h
      have := Option.some.inj hk
      subst this
      simp [k1 h]
    · split at hk
      · rename_i h
        have := Option.some.inj hk
        subst this
        simpa using k2 h
      · exact absurd hk (by simp)
  · have hd : (a + 33 - a) % 33 = 0 := by rw [show a + 33 - a = 33 by omega]
    rw [hd, if_pos rfl] at hk
    have := Option.some.inj hk
    subst this
    have : br (C.P a) (C.P a) = 0 := by unfold br; ring
    rw [this]
    simp
  · obtain ⟨k1, k2⟩ := key b a hab ha
    have hd : (b + 33 - a) % 33 = 33 - (a - b) := by
      rw [show b + 33 - a = 33 - (a - b) by omega, Nat.mod_eq_of_lt (by omega)]
    rw [hd, if_neg (by omega)] at hk
    have h0 := hne b a hb ha (by omega)
    rw [br_swap]
    split at hk
    · rename_i h
      have := Option.some.inj hk
      subst this
      have := k2 (by omega)
      have hneg : br (C.P b) (C.P a) < 0 := lt_of_le_of_ne (not_lt.1 this) h0
      simp [hneg]
    · split at hk
      · rename_i h
        have := Option.some.inj hk
        subst this
        have := k1 (by omega)
        simpa using this.le
      · exact absurd hk (by simp)

/-- A supporting pair of the points outside the used orbits (labels modulo `33`). -/
structure Sup (C : Conf 33 11 3) (U : List ℕ) (x y : ℕ) : Prop where
  hx : x % 33 ∈ tri33.free U
  hy : y % 33 ∈ tri33.free U
  ne : x % 33 ≠ y % 33
  h : ∀ z ∈ tri33.free U, z ≠ x % 33 → z ≠ y % 33 → C.T x y z

namespace Sup
variable {C : Conf 33 11 3} {U U' : List ℕ} {x y x' y' : ℕ}

theorem congr (h : Sup C U x y) (hx : x % 33 = x' % 33) (hy : y % 33 = y' % 33) : Sup C U x' y' := by
  refine ⟨hx ▸ h.hx, hy ▸ h.hy, by rw [← hx, ← hy]; exact h.ne, ?_⟩
  intro z hz hzx hzy
  have hz33 : z % 33 = z := Nat.mod_eq_of_lt (mem_free.1 hz).1
  have := h.h z hz (by rw [hx]; exact hzx) (by rw [hy]; exact hzy)
  rw [← C.T_mod, hx, hy, C.T_mod] at this
  exact this

theorem rot (h : Sup C U x y) : Sup C U (x + 11) (y + 11) := by
  have fr : ∀ w : ℕ, (w + 11) % 33 ∈ tri33.free U ↔ w % 33 ∈ tri33.free U := by
    intro w
    have := free_shift tri_ok (U := U) (z := w % 33) (Nat.mod_lt _ (by decide))
    rw [show (w + 11) % 33 = (w % 33 + tri33.t) % tri33.n by rw [show tri33.t = 11 from rfl, show tri33.n = 33 from rfl]; omega]
    exact this
  refine ⟨(fr x).2 h.hx, (fr y).2 h.hy, ?_, ?_⟩
  · have := h.ne; omega
  · intro z hz hzx hzy
    have hz33 : z < 33 := (mem_free.1 hz).1
    have hz' : (z + 22) % 33 ∈ tri33.free U := by
      rw [← fr]
      rw [show (z + 22 + 11) % 33 = z by omega]
      exact hz
    have hT := h.h _ hz' (by omega) (by omega)
    have h2 := C.T_shift (a := x) (b := y) (d := (z + 22) % 33)
    rw [← h2, C.T_mod] at hT
    rw [← C.T_mod]
    rw [← C.T_mod] at hT
    rwa [show ((z + 22) % 33 + 11) % 33 = z % 33 by omega] at hT

theorem rots (h : Sup C U x y) : ∀ j : ℕ, Sup C U (x + 11 * j) (y + 11 * j)
  | 0 => h
  | j + 1 => by
    have := (rots h j).rot
    rwa [show x + 11 * j + 11 = x + 11 * (j + 1) by ring, show y + 11 * j + 11 = y + 11 * (j + 1) by ring] at this

theorem shift {s : ℕ} (h : Sup C U (x + s) (y + s)) (hf : ∀ z, z < 33 → (z ∈ tri33.free U' ↔ (z + s) % 33 ∈ tri33.free U)) :
    Sup (C.shift s) U' x y := by
  have e : ∀ w : ℕ, (w % 33 + s) % 33 = (w + s) % 33 := fun w => by omega
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [hf _ (Nat.mod_lt _ (by decide)), e]; exact h.hx
  · rw [hf _ (Nat.mod_lt _ (by decide)), e]; exact h.hy
  · have := h.ne; omega
  · intro z hz hzx hzy
    have hz33 : z < 33 := (mem_free.1 hz).1
    rw [C.shift_T]
    have hT := h.h _ ((hf z hz33).1 hz) (by omega) (by omega)
    rw [← C.T_mod] at hT ⊢
    rwa [Nat.mod_mod] at hT

theorem reflect {a : ℕ} (hxl : x ≤ 33) (hyl : y ≤ 33) (h : Sup C U (a + 33 - y) (a + 33 - x))
    (hf : ∀ z, z < 33 → (z ∈ tri33.free U' ↔ (a + 33 - z) % 33 ∈ tri33.free U)) : Sup (C.reflect a) U' x y := by
  have e : ∀ w : ℕ, w ≤ 33 → (a + 33 - w % 33) % 33 = (a + 33 - w) % 33 := fun w hw => by omega
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [hf _ (Nat.mod_lt _ (by decide)), e x hxl]; exact h.hy
  · rw [hf _ (Nat.mod_lt _ (by decide)), e y hyl]; exact h.hx
  · have := h.ne; omega
  · intro z hz hzx hzy
    have hz33 : z < 33 := (mem_free.1 hz).1
    rw [C.reflect_T a hxl hyl hz33.le]
    have hT := h.h _ ((hf z hz33).1 hz) (by omega) (by omega)
    rw [← C.T_mod] at hT ⊢
    rwa [Nat.mod_mod] at hT

end Sup

/-- All edges of a layer are supporting pairs. -/
def Lay (C : Conf 33 11 3) (U L : List ℕ) : Prop := ∀ e ∈ tri33.layerEdges L, Sup C U e.1 e.2

theorem mem_free_nil {z : ℕ} : z ∈ tri33.free [] ↔ z < 33 := by
  rw [mem_free]
  simp [tri33]

theorem Lay.shift {C : Conf 33 11 3} {s : ℕ} {L L' : List ℕ} (h : Lay C [] L) (hm : matchShift s L L' = true) :
    Lay (C.shift s) [] L' := by
  intro e he
  simp only [matchShift, List.all_eq_true, List.any_eq_true, Bool.and_eq_true, beq_iff_eq] at hm
  obtain ⟨e', he', j, -, h1, h2⟩ := hm e he
  refine Sup.shift (U := []) ?_ (fun z hz => by rw [mem_free_nil, mem_free_nil]; omega)
  exact ((h e' he').rots j).congr h1 h2

theorem Lay.reflect {C : Conf 33 11 3} {a : ℕ} {U L L' : List ℕ} (h : Lay C U L) (hm : matchRefl a L L' = true)
    (hf : ∀ z, z < 33 → (z ∈ tri33.free U ↔ (a + 33 - z) % 33 ∈ tri33.free U)) : Lay (C.reflect a) U L' := by
  intro e he
  simp only [matchRefl, List.all_eq_true, List.any_eq_true, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hm
  obtain ⟨⟨b1, b2⟩, e', he', j, -, h1, h2⟩ := hm e he
  exact Sup.reflect (U := U) b1 b2 (((h e' he').rots j).congr h1 h2) hf

end Tri.Geo
