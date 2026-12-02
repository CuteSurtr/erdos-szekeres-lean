import GeoHT.Labelling

/-!
# Caps, cups and the sign axioms of a sorted configuration

* `tri c i j k`: the points `i < j < k` form a cup.
* `tri_four`: the four-point sign axioms (eight implications).
* `UL`, `EL`: caps given by lists, with their first vertex and last edge.
* `tri_rev`: the half-turn turns caps into cups.
* `polygon_of_ends`: a cap and the half-turn image of a cap with the same ends form a convex polygon.
-/

namespace HT.Geo
open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks
open ErdosSzekeres.Omission.BaekGeometry ErdosSzekeres.Omission.BoundaryGeometry ErdosSzekeres.Omission.ListGeometry

variable {n : ℕ} (c : Configuration n)

/-- The points with indices `i, j, k` (in this order) are counterclockwise. -/
def tri (i j k : ℕ) : Prop := c.cup i j k = true

theorem tri_iff {i j k : ℕ} (hi : i < n) (hj : j < n) (hk : k < n) :
    tri c i j k ↔ 0 < orient (pointAt c i) (pointAt c j) (pointAt c k) := cup_sign c i j k hi hj hk

theorem not_tri_iff {i j k : ℕ} (hij : i < j) (hjk : j < k) (hk : k < n) :
    ¬tri c i j k ↔ orient (pointAt c i) (pointAt c j) (pointAt c k) < 0 :=
  cap_sign c i j k (by omega) (by omega) hk hij hjk

/-- The sign axioms for four points sorted by `x`. -/
theorem tri_four {a b d e : ℕ} (hab : a < b) (hbd : b < d) (hde : d < e) (he : e < n) :
    (tri c a b d → tri c a d e → tri c a b e) ∧ (¬tri c a b d → ¬tri c a d e → ¬tri c a b e) ∧
    (tri c a b d → tri c b d e → tri c a b e) ∧ (¬tri c a b d → ¬tri c b d e → ¬tri c a b e) ∧
    (tri c a b d → tri c b d e → tri c a d e) ∧ (¬tri c a b d → ¬tri c b d e → ¬tri c a d e) ∧
    (tri c a b e → tri c b d e → tri c a d e) ∧ (¬tri c a b e → ¬tri c b d e → ¬tri c a d e) := by
  have xab := pointAt_order c (show a < n by omega) (show b < n by omega) hab
  have xbd := pointAt_order c (show b < n by omega) (show d < n by omega) hbd
  have xde := pointAt_order c (show d < n by omega) he hde
  rw [not_tri_iff c hab hbd (by omega), not_tri_iff c (hab.trans hbd) hde he,
    not_tri_iff c hab (hbd.trans hde) he, not_tri_iff c hbd hde he,
    tri_iff c (by omega) (by omega) (by omega), tri_iff c (by omega) (by omega) he,
    tri_iff c (by omega) (by omega) he, tri_iff c (by omega) (by omega) he]
  set p := pointAt c a
  set q := pointAt c b
  set r := pointAt c d
  set s := pointAt c e
  have h1 : (r 0 - p 0) * orient p q s = (s 0 - p 0) * orient p q r + (q 0 - p 0) * orient p r s := by
    unfold orient; ring
  have h2 : (r 0 - q 0) * orient p q s = (s 0 - q 0) * orient p q r + (q 0 - p 0) * orient q r s := by
    unfold orient; ring
  have h3 : (r 0 - q 0) * orient p r s = (s 0 - r 0) * orient p q r + (r 0 - p 0) * orient q r s := by
    unfold orient; ring
  have h4 : (s 0 - q 0) * orient p r s = (s 0 - r 0) * orient p q s + (s 0 - p 0) * orient q r s := by
    unfold orient; ring
  have pos : ∀ {x A y B z C : ℝ}, 0 < x → 0 < y → 0 < z → x * A = y * B + z * C → 0 < B → 0 < C → 0 < A := by
    intro x A y B z C hx hy hz h hB hC
    have : 0 < x * A := by rw [h]; positivity
    exact (pos_iff_pos_of_mul_pos this).1 hx
  have neg : ∀ {x A y B z C : ℝ}, 0 < x → 0 < y → 0 < z → x * A = y * B + z * C → B < 0 → C < 0 → A < 0 := by
    intro x A y B z C hx hy hz h hB hC
    have := pos (A := -A) (B := -B) (C := -C) hx hy hz (by linarith) (by linarith) (by linarith)
    linarith
  exact ⟨pos (by linarith) (by linarith) (by linarith) h1, neg (by linarith) (by linarith) (by linarith) h1,
    pos (by linarith) (by linarith) (by linarith) h2, neg (by linarith) (by linarith) (by linarith) h2,
    pos (by linarith) (by linarith) (by linarith) h3, neg (by linarith) (by linarith) (by linarith) h3,
    pos (by linarith) (by linarith) (by linarith) h4, neg (by linarith) (by linarith) (by linarith) h4⟩

