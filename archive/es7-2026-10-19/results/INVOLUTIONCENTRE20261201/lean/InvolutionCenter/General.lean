import InvolutionCenter.Center

/-!
# Involutions with fixed elements, and chirotopes with parallel elements

The theorem in its most general form.  `M` is an acyclic chirotope of rank three, not necessarily
simple, and `h` is an involution which preserves all signs and moves at least one element out of
its parallel class.  There is exactly one acyclic one-element extension in which `h` fixes the new
element `c`, and it is given by `χ p q c = χ p q (h p)`.

If `h` moves every element out of its parallel class, this is the extension of `Center.lean`.  If
some element `z` is fixed or parallel to its image, the extension is the positive parallel copy
of `z`; this case does not give a new simple element.
-/

namespace InvolutionCenter

variable {E : Type*} {M : Chirotope3 E} {h : E → E}

/-- Two elements are parallel if they are dependent (together with any third element). -/
def Chirotope3.Parallel (M : Chirotope3 E) (z w : E) : Prop := ∀ x, M.χ z w x = 0

private theorem w1 : ∀ x y : SignType, Bal4 x (-y) 0 (-0) → x = y := by decide

/-- In an acyclic chirotope parallel elements are positively parallel: they have the same signs. -/
theorem Chirotope3.Parallel.sign_eq (ha : M.Acyclic) {z w : E} (hzw : M.Parallel z w) (a b : E) :
    M.χ w a b = M.χ z a b := by
  have e := ha.bal4 z w a b
  rw [hzw b, hzw a] at e
  exact w1 _ _ e

namespace SignInvolution

/-- If `z` is parallel to its image, then it lies on the line of `x` and `h x` for every `x`. -/
theorem parallel_line (H : SignInvolution M h) {z : E} (hz : M.Parallel z (h z)) (x : E) :
    M.χ x (h x) z = 0 := by
  rw [M.cyc z x (h x), ← H.obs z x, M.swap23 z (h z) x, hz x, neg_zero]

/-- All elements which are parallel to their images are parallel to each other, as soon as some
element is not parallel to its image. -/
theorem parallel_of_parallel (H : SignInvolution M h) (hm : ∃ p q, M.χ p (h p) q ≠ 0) {z w : E}
    (hz : M.Parallel z (h z)) (hw : M.Parallel w (h w)) : M.Parallel z w := by
  intro x
  by_contra hx
  by_cases hxp : M.Parallel x (h x)
  · obtain ⟨p, q, hpq⟩ := hm
    exact hx (M.closure hpq (H.parallel_line hz p) (H.parallel_line hw p)
      (H.parallel_line hxp p))
  · have : ∃ y, M.χ x (h x) y ≠ 0 := by
      by_contra hcon
      apply hxp
      intro y
      by_contra hy
      exact hcon ⟨y, hy⟩
    obtain ⟨y, hy⟩ := this
    exact hx (M.closure hy (H.parallel_line hz x) (H.parallel_line hw x) (M.self13 x (h x)))

end SignInvolution

/-! ### Parallel copies -/

/-- The extension of `M` by a positive parallel copy of `z`. -/
def Chirotope3.parallelCopy (M : Chirotope3 E) (z : E) : Chirotope3 (Option E) where
  χ a b c := M.χ (a.getD z) (b.getD z) (c.getD z)
  nonzero := by
    obtain ⟨a, b, c, habc⟩ := M.nonzero
    exact ⟨some a, some b, some c, habc⟩
  swap12 _ _ _ := M.swap12 _ _ _
  swap23 _ _ _ := M.swap23 _ _ _
  exchange _ _ _ _ _ _ := M.exchange _ _ _ _ _ _

theorem Chirotope3.parallelCopy_extends (M : Chirotope3 E) (z : E) :
    (M.parallelCopy z).Extends M := fun _ _ _ => rfl

theorem Chirotope3.parallelCopy_acyclic (hM : M.Acyclic) (z : E) : (M.parallelCopy z).Acyclic :=
  Chirotope3.acyclic_of_bal4 fun _ _ _ _ _ _ _ _ _ _ => hM.bal4 _ _ _ _

