import InvolutionCenter.Chirotope

/-!
# The extension by the centre of an involution

`M` is an acyclic chirotope of rank three and `h` is an involution of the ground set which
preserves `M`, such that `p` and `h p` are independent for every element `p`.  The file proves
that the signs

`χ p q c = χ p q (h p)`

for a new element `c` define a chirotope on the enlarged ground set, with the axioms (B0), (B1)
and (B2) in full.
-/

namespace InvolutionCenter

/-! ### From three-term relations to the exchange axiom -/

section ThreeTerm

variable {V : Type*} {f : V → V → V → SignType}

private theorem b1 : ∀ x y z : SignType, Bal3 (-x) (-(-y)) (-z) → Bal4 0 (-x) y (-z) := by decide
private theorem b2 : ∀ x y z : SignType, Bal3 (-x) (-y) z → Bal4 x 0 y (-z) := by decide
private theorem b3 : ∀ x y z : SignType, Bal3 x (-y) (-z) → Bal4 x (-y) 0 (-z) := by decide
private theorem b4 : ∀ x y z : SignType, Bal3 (-x) y (-z) → Bal4 x (-y) z 0 := by decide
private theorem b5 : ∀ t s : SignType, Bal3 (t * s) 0 0 → t ≠ 0 → s = 0 := by decide
private theorem b6 : ∀ t s : SignType, Bal3 (t * s) 0 0 → s ≠ 0 → t = 0 := by decide