/-- The half-turn reverses the labels and turns cups into caps. -/
theorem tri_rev {z : Point} (hsym : ∀ i, c.point (Fin.rev i) = halfTurn z (c.point i)) {i j k : ℕ}
    (hij : i < j) (hjk : j < k) (hk : k < n) : tri c (n - 1 - k) (n - 1 - j) (n - 1 - i) ↔ ¬tri c i j k := by
  have hp : ∀ {a : ℕ} (ha : a < n), pointAt c (n - 1 - a) = halfTurn z (pointAt c a) := by
    intro a ha
    rw [pointAt_eq c a ha, pointAt_eq c (n - 1 - a) (by omega), ← hsym]
    congr 1
    ext
    simp only [Fin.val_rev]
    omega
  rw [tri_iff c (by omega) (by omega) (by omega), not_tri_iff c hij hjk hk, hp hk, hp (by omega : j < n),
    hp (by omega : i < n), orient_halfTurn]
  have : orient (pointAt c k) (pointAt c j) (pointAt c i) = -orient (pointAt c i) (pointAt c j) (pointAt c k) := by
    unfold orient; ring
  rw [this, neg_pos]

/-! ## Lists -/

/-- The cup/cap configuration of the points. -/
noncomputable abbrev cfg : Config ℕ := colorConfig c.cup true

theorem cap3_iff {i j k : ℕ} : (cfg c).Cap3 i j k ↔ ¬tri c i j k := Iff.rfl
theorem cup3_iff {i j k : ℕ} : (cfg c).Cup3 i j k ↔ tri c i j k := Iff.rfl

/-- There is a cap of `k` points that starts with `a` and ends with the edge `y, z`. -/
def UL (k a y z : ℕ) : Prop :=
  ∃ xs : List ℕ, (cfg c).Cap (xs ++ [y, z]) ∧ (xs ++ [y, z]).In (Finset.range n) ∧ (xs ++ [y, z]).length = k ∧
    (xs ++ [y, z]).head? = some a

/-- There is a cap of `k` points that starts with `a` and ends with `z`. -/
def EL (k a z : ℕ) : Prop :=
  ∃ l : List ℕ, (cfg c).Cap l ∧ l.In (Finset.range n) ∧ l.length = k ∧ l.head? = some a ∧ l.getLast? = some z

theorem UL_three {a y z : ℕ} (hay : a < y) (hyz : y < z) (hz : z < n) (h : ¬tri c a y z) : UL c 3 a y z := by
  refine ⟨[a], ?_, ?_, rfl, rfl⟩
  · change (cfg c).Cap [a, y, z]
    exact Config.Cap.cons3.2 ⟨hay, h, Config.Cap.pair.2 hyz⟩
  · intro x hx
    simp only [List.cons_append, List.nil_append, List.mem_cons, List.not_mem_nil, or_false] at hx
    rw [Finset.mem_range]
    omega

theorem UL_succ {k a y z w : ℕ} (h : UL c k a y z) (hzw : z < w) (hw : w < n) (ht : ¬tri c y z w) :
    UL c (k + 1) a z w := by
  obtain ⟨xs, hcap, hin, hlen, hhead⟩ := h
  refine ⟨xs ++ [y], ?_, ?_, ?_, ?_⟩
  · have : xs ++ [y] ++ [z, w] = xs ++ y :: z :: w :: [] := by simp
    rw [this, Config.Cap.append_cons3]
    exact ⟨hcap, ht, Config.Cap.pair.2 hzw⟩
  · intro x hx
    have : x ∈ xs ++ [y, z] ∨ x = w := by
      simp only [List.append_assoc, List.cons_append, List.nil_append, List.mem_append, List.mem_cons,
        List.not_mem_nil, or_false] at hx ⊢
      tauto
    rcases this with h | rfl
    · exact hin x h
    · exact Finset.mem_range.2 hw
  · simp only [List.length_append, List.length_cons, List.length_nil] at hlen ⊢
    omega
  · cases xs with
    | nil => simpa using hhead
    | cons x xs => simpa using hhead

theorem EL_of_UL {k a y z : ℕ} (h : UL c k a y z) : EL c k a z := by
  obtain ⟨xs, hcap, hin, hlen, hhead⟩ := h
  exact ⟨xs ++ [y, z], hcap, hin, hlen, hhead, by simp⟩

/-- A convex polygon from a cap and a cup with common ends (all sizes). -/
theorem polygon_of_gon {k : ℕ} (gon : (cfg c).HasNGon k (Finset.range n)) :
    HasConvexNGon k (Finset.univ.image c.point) := by
  obtain ⟨xs, ys, hgon, xi, yi⟩ := gon
  let i := xs.length - 2
  let j := ys.length - 2
  have hx : xs.length = i + 2 := by have := hgon.1.1; dsimp [i]; omega
  have hy : ys.length = j + 2 := by have := hgon.1.2.2.1; dsimp [j]; omega
  have hk : j + i + 2 = k := by have := hgon.2; dsimp [i, j]; omega
  have h := boundary_polygon (boundaryOfGon c xs ys i j hx hy xi yi hgon.1)
    (Finset.univ.image c.point) (by
      simpa only [Finset.coe_image, Finset.coe_univ, Set.image_univ] using
        boundaryOfGon_inside c xs ys i j hx hy xi yi hgon.1)
  simpa only [hk] using h

