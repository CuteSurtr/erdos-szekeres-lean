import Typed.Interval
import ErdosSzekeres.Omission.BaekGeometry

/-!
# G1: a fact that binds both ends of an edge

Let `v y` start a 7-cup and let `v` start a 6-cap. Then some edge out of `v` starts a cap with `≥ 5` edges and a cup with `≥ 2` edges, or
some edge out of `y` starts a cap with `≥ 2` edges and a cup with `≥ 5` edges. `fact_G1` says this in heights (`lt_out`), `fact_G1'` is the
mirror image.
-/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks ErdosSzekeres.Omission.Subsets
  ErdosSzekeres.Omission.ResidualRanks L13.WordDeletion ES301Rows ES8H3

namespace TwoCase.Typed

variable {n : ℕ}

/-- A cap and a cup on the same two ends with together ten entries. -/
theorem octagon_of_lists (c : Configuration n) {xs ys : List ℕ} (hx : (colorConfig c.cup false).Cup xs) (hy : (colorConfig c.cup true).Cup ys)
    (x2 : 2 ≤ xs.length) (y2 : 2 ≤ ys.length) (h0 : xs.head? = ys.head?) (h1 : xs.getLast? = ys.getLast?)
    (l : xs.length + ys.length = 10) (xi : xs.In (Finset.range n)) (yi : ys.In (Finset.range n)) :
    HasConvexNGon 8 (Finset.univ.image c.point) :=
  BaekGeometry.hasNGon_octagon c ⟨xs, ys, ⟨⟨x2, (false_cup_iff_cap _ _).mp hx, y2, hy, h0, h1⟩, l⟩, xi, yi⟩

/-- **G1.** `rank` counts points: the 7-cup that starts with `v y` has seven. -/
theorem fact_G1 (c : Configuration n) (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) {v y : Fin n} (vy : v < y)
    (hq : 7 ≤ rank n c.cup true v y) (h6 : hgt (rootWord c v) 0 < 6) :
    hgt (rootWord c v) 0 < 5 ∨ hgt (rootWord c y) 3 < 2 := by
  have vy' : v.val < y.val := vy
  obtain ⟨b2, vb, bn, hb, _⟩ := (lt_out c v (i := 0) (b := 6) (by omega) (by omega) le_rfl).mp h6
  obtain ⟨xs, xl, X, xi⟩ := list_witness (truncate (rank_attained n c.cup true v y vy' y.isLt) 7 (by omega) hq)
  obtain ⟨ys, yl, Y, yi⟩ := list_witness (truncate (rank_attained n c.cup false v b2 vb bn) 6 (by omega) hb)
  obtain ⟨c3, c4, c5, c6, c7, rfl⟩ := five_list (show xs.length = 5 by simp at xl; omega)
  obtain ⟨b3, b4, b5, b6, rfl⟩ : ∃ b3 b4 b5 b6, ys = [b3, b4, b5, b6] := by
    match ys, yl with
    | [b3, b4, b5, b6], _ => exact ⟨_, _, _, _, rfl⟩
  have c7n : c7 < n := Finset.mem_range.mp (xi c7 (by simp))
  have b6n : b6 < n := Finset.mem_range.mp (yi b6 (by simp))
  have X' := X
  have Y' := Y.1
  simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at X'
  simp only [List.isChain_cons_cons] at Y'
  obtain ⟨_, k3, y3, k4, l34, k5, l45, k6, l56, k7, l67⟩ := X'
  by_cases h : b2 < c7
  · cases e : c.cup v b2 c7 with
    | false =>
      refine absurd (octagon_of_lists c (xs := [v.val, b2, c7]) ?_ X (by simp) (by simp) rfl rfl rfl (fun a ha => ?_) xi) oct
      · simpa only [Config.Cup.cons3, Config.Cup.pair, colorConfig] using ⟨vb, e, h⟩
      · simp at ha; apply Finset.mem_range.mpr; omega
    | true => exact .inl ((lt_out c v (i := 0) (b := 5) (by omega) (by omega) (by omega)).mpr
        ⟨b2, vb, bn, by omega, rank_ge (.step (.pair h c7n) vb e)⟩)
  · have l36 : c3 < b6 := by omega
    cases e : c.cup y c3 b6 with
    | true =>
      refine absurd (octagon_of_lists c (ys := [v.val, y.val, c3, b6]) Y ?_ (by simp) (by simp) rfl rfl rfl yi fun a ha => ?_) oct
      · simpa only [Config.Cup.cons3, Config.Cup.pair, colorConfig] using ⟨vy', k3, y3, e, l36⟩
      · simp at ha; apply Finset.mem_range.mpr; omega
    | false => exact .inr ((lt_out c y (i := 3) (b := 2) (by omega) (by omega) (by omega)).mpr
        ⟨c3, y3, by omega, rank_ge (.step (.pair l36 b6n) y3 e),
          rank_ge (.step (.step (.step (.step (.pair l67 c7n) l56 k7) l45 k6) l34 k5) y3 k4)⟩)

/-- **G1**, mirror image: chains that end with `v y`, and incoming words. -/
theorem fact_G1' (c : Configuration n) (oct' : ¬ HasConvexNGon 8 (Finset.univ.image (horizReflect c).point)) {v y : Fin n} (vy : v < y)
    (hq : 7 ≤ rank n (horizReflect c).cup true y.rev v.rev) (h6 : hgt (inWord c y) 0 < 6) :
    hgt (inWord c y) 0 < 5 ∨ hgt (inWord c v) 3 < 2 :=
  fact_G1 (horizReflect c) oct' (Fin.rev_lt_rev.mpr vy) hq h6

end TwoCase.Typed

#print axioms TwoCase.Typed.fact_G1
#print axioms TwoCase.Typed.fact_G1'
