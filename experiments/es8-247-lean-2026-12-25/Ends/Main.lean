import Ends.Sound

/-! # The general theorem for facts about the two ends of an edge -/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks ES8H3 EncB TwoCase TwoCase.B5M
open LockPts (mx)

namespace Ends

variable {n : ℕ} {c : Configuration n}

/-- The text parses to the clauses. -/
theorem parse_text (pos neg : List Atom) (rows : List Five.Row) : parseDimacs (text pos neg rows) = some (Five.nv, clauses pos neg rows) :=
  parseDimacs_render Five.nv (clauses pos neg rows) fun cl h l hl => by
    simpa using List.all_eq_true.mp (List.mem_filter.mp h).2 l hl

theorem no_sit {pos neg : List Atom} {rows : List Five.Row} (V : N857Enc.TextUnsat (text pos neg rows)) (nc : ¬ c.HasCap 7)
    (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) (φ : ℕ → Fin n) : ¬ Sit c pos neg φ := fun S => by
  refine V Five.nv (clauses pos neg rows) (parse_text pos neg rows) ⟨Five.ν c φ, fun cl h => ?_⟩
  obtain ⟨r, hr, rfl⟩ := List.mem_map.mp (List.mem_filter.mp h).1
  exact S.row_true nc oct r (List.mem_filter.mp hr).2

/-- the lengths of an atom are at least one, and an atom about the edge `v y` itself is about its beginning at `v` or its end at `y` -/
def Atom.fine (a : Atom) : Bool := decide (1 ≤ a.r ∧ 1 ≤ a.j ∧ (a.free = true ∨ a.y = !a.out))

/-- the points of the names: `g i q` is the chain of colour `q` of the atom number `i`, counted from the end -/
def pt (v y : Fin n) (g : ℕ → Bool → ℕ → Fin n) (x : ℕ) : Fin n :=
  if x < 2 then v else if x = 2 then y else
    if (x - 3) % 10 = 0 then g ((x - 3) / 10) false 1 else if (x - 3) % 10 < 5 then g ((x - 3) / 10) false ((x - 3) % 10 + 1) else g ((x - 3) / 10) true ((x - 3) % 10 - 3)

/-- **The general theorem.** Let `c` have no 7-cap and no convex octagon, and let `v < y`. If the text of the fact `pos → neg` is unsatisfiable for some list of
rows and all atoms of `pos` hold for `v`, `y`, then some atom of `neg` holds. The lists `pos`, `neg` and `rows` are arbitrary (every atom `fine`). -/
theorem fact {pos neg : List Atom} {rows : List Five.Row} (V : N857Enc.TextUnsat (text pos neg rows)) (nc : ¬ c.HasCap 7)
    (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) {v y : Fin n} (lt : v < y) (hf : pos.all Atom.fine = true) (H : ∀ a ∈ pos, a.Holds c v y) :
    ∃ a ∈ neg, a.Holds c v y := by
  by_contra N
  push_neg at N
  have ch (i : ℕ) : ∃ g : Bool → ℕ → Fin n, ∀ A, pos[i]? = some A → (∀ q, Arm c A.out q (A.len q) (g q) ∧ g q 0 = if A.y then y else v) ∧
      g true 1 = g false 1 ∧ (A.free = false → g false 1 = if A.y then v else y) := by
    cases hA : pos[i]? with
    | none => exact ⟨fun _ _ => v, fun A h => by simp at h⟩
    | some A =>
      have m := List.mem_of_getElem? hA
      obtain ⟨r1, j1, -⟩ := of_decide_eq_true (List.all_eq_true.mp hf A m)
      have h := H A m
      unfold Atom.Holds at h
      split at h
      · obtain ⟨w, h1, h2⟩ := h
        obtain ⟨g, C, g0, g1⟩ := h1.arm
        obtain ⟨g', C', g0', g1'⟩ := h2.arm
        refine ⟨fun q => if q then g' else g, fun B e => ?_⟩
        obtain rfl : A = B := Option.some.inj e
        refine ⟨fun q => ?_, g1'.trans g1.symm, fun f => ?_⟩
        · cases q
          · exact ⟨C, g0⟩
          · exact ⟨C', g0'⟩
        · simp_all
      · obtain ⟨h1, h2⟩ := h
        obtain ⟨g, C, g0, g1⟩ := h1.arm
        obtain ⟨g', C', g0', g1'⟩ := h2.arm
        refine ⟨fun q => if q then g' else g, fun B e => ?_⟩
        obtain rfl : A = B := Option.some.inj e
        refine ⟨fun q => ?_, g1'.trans g1.symm, fun f => g1⟩
        cases q
        · exact ⟨C, g0⟩
        · exact ⟨C', g0'⟩
  choose g hg using ch
  have e1 : pt v y g 1 = v := rfl
  have e2 : pt v y g 2 = y := rfl
  refine no_sit V nc oct (pt v y g) ⟨lt, fun i A hA i4 q lm => ?_, N⟩
  obtain ⟨h1, h2, h3⟩ := hg i A hA
  obtain ⟨-, -, ha⟩ := of_decide_eq_true (List.all_eq_true.mp hf A (List.mem_of_getElem? hA))
  obtain ⟨C, C0⟩ := h1 q
  have key : ∀ m ≤ A.len q, pt v y g (A.nm i q m) = g i q m := by
    intro m hm
    unfold Atom.nm
    split
    · subst m
      rw [C0]; unfold Atom.fin; split <;> rfl
    split
    · subst m
      have : g i q 1 = g i false 1 := by cases q <;> [rfl; exact h2]
      rw [this]
      split
      · unfold pt
        rw [if_neg (by omega), if_neg (by omega), if_pos (by omega), show (3 + 10 * i - 3) / 10 = i by omega]
      · rename_i f
        rw [h3 (by simpa using f)]; unfold Atom.fin; split <;> rfl
    · cases q
      · have h5 : m ≤ 5 := hm.trans lm
        rw [Bool.toNat_false]; unfold pt
        rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_pos (by omega), show (2 + 10 * i + m + 4 * 0 - 3) / 10 = i by omega,
          show (2 + 10 * i + m + 4 * 0 - 3) % 10 + 1 = m by omega]
      · have h6 : m ≤ 6 := hm.trans lm
        rw [Bool.toNat_true]; unfold pt
        rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), show (2 + 10 * i + m + 4 * 1 - 3) / 10 = i by omega,
          show (2 + 10 * i + m + 4 * 1 - 3) % 10 - 3 = m by omega]
  refine ⟨fun m hm => ?_, fun m hm => ?_⟩
  · have := C.1 m hm
    rwa [← key m (by omega), ← key (m + 1) (by omega)] at this
  · have := C.2 m hm
    rwa [← key m (by omega), ← key (m + 1) (by omega), ← key (m + 2) (by omega)] at this

end Ends

#print axioms Ends.fact
