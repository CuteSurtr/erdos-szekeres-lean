import TwoCase.Window
import ES8H3.HorizReflect

/-!
# Reversal: the mirror image of a labelled system

The mirror image of the points (`x ↦ -x`) keeps caps and cups and reverses the order. The heights of a word are turned by
180 degrees and complemented; its letters `l` become `A + B + 1 - l`. So every valid family has a valid mirror family.
-/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.Subsets ES301Rows ES8H3

namespace TwoCase

variable {n : ℕ} {c : Configuration n} {A B : ℕ} {w : Fin n → List ℕ} {f : Fin n → Fin n → ℕ × ℕ}

/-- The reversed word. -/
def rev (B : ℕ) (w : List ℕ) : List ℕ := (w.map fun x => B - x).reverse

theorem hgt_rev {w : List ℕ} (h : w.length = A) {i : ℕ} (hi : i < A) : hgt (rev B w) i = B - hgt w (A - 1 - i) := by
  have h1 : i < (rev B w).length := by simp [rev, h, hi]
  have h2 : A - 1 - i < w.length := by omega
  rw [hgt, hgt, List.getD_eq_getElem _ _ h1, List.getD_eq_getElem _ _ h2]
  simp [rev, h]

theorem isWord_rev {w : List ℕ} (h : IsWord A B w) : IsWord A B (rev B w) := by
  have hl : (rev B w).length = A := by simp [rev, h.len]
  have out {i : ℕ} (hi : ¬ i < A) : hgt (rev B w) i = 0 := by
    rw [hgt, List.getD_eq_default _ _ (by omega)]
  refine ⟨hl, fun i j ij => ?_, fun i => ?_⟩
  · by_cases hj : j < A
    · rw [hgt_rev h.len hj, hgt_rev h.len (by omega)]
      have := h.anti (A - 1 - j) (A - 1 - i) (by omega)
      omega
    · rw [out hj]; exact Nat.zero_le _
  · by_cases hi : i < A
    · rw [hgt_rev h.len hi]; omega
    · rw [out hi]; exact Nat.zero_le _

theorem LSys.reverse (S : LSys c A B w f) :
    LSys (horizReflect c) A B (fun v => rev B (w v.rev))
      (fun u v => (A - 1 - (f v.rev u.rev).1, B + 1 - (f v.rev u.rev).2)) := by
  have col {u v : Fin n} (uv : u < v) : (f u v).1 < A := by
    have := S.source uv; have := S.target uv
    exact (S.word v).len ▸ hgt_pos_lt (by omega)
  have R {u v : Fin n} (uv : u < v) : v.rev < u.rev := Fin.rev_lt_rev.mpr uv
  refine ⟨fun v => isWord_rev (S.word _), fun {u v} uv => ?_, fun {u v} uv => ?_, fun {u v z} uv vz h => ?_,
    fun {u v z} uv vz h => ?_⟩
  · have a := col (R uv); have b := S.target (R uv); have d := (S.word u.rev).le (f v.rev u.rev).1
    dsimp only
    rw [hgt_rev (S.word _).len (by omega), show A - 1 - (A - 1 - (f v.rev u.rev).1) = (f v.rev u.rev).1 by omega]
    have := S.source (R uv); omega
  · have a := col (R uv); have b := S.source (R uv); have d := S.target (R uv); have := (S.word u.rev).le (f v.rev u.rev).1
    dsimp only
    rw [hgt_rev (S.word _).len (by omega), show A - 1 - (A - 1 - (f v.rev u.rev).1) = (f v.rev u.rev).1 by omega]
    omega
  · rw [horizReflect_cup] at h
    have := S.cap (R vz) (R uv) h
    have := col (R uv); have := col (R vz)
    dsimp only; omega
  · rw [horizReflect_cup] at h
    have := S.cup (R vz) (R uv) h
    have := (S.target (R uv)).trans ((S.word u.rev).le _); have := (S.target (R vz)).trans ((S.word v.rev).le _)
    dsimp only; omega

/-- The mirror image of a valid family is valid. -/
theorem Valid.reverse {F : List ℕ → Bool} {m : ℕ} (h : Valid A B F m) : Valid A B (fun w => F (rev B w)) m :=
  fun n c _ _ oct S hF => h n (horizReflect c) _ _ (horizReflect_no_gon c oct) S.reverse fun v => hF v.rev

end TwoCase