/-- A map which sends `z` to a parallel element acts on the parallel copy as on `M`. -/
theorem Chirotope3.parallelCopy_map (ha : M.Acyclic) {g : E → E} {z : E}
    (hz : M.Parallel z (g z)) (a b c : Option E) :
    (M.parallelCopy z).χ (Option.map g a) (Option.map g b) (Option.map g c) =
      M.χ (g (a.getD z)) (g (b.getD z)) (g (c.getD z)) := by
  have s1 : ∀ x y, M.χ z x y = M.χ (g z) x y := fun x y => (hz.sign_eq ha x y).symm
  have s2 : ∀ x y, M.χ x z y = M.χ x (g z) y := fun x y => by
    rw [M.swap12 z x y, s1, ← M.swap12 (g z) x y]
  have s3 : ∀ x y, M.χ x y z = M.χ x y (g z) := fun x y => by
    rw [M.cyc z x y, s1, ← M.cyc (g z) x y]
  have e1 : ∀ (a : Option E) (x y : E), M.χ ((Option.map g a).getD z) x y =
      M.χ (g (a.getD z)) x y := fun a x y => by
    rcases a with _ | a
    · exact s1 x y
    · rfl
  have e2 : ∀ (a : Option E) (x y : E), M.χ x ((Option.map g a).getD z) y =
      M.χ x (g (a.getD z)) y := fun a x y => by
    rcases a with _ | a
    · exact s2 x y
    · rfl
  have e3 : ∀ (a : Option E) (x y : E), M.χ x y ((Option.map g a).getD z) =
      M.χ x y (g (a.getD z)) := fun a x y => by
    rcases a with _ | a
    · exact s3 x y
    · rfl
  show M.χ ((Option.map g a).getD z) ((Option.map g b).getD z) ((Option.map g c).getD z) = _
  rw [e1, e2, e3]

theorem Chirotope3.parallelCopy_preserves (ha : M.Acyclic) {g : E → E} (hg : M.Preserves g) {z : E}
    (hz : M.Parallel z (g z)) : (M.parallelCopy z).Preserves (Option.map g) := by
  intro a b c
  rw [Chirotope3.parallelCopy_map ha hz]
  exact hg _ _ _

theorem Chirotope3.parallelCopy_reverses (ha : M.Acyclic) {g : E → E} (hg : M.Reverses g) {z : E}
    (hz : M.Parallel z (g z)) : (M.parallelCopy z).Reverses (Option.map g) := by
  intro a b c
  rw [Chirotope3.parallelCopy_map ha hz]
  exact hg _ _ _

namespace SignInvolution

/-! ### Existence and uniqueness -/

/-- Uniqueness in the case of an element `z` parallel to its image. -/
theorem eq_parallelCopy (H : SignInvolution M h) (hm : ∃ p q, M.χ p (h p) q ≠ 0) {z : E}
    (hz : M.Parallel z (h z)) {N : Chirotope3 (Option E)} (hN : N.Extends M) (hac : N.Acyclic)
    (hfix : N.Preserves (Option.map h)) : N = M.parallelCopy z := by
  have HN : SignInvolution N (Option.map h) :=
    { acyclic := hac
      inv := fun e => by
        rcases e with _ | e
        · rfl
        · exact congrArg some (H.inv e)
      pres := hfix }
  have hmN : ∃ p q, N.χ p (Option.map h p) q ≠ 0 := by
    obtain ⟨p, q, hpq⟩ := hm
    exact ⟨some p, some q, fun h0 => hpq (by rw [← hN]; exact h0)⟩
  have hzN : N.Parallel (some z) (Option.map h (some z)) := by
    intro x
    rcases x with _ | x
    · exact H.new_zero hfix z
    · have e : N.χ (some z) (some (h z)) (some x) = M.χ z (h z) x := hN z (h z) x
      exact e.trans (hz x)
  have hcN : N.Parallel none (Option.map h none) := fun x => N.self12 none x
  have par : N.Parallel (some z) none := HN.parallel_of_parallel hmN hzN hcN
  refine Chirotope3.ext_of_extends hN (M.parallelCopy_extends z) fun p q => ?_
  rw [N.cyc none (some p) (some q), par.sign_eq hac, hN]
  exact (M.cyc z p q).symm

