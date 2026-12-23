import OneLetter.System
import OneLetter.Check3

/-!
# Window systems with coordinates

The coordinates `a`, `b` are the diagonals of a word (`Window.lean`), cut to the interval `[0, k]`: `a = 0` for all Low points,
`b = k` for all High points.  `CSys.exists_lin` is the reduction to a linear order: after the word of the base of a
closed walk (if there is one) is replaced by `rho`, the arrows are a linear order with the properties `Lin`.
-/

namespace OneLetter

structure CSys (V : Type*) [LinearOrder V] (k : ℕ) extends Sys V where
  a : V → ℕ
  b : V → ℕ
  a_le : ∀ x, a x ≤ k
  b_le : ∀ x, b x ≤ k
  ab : ∀ x, 1 ≤ a x → a x ≤ b x
  /-- the position `(0, k)` belongs to `rho` -/
  rho : ∀ x, a x = 0 → b x = k → e x = true ∧ g x = true
  /-- Lemma 1: type 1 increases `a`, type 2 increases `b` -/
  inc : ∀ {x y : V}, x < y →
    (r x y = false → t x y = false → a x < a y ∨ (a x = 0 ∧ a y = 0)) ∧
    (r x y = false → t x y = true → b x < b y ∨ (b x = k ∧ b y = k)) ∧
    (r x y = true → t x y = false → a y < a x ∨ (a y = 0 ∧ a x = 0)) ∧
    (r x y = true → t x y = true → b y < b x ∨ (b y = k ∧ b x = k))
  /-- the last step of Lemma 6 -/
  up : ∀ {x y z : V}, x < y → y < z → (r x y ^^ t x y) = true → (r y z ^^ t y z) = false → chi x y z = true →
    b x + 2 ≤ a z

namespace Sys

variable {V : Type*} [LinearOrder V] (s : Sys V)