/-! ## The half-turn image of a cap is a cup -/

/-- The reversed list of the opposite labels. -/
def opp (n : ℕ) (l : List ℕ) : List ℕ := (l.map (fun i => n - 1 - i)).reverse

theorem opp_cons (n a : ℕ) (l : List ℕ) : opp n (a :: l) = opp n l ++ [n - 1 - a] := by
  simp [opp]

theorem cup_opp {z : Point} (hsym : ∀ i, c.point (Fin.rev i) = halfTurn z (c.point i)) :
    ∀ {l : List ℕ}, (cfg c).Cap l → l.In (Finset.range n) → (cfg c).Cup (opp n l)
  | [], _, _ => by simp [opp]
  | [a], _, _ => by simp [opp]
  | [a, b], h, hin => by
    have hab : a < b := Config.Cap.pair.1 h
    have hb : b < n := Finset.mem_range.1 (hin b (by simp))
    have : opp n [a, b] = [n - 1 - b, n - 1 - a] := by simp [opp]
    rw [this, Config.Cup.pair]
    omega
  | a :: b :: d :: l, h, hin => by
    obtain ⟨hab, hcap, h'⟩ := Config.Cap.cons3.1 h
    have hb : b < n := Finset.mem_range.1 (hin b (by simp))
    have hd : d < n := Finset.mem_range.1 (hin d (by simp))
    have hbd : b < d := by
      cases l with
      | nil => exact Config.Cap.pair.1 h'
      | cons e l => exact (Config.Cap.cons3.1 h').1
    have ih := cup_opp hsym (l := b :: d :: l) h' (fun x hx => hin x (List.mem_cons_of_mem _ hx))
    rw [opp_cons, opp_cons, List.append_assoc] at ih
    rw [opp_cons, opp_cons, opp_cons]
    have e1 : opp n l ++ [n - 1 - d] ++ [n - 1 - b] ++ [n - 1 - a] =
        opp n l ++ (n - 1 - d) :: (n - 1 - b) :: (n - 1 - a) :: [] := by simp
    rw [e1, Config.Cup.append_cons3]
    refine ⟨ih, ?_, ?_⟩
    · exact (tri_rev c hsym hab hbd hd).2 hcap
    · rw [Config.Cup.pair]; omega

/-- **A cap from `a` to `z` and a cap from `n-1-z` to `n-1-a`** (the half-turn image of a cup from `a` to `z`) form a
convex polygon. -/
theorem polygon_of_ends {z : Point} (hsym : ∀ i, c.point (Fin.rev i) = halfTurn z (c.point i)) {k l a b : ℕ}
    (hk : 2 ≤ k) (hl : 2 ≤ l) (ha : a < n) (hb : b < n) (h1 : EL c k a b)
    (h2 : EL c l (n - 1 - b) (n - 1 - a)) : HasConvexNGon (k + l - 2) (Finset.univ.image c.point) := by
  obtain ⟨xs, hcap, hin, hlen, hhead, hlast⟩ := h1
  obtain ⟨ys, hcap', hin', hlen', hhead', hlast'⟩ := h2
  apply polygon_of_gon
  refine ⟨xs, opp n ys, ⟨⟨by omega, hcap, by simp [opp]; omega, cup_opp c hsym hcap' hin', ?_, ?_⟩, ?_⟩, hin, ?_⟩
  · rw [hhead, opp, List.head?_reverse, List.getLast?_map, hlast']
    simp only [Option.map_some, Option.some.injEq]
    omega
  · rw [hlast, opp, List.getLast?_reverse, List.head?_map, hhead']
    simp only [Option.map_some, Option.some.injEq]
    omega
  · simp only [opp, List.length_reverse, List.length_map]
    omega
  · intro x hx
    simp only [opp, List.mem_reverse, List.mem_map] at hx
    obtain ⟨y, hy, rfl⟩ := hx
    have := Finset.mem_range.1 (hin' y hy)
    exact Finset.mem_range.2 (by omega)

/-- A long cap is a convex polygon. -/
theorem polygon_of_cap {k a b : ℕ} (hk : 2 ≤ k) (hab : a < b) (hb : b < n) (h : EL c k a b) :
    HasConvexNGon k (Finset.univ.image c.point) := by
  obtain ⟨xs, hcap, hin, hlen, hhead, hlast⟩ := h
  apply polygon_of_gon
  refine ⟨xs, [a, b], ⟨⟨by omega, hcap, by simp, Config.Cup.pair.2 hab, by simpa using hhead, by simpa using hlast⟩,
    by simp [hlen]⟩, hin, ?_⟩
  intro x hx
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
  exact Finset.mem_range.2 (by omega)

end HT.Geo