/-- Either no element is parallel to its image, or some element is. -/
theorem halfTurn_or_parallel (H : SignInvolution M h) :
    HalfTurn M h ∨ ∃ z, M.Parallel z (h z) := by
  by_cases hz : ∃ z, M.Parallel z (h z)
  · exact Or.inr hz
  · refine Or.inl { H with indep := fun p => ?_ }
    by_contra hcon
    apply hz
    refine ⟨p, fun x => ?_⟩
    by_contra hx
    exact hcon ⟨x, hx⟩

/-- **Existence and uniqueness, general form.**  An acyclic chirotope of rank three with a
sign-preserving involution which moves some element out of its parallel class has an acyclic
one-element extension in which the involution fixes the new element and preserves all signs, and
this extension is unique. -/
theorem exists_extension (H : SignInvolution M h) (hm : ∃ p q, M.χ p (h p) q ≠ 0) :
    ∃ N : Chirotope3 (Option E), N.Extends M ∧ N.Acyclic ∧ N.Preserves (Option.map h) ∧
      ∀ N' : Chirotope3 (Option E), N'.Extends M → N'.Acyclic →
        N'.Preserves (Option.map h) ∨ N'.Reverses (Option.map h) → N' = N := by
  rcases H.halfTurn_or_parallel with K | ⟨z, hz⟩
  · exact ⟨K.center, K.center_extends, K.center_acyclic, K.center_fixed, fun N' h1 h2 h3 =>
      K.eq_center h1 h2 h3⟩
  · exact ⟨M.parallelCopy z, M.parallelCopy_extends z, Chirotope3.parallelCopy_acyclic H.acyclic z,
      Chirotope3.parallelCopy_preserves H.acyclic H.pres hz, fun N' h1 h2 h3 =>
        H.eq_parallelCopy hm hz h1 h2 (preserves_of_automorphism h1 H.pres h3)⟩

/-- The sign formula in the general form. -/
theorem sign_formula (H : SignInvolution M h) (hm : ∃ p q, M.χ p (h p) q ≠ 0)
    {N : Chirotope3 (Option E)} (hN : N.Extends M) (hac : N.Acyclic)
    (hfix : N.Preserves (Option.map h)) (p q : E) :
    N.χ (some p) (some q) none = M.χ p q (h p) := by
  by_cases hp : ∃ q, M.χ p (h p) q ≠ 0
  · rw [N.swap23 (some p) none (some q), H.sign_of_fixed hN hac hfix hp q, swap_image M h, neg_neg]
  · have hpar : M.Parallel p (h p) := fun x => by
      by_contra hx
      exact hp ⟨x, hx⟩
    rw [H.eq_parallelCopy hm hpar hN hac hfix]
    show M.χ p q p = M.χ p q (h p)
    rw [M.self13, ← neg_neg (M.χ p q (h p)), ← swap_image M h, hpar q, neg_zero]

/-! ### The centre lies between the elements of a pair -/

private theorem between_key : ∀ γ a b s : SignType, γ ≠ 0 →
    Bal4 (a * -γ) (-(b * γ)) (s * γ) (-0) → Bal3 a b (-s) := by decide

private theorem between_self : ∀ a : SignType, Bal3 a a (-a) := by decide

