import Ends.Main
import Typed.Interval
import Typed.Kinds

/-!
# The general theorem in the heights and ranks of the frame, and its mirror image

`(r, j) ∈ O(v)` is `hgt (rootWord c v) (5 - r) < 7 - j`, `(r, j) ∈ I(v)` is `hgt (inWord c v) (5 - r) < 7 - j` (`TwoCase.Typed.lt_out`). `rank` counts points,
that is edges + 1.
-/

open ErdosSzekeres ErdosSzekeres.Omission ES8H3 TwoCase TwoCase.Typed
open Five (HP GP)
open ErdosSzekeres.Omission.ResidualRanks (rank)

namespace Ends

variable {n : ℕ}

/-- The edge `u v` begins a chain with `k ≥ 1` edges iff its rank is at least `k + 1`. -/
theorem hp_iff {c : Configuration n} {q : Bool} {k : ℕ} (hk : 1 ≤ k) {u v : Fin n} : HP c q k u v ↔ u < v ∧ k + 1 ≤ rank n c.cup q u v := by
  induction k, hk using Nat.le_induction generalizing u v with
  | base =>
    constructor
    · rintro ⟨g, C, rfl, rfl⟩; exact ⟨C.1 0 (by omega), rank_two (C.1 0 (by omega)) (g 1).isLt⟩
    · rintro ⟨h, -⟩; exact side_one (out := true) h
  | succ k hk ih =>
    constructor
    · rintro ⟨g, C, rfl, rfl⟩
      have h1 : g 0 < g 1 := C.1 0 (by omega)
      have h2 : g 1 < g 2 := C.1 1 (by omega)
      have h := (ih (u := g 1) (v := g 2)).mp ⟨fun m => g (m + 1), ⟨fun m hm => C.1 (m + 1) (by omega), fun m hm => C.2 (m + 1) (by omega)⟩, rfl, rfl⟩
      have := ErdosSzekeres.Omission.ResidualRanks.rank_growth n c.cup q (g 0) (g 1) (g 2) h1 h2 (g 2).isLt (C.2 0 (by omega))
      exact ⟨h1, by omega⟩
    · rintro ⟨h, r⟩
      obtain ⟨z, vz, zn, hz, e⟩ := next_col (n := n) (show u.val < v.val from h) v.isLt (by omega) r
      exact HP.next (w := ⟨z, zn⟩) hk (ih.mpr ⟨vz, hz⟩) h e

theorem gp_iff {c : Configuration n} {q : Bool} {k : ℕ} (hk : 1 ≤ k) {u v : Fin n} :
    GP c q k u v ↔ u < v ∧ k + 1 ≤ rank n (horizReflect c).cup q v.rev u.rev := by
  have h := HP.mir (c := horizReflect c) (q := q) (j := k) (u := v.rev) (v := u.rev) hk
  rw [horizReflect_horizReflect, Fin.rev_rev, Fin.rev_rev] at h
  rw [← h, hp_iff hk, Fin.rev_lt_rev]

/-- the cell `(r, j)` is in `O(v)` -/
def InO (c : Configuration n) (v : Fin n) (r j : ℕ) : Prop := hgt (rootWord c v) (5 - r) < 7 - j
/-- the cell `(r, j)` is in `I(v)` -/
def InI (c : Configuration n) (v : Fin n) (r j : ℕ) : Prop := hgt (inWord c v) (5 - r) < 7 - j

theorem inO_iff {c : Configuration n} {v : Fin n} {r j : ℕ} (r1 : 1 ≤ r) (r5 : r ≤ 5) (j1 : 1 ≤ j) (j6 : j ≤ 6) :
    InO c v r j ↔ ∃ w, HP c false r v w ∧ HP c true j v w := by
  rw [InO, lt_out c v (by omega) (by omega) (by omega), show 6 - (5 - r) = r + 1 by omega, show 8 - (7 - j) = j + 1 by omega]
  constructor
  · rintro ⟨w, vw, wn, a, b⟩; exact ⟨⟨w, wn⟩, (hp_iff r1).mpr ⟨vw, a⟩, (hp_iff j1).mpr ⟨vw, b⟩⟩
  · rintro ⟨w, a, b⟩; exact ⟨w, ((hp_iff r1).mp a).1, w.isLt, ((hp_iff r1).mp a).2, ((hp_iff j1).mp b).2⟩

theorem inI_iff {c : Configuration n} {v : Fin n} {r j : ℕ} (r1 : 1 ≤ r) (r5 : r ≤ 5) (j1 : 1 ≤ j) (j6 : j ≤ 6) :
    InI c v r j ↔ ∃ w, GP c false r w v ∧ GP c true j w v := by
  refine Iff.trans (inO_iff (c := horizReflect c) (v := v.rev) r1 r5 j1 j6) ?_
  have key {q : Bool} {k : ℕ} (hk : 1 ≤ k) (w : Fin n) : HP (horizReflect c) q k v.rev w ↔ GP c q k w.rev v := by
    rw [HP.mir hk, horizReflect_horizReflect, Fin.rev_rev]
  constructor
  · rintro ⟨w, a, b⟩; exact ⟨w.rev, (key r1 w).mp a, (key j1 w).mp b⟩
  · rintro ⟨w, a, b⟩; exact ⟨w.rev, (key r1 _).mpr (by rwa [Fin.rev_rev]), (key j1 _).mpr (by rwa [Fin.rev_rev])⟩

