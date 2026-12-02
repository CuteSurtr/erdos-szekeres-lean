import Ang.Compose

/-!
# Finite checks on the canonical pieces (kernel evaluation of Boolean programs)
-/

namespace Ang
open EncB

/-- The edges of `L'`, shifted by `s`, are edges of `L` (up to the half-turn). -/
def matchShift (s : Nat) (L L' : List Nat) : Bool :=
  (half.layerEdges L').all fun e => (half.layerEdges L).any fun e' =>
    (e'.1 % 34 == (e.1 + s) % 34 && e'.2 % 34 == (e.2 + s) % 34) ||
      ((e'.1 + 17) % 34 == (e.1 + s) % 34 && (e'.2 + 17) % 34 == (e.2 + s) % 34)

/-- The reflected edges of `L'` are edges of `L` (up to the half-turn). -/
def matchRefl (a : Nat) (L L' : List Nat) : Bool :=
  (half.layerEdges L').all fun e => decide (e.1 ≤ 34) && decide (e.2 ≤ 34) && (half.layerEdges L).any fun e' =>
    (e'.1 % 34 == (a + 34 - e.2) % 34 && e'.2 % 34 == (a + 34 - e.1) % 34) ||
      ((e'.1 + 17) % 34 == (a + 34 - e.2) % 34 && (e'.2 + 17) % 34 == (a + 34 - e.1) % 34)

/-- The canonical hull shapes. -/
def canonHull : List (List Nat) := canonHex ++ (rng 1 9).map fun a => [0, a]

/-! ### Membership in `combos` and `secondLayers` -/

theorem combos_mem : ∀ {s lo hi : Nat} {L : List Nat}, L.length = s → (∀ x ∈ L, lo ≤ x ∧ x < hi) →
    L.Pairwise (· < ·) → L ∈ combos s lo hi
  | 0, _, _, L, hl, _, _ => by
    rw [List.eq_nil_of_length_eq_zero hl]
    simp [combos]
  | _ + 1, _, _, [], hl, _, _ => by simp at hl
  | s + 1, lo, hi, x :: L, hl, hb, hp => by
    rw [List.pairwise_cons] at hp
    simp only [combos, List.mem_flatMap, List.mem_map, mem_rng]
    exact ⟨x, hb x (by simp), L, combos_mem (by simpa using hl)
      (fun y hy => ⟨hp.1 y hy, (hb y (by simp [hy])).2⟩) hp.2, rfl⟩

/-- Strictly increasing. -/
def incB : List Nat → Bool
  | [] => true
  | x :: l => l.all (fun y => Nat.blt x y) && incB l

theorem incB_pairwise : ∀ {L : List Nat}, incB L = true → L.Pairwise (· < ·)
  | [], _ => List.Pairwise.nil
  | x :: l, h => by
    simp only [incB, Bool.and_eq_true, List.all_eq_true] at h
    refine List.Pairwise.cons (fun y hy => ?_) (incB_pairwise h.2)
    have := h.1 y hy
    simpa [Nat.blt_eq] using this

/-- `L` is a second layer inside the parallelogram hull `0, a`. -/
def inSecond (a : Nat) (L : List Nat) : Bool :=
  (Nat.beq L.length 2 || Nat.beq L.length 3) && L.all (fun x => Nat.ble 1 x && Nat.blt x 17 && !(Nat.beq x a)) && incB L

theorem mem_secondLayers {a : Nat} {L : List Nat} (h : inSecond a L = true) : L ∈ secondLayers a := by
  simp only [inSecond, Bool.and_eq_true, Bool.or_eq_true, List.all_eq_true, Nat.ble_eq, Nat.blt_eq,
    Bool.not_eq_true', ← Bool.not_eq_true] at h
  obtain ⟨⟨hlen, hall⟩, hinc⟩ := h
  simp only [secondLayers, List.mem_filter, List.mem_append, Bool.not_eq_true', ← Bool.not_eq_true,
    List.contains_iff_mem]
  have hb : ∀ x ∈ L, 1 ≤ x ∧ x < 17 := fun x hx => (hall x hx).1
  refine ⟨?_, fun ha => (hall a ha).2 (Nat.beq_refl a)⟩
  rcases hlen with hlen | hlen
  · exact Or.inl (combos_mem (Nat.eq_of_beq_eq_true hlen) hb (incB_pairwise hinc))
  · exact Or.inr (combos_mem (Nat.eq_of_beq_eq_true hlen) hb (incB_pairwise hinc))

/-! ### Finite checks (kernel) -/

/-- The lines of `L` shifted by `-s`, in increasing order. -/
def shiftL (s : Nat) (L : List Nat) : List Nat := (L.map fun x => (x + 17 - s) % 17).foldr insSort []

theorem shift_all : (hullShapes.all fun L => L.any fun s =>
    canonHull.contains (shiftL s L) && matchShift s L (shiftL s L)) = true := by decide +kernel

theorem canon_shift : ∀ L ∈ hullShapes, ∃ s ∈ List.range 17, ∃ L' ∈ canonHull, matchShift s L L' = true := by
  intro L hL
  obtain ⟨s, hs, h⟩ := List.any_eq_true.1 (List.all_eq_true.1 shift_all L hL)
  rw [Bool.and_eq_true] at h
  exact ⟨s, List.mem_range.2 (hullShapes_lt L hL s hs), shiftL s L, List.contains_iff_mem.1 h.1, h.2⟩

/-- `L` is canonical, or its reflection is a canonical second layer. -/
def okRefl (a : Nat) (L : List Nat) : Bool :=
  lexLe L (reflL a L) || (inSecond a (reflL a L) && lexLe (reflL a L) (reflL a (reflL a L)) &&
    matchRefl a L (reflL a L))

theorem refl_all : ((rng 1 9).all fun a => (secondLayers a).all (okRefl a)) = true := by decide +kernel

theorem canon_refl : ∀ a ∈ rng 1 9, ∀ L ∈ secondLayers a, L ∈ canonSecond a ∨
    (reflL a L ∈ canonSecond a ∧ matchRefl a L (reflL a L) = true) := by
  intro a ha L hL
  have h := List.all_eq_true.1 (List.all_eq_true.1 refl_all a ha) L hL
  simp only [okRefl, Bool.or_eq_true, Bool.and_eq_true] at h
  rcases h with h | ⟨⟨h1, h2⟩, h3⟩
  · exact Or.inl (List.mem_filter.2 ⟨hL, h⟩)
  · exact Or.inr ⟨List.mem_filter.2 ⟨mem_secondLayers h1, h2⟩, h3⟩

theorem hull_refl : ∀ a ∈ rng 1 9, matchRefl a [0, a] [0, a] = true := by decide +kernel

theorem free_refl : ∀ a ∈ rng 1 9, ∀ z < 34, (z ∈ half.free [0, a] ↔ (a + 34 - z) % 34 ∈ half.free [0, a]) := by
  decide +kernel

theorem free_refl_nil : ∀ a ∈ rng 1 9, ∀ z < 34, (z ∈ half.free [] ↔ (a + 34 - z) % 34 ∈ half.free []) := by
  decide +kernel

end Ang