/-- For every line `x y` and every pair `p, h p`, the signs of `p` and `h p` and the negative of
the sign of the new element are balanced: the new element lies between `p` and `h p`. -/
theorem between (H : SignInvolution M h) (hm : ∃ p q, M.χ p (h p) q ≠ 0)
    {N : Chirotope3 (Option E)} (hN : N.Extends M) (hac : N.Acyclic)
    (hfix : N.Preserves (Option.map h)) (x y p : E) :
    Bal3 (M.χ x y p) (M.χ x y (h p)) (-M.χ x y (h x)) := by
  rw [← H.sign_formula hm hN hac hfix x y]
  by_cases hp : ∃ q, M.χ p (h p) q ≠ 0
  · have hp' : ∃ q, M.χ (h p) (h (h p)) q ≠ 0 := by
      obtain ⟨q, hq⟩ := hp
      refine ⟨q, ?_⟩
      rw [H.inv, M.swap12 p (h p) q]
      exact neg_ne_zero_of_ne hq
    have s1 : ∀ q : E, N.χ (some (h p)) none (some q) = -M.χ p (h p) q := fun q => by
      rw [H.sign_of_fixed hN hac hfix hp' q, H.inv, M.swap12 p (h p) q]
    have s2 : ∀ q : E, N.χ (some p) none (some q) = M.χ p (h p) q := fun q =>
      H.sign_of_fixed hN hac hfix hp q
    obtain ⟨q, hq⟩ := hp
    have o := N.orth4 (some x) (some y) (some p) (some (h p)) none (some q)
    rw [s1, s2, H.new_zero hfix p, mul_zero, hN, hN, hN] at o
    exact between_key _ _ _ _ hq o
  · have hpar : M.Parallel p (h p) := fun x => by
      by_contra hx
      exact hp ⟨x, hx⟩
    have e1 : M.χ x y (h p) = M.χ x y p := by
      rw [M.cyc (h p) x y, hpar.sign_eq H.acyclic, M.cyc p x y]
    have e2 : N.χ (some x) (some y) none = M.χ x y p := by
      rw [H.eq_parallelCopy hm hpar hN hac hfix]
      rfl
    rw [e1, e2]
    exact between_self _

/-! ### The localization -/

private theorem loc_key : ∀ a s : SignType, Bal3 0 a (-s) → a = s := by decide

/-- If `p` lies on the line `x y`, then `h p` has the sign of the new element. -/
theorem side (H : SignInvolution M h) (hm : ∃ p q, M.χ p (h p) q ≠ 0) {x y p : E}
    (hp : M.χ x y p = 0) : M.χ x y (h p) = M.χ x y (h x) := by
  obtain ⟨N, h1, h2, h3, -⟩ := H.exists_extension hm
  have e := H.between hm h1 h2 h3 x y p
  rw [hp] at e
  exact loc_key _ _ e

/-- The value `X (h p)` does not depend on the zero `p` of the cocircuit `X`. -/
theorem localization_wellDefined (H : SignInvolution M h) (hm : ∃ p q, M.χ p (h p) q ≠ 0)
    {X : E → SignType} (hX : M.IsCocircuit X) {p q : E} (hp : X p = 0) (hq : X q = 0) :
    X (h p) = X (h q) := by
  obtain ⟨-, x, y, rfl⟩ := hX
  rw [H.side hm hp, H.side hm hq]

/-- The localization of the extension: the cocircuit `X` of `M` extends to the cocircuit of the
extension whose value at the new element is `X (h p)`, for any zero `p` of `X`. -/
theorem localization (H : SignInvolution M h) (hm : ∃ p q, M.χ p (h p) q ≠ 0)
    {N : Chirotope3 (Option E)} (hN : N.Extends M) (hac : N.Acyclic)
    (hfix : N.Preserves (Option.map h)) {X : E → SignType} (hX : M.IsCocircuit X) {p : E}
    (hp : X p = 0) : N.IsCocircuit (fun e => e.elim (X (h p)) X) := by
  obtain ⟨⟨e, he⟩, x, y, rfl⟩ := hX
  refine ⟨⟨some e, he⟩, some x, some y, ?_⟩
  funext z
  rcases z with _ | z
  · show M.χ x y (h p) = N.χ (some x) (some y) none
    rw [H.sign_formula hm hN hac hfix, H.side hm hp]
  · exact (hN x y z).symm

/-- The localization is the only one: a cocircuit of the extension which restricts to `X` has the
value `X (h p)` at the new element, for any zero `p` of `X`. -/
theorem localization_unique (H : SignInvolution M h) (hm : ∃ p q, M.χ p (h p) q ≠ 0)
    {N : Chirotope3 (Option E)} (hN : N.Extends M) (hac : N.Acyclic)
    (hfix : N.Preserves (Option.map h)) {X : E → SignType} {Y : Option E → SignType}
    (hY : N.IsCocircuit Y) (hYX : ∀ e, Y (some e) = X e) {p : E} (hp : X p = 0) :
    Y none = X (h p) := by
  obtain ⟨-, a, b, rfl⟩ := hY
  rw [← hYX] at hp
  rw [← hYX]
  have s : ∀ p q : E, N.χ none (some p) (some q) = M.χ p q (h p) := fun p q => by
    rw [← N.cyc none (some p) (some q), H.sign_formula hm hN hac hfix]
  rcases a with _ | a <;> rcases b with _ | b
  · rw [N.self13, N.self12]
  · rw [s] at hp
    rw [s, N.self13, M.swap23 b (h b) (h p), H.image_image, hp, neg_zero]
  · rw [N.swap12 none (some a) (some p), s] at hp
    rw [N.swap12 none (some a) (some (h p)), s, N.self23, M.swap23 a (h a) (h p), H.image_image,
      neg_neg]
    have k0 : ∀ x : SignType, -x = 0 → x = 0 := by decide
    exact (k0 _ hp).symm
  · rw [hN] at hp
    rw [hN, H.sign_formula hm hN hac hfix, H.side hm hp]

/-! ### Invariance -/

private theorem m1 : ∀ t s : SignType, Bal4 (t * s) 0 0 0 → s ≠ 0 → t = 0 := by decide

/-- A symmetry which commutes with the involution permutes the elements that are parallel to their
images. -/
theorem parallel_map (hs : ∃ a b c : E, M.χ a b c ≠ 0) {g : E → E}
    (hg : M.Preserves g ∨ M.Reverses g) (hc : ∀ e, g (h e) = h (g e)) {z : E}
    (hz : M.Parallel z (h z)) : M.Parallel (g z) (h (g z)) := by
  obtain ⟨a, b, c, habc⟩ := hs
  have e : ∀ a b c, M.χ (g a) (g b) (g c) = 0 ↔ M.χ a b c = 0 := by
    intro a b c
    rcases hg with hg | hg
    · rw [hg]
    · rw [hg]
      have k : ∀ x : SignType, -x = 0 ↔ x = 0 := by decide
      exact k _
  intro x
  have o := M.orth4 (g z) (h (g z)) x (g a) (g b) (g c)
  have v : ∀ y, M.χ (g z) (h (g z)) (g y) = 0 := fun y => by
    rw [← hc, e]; exact hz y
  rw [v, v, v, zero_mul, zero_mul, zero_mul, neg_zero] at o
  exact m1 _ _ o (fun h0 => habc ((e a b c).mp h0))

/-- The extension is invariant under every orientation-preserving symmetry of `M` which commutes
with the involution. -/
theorem extension_preserves (H : SignInvolution M h) (hm : ∃ p q, M.χ p (h p) q ≠ 0)
    {N : Chirotope3 (Option E)} (hN : N.Extends M) (hac : N.Acyclic)
    (hfix : N.Preserves (Option.map h)) {g : E → E} (hg : M.Preserves g)
    (hc : ∀ e, g (h e) = h (g e)) : N.Preserves (Option.map g) := by
  rcases H.halfTurn_or_parallel with K | ⟨z, hz⟩
  · rw [K.eq_center_of_preserves hN hac hfix]
    exact K.center_preserves hg hc
  · rw [H.eq_parallelCopy hm hz hN hac hfix]
    exact Chirotope3.parallelCopy_preserves H.acyclic hg
      (H.parallel_of_parallel hm hz (parallel_map M.nonzero (Or.inl hg) hc hz))

/-- The extension is invariant under every orientation-reversing symmetry of `M` which commutes
with the involution. -/
theorem extension_reverses (H : SignInvolution M h) (hm : ∃ p q, M.χ p (h p) q ≠ 0)
    {N : Chirotope3 (Option E)} (hN : N.Extends M) (hac : N.Acyclic)
    (hfix : N.Preserves (Option.map h)) {g : E → E} (hg : M.Reverses g)
    (hc : ∀ e, g (h e) = h (g e)) : N.Reverses (Option.map g) := by
  rcases H.halfTurn_or_parallel with K | ⟨z, hz⟩
  · rw [K.eq_center_of_preserves hN hac hfix]
    exact K.center_reverses hg hc
  · rw [H.eq_parallelCopy hm hz hN hac hfix]
    exact Chirotope3.parallelCopy_reverses H.acyclic hg
      (H.parallel_of_parallel hm hz (parallel_map M.nonzero (Or.inr hg) hc hz))

/-- A fixed extension is not uniform. -/
theorem not_uniform (H : SignInvolution M h) (hm : ∃ p q, M.χ p (h p) q ≠ 0)
    {N : Chirotope3 (Option E)} (hN : N.Extends M) (hac : N.Acyclic)
    (hfix : N.Preserves (Option.map h)) : ¬ N.Uniform := by
  intro hu
  obtain ⟨p, q, hpq⟩ := hm
  have hp : p ≠ h p := fun e => hpq (by rw [← e]; exact M.self12 _ _)
  have e := H.sign_formula ⟨p, q, hpq⟩ hN hac hfix p (h p)
  rw [M.self23] at e
  exact hu (some p) (some (h p)) none (fun e' => hp (Option.some.inj e'))
    (Option.some_ne_none _) (Option.some_ne_none _) e

