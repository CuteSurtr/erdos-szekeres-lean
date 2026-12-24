import Wide.Sound

/-!
# The 345 classes with the facts F1 and F2

Let `v y` be an edge, and let a cap with `ps ≥ 2` edges and a cup with `qs ≥ 2` edges end with it. Let `x₁`, `x₂` be the points before `v`
in them: `x₁ v y` is a cap, `x₂ v y` a cup.

* `fact1` (F1): no edge out of `v` starts a cap with `≥ 7 - ps` edges and a cup with `≥ 8 - qs` edges.
* `fact2` (F2): some edge into `v` ends a cap with `≥ 2` and a cup with `≥ qs - 1` edges, or a cap with `≥ ps - 1` and a cup with `≥ 2` edges.

`condV`, `condY`: the conditions of `Wide` and these facts, also for the mirror image. The conditions are stronger, so every row hits at least
the types that it hits in `Wide`: a certificate for `Wide` is one for this version.
-/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.Subsets ErdosSzekeres.Omission.ResidualRanks
  L13.WordDeletion ES301Rows ES8H3 TwoCase.Typed

namespace TwoCase.Wide.Facts

variable {n : ℕ}

/-- Four points `a < b < d < e`: if the colours of `a b d` and `a b e` differ, then `b d e` has the colour of `a b e`. -/
theorem turn (c : Configuration n) {a b d e : ℕ} (ab : a < b) (bd : b < d) (de : d < e) (en : e < n) {k : Bool}
    (h1 : c.cup a b d = k) (h2 : c.cup a b e = !k) : c.cup b d e = !k := by
  have h : c.cup b d e ≠ k := fun h => by
    have := (ThreeChain.four c ab bd de en k h1 h).1
    rw [h2] at this; cases k <;> simp at this
  cases k <;> simpa using h

/-- The point before `v` on a longest chain that ends with the edge `v y`. -/
theorem before (c : Configuration n) {col : Bool} {v y : Fin n} (vy : v < y)
    (h : 3 ≤ rank n (horizReflect c).cup col y.rev v.rev) :
    ∃ x : ℕ, ∃ z : ℕ, x < v.val ∧ z = n - 1 - x ∧ v.rev.val < z ∧ z < n ∧ c.cup x v y = col ∧
      rank n (horizReflect c).cup col y.rev v.rev ≤ rank n (horizReflect c).cup col v.rev z + 1 := by
  have yv : y.rev.val < v.rev.val := Fin.rev_lt_rev.mpr vy
  obtain ⟨z, vz, zn, hz, same⟩ := next_col (cup := (horizReflect c).cup) (col := col)
    (m := rank n (horizReflect c).cup col y.rev v.rev - 1) yv v.rev.isLt (by omega) (by omega)
  rw [horizReflect_cup_nat c y.rev.isLt v.rev.isLt zn, show n - 1 - y.rev.val = y.val by simp only [Fin.val_rev]; omega,
    show n - 1 - v.rev.val = v.val by simp only [Fin.val_rev]; omega] at same
  exact ⟨n - 1 - z, z, by simp only [Fin.val_rev] at vz; omega, by omega, vz, zn, same, by omega⟩

section

variable (c : Configuration n) (nc : ¬ c.HasCap 7) (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) {v y : Fin n} (vy : v < y)
include nc oct vy

/-- **F1.** Here `a = ps + 1`, `b = qs + 1` count points. -/
theorem fact1 {a b : ℕ} (ha : rank n (horizReflect c).cup false y.rev v.rev = a) (hb : rank n (horizReflect c).cup true y.rev v.rev = b)
    (a3 : 3 ≤ a) (b3 : 3 ≤ b) (a6 : a ≤ 6) (b7 : b ≤ 7) : b - 2 ≤ hgt (rootWord c v) (a - 3) := by
  by_contra h
  obtain ⟨z, vz, zn, h1, h2⟩ := (lt_out c v (i := a - 3) (b := b - 2) (by omega) (by omega) (by omega)).mp (by omega)
  obtain ⟨x1, z1, xv1, e1, l1, n1, c1, r1⟩ := before c vy (col := false) (by omega)
  obtain ⟨x2, z2, xv2, e2, l2, n2, c2, r2⟩ := before c vy (col := true) (by omega)
  have d1 : c.cup x1 v z = true := by
    cases hc : c.cup x1 v z with
    | true => rfl
    | false =>
      have := seam_cap c nc l1 n1 vz zn (by rwa [show n - 1 - z1 = x1 by omega])
      omega
  have d2 : c.cup x2 v z = false := by
    cases hc : c.cup x2 v z with
    | false => rfl
    | true =>
      have := seam_cup c oct l2 n2 vz zn (by rwa [show n - 1 - z2 = x2 by omega])
      omega
  have vy' : v.val < y.val := vy
  rcases lt_trichotomy z y.val with zy | e | yz
  · have f1 := turn c xv1 vz zy y.isLt d1 c1
    have f2 := turn c xv2 vz zy y.isLt d2 c2
    rw [f1] at f2; simp at f2
  · rw [e, c1] at d1; simp at d1
  · have f1 := turn c xv1 vy' yz zn c1 d1
    have f2 := turn c xv2 vy' yz zn c2 d2
    rw [f1] at f2; simp at f2

