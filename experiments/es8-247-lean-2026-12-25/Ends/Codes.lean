import Five.Sit

/-! # The lemmas on the variables of `Five/Sound.lean` and `Five/Sit.lean` for names below 61 (there: below 51). The variables and the proofs are the same. -/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks ES8H3 EncB TwoCase TwoCase.B5M
open LockPts (Ch F E mx lit lit_sat tag_spec)
open SixPts (code t f)
open Five hiding ν_code t_sat f_sat g_sat L_sat G_sat H_sat tn tn' Gn Hn Gt Ht

namespace Ends

variable {n : ℕ} {c : Configuration n} {φ : ℕ → Fin n}

theorem ν_code {tag a b d : ℕ} (ha : a < 61) (hb : b < 61) (hd : d < 61) : ν c φ (code tag a b d) = true ↔ val c φ tag a b d := by
  have e1 : (code tag a b d - 1) % 64 = a := by unfold code; omega
  have e2 : (code tag a b d - 1) / 64 = b + 64 * (d + 64 * tag) := by unfold code; omega
  have e3 : (b + 64 * (d + 64 * tag)) / 64 = d + 64 * tag := by omega
  simp only [ν, decide_eq_true_eq]
  rw [e1, e2, e3, show (b + 64 * (d + 64 * tag)) % 64 = b by omega, show (d + 64 * tag) % 64 = d by omega,
    show (d + 64 * tag) / 64 = tag by omega]

theorem t_sat {q : Bool} {a b d : ℕ} (ha : a < 61) (hb : b < 61) (hd : d < 61) :
    LitSat (ν c φ) (t q a b d) ↔ c.cup (φ a) (φ b) (φ d) = q := by
  have h : ν c φ (code 0 a b d) = true ↔ c.cup (φ a) (φ b) (φ d) = true := ν_code ha hb hd
  rw [t, lit_sat (SixPts.code_pos _ _ _ _)]
  cases q
  · rw [← Bool.not_eq_true, h, Bool.not_eq_true]
  · exact h
theorem f_sat {s q : Bool} {j x r y : ℕ} (hj : 2 ≤ j) (hm : j ≤ mx q) (hx : x < 61) (hr : r < 61) (hy : y < 61) (r0 : r ≠ 0) :
    LitSat (ν c φ) (f s q j x r y) ↔ (F c φ q j x r y ↔ s = true) := by
  obtain ⟨h1, h2, h3⟩ := tag_spec q hj
  have h := ν_code (c := c) (φ := φ) (tag := 2 * j + q.toNat - 3) hx hr hy
  rw [val, if_pos (tag_lt q hm), SixPts.val, if_neg h1, if_neg r0, h2, h3] at h
  rw [f, lit_sat (SixPts.code_pos _ _ _ _), ← h]
  cases s <;> simp

theorem g_sat {s q : Bool} {j x y : ℕ} (hj : 2 ≤ j) (hm : j ≤ mx q) (hx : x < 61) (hy : y < 61) :
    LitSat (ν c φ) (f s q j x 0 y) ↔ (E c φ q j x y ↔ s = true) := by
  obtain ⟨h1, h2, h3⟩ := tag_spec q hj
  have h := ν_code (c := c) (φ := φ) (tag := 2 * j + q.toNat - 3) (b := 0) hx (by omega) hy
  rw [val, if_pos (tag_lt q hm), SixPts.val, if_neg h1, if_pos rfl, h2, h3] at h
  rw [f, lit_sat (SixPts.code_pos _ _ _ _), ← h]
  cases s <;> simp

theorem L_sat {s : Bool} {a b : ℕ} (ha : a < 61) (hb : b < 61) : LitSat (ν c φ) (L s a b) ↔ (φ a < φ b ↔ s = true) := by
  have h : ν c φ (code 11 a b 0) = true ↔ φ a < φ b := ν_code ha hb (by omega)
  rw [L, lit_sat (SixPts.code_pos _ _ _ _), ← h]
  cases s <;> simp

theorem G_sat {s q : Bool} {j r y : ℕ} (hj : j < 61) (hr : r < 61) (hy : y < 61) : LitSat (ν c φ) (G s q j r y) ↔ (GP c q j (φ r) (φ y) ↔ s = true) := by
  have h : ν c φ (code (12 + q.toNat) r y j) = true ↔ GP c q j (φ r) (φ y) := by cases q <;> exact ν_code hr hy hj
  rw [G, lit_sat (SixPts.code_pos _ _ _ _), ← h]
  cases s <;> simp

theorem H_sat {s q : Bool} {j r y : ℕ} (hj : j < 61) (hr : r < 61) (hy : y < 61) : LitSat (ν c φ) (H s q j r y) ↔ (HP c q j (φ r) (φ y) ↔ s = true) := by
  have h : ν c φ (code (14 + q.toNat) r y j) = true ↔ HP c q j (φ r) (φ y) := by cases q <;> exact ν_code hr hy hj
  rw [H, lit_sat (SixPts.code_pos _ _ _ _), ← h]
  cases s <;> simp

section
variable {φ : ℕ → Fin n} {q : Bool} {j a b d : ℕ}
theorem tn (ha : a < 61) (hb : b < 61) (hd : d < 61) (h : ¬ LitSat (ν c φ) (t (!q) a b d)) : c.cup (φ a) (φ b) (φ d) = q := by
  rw [t_sat ha hb hd] at h; cases q <;> simpa using h
theorem tn' (ha : a < 61) (hb : b < 61) (hd : d < 61) (h : ¬ LitSat (ν c φ) (t q a b d)) : c.cup (φ a) (φ b) (φ d) = !q := by
  rw [t_sat ha hb hd] at h; cases q <;> simpa using h
theorem Gn (hj : j < 61) (ha : a < 61) (hb : b < 61) (h : ¬ LitSat (ν c φ) (G false q j a b)) : GP c q j (φ a) (φ b) := by
  rw [G_sat hj ha hb] at h; simpa using h
theorem Hn (hj : j < 61) (ha : a < 61) (hb : b < 61) (h : ¬ LitSat (ν c φ) (H false q j a b)) : HP c q j (φ a) (φ b) := by
  rw [H_sat hj ha hb] at h; simpa using h
theorem Gt (hj : j < 61) (ha : a < 61) (hb : b < 61) (h : GP c q j (φ a) (φ b)) : LitSat (ν c φ) (G true q j a b) := (G_sat hj ha hb).mpr (iff_of_true h rfl)
theorem Ht (hj : j < 61) (ha : a < 61) (hb : b < 61) (h : HP c q j (φ a) (φ b)) : LitSat (ν c φ) (H true q j a b) := (H_sat hj ha hb).mpr (iff_of_true h rfl)
end

end Ends