end SignInvolution

/-! ### Uniqueness as an oriented matroid

A chirotope and its negative describe the same oriented matroid.  The extensions above are
normalized by the requirement that they restrict to `M` itself.  Without the normalization the
extension is unique up to sign. -/

/-- The negative of a chirotope; it describes the same oriented matroid. -/
def Chirotope3.neg (M : Chirotope3 E) : Chirotope3 E where
  χ a b c := -M.χ a b c
  nonzero := by
    obtain ⟨a, b, c, habc⟩ := M.nonzero
    exact ⟨a, b, c, neg_ne_zero_of_ne habc⟩
  swap12 a b c := by rw [M.swap12]
  swap23 a b c := by rw [M.swap23]
  exchange x₁ x₂ x₃ y₁ y₂ y₃ h1 h2 h3 := by
    rw [neg_mul, mul_neg, neg_neg] at *
    exact M.exchange x₁ x₂ x₃ y₁ y₂ y₃ h1 h2 h3

theorem Chirotope3.neg_neg' (M : Chirotope3 E) : M.neg.neg = M := by
  refine Chirotope3.ext ?_
  funext a b c
  show - -M.χ a b c = M.χ a b c
  rw [neg_neg]

private theorem n1 : ∀ p q r t : SignType, Bal4 p (-q) r (-t) → Bal4 (-p) (-(-q)) (-r) (-(-t)) := by
  decide