omit nc oct in
/-- **F2.** -/
theorem fact2 {a b : ℕ} (ha : rank n (horizReflect c).cup false y.rev v.rev = a) (hb : rank n (horizReflect c).cup true y.rev v.rev = b)
    (a3 : 3 ≤ a) (b3 : 3 ≤ b) (a6 : a ≤ 6) (b7 : b ≤ 7) : hgt (inWord c v) 3 < 9 - b ∨ hgt (inWord c v) (7 - a) < 5 := by
  obtain ⟨x1, z1, xv1, e1, l1, n1, c1, r1⟩ := before c vy (col := false) (by omega)
  obtain ⟨x2, z2, xv2, e2, l2, n2, c2, r2⟩ := before c vy (col := true) (by omega)
  have vy' : v.val < y.val := vy
  have mirror {x x' z z' : ℕ} (hz : z = n - 1 - x) (hz' : z' = n - 1 - x') (l : v.rev.val < z) (l' : z < z') (h' : z' < n) :
      (horizReflect c).cup v.rev z z' = c.cup x' x v := by
    rw [horizReflect_cup_nat c v.rev.isLt (by omega) h', show n - 1 - v.rev.val = v.val by simp only [Fin.val_rev]; omega,
      show n - 1 - z = x by omega, show n - 1 - z' = x' by omega]
  rcases lt_trichotomy x1 x2 with lt | e | gt
  · left
    have f : c.cup x1 x2 v = false := by
      cases h : c.cup x1 x2 v with
      | false => rfl
      | true => have := (ThreeChain.four c lt xv2 vy' y.isLt true h c2).2; rw [c1] at this; simp at this
    refine (lt_out (horizReflect c) v.rev (i := 3) (b := 9 - b) (by omega) (by omega) (by omega)).mpr ⟨z2, l2, n2, ?_, by omega⟩
    exact rank_ge (.step (.pair (show z2 < z1 by omega) n1) l2 ((mirror e2 e1 l2 (by omega) n1).trans f))
  · rw [e, c2] at c1; simp at c1
  · right
    have f : c.cup x2 x1 v = true := by
      cases h : c.cup x2 x1 v with
      | true => rfl
      | false => have := (ThreeChain.four c gt xv1 vy' y.isLt false h c1).2; rw [c2] at this; simp at this
    refine (lt_out (horizReflect c) v.rev (i := 7 - a) (b := 5) (by omega) (by omega) (by omega)).mpr ⟨z1, l1, n1, by omega, ?_⟩
    exact rank_ge (.step (.pair (show z1 < z2 by omega) n2) l1 ((mirror e1 e2 l1 (by omega) n2).trans f))

end

/-! ### The stronger conditions -/

/-- `Wide.FstA` and F1. -/
def FstA (e : Cls) (w : List ℕ) (k : Kind) : Prop :=
  Wide.FstA e w k ∧ (2 ≤ e.ps → 2 ≤ e.qs → e.qs - 1 ≤ hgt w (e.ps - 2))

/-- `Wide.SndA` and F2 of the mirror image. -/
def SndA (e : Cls) (w : List ℕ) (k : Kind) : Prop :=
  Wide.SndA e w k ∧ (2 ≤ e.p → 2 ≤ e.q → hgt w 3 < 8 - e.q ∨ hgt w (6 - e.p) < 5)

def condV (e : Cls) (t : PType) : Prop := e.Ok ∧ FstA e t.o t.k ∧ SndA e.mir t.i t.ks
def condY (e : Cls) (t : PType) : Prop := e.Ok ∧ SndA e t.o t.k ∧ FstA e.mir t.i t.ks

/-- The conditions of `Wide` with F1, F2 and their mirror images hold for real point sets. -/
theorem real_classes {c : Configuration n} {nc : ¬ c.HasCap 7} {oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)}
    {nc' : ¬ (horizReflect c).HasCap 7} {oct' : ¬ HasConvexNGon 8 (Finset.univ.image (horizReflect c).point)}
    {kd kd' : Fin n → Kind} (T : Sets c nc oct kd) (T' : Sets (horizReflect c) nc' oct' kd') :
    Classes c (ptype c kd kd') (cls c kd kd') condV condY Cls.lb := by
  have W := Wide.real_classes T T'
  refine ⟨fun {u v} uv => ?_, fun {u v} uv => ?_, W.cap, W.cup⟩
  · obtain ⟨ok, F, G⟩ := W.fst uv
    have p6 := ok.p6; have q7 := ok.q7; have p1 := ok.p1; have q1 := ok.q1
    refine ⟨ok, ⟨F, fun h1 h2 => ?_⟩, ⟨G, fun h1 h2 => ?_⟩⟩
    · have := fact1 c nc oct uv rfl rfl (by simp only [cls] at h1; omega) (by simp only [cls] at h2; omega)
        (by simp only [cls] at p6 p1; omega) (by simp only [cls] at q7 q1; omega)
      simp only [cls, ptype] at *
      rwa [Nat.sub_sub, Nat.sub_sub]
    · have := fact2 c uv rfl rfl (by simp only [cls, Cls.mir] at h1; omega) (by simp only [cls, Cls.mir] at h2; omega)
        (by simp only [cls] at p6 p1; omega) (by simp only [cls] at q7 q1; omega)
      simp only [cls, Cls.mir, ptype] at *
      refine this.imp (fun h => by omega) fun h => ?_
      rwa [show 6 - (rank n (horizReflect c).cup false v.rev u.rev - 1) = 7 - rank n (horizReflect c).cup false v.rev u.rev by omega]
  · obtain ⟨ok, F, G⟩ := W.snd uv
    have p6 := ok.p6; have q7 := ok.q7; have p1 := ok.s1; have q1 := ok.t1
    have vu : v.rev < u.rev := Fin.rev_lt_rev.mpr uv
    refine ⟨ok, ⟨F, fun h1 h2 => ?_⟩, ⟨G, fun h1 h2 => ?_⟩⟩
    · have := fact2 (horizReflect c) vu rfl rfl (by simp only [horizReflect_horizReflect, Fin.rev_rev]; simp only [cls] at h1; omega)
        (by simp only [horizReflect_horizReflect, Fin.rev_rev]; simp only [cls] at h2; omega)
        (by simp only [horizReflect_horizReflect, Fin.rev_rev]; simp only [cls] at p6 p1; omega)
        (by simp only [horizReflect_horizReflect, Fin.rev_rev]; simp only [cls] at q7 q1; omega)
      simp only [horizReflect_horizReflect, Fin.rev_rev, inWord_mirror] at this
      simp only [cls, ptype] at *
      refine this.imp (fun h => by omega) fun h => ?_
      rwa [show 6 - (rank n c.cup false u v - 1) = 7 - rank n c.cup false u v by omega]
    · have := fact1 (horizReflect c) nc' oct' vu rfl rfl
        (by simp only [horizReflect_horizReflect, Fin.rev_rev]; simp only [cls, Cls.mir] at h1; omega)
        (by simp only [horizReflect_horizReflect, Fin.rev_rev]; simp only [cls, Cls.mir] at h2; omega)
        (by simp only [horizReflect_horizReflect, Fin.rev_rev]; simp only [cls] at p6 p1; omega)
        (by simp only [horizReflect_horizReflect, Fin.rev_rev]; simp only [cls] at q7 q1; omega)
      simp only [horizReflect_horizReflect, Fin.rev_rev, rootWord_mirror] at this
      simp only [cls, Cls.mir, ptype] at *
      rwa [Nat.sub_sub, Nat.sub_sub]

end TwoCase.Wide.Facts

#print axioms TwoCase.Wide.Facts.fact1
#print axioms TwoCase.Wide.Facts.fact2
#print axioms TwoCase.Wide.Facts.real_classes