/-- For an alternating sign function, the three-term relations at all pivots together with
transitivity of parallelism imply the orthogonality relations equivalent to (B2). -/
theorem bal4_of_gp3 (sw12 : ∀ a b c, f b a c = -f a b c) (sw23 : ∀ a b c, f a c b = -f a b c)
    (gp : ∀ p b c d e, Bal3 (f p b c * f p d e) (-(f p b d * f p c e)) (f p b e * f p c d))
    (par : ∀ a b x u v w, f a b x ≠ 0 → (∀ y, f a u y = 0) → (∀ y, f a v y = 0) → f u v w = 0)
    (a b w x y z : V) :
    Bal4 (f a b w * f x y z) (-(f a b x * f w y z)) (f a b y * f w x z) (-(f a b z * f w x y)) := by
  have cyc : ∀ a b c, f b c a = f a b c := fun a b c => by
    rw [sw23 b a c, sw12 a b c, neg_neg]
  have cyc' : ∀ a b c, f c a b = f a b c := fun a b c => by rw [← cyc c a b]
  have self23 : ∀ a b, f a b b = 0 := fun a b => eq_zero_of_eq_neg (sw23 a b b)
  -- all elements on a line with `a`
  have deg : ∀ x u v w, f a u v = 0 → f a u w = 0 → f a v w = 0 → f a x u = 0 → f a x v = 0 →
      f a x w = 0 → f a b x * f u v w = 0 := by
    intro x u v w huv huw hvw hxu hxv hxw
    by_contra hne
    have hx : f a b x ≠ 0 := fun h0 => hne (by rw [h0, zero_mul])
    have hn : f u v w ≠ 0 := fun h0 => hne (by rw [h0, mul_zero])
    have hbu : f a b u = 0 := by
      have g := gp u a b v w
      rw [sw12 a u v, huv, sw12 a u w, huw, neg_zero, zero_mul, zero_mul, neg_zero] at g
      have := b6 _ _ g hn
      rwa [cyc' a b u] at this
    have hbv : f a b v = 0 := by
      have g := gp v a b u w
      rw [cyc' a u v, huv, sw12 a v w, hvw, neg_zero, zero_mul, zero_mul, neg_zero] at g
      have := b6 _ _ g (by rw [sw12 u v w]; exact neg_ne_zero_of_ne hn)
      rwa [cyc' a b v] at this
    have pu : ∀ y, f a u y = 0 := by
      intro y
      have g := gp a b x u y
      rw [hbu, hxu, zero_mul, mul_zero, neg_zero] at g
      exact b5 _ _ g hx
    have pv : ∀ y, f a v y = 0 := by
      intro y
      have g := gp a b x v y
      rw [hbv, hxv, zero_mul, mul_zero, neg_zero] at g
      exact b5 _ _ g hx
    exact hn (par a b x u v w hx pu pv)
  by_cases hall : f a w x = 0 ∧ f a w y = 0 ∧ f a w z = 0 ∧ f a x y = 0 ∧ f a x z = 0 ∧
      f a y z = 0
  · obtain ⟨hwx, hwy, hwz, hxy, hxz, hyz⟩ := hall
    have hxw : f a x w = 0 := by rw [sw23 a w x, hwx, neg_zero]
    have hyw : f a y w = 0 := by rw [sw23 a w y, hwy, neg_zero]
    have hzw : f a z w = 0 := by rw [sw23 a w z, hwz, neg_zero]
    have hyx : f a y x = 0 := by rw [sw23 a x y, hxy, neg_zero]
    have hzx : f a z x = 0 := by rw [sw23 a x z, hxz, neg_zero]
    have hzy : f a z y = 0 := by rw [sw23 a y z, hyz, neg_zero]
    rw [deg w x y z hxy hxz hyz hwx hwy hwz, deg x w y z hwy hwz hyz hxw hxy hxz,
      deg y w x z hwx hwz hxz hyw hyx hyz, deg z w x y hwx hwy hxy hzw hzx hzy]
    decide
  · let W : Idx → V := Idx.vec w x y z
    have hne : ∃ i j, f a (W i) (W j) ≠ 0 := by
      by_contra hcon
      have hz : ∀ i j, f a (W i) (W j) = 0 := fun i j => by
        by_contra hij
        exact hcon ⟨i, j, hij⟩
      exact hall ⟨hz .i₁ .i₂, hz .i₁ .i₃, hz .i₁ .i₄, hz .i₂ .i₃, hz .i₂ .i₄, hz .i₃ .i₄⟩
    have horth : ∀ i, Orth (fun j => f a (W i) (W j))
        (Idx.vec (f x y z) (-(f w y z)) (f w x z) (-(f w x y))) := by
      intro i
      refine orth_of_bal4 ?_
      cases i
      · show Bal4 (f a w w * f x y z) (f a w x * -f w y z) (f a w y * f w x z)
          (f a w z * -f w x y)
        have g := gp w a x y z
        rw [sw12 a w x, sw12 a w y, sw12 a w z, neg_mul, neg_mul, neg_mul] at g
        rw [self23, zero_mul, mul_neg, mul_neg]
        exact b1 _ _ _ g
      · show Bal4 (f a x w * f x y z) (f a x x * -f w y z) (f a x y * f w x z)
          (f a x z * -f w x y)
        have g := gp x a w y z
        rw [sw12 a x w, sw12 a x y, sw12 a x z, sw12 w x z, sw12 w x y, neg_mul, neg_mul, neg_mul,
          mul_neg, mul_neg, neg_neg, neg_neg] at g
        rw [self23, zero_mul, mul_neg]
        exact b2 _ _ _ g
      · show Bal4 (f a y w * f x y z) (f a y x * -f w y z) (f a y y * f w x z)
          (f a y z * -f w x y)
        have g := gp y a w x z
        rw [sw12 a y w, sw12 a y x, sw12 a y z, sw12 x y z, sw12 w y z, cyc' w x y, neg_mul,
          neg_mul, neg_mul, mul_neg, mul_neg, neg_neg, neg_neg] at g
        rw [self23, zero_mul, mul_neg, mul_neg]
        exact b3 _ _ _ g
      · show Bal4 (f a z w * f x y z) (f a z x * -f w y z) (f a z y * f w x z)
          (f a z z * -f w x y)
        have g := gp z a w x y
        rw [sw12 a z w, sw12 a z x, sw12 a z y, cyc' x y z, cyc' w y z, cyc' w x z, neg_mul,
          neg_mul, neg_mul, neg_neg] at g
        rw [self23, zero_mul, mul_neg]
        exact b4 _ _ _ g
    have key := bal4_of_orth (orth_of_rank_two (b := fun i => f a b (W i))
      (s := Idx.vec (f x y z) (-(f w y z)) (f w x z) (-(f w x y)))
      (α := fun i j => f a (W i) (W j)) [.i₁, .i₂, .i₃, .i₄]
      (fun i => by cases i <;> simp) (fun i j => sw23 a (W i) (W j))
      (fun i j k => gp a b (W i) (W j) (W k)) horth hne)
    have key' : Bal4 (f a b w * f x y z) (f a b x * -f w y z) (f a b y * f w x z)
      (f a b z * -f w x y) := key
    rwa [mul_neg, mul_neg] at key'

end ThreeTerm

variable {E : Type*}

/-- An acyclic chirotope of rank three and an involution (possibly with fixed elements, possibly
the identity) which preserves all its signs. -/
structure SignInvolution (M : Chirotope3 E) (h : E → E) : Prop where
  acyclic : M.Acyclic
  inv : ∀ e, h (h e) = e
  pres : M.Preserves h

/-- A sign-preserving involution which maps every element `p` to an element independent of `p`,
like a half-turn about a point outside the configuration. -/
structure HalfTurn (M : Chirotope3 E) (h : E → E) : Prop extends SignInvolution M h where
  indep : ∀ p, ∃ q, M.χ p (h p) q ≠ 0

/-- The signs of the extension by the centre. -/
def centerSign (M : Chirotope3 E) (h : E → E) : Option E → Option E → Option E → SignType
  | some a, some b, some c => M.χ a b c
  | some a, some b, none => M.χ a b (h a)
  | some a, none, some c => M.χ c a (h c)
  | none, some b, some c => M.χ b c (h b)
  | some _, none, none => 0
  | none, some _, none => 0
  | none, none, _ => 0

namespace SignInvolution

variable {M : Chirotope3 E} {h : E → E}

private theorem obs_key : ∀ x y : SignType, Bal4 x (-y) x (-y) → y = x := by decide

/-- The four-element observation: `h p` and `h q` lie on the same side of the line `p q`. -/
theorem obs (H : SignInvolution M h) (p q : E) : M.χ p q (h p) = M.χ p q (h q) := by
  have e := H.acyclic.bal4 p q (h p) (h q)
  have e1 : M.χ q (h p) (h q) = M.χ p q (h q) := by
    rw [← M.cyc q (h p) (h q)]
    have := H.pres p q (h q)
    rwa [H.inv q] at this
  have e2 : M.χ p (h p) (h q) = M.χ p q (h p) := by
    rw [← M.cyc p (h p) (h q)]
    have := H.pres p q (h p)
    rwa [H.inv p] at this
  rw [e1, e2] at e
  exact obs_key _ _ e

theorem swap (H : SignInvolution M h) (p q : E) : M.χ q p (h q) = -M.χ p q (h p) := by
  rw [M.swap12 p q, H.obs p q]

theorem _root_.InvolutionCenter.swap_image (M : Chirotope3 E) (h : E → E) (p q : E) :
    M.χ p (h p) q = -M.χ p q (h p) := M.swap23 p q (h p)

theorem swap_image' (H : SignInvolution M h) (p q : E) : M.χ q (h q) p = M.χ p q (h p) := by
  rw [swap_image M h q p, H.swap p q, neg_neg]

theorem image_image (H : SignInvolution M h) (p q : E) : M.χ p (h p) (h q) = M.χ p q (h p) := by
  rw [← M.cyc p (h p) (h q)]
  have := H.pres p q (h p)
  rwa [H.inv p] at this

end SignInvolution

namespace HalfTurn

variable {M : Chirotope3 E} {h : E → E}

private theorem side_key1 : ∀ X Y b : SignType, Bal4 0 (-(X * b)) 0 (-(Y * -b)) → b ≠ 0 →
    X = Y := by decide

/-- If `q` lies on the line `r s`, then `h q` lies on the same side of it as `h r`. -/
theorem side (H : HalfTurn M h) {q r s : E} (hq : M.χ r s q = 0) :
    M.χ r s (h q) = M.χ r s (h r) := by
  by_cases hr : M.χ q r (h q) = 0
  · by_cases hs : M.χ q s (h q) = 0
    · obtain ⟨x, hx⟩ := H.indep q
      have c1 : M.χ q (h q) r = 0 := by rw [swap_image M h, hr, neg_zero]
      have c2 : M.χ q (h q) s = 0 := by rw [swap_image M h, hs, neg_zero]
      have c3 : M.χ q (h q) (h r) = 0 := by rw [H.image_image, hr]
      rw [M.closure hx c1 c2 (M.self23 _ _), M.closure hx c1 c2 c3]
    · have e := M.orth4 r s q (h q) s (h s)
      rw [hq, zero_mul, M.self23 r s, zero_mul, ← H.obs q s, swap_image M h q s, ← H.obs r s] at e
      exact side_key1 _ _ _ e hs
  · have e := M.orth4 r s q (h q) r (h r)
    rw [hq, zero_mul, M.self13 r s, zero_mul, ← H.obs q r, swap_image M h q r] at e
    exact side_key1 _ _ _ e hr

/-! ### The signs of the extension -/

theorem centerSign_swap12 (H : HalfTurn M h) (a b c : Option E) :
    centerSign M h b a c = -centerSign M h a b c := by
  rcases a with _ | a <;> rcases b with _ | b <;> rcases c with _ | c
  · exact neg_zero.symm
  · exact neg_zero.symm
  · exact neg_zero.symm
  · show M.χ c b (h c) = -M.χ b c (h b)
    exact H.swap b c
  · exact neg_zero.symm
  · show M.χ a c (h a) = -M.χ c a (h c)
    exact H.swap c a
  · show M.χ b a (h b) = -M.χ a b (h a)
    exact H.swap a b
  · exact M.swap12 a b c

theorem centerSign_swap23 (H : HalfTurn M h) (a b c : Option E) :
    centerSign M h a c b = -centerSign M h a b c := by
  rcases a with _ | a <;> rcases b with _ | b <;> rcases c with _ | c
  · exact neg_zero.symm
  · exact neg_zero.symm
  · exact neg_zero.symm
  · show M.χ c b (h c) = -M.χ b c (h b)
    exact H.swap b c
  · exact neg_zero.symm
  · show M.χ a c (h a) = -M.χ c a (h c)
    exact H.swap c a
  · show M.χ b a (h b) = -M.χ a b (h a)
    exact H.swap a b
  · exact M.swap23 a b c

/-- In the contraction at an old element `p` the centre is a copy of `h p`. -/
theorem centerSign_sub (H : HalfTurn M h) (p : E) (x y : Option E) :
    centerSign M h (some p) x y = M.χ p (x.getD (h p)) (y.getD (h p)) := by
  rcases x with _ | x <;> rcases y with _ | y
  · exact (M.self23 p (h p)).symm
  · show M.χ y p (h y) = M.χ p (h p) y
    rw [H.obs y p]
    exact (M.cyc y p (h p)).symm
  · rfl
  · rfl

private theorem neg3 : ∀ x y z : SignType, Bal3 (-x) y (-z) → Bal3 x (-y) z := by decide
private theorem neg3' : ∀ x y z : SignType, Bal3 (-x) (-(-y)) (-z) → Bal3 x (-y) z := by decide

/-- The three-term relation at the new element. -/
theorem pivot_center (H : HalfTurn M h) (p q r s : E) :
    Bal3 (M.χ p q (h p) * M.χ r s (h r)) (-(M.χ p r (h p) * M.χ q s (h q)))
      (M.χ p s (h p) * M.χ q r (h q)) := by
  by_cases hA : M.χ q r s = 0
  · have e := M.orth4 p (h p) (h q) q r s
    have e1 : M.χ (h q) r s = M.χ r s (h r) := by
      rw [← M.cyc (h q) r s]
      exact H.side (by rw [M.cyc q r s]; exact hA)
    have e2 : M.χ (h q) q s = M.χ q s (h q) := (M.cyc (h q) q s).symm
    have e3 : M.χ (h q) q r = M.χ q r (h q) := (M.cyc (h q) q r).symm
    rw [hA, mul_zero, e1, e2, e3, swap_image M h p q, swap_image M h p r, swap_image M h p s, neg_mul, neg_mul, neg_mul, neg_neg,
      neg_neg] at e
    exact e.left_zero
  · refine pivot_signs (A := M.χ q r s) (B := M.χ p r s) (C := M.χ p q s) (D := M.χ p q r)
      hA ?_ ?_ ?_ ?_
    · have g := M.gp3 q (h q) p r s
      rw [H.swap_image' p q, swap_image M h q r, swap_image M h q s, M.swap12 p q s, M.swap12 p q r, neg_mul, neg_mul, mul_neg,
        mul_neg, neg_neg, neg_neg] at g
      exact g
    · have g := M.gp3 r (h r) p q s
      rw [H.swap_image' p r, H.swap_image' q r, swap_image M h r s, M.swap12 q r s, M.swap12 p r s, M.cyc' p q r, mul_neg,
        mul_neg, neg_neg, neg_mul] at g
      exact neg3 _ _ _ g
    · have g := M.gp3 s (h s) p q r
      rw [H.swap_image' p s, H.swap_image' q s, H.swap_image' r s, M.cyc' q r s, M.cyc' p r s, M.cyc' p q s] at g
      exact g
    · have g := M.gp3 p (h p) q r s
      rw [swap_image M h p q, swap_image M h p r, swap_image M h p s, neg_mul, neg_mul, neg_mul] at g
      exact neg3' _ _ _ g

private theorem zero3 : Bal3 (0 : SignType) (-0) 0 := by decide

/-- The three-term relations of the extension, at every pivot. -/
theorem centerSign_gp3 (H : HalfTurn M h) (p b c d e : Option E) :
    Bal3 (centerSign M h p b c * centerSign M h p d e)
      (-(centerSign M h p b d * centerSign M h p c e))
      (centerSign M h p b e * centerSign M h p c d) := by
  rcases p with _ | p
  · have z1 : ∀ x, centerSign M h none none x = 0 := fun x => by rcases x with _ | x <;> rfl
    have z2 : ∀ x, centerSign M h none x none = 0 := fun x => by rcases x with _ | x <;> rfl
    rcases b with _ | b
    · rw [z1, z1, z1, zero_mul, zero_mul, zero_mul]
      exact zero3
    rcases c with _ | c
    · rw [z2, z1, z1, zero_mul, mul_zero, mul_zero]
      exact zero3
    rcases d with _ | d
    · rw [z1, z2, z2, zero_mul, mul_zero, mul_zero]
      exact zero3
    rcases e with _ | e
    · rw [z2, z2, z2, zero_mul, mul_zero, mul_zero]
      exact zero3
    exact H.pivot_center b c d e
  · simp only [H.centerSign_sub]
    exact M.gp3 _ _ _ _ _

/-- Parallelism is transitive in the extension. -/
theorem centerSign_par (H : HalfTurn M h) (a b x u v w : Option E)
    (hx : centerSign M h a b x ≠ 0) (hu : ∀ y, centerSign M h a u y = 0)
    (hv : ∀ y, centerSign M h a v y = 0) : centerSign M h u v w = 0 := by
  have z1 : ∀ x, centerSign M h none none x = 0 := fun x => by rcases x with _ | x <;> rfl
  rcases a with _ | a
  · -- nothing old is parallel to the centre
    have old : ∀ u : E, ¬ ∀ y, centerSign M h none (some u) y = 0 := by
      intro u hu
      obtain ⟨q, hq⟩ := H.indep u
      apply hq
      have : M.χ u q (h u) = 0 := hu (some q)
      rw [swap_image M h, this, neg_zero]
    rcases u with _ | u
    · rcases v with _ | v
      · exact z1 w
      · exact absurd hv (old v)
    · exact absurd hu (old u)
  · have new : ¬ ∀ y, centerSign M h (some a) none y = 0 := by
      intro hn
      obtain ⟨q, hq⟩ := H.indep a
      apply hq
      have := hn (some q)
      rw [H.centerSign_sub] at this
      exact this
    rcases u with _ | u
    · exact absurd hu new
    rcases v with _ | v
    · exact absurd hv new
    have hx' : M.χ a (b.getD (h a)) (x.getD (h a)) ≠ 0 := by
      rw [← H.centerSign_sub]; exact hx
    rw [H.centerSign_sub]
    exact M.parallel hx' (fun y => hu (some y)) (fun y => hv (some y)) _

private theorem exchange_key : ∀ p q r t : SignType, Bal4 p (-q) r (-t) → 0 ≤ q → 0 ≤ -r →
    0 ≤ t → 0 ≤ p := by decide

/-- The extension of `M` by the centre of the half-turn `h`. -/
def center (H : HalfTurn M h) : Chirotope3 (Option E) where
  χ := centerSign M h
  nonzero := by
    obtain ⟨a, b, c, habc⟩ := M.nonzero
    exact ⟨some a, some b, some c, habc⟩
  swap12 := H.centerSign_swap12
  swap23 := H.centerSign_swap23
  exchange := by
    intro x₁ x₂ x₃ y₁ y₂ y₃ h1 h2 h3
    have cyc : ∀ a b c, centerSign M h b c a = centerSign M h a b c := fun a b c => by
      rw [H.centerSign_swap23 b a c, H.centerSign_swap12 a b c, neg_neg]
    have e := bal4_of_gp3 H.centerSign_swap12 H.centerSign_swap23 H.centerSign_gp3
      H.centerSign_par x₂ x₃ x₁ y₁ y₂ y₃
    rw [cyc x₁ x₂ x₃, cyc y₁ x₂ x₃, cyc y₂ x₂ x₃, cyc y₃ x₂ x₃] at e
    rw [H.centerSign_swap12 x₁ y₁ y₃, mul_neg] at h2
    rw [cyc x₁ y₁ y₂] at h3
    exact exchange_key _ _ _ _ e h1 h2 h3

end HalfTurn

end InvolutionCenter