theorem Chirotope3.Acyclic.neg (ha : M.Acyclic) : M.neg.Acyclic :=
  Chirotope3.acyclic_of_bal4 fun a b c d _ _ _ _ _ _ => n1 _ _ _ _ (ha.bal4 a b c d)

theorem Chirotope3.Preserves.neg {g : E → E} (hg : M.Preserves g) : M.neg.Preserves g := by
  intro a b c
  show -M.χ (g a) (g b) (g c) = -M.χ a b c
  rw [hg]

theorem Chirotope3.Reverses.neg {g : E → E} (hg : M.Reverses g) : M.neg.Reverses g := by
  intro a b c
  show -M.χ (g a) (g b) (g c) = - -M.χ a b c
  rw [hg]

/-- Uniqueness up to sign: an acyclic chirotope on the enlarged ground set which restricts to `M`
or to its negative, and for which the extended involution is an automorphism, is the normalized
extension or its negative. -/
theorem SignInvolution.unique_up_to_sign (H : SignInvolution M h)
    (hm : ∃ p q, M.χ p (h p) q ≠ 0) {N N' : Chirotope3 (Option E)} (hN : N.Extends M)
    (hac : N.Acyclic) (hfix : N.Preserves (Option.map h))
    (hN' : (∀ a b c, N'.χ (some a) (some b) (some c) = M.χ a b c) ∨
      ∀ a b c, N'.χ (some a) (some b) (some c) = -M.χ a b c)
    (hac' : N'.Acyclic)
    (hfix' : N'.Preserves (Option.map h) ∨ N'.Reverses (Option.map h)) : N' = N ∨ N' = N.neg := by
  obtain ⟨N₀, n1, n2, n3, n4⟩ := H.exists_extension hm
  have e0 : N = N₀ := n4 N hN hac (Or.inl hfix)
  rcases hN' with hN' | hN'
  · exact Or.inl ((n4 N' hN' hac' hfix').trans e0.symm)
  · refine Or.inr ?_
    have e1 : N'.neg = N₀ := by
      refine n4 N'.neg ?_ hac'.neg ?_
      · intro a b c
        show -N'.χ (some a) (some b) (some c) = M.χ a b c
        rw [hN', neg_neg]
      · rcases hfix' with k | k
        · exact Or.inl k.neg
        · exact Or.inr k.neg
    rw [e0, ← e1, Chirotope3.neg_neg']

/-! ### The simple case -/

/-- In a simple chirotope, an involution which is not the identity moves some element out of its
parallel class. -/
theorem moves_of_simple (hs : M.Simple) (hne : ∃ e, h e ≠ e) : ∃ p q, M.χ p (h p) q ≠ 0 := by
  obtain ⟨e, he⟩ := hne
  obtain ⟨q, hq⟩ := hs e (h e) (fun e' => he e'.symm)
  exact ⟨e, q, hq⟩

/-- In a simple acyclic chirotope of rank three, a sign-preserving involution other than the
identity has at most one fixed element. -/
theorem SignInvolution.fixed_unique (H : SignInvolution M h) (hs : M.Simple)
    (hne : ∃ e, h e ≠ e) {z w : E} (hz : h z = z) (hw : h w = w) : z = w := by
  by_contra hzw
  obtain ⟨x, hx⟩ := hs z w hzw
  refine hx (H.parallel_of_parallel (moves_of_simple hs hne) ?_ ?_ x)
  · intro y; rw [hz]; exact M.self12 z y
  · intro y; rw [hw]; exact M.self12 w y

/-! ### Symmetries of even order -/

/-- The `n`-th iterate of a map. -/
def iter (g : E → E) : Nat → E → E
  | 0, e => e
  | n + 1, e => g (iter g n e)

theorem iter_comm (g : E → E) (n : Nat) (e : E) : g (iter g n e) = iter g n (g e) := by
  induction n with
  | zero => rfl
  | succ n ih => show g (g (iter g n e)) = g (iter g n (g e)); rw [ih]

theorem iter_preserves {g : E → E} (hg : M.Preserves g) (n : Nat) : M.Preserves (iter g n) := by
  induction n with
  | zero => intro a b c; rfl
  | succ n ih =>
    intro a b c
    show M.χ (g (iter g n a)) (g (iter g n b)) (g (iter g n c)) = M.χ a b c
    rw [hg, ih]

theorem iter_map (g : E → E) (n : Nat) (x : Option E) :
    iter (Option.map g) n x = Option.map (iter g n) x := by
  induction n with
  | zero => rcases x with _ | x <;> rfl
  | succ n ih =>
    show Option.map g (iter (Option.map g) n x) = _
    rw [ih]
    rcases x with _ | x <;> rfl

/-- **Even order.**  Let `g` be a map of the elements of an acyclic chirotope of rank three which
preserves all signs, such that `g^(2m)` is the identity and `g^m` moves some element out of its
parallel class (in a simple chirotope: `g^m` is not the identity).  Then there is an acyclic
one-element extension in which `g` fixes the new element and preserves all signs, there is only
one, and it is not uniform. -/
theorem even_order (ha : M.Acyclic) {g : E → E} (hg : M.Preserves g) (m : Nat)
    (h1 : ∀ e, iter g m (iter g m e) = e) (h2 : ∃ p q, M.χ p (iter g m p) q ≠ 0) :
    ∃ N : Chirotope3 (Option E), (N.Extends M ∧ N.Acyclic ∧ N.Preserves (Option.map g)) ∧
      (∀ N' : Chirotope3 (Option E), N'.Extends M → N'.Acyclic → N'.Preserves (Option.map g) →
        N' = N) ∧ ¬ N.Uniform := by
  have H : SignInvolution M (iter g m) :=
    { acyclic := ha, inv := h1, pres := iter_preserves hg m }
  have step : ∀ N : Chirotope3 (Option E), N.Preserves (Option.map g) →
      N.Preserves (Option.map (iter g m)) := by
    intro N hN a b c
    have := iter_preserves hN m a b c
    rwa [iter_map, iter_map, iter_map] at this
  obtain ⟨N, n1, n2, n3, n4⟩ := H.exists_extension h2
  exact ⟨N, ⟨n1, n2, H.extension_preserves h2 n1 n2 n3 hg (iter_comm g m)⟩,
    fun N' k1 k2 k3 => n4 N' k1 k2 (Or.inl (step N' k3)), H.not_uniform h2 n1 n2 n3⟩

end InvolutionCenter