/-- **An atom in the frame**: a cell of a word, or a bound on the ranks of the edge `v y`. -/
def Atom.At (c : Configuration n) (v y : Fin n) (a : Atom) : Prop :=
  if a.free then (if a.out then InO c (if a.y then y else v) a.r a.j else InI c (if a.y then y else v) a.r a.j)
  else if a.out then a.r + 1 ≤ rank n c.cup false v y ∧ a.j + 1 ≤ rank n c.cup true v y
  else a.r + 1 ≤ rank n (horizReflect c).cup false y.rev v.rev ∧ a.j + 1 ≤ rank n (horizReflect c).cup true y.rev v.rev

/-- `1 ≤ r ≤ 5`, `1 ≤ j ≤ 6`; an atom about the edge `v y` is about its beginning at `v` or its end at `y` -/
def Atom.ok (a : Atom) : Bool := decide (1 ≤ a.r ∧ a.r ≤ 5 ∧ 1 ≤ a.j ∧ a.j ≤ 6 ∧ (a.free = true ∨ a.y = !a.out))

theorem Atom.at_iff {c : Configuration n} {v y : Fin n} (lt : v < y) {a : Atom} (h : a.ok = true) : a.At c v y ↔ a.Holds c v y := by
  obtain ⟨r1, r5, j1, j6, h⟩ := of_decide_eq_true h
  obtain ⟨f, e, o, r, j⟩ := a
  unfold Atom.At Atom.Holds Side
  cases f
  · obtain rfl : e = !o := h.resolve_left (by simp)
    cases o
    · simp [gp_iff r1, gp_iff j1, lt]
    · simp [hp_iff r1, hp_iff j1, lt]
  · cases o
    · simp only [if_true, Bool.false_eq_true, if_false]; exact inI_iff r1 r5 j1 j6
    · simp only [if_true]; exact inO_iff r1 r5 j1 j6

/-- **The general theorem for the frame.** For a fact `pos → neg` with an unsatisfiable text and `v < y`: if all atoms of `pos` hold, some atom of `neg` holds. -/
theorem fact_at {pos neg : List Atom} {rows : List Five.Row} (V : N857Enc.TextUnsat (text pos neg rows)) (hp : pos.all Atom.ok = true) (hn : neg.all Atom.ok = true)
    {c : Configuration n} (nc : ¬ c.HasCap 7) (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) {v y : Fin n} (lt : v < y) (H : ∀ a ∈ pos, a.At c v y) :
    ∃ a ∈ neg, a.At c v y := by
  have hf : pos.all Atom.fine = true := List.all_eq_true.mpr fun a m => by
    obtain ⟨r1, -, j1, -, h⟩ := of_decide_eq_true (List.all_eq_true.mp hp a m)
    exact decide_eq_true ⟨r1, j1, h⟩
  obtain ⟨a, m, h⟩ := fact V nc oct lt hf fun a m => (Atom.at_iff lt (List.all_eq_true.mp hp a m)).mp (H a m)
  exact ⟨a, m, (Atom.at_iff lt (List.all_eq_true.mp hn a m)).mpr h⟩

/-! ### The mirror image: `v` and `y`, `I` and `O` change places -/

theorem inO_mir {c : Configuration n} {v : Fin n} {r j : ℕ} : InO (horizReflect c) v.rev r j ↔ InI c v r j := Iff.rfl
theorem inI_mir {c : Configuration n} {v : Fin n} {r j : ℕ} : InI (horizReflect c) v.rev r j ↔ InO c v r j := by rw [InI, inWord_mirror, InO]

def Atom.mir (a : Atom) : Atom := { a with y := !a.y, out := !a.out }

theorem Atom.at_mir {c : Configuration n} {v y : Fin n} {a : Atom} : a.At (horizReflect c) y.rev v.rev ↔ a.mir.At c v y := by
  obtain ⟨f, e, o, r, j⟩ := a
  unfold Atom.At Atom.mir
  cases f <;> cases e <;> cases o <;> simp [inO_mir, inI_mir, horizReflect_horizReflect]

/-- **The general theorem, mirror image.** -/
theorem fact_mir {pos neg : List Atom} {rows : List Five.Row} (V : N857Enc.TextUnsat (text pos neg rows)) (hp : pos.all Atom.ok = true) (hn : neg.all Atom.ok = true)
    {c : Configuration n} (nc' : ¬ (horizReflect c).HasCap 7) (oct' : ¬ HasConvexNGon 8 (Finset.univ.image (horizReflect c).point)) {v y : Fin n} (lt : v < y)
    (H : ∀ a ∈ pos, a.mir.At c v y) : ∃ a ∈ neg, a.mir.At c v y := by
  obtain ⟨a, m, h⟩ := fact_at V hp hn nc' oct' (Fin.rev_lt_rev.mpr lt) fun a m => Atom.at_mir.mpr (H a m)
  exact ⟨a, m, Atom.at_mir.mp h⟩

end Ends

#print axioms Ends.fact_at
#print axioms Ends.fact_mir