/-- Lemma 3 in the arrow order: a triple is positive unless its types are 2, 1; with types 2, 1 it can be positive
only if the arrow order of the three points is the old order. -/
theorem three {x y z : V} (hxy : x ≠ y) (hyz : y ≠ z) (hxz : x ≠ z) (xy : s.arrow x y = true)
    (yz : s.arrow y z = true) (xz : s.arrow x z = true) :
    rule3 (s.ty x y) (s.ty y z) (s.chi x y z) (decide (x < y ∧ y < z)) = true := by
  have aux {u v : V} (uv : u < v) : s.arrow u v = !s.r u v ∧ s.arrow v u = s.r u v ∧ s.ty u v = s.t u v ∧
      s.ty v u = s.t u v := by simp [arrow, ty, uv, uv.not_gt]
  have key {u v w : V} (uv : u < v) (vw : v < w) :=
    models3_spec (s.pair uv) (s.pair vw) (s.pair (uv.trans vw)) (s.col uv vw)
  rcases lt_or_gt_of_ne hxy with h1 | h1 <;> rcases lt_or_gt_of_ne hyz with h2 | h2 <;>
    rcases lt_or_gt_of_ne hxz with h3 | h3
  · have k := key h1 h2
    rw [(aux h1).1] at xy; rw [(aux h2).1] at yz; rw [(aux h3).1] at xz
    rw [(aux h1).2.2.1, (aux h2).2.2.1, decide_eq_true ⟨h1, h2⟩]
    simp only [Bool.not_eq_true'] at xy yz xz
    simpa [concl3, xy, yz, xz, imp] using k
  · exact absurd (h1.trans h2) h3.not_gt
  · -- x < z < y
    have k := key h3 h2
    rw [(aux h1).1] at xy; rw [(aux h2).2.1] at yz; rw [(aux h3).1] at xz
    rw [(aux h1).2.2.1, (aux h2).2.2.2, decide_eq_false (fun h => h2.not_gt h.2), s.swap23 hxz hyz.symm hxy]
    simp only [Bool.not_eq_true'] at xy yz xz
    simpa [concl3, xy, yz, xz, imp] using k
  · -- z < x < y
    have k := key h3 h1
    rw [(aux h1).1] at xy; rw [(aux h2).2.1] at yz; rw [(aux h3).2.1] at xz
    rw [(aux h1).2.2.1, (aux h2).2.2.2, decide_eq_false (fun h => h2.not_gt h.2)]
    have e : s.chi x y z = s.chi z x y := by
      rw [s.swap23 hxz hyz.symm hxy, s.swap12 hxz.symm hxy hyz.symm, Bool.not_not]
    rw [e]
    simp only [Bool.not_eq_true'] at xy yz xz
    simpa [concl3, xy, yz, xz, imp] using k
  · -- y < x < z
    have k := key h1 h3
    rw [(aux h1).2.1] at xy; rw [(aux h2).1] at yz; rw [(aux h3).1] at xz
    rw [(aux h1).2.2.2, (aux h2).2.2.1, decide_eq_false (fun h => h1.not_gt h.1), s.swap12 hxy.symm hxz hyz]
    simp only [Bool.not_eq_true'] at xy yz xz
    simpa [concl3, xy, yz, xz, imp] using k
  · -- y < z < x
    have k := key h2 h3
    rw [(aux h1).2.1] at xy; rw [(aux h2).1] at yz; rw [(aux h3).2.1] at xz
    rw [(aux h1).2.2.2, (aux h2).2.2.1, decide_eq_false (fun h => h1.not_gt h.1)]
    have e : s.chi x y z = s.chi y z x := by
      rw [s.swap12 hxy.symm hxz hyz, s.swap23 hyz hxz.symm hxy.symm, Bool.not_not]
    rw [e]
    simp only [Bool.not_eq_true'] at xy yz xz
    simpa [concl3, xy, yz, xz, imp] using k
  · exact absurd (h2.trans h1) h3.not_gt
  · -- z < y < x
    have k := key h2 h1
    rw [(aux h1).2.1] at xy; rw [(aux h2).2.1] at yz; rw [(aux h3).2.1] at xz
    rw [(aux h1).2.2.2, (aux h2).2.2.2, decide_eq_false (fun h => h1.not_gt h.1)]
    have e : s.chi x y z = !s.chi z y x := by
      rw [s.swap12 hxy.symm hxz hyz, s.swap23 hyz hxz.symm hxy.symm, Bool.not_not,
        s.swap12 hyz.symm hxy.symm hxz.symm]
    rw [e]
    simpa [concl3, xy, yz, xz, imp] using k

end Sys

/-- The linear form of the reduction : `lt x y` is the arrow `x => y`, `t x y = true` means type 2. -/
structure Lin {V : Type*} (lt : V → V → Prop) (chi : V → V → V → Bool) (k : ℕ) (t : V → V → Bool) (a b : V → ℕ) :
    Prop where
  order : IsStrictTotalOrder V lt
  swap12 : ∀ {x y z : V}, x ≠ y → y ≠ z → x ≠ z → chi y x z = !chi x y z
  swap23 : ∀ {x y z : V}, x ≠ y → y ≠ z → x ≠ z → chi x z y = !chi x y z
  four : ∀ {x y z w : V}, lt x y → lt y z → lt z w →
    sigOk (chi x y z) (chi x y w) (chi x z w) (chi y z w) = true ∧ (chi x y z || chi y z w) = true
  pos : ∀ {x y z : V}, lt x y → lt y z → ¬ (t x y = true ∧ t y z = false) → chi x y z = true
  up : ∀ {x y z : V}, lt x y → lt y z → t x y = true → t y z = false → chi x y z = true → b x + 2 ≤ a z
  a_le : ∀ x, a x ≤ k
  b_le : ∀ x, b x ≤ k
  ab : ∀ x, 1 ≤ a x → a x ≤ b x
  inc1 : ∀ {x y : V}, lt x y → t x y = false → a x < a y ∨ (a x = 0 ∧ a y = 0)
  inc2 : ∀ {x y : V}, lt x y → t x y = true → b x < b y ∨ (b x = k ∧ b y = k)
  rho : ∀ {o : V}, a o = 0 → b o = k → ∀ x, (lt x o → t x o = true) ∧ (lt o x → t o x = false)

namespace CSys

variable {V : Type*} [LinearOrder V] {k : ℕ} (s : CSys V k)

/-- Replace the word of a base by `rho`, which gets the position `(0, k)`. -/
def rep (o : V) (ho : s.toSys.IsBase o) : CSys V k where
  toSys := s.toSys.rep o ho
  a x := if x = o then 0 else s.a x
  b x := if x = o then k else s.b x
  a_le x := by split_ifs; exacts [Nat.zero_le _, s.a_le x]
  b_le x := by split_ifs; exacts [le_rfl, s.b_le x]
  ab x := by split_ifs; exacts [fun h => by omega, s.ab x]
  rho x := by
    simp only [Sys.rep]
    split_ifs
    · exact fun _ _ => ⟨rfl, rfl⟩
    · exact s.rho x
  inc := by
    intro x y xy
    have h := s.inc xy
    have hx := s.b_le x
    simp only [Sys.rep]
    by_cases yo : y = o
    · have xo : x ≠ o := fun h => xy.ne (h.trans yo.symm)
      simp only [yo, xo, or_true, if_true, if_false]
      refine ⟨fun _ h => Bool.noConfusion h, fun _ _ => by simp; omega, fun h => Bool.noConfusion h, fun h => Bool.noConfusion h⟩
    · by_cases xo : x = o
      · simp only [yo, xo, true_or, if_true, if_false]
        refine ⟨fun _ _ => by simp; omega, fun _ h => Bool.noConfusion h, fun h => Bool.noConfusion h, fun h => Bool.noConfusion h⟩
      · simpa only [yo, xo, or_self, if_false] using h
  up := by
    intro x y z xy yz
    have h := s.up xy yz
    simp only [Sys.rep]
    by_cases xo : x = o
    · have yo : y ≠ o := fun h => xy.ne (xo.trans h.symm)
      simp only [yo, xo, true_or, if_true, if_false]
      intro h; exact Bool.noConfusion h
    by_cases zo : z = o
    · have yo : y ≠ o := fun h => yz.ne (h.trans zo.symm)
      simp only [yo, zo, or_true, if_true, if_false]
      intro _ h; exact Bool.noConfusion h
    by_cases yo : y = o
    · subst yo
      have b1 := ho x xy.ne
      have b2 := ho z yz.ne'
      simp only [Sys.arrow, Sys.ty, xy, xy.not_gt, yz, yz.not_gt, if_true, if_false] at b1 b2
      simp only [xo, zo, or_true, true_or, if_true, if_false]
      intro _ _ hc
      refine h ?_ ?_ hc
      · revert b1; cases s.r x y <;> cases s.t x y <;> simp
      · revert b2; cases s.r y z <;> cases s.t y z <;> simp
    · simpa only [xo, yo, zo, or_self, if_false] using h

theorem lin_of_no_tri (h : ∀ x y z, ¬ s.toSys.Tri x y z) :
    Lin (fun x y => x ≠ y ∧ s.arrow x y = true) s.chi k s.ty s.a s.b := by
  classical
  let lt (x y : V) : Prop := x ≠ y ∧ s.arrow x y = true
  have tr {x y z : V} (xy : lt x y) (yz : lt y z) : lt x z := by
    have hxz : x ≠ z := by
      rintro rfl
      have := s.arrow_swap xy.1
      rw [xy.2, yz.2] at this; exact Bool.noConfusion this
    refine ⟨hxz, ?_⟩
    by_contra hn
    have zx : s.arrow z x = true := by rw [s.arrow_swap hxz]; simpa using hn
    exact h x y z ⟨xy.1, yz.1, hxz, xy.2, yz.2, zx⟩
  haveI : IsStrictTotalOrder V lt :=
    { trichotomous := by
        intro x y
        by_cases hxy : x = y
        · exact Or.inr (Or.inl hxy)
        · cases a : s.arrow x y
          · refine Or.inr (Or.inr ⟨Ne.symm hxy, ?_⟩); rw [s.arrow_swap hxy, a]; rfl
          · exact Or.inl ⟨hxy, a⟩
      irrefl := fun x hx => hx.1 rfl
      trans := fun x y z => tr }
  have three {x y z : V} (xy : lt x y) (yz : lt y z) :=
    s.toSys.three xy.1 yz.1 (tr xy yz).1 xy.2 yz.2 (tr xy yz).2
  have inc {x y : V} (xy : lt x y) : (s.ty x y = false → s.a x < s.a y ∨ (s.a x = 0 ∧ s.a y = 0)) ∧
      (s.ty x y = true → s.b x < s.b y ∨ (s.b x = k ∧ s.b y = k)) := by
    obtain ⟨ne, ar⟩ := xy
    rcases lt_or_gt_of_ne ne with h | h
    · have := s.inc h
      simp only [Sys.arrow, Sys.ty, h, if_true, Bool.not_eq_true'] at ar ⊢
      exact ⟨this.1 ar, this.2.1 ar⟩
    · have := s.inc h
      simp only [Sys.arrow, Sys.ty, h.not_gt, if_false] at ar ⊢
      exact ⟨this.2.2.1 ar, this.2.2.2 ar⟩
  exact
    { order := inferInstanceAs (IsStrictTotalOrder V lt)
      swap12 := s.swap12
      swap23 := s.swap23
      four := fun {x y z w} xy yz zw => by
        have xz := tr xy yz
        have yw := tr yz zw
        have xw := tr xz zw
        exact s.four xy.1 xz.1 xw.1 yz.1 yw.1 zw.1 xy.2 yz.2 zw.2 xz.2 yw.2 xw.2
      pos := fun {x y z} xy yz hn => by
        have := three xy yz
        revert this hn
        cases s.ty x y <;> cases s.ty y z <;> simp [rule3]
      up := fun {x y z} xy yz h1 h2 hc => by
        have := three xy yz
        rw [h1, h2, hc] at this
        have o : x < y ∧ y < z := by simpa [rule3] using this
        have a1 := xy.2; have a2 := yz.2
        simp only [Sys.arrow, Sys.ty, o.1, o.2, if_true, Bool.not_eq_true'] at a1 a2 h1 h2
        exact s.up o.1 o.2 (by rw [a1, h1]; rfl) (by rw [a2, h2]; rfl) hc
      a_le := s.a_le
      b_le := s.b_le
      ab := s.ab
      inc1 := fun {x y} xy => (inc xy).1
      inc2 := fun {x y} xy => (inc xy).2
      rho := fun {o} ha hb x => by
        obtain ⟨he, hg⟩ := s.rho o ha hb
        have base := s.toSys.isBase_of_rho he hg
        exact ⟨fun h => (base x h.1).1 h.2, fun h => (base x (Ne.symm h.1)).2 h.2⟩ }

/-- Every window system is a linear one, after the word of a base (if there is one) is replaced by `rho`.  In the
second case `o` is the base, and nothing changes for the pairs that do not contain `o`. -/
theorem exists_lin :
    Lin (fun x y => x ≠ y ∧ s.arrow x y = true) s.chi k s.ty s.a s.b ∨
    ∃ (o : V) (ho : s.toSys.IsBase o), Lin (fun x y => x ≠ y ∧ (s.rep o ho).arrow x y = true) s.chi k
      (s.rep o ho).ty (s.rep o ho).a (s.rep o ho).b := by
  by_cases h : ∃ x y z, s.toSys.Tri x y z
  · obtain ⟨x, y, z, h⟩ := h
    obtain ⟨o, a, b, h', t1, t2⟩ := h.exists_base
    have ho := h'.isBase s.toSys t1 t2
    exact Or.inr ⟨o, ho, (s.rep o ho).lin_of_no_tri fun x y z =>
      (s.rep o ho).toSys.no_tri_of_rho (o := o) (by simp [rep, Sys.rep]) (by simp [rep, Sys.rep])⟩
  · push_neg at h
    exact Or.inl (s.lin_of_no_tri h)

end CSys

end OneLetter
