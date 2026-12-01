import InvolutionCenter.Extension

/-!
# Properties and uniqueness of the extension by the centre

The extension of `Extension.lean` is acyclic, it is invariant under every automorphism that
commutes with the involution, and it is the only acyclic one-element extension in which the
involution fixes the new element.
-/

namespace InvolutionCenter

variable {E : Type*} {M : Chirotope3 E} {h : E → E}

namespace HalfTurn

/-- The extension restricts to `M`. -/
theorem center_extends (H : HalfTurn M h) : H.center.Extends M := fun _ _ _ => rfl

/-- The new signs. -/
theorem center_sign (H : HalfTurn M h) (p q : E) :
    H.center.χ (some p) (some q) none = M.χ p q (h p) ∧
      H.center.χ (some p) (some q) none = M.χ p q (h q) :=
  ⟨rfl, H.obs p q⟩

/-! ### Invariance -/

/-- Every orientation-preserving symmetry which commutes with the involution extends. -/
theorem center_preserves (H : HalfTurn M h) {g : E → E} (hg : M.Preserves g)
    (hc : ∀ e, g (h e) = h (g e)) : H.center.Preserves (Option.map g) := by
  intro a b c
  rcases a with _ | a <;> rcases b with _ | b <;> rcases c with _ | c
  · rfl
  · rfl
  · rfl
  · show M.χ (g b) (g c) (h (g b)) = M.χ b c (h b)
    rw [← hc]; exact hg _ _ _
  · rfl
  · show M.χ (g c) (g a) (h (g c)) = M.χ c a (h c)
    rw [← hc]; exact hg _ _ _
  · show M.χ (g a) (g b) (h (g a)) = M.χ a b (h a)
    rw [← hc]; exact hg _ _ _
  · exact hg a b c

/-- Every orientation-reversing symmetry which commutes with the involution extends. -/
theorem center_reverses (H : HalfTurn M h) {g : E → E} (hg : M.Reverses g)
    (hc : ∀ e, g (h e) = h (g e)) : H.center.Reverses (Option.map g) := by
  intro a b c
  rcases a with _ | a <;> rcases b with _ | b <;> rcases c with _ | c
  · exact neg_zero.symm
  · exact neg_zero.symm
  · exact neg_zero.symm
  · show M.χ (g b) (g c) (h (g b)) = -M.χ b c (h b)
    rw [← hc]; exact hg _ _ _
  · exact neg_zero.symm
  · show M.χ (g c) (g a) (h (g c)) = -M.χ c a (h c)
    rw [← hc]; exact hg _ _ _
  · show M.χ (g a) (g b) (h (g a)) = -M.χ a b (h a)
    rw [← hc]; exact hg _ _ _
  · exact hg a b c

/-- The involution itself fixes the new element. -/
theorem center_fixed (H : HalfTurn M h) : H.center.Preserves (Option.map h) :=
  H.center_preserves H.pres fun _ => rfl

/-! ### Acyclicity -/

private theorem a2 : ∀ t u v : SignType, u ≤ 0 → v ≤ 0 → Bal4 u (-t) v (-1) → t = -1 := by decide
private theorem a3 : ∀ t u v : SignType, u ≤ 0 → 0 ≤ v → Bal4 u (-v) t (-1) → t = 1 := by decide
private theorem a4 : ∀ u v : SignType, v ≤ 0 → 0 ≤ u →
    Bal3 (-v * u) (-(-u * 1)) (u * 1) → u = 0 := by decide
private theorem a5 : ∀ u v : SignType, v ≤ 0 → 0 ≤ u →
    Bal3 (-v * -(-1)) (-(v * 1)) (-u * v) → v = 0 := by decide
private theorem a6 : ∀ t u : SignType, Bal3 (1 * t) (-(0 * u)) 0 → t = 0 := by decide

private theorem acyclic_pos (H : HalfTurn M h) {x y z : E} (hD : M.χ x y z = 1)
    (h1 : M.χ y z (h y) ≤ 0) (h2 : 0 ≤ M.χ x z (h x)) (h3 : M.χ x y (h x) ≤ 0) : False := by
  have ey := H.acyclic.bal4 x y z (h y)
  rw [hD, ← H.obs x y] at ey
  have ez := H.acyclic.bal4 x y z (h z)
  rw [hD, ← H.obs y z, ← H.obs x z] at ez
  have ty := a2 _ _ _ h1 h3 ey
  have tz := a3 _ _ _ h1 h2 ez
  have g1 := M.gp3 x (h x) y z (h z)
  rw [swap_image M h x y, ← H.obs x z, swap_image M h x z, tz, H.image_image x z, hD] at g1
  have u0 := a4 _ _ h3 h2 g1
  have g2 := M.gp3 x (h x) y (h y) z
  rw [swap_image M h x y, M.swap23 x z (h y), ty, H.image_image x y, hD, swap_image M h x z, ← H.obs x y] at g2
  have v0 := a5 _ _ h3 h2 g2
  obtain ⟨r, hr⟩ := H.indep x
  have g3 := M.gp3 x y z (h x) r
  rw [hD, v0, u0, mul_zero] at g3
  exact hr (a6 _ _ g3)

private theorem a7 : ∀ p q r : SignType, (p ≤ 0 → 0 ≤ q → r ≤ 0 → False) →
    Bal4 1 (-p) q (-r) := by
  intro p q r
  rcases sign_cases p with rfl | rfl | rfl <;> rcases sign_cases q with rfl | rfl | rfl <;>
    rcases sign_cases r with rfl | rfl | rfl <;> decide

private theorem a8 : ∀ p q r : SignType, (-p ≤ 0 → 0 ≤ r → q ≤ 0 → False) →
    Bal4 (-1) (-p) q (-r) := by
  intro p q r
  rcases sign_cases p with rfl | rfl | rfl <;> rcases sign_cases q with rfl | rfl | rfl <;>
    rcases sign_cases r with rfl | rfl | rfl <;> decide

private theorem a9 : ∀ p q r : SignType, Bal4 p (-q) r (-0) → Bal4 0 (-p) q (-r) := by decide

/-- The dependence of the centre and three old elements. -/
theorem center_bal4 (H : HalfTurn M h) (x y z : E) :
    Bal4 (M.χ x y z) (-M.χ y z (h y)) (M.χ x z (h x)) (-M.χ x y (h x)) := by
  rcases sign_cases (M.χ x y z) with hD | hD | hD
  · have e := H.acyclic.bal4 x y z (h x)
    rw [H.side (show M.χ y z x = 0 by rw [M.cyc x y z]; exact hD), hD] at e
    rw [hD]
    exact a9 _ _ _ e
  · rw [hD]
    exact a7 _ _ _ fun p1 p2 p3 => H.acyclic_pos hD p1 p2 p3
  · rw [hD]
    refine a8 _ _ _ fun p1 p2 p3 => H.acyclic_pos (x := x) (y := z) (z := y) ?_ ?_ p2 p3
    · rw [M.swap23 x y z, hD, neg_neg]
    · rw [H.swap y z]; exact p1

private theorem c1 : ∀ D p q r : SignType, Bal4 D (-p) q (-r) → Bal4 p (-D) (-q) (-(-r)) := by
  decide
private theorem c2 : ∀ D p q r : SignType, Bal4 D (-p) q (-r) → Bal4 (-p) (-(-q)) D (-r) := by
  decide
private theorem c3 : ∀ D p q r : SignType, Bal4 D (-p) q (-r) → Bal4 p (-q) r (-D) := by decide

/-- The extension is acyclic. -/
theorem center_acyclic (H : HalfTurn M h) : H.center.Acyclic := by
  refine Chirotope3.acyclic_of_bal4 ?_
  intro a b c d hab hac had hbc hbd hcd
  rcases a with _ | a <;> rcases b with _ | b
  · exact absurd rfl hab
  · rcases c with _ | c
    · exact absurd rfl hac
    rcases d with _ | d
    · exact absurd rfl had
    exact H.center_bal4 b c d
  · rcases c with _ | c
    · exact absurd rfl hbc
    rcases d with _ | d
    · exact absurd rfl hbd
    show Bal4 (M.χ c d (h c)) (-M.χ a c d) (M.χ d a (h d)) (-M.χ c a (h c))
    rw [H.swap a d, H.swap a c]
    exact c1 _ _ _ _ (H.center_bal4 a c d)
  · rcases c with _ | c
    · rcases d with _ | d
      · exact absurd rfl hcd
      show Bal4 (M.χ d b (h d)) (-M.χ d a (h d)) (M.χ a b d) (-M.χ a b (h a))
      rw [H.swap b d, H.swap a d]
      exact c2 _ _ _ _ (H.center_bal4 a b d)
    · rcases d with _ | d
      · show Bal4 (M.χ b c (h b)) (-M.χ a c (h a)) (M.χ a b (h a)) (-M.χ a b c)
        exact c3 _ _ _ _ (H.center_bal4 a b c)
      · exact H.acyclic.bal4 a b c d

/-! ### Uniqueness -/

end HalfTurn

private theorem u1 : ∀ γ u v : SignType, γ ≠ 0 → Bal3 0 (-(γ * u)) (-γ * v) → u = -v := by decide
private theorem u2 : ∀ γ v : SignType, γ ≠ 0 → Bal4 (-v) (-v) γ (-0) → v = γ := by decide
private theorem u3 : ∀ δ w : SignType, δ ≠ 0 → Bal3 (δ * w) 0 0 → w = 0 := by decide

/-- In an extension in which the involution fixes the new element `c` and preserves all signs, the
triple `p, h p, c` is dependent. -/
theorem SignInvolution.new_zero (H : SignInvolution M h) {N : Chirotope3 (Option E)}
    (hfix : N.Preserves (Option.map h)) (p : E) : N.χ (some p) (some (h p)) none = 0 := by
  have z : N.χ none (some p) (some (h p)) = 0 := by
    have e : N.χ none (some (h p)) (some (h (h p))) = N.χ none (some p) (some (h p)) :=
      hfix none (some p) (some (h p))
    rw [H.inv, N.swap23 none (some p) (some (h p))] at e
    exact eq_zero_of_eq_neg e.symm
  rw [N.cyc none (some p) (some (h p))]
  exact z

/-- In an acyclic extension in which the involution fixes the new element `c` and preserves all
signs, `c` and `h p` have the same signs in the contraction at `p`, as soon as `p` and `h p` are
independent. -/
theorem SignInvolution.sign_of_fixed (H : SignInvolution M h) {N : Chirotope3 (Option E)}
    (hN : N.Extends M) (hac : N.Acyclic) (hfix : N.Preserves (Option.map h)) {p : E}
    (hp : ∃ q, M.χ p (h p) q ≠ 0) (q : E) : N.χ (some p) none (some q) = M.χ p (h p) q := by
  have z' : N.χ (some p) (some (h p)) none = 0 := H.new_zero hfix p
  have main : ∀ q : E, M.χ p (h p) q ≠ 0 → N.χ (some p) none (some q) = M.χ p (h p) q := by
    intro q hγ
    have g := N.gp3 (some p) (some (h p)) none (some q) (some (h q))
    have hu : N.χ (some p) none (some (h q)) = N.χ (some (h p)) none (some q) := by
      have e : N.χ (some (h (h p))) none (some (h q)) = N.χ (some (h p)) none (some q) :=
        hfix (some (h p)) none (some q)
      rwa [H.inv] at e
    have hm : M.χ p (h p) (h q) = -M.χ p (h p) q := by rw [H.image_image, swap_image M h, neg_neg]
    rw [z', zero_mul, hu, hN p (h p) q, hN p (h p) (h q), hm] at g
    have huv := u1 _ _ _ hγ g
    have e := hac.bal4 (some p) (some (h p)) none (some q)
    rw [z', hN p (h p) q, huv] at e
    exact u2 _ _ hγ e
  by_cases hγ : M.χ p (h p) q = 0
  · obtain ⟨r, hr⟩ := hp
    have g := N.gp3 (some p) (some (h p)) (some r) none (some q)
    rw [z', hN p (h p) r, hN p (h p) q, hγ, zero_mul, zero_mul, neg_zero] at g
    rw [hγ]
    exact u3 _ _ hr g
  · exact main q hγ

/-- Two extensions of `M` agree if they agree on the triples with one new element. -/
theorem Chirotope3.ext_of_extends {N N' : Chirotope3 (Option E)} (hN : N.Extends M)
    (hN' : N'.Extends M)
    (hs : ∀ p q, N.χ (some p) (some q) none = N'.χ (some p) (some q) none) : N = N' := by
  refine Chirotope3.ext ?_
  funext a b c
  rcases a with _ | a <;> rcases b with _ | b <;> rcases c with _ | c
  · rw [N.self12, N'.self12]
  · rw [N.self12, N'.self12]
  · rw [N.self13, N'.self13]
  · rw [← N.cyc none (some b) (some c), ← N'.cyc none (some b) (some c)]; exact hs b c
  · rw [N.self23, N'.self23]
  · rw [← N.cyc' (some a) none (some c), ← N'.cyc' (some a) none (some c)]; exact hs c a
  · exact hs a b
  · rw [hN, hN']

/-- If a map preserves the signs of `M`, its extension by `c ↦ c` cannot reverse the signs of an
extension of `M`. -/
theorem preserves_of_automorphism {N : Chirotope3 (Option E)} (hN : N.Extends M) {g : E → E}
    (hg : M.Preserves g) (hfix : N.Preserves (Option.map g) ∨ N.Reverses (Option.map g)) :
    N.Preserves (Option.map g) := by
  rcases hfix with hfix | hfix
  · exact hfix
  · exfalso
    obtain ⟨a, b, c, habc⟩ := M.nonzero
    have e : N.χ (some (g a)) (some (g b)) (some (g c)) = -N.χ (some a) (some b) (some c) :=
      hfix (some a) (some b) (some c)
    rw [hN, hN, hg a b c] at e
    exact habc (eq_zero_of_eq_neg e)

namespace HalfTurn

/-- Uniqueness: an acyclic extension in which the involution fixes the new element and
preserves all signs is the extension by the centre. -/
theorem eq_center_of_preserves (H : HalfTurn M h) {N : Chirotope3 (Option E)}
    (hN : N.Extends M) (hac : N.Acyclic) (hfix : N.Preserves (Option.map h)) : N = H.center := by
  refine Chirotope3.ext_of_extends hN H.center_extends fun p q => ?_
  rw [N.swap23 (some p) none (some q), H.sign_of_fixed hN hac hfix (H.indep p) q, swap_image M h, neg_neg]
  rfl

/-- Uniqueness when the extended involution is only assumed to be an automorphism of the
extension, orientation-preserving or orientation-reversing. -/
theorem eq_center (H : HalfTurn M h) {N : Chirotope3 (Option E)}
    (hN : N.Extends M) (hac : N.Acyclic)
    (hfix : N.Preserves (Option.map h) ∨ N.Reverses (Option.map h)) : N = H.center :=
  H.eq_center_of_preserves hN hac (preserves_of_automorphism hN H.pres hfix)

/-! ### Simplicity, incidences, circuits -/

/-- The new element is independent of every old element. -/
theorem center_indep (H : HalfTurn M h) (p : E) : ∃ q, H.center.χ none (some p) q ≠ 0 := by
  obtain ⟨q, hq⟩ := H.indep p
  refine ⟨some q, fun h0 => hq ?_⟩
  have : M.χ p q (h p) = 0 := h0
  rw [swap_image M h, this, neg_zero]

/-- The extension of a simple chirotope is simple. -/
theorem center_simple (H : HalfTurn M h) (hs : M.Simple) : H.center.Simple := by
  intro a b hab
  rcases a with _ | a <;> rcases b with _ | b
  · exact absurd rfl hab
  · exact H.center_indep b
  · obtain ⟨q, hq⟩ := H.center_indep a
    refine ⟨q, fun h0 => hq ?_⟩
    rw [H.center.swap12 (some a) none q, h0, neg_zero]
  · obtain ⟨c, hc⟩ := hs a b (fun e => hab (congrArg some e))
    exact ⟨some c, hc⟩

/-- The new dependent triples: `c, p, q` are dependent exactly when `h p` lies on the line
`p q` (or `p`, `q` are dependent). -/
theorem center_dependent_iff (_H : HalfTurn M h) (p q : E) :
    centerSign M h none (some p) (some q) = 0 ↔ M.χ p q (h p) = 0 := Iff.rfl

/-- The lines through the new element: the line `p q` of `M` contains the new element in the
extension exactly when it is invariant under the involution. -/
theorem center_line_iff (H : HalfTurn M h) (p q : E) :
    H.center.χ none (some p) (some q) = 0 ↔ ∀ x, M.χ p q x = 0 → M.χ p q (h x) = 0 := by
  constructor
  · intro h0 x hx
    have h0' : M.χ p q (h p) = 0 := h0
    rw [H.side hx, h0']
  · intro hall
    exact hall p (M.self13 p q)

/-- The signed circuit `(+, +, -)` on `(p, h p, c)`: the new element lies in the convex hull of
`p` and `h p`. -/
theorem center_circuit (H : HalfTurn M h) (p : E) : ∃ C, H.center.IsCircuit C ∧
    C (some p) = 1 ∧ C (some (h p)) = 1 ∧ C none = -1 ∧
    ∀ e, e ≠ p → e ≠ h p → C (some e) = 0 := by
  obtain ⟨q, hq⟩ := H.indep p
  have hp : p ≠ h p := fun e => hq (by rw [← e]; exact M.self12 _ _)
  have hqp : p ≠ q := fun e => hq (by rw [← e]; exact M.self13 _ _)
  have hqh : h p ≠ q := fun e => hq (by rw [← e]; exact M.self23 _ _)
  have s1 : H.center.χ (some (h p)) none (some q) = -M.χ p (h p) q := by
    have e := H.centerSign_sub (h p) none (some q)
    have e' : H.center.χ (some (h p)) none (some q) = M.χ (h p) (h (h p)) q := e
    rw [e', H.inv, M.swap12 p (h p) q]
  have s2 : H.center.χ (some p) none (some q) = M.χ p (h p) q := H.centerSign_sub p none (some q)
  have s3 : H.center.χ (some p) (some (h p)) (some q) = M.χ p (h p) q := rfl
  have s4 : H.center.χ (some p) (some (h p)) none = 0 := M.self23 p (h p)
  have s3' : H.center.χ (some (h p)) (some p) (some q) = -M.χ p (h p) q := M.swap12 p (h p) q
  have s4' : H.center.χ (some (h p)) (some p) none = 0 := by
    rw [H.center.swap12 (some p) (some (h p)) none, s4, neg_zero]
  have n1 : some p ≠ some (h p) := fun e => hp (Option.some.inj e)
  have n2 : some p ≠ (none : Option E) := fun e => Option.some_ne_none _ e
  have n3 : some p ≠ some q := fun e => hqp (Option.some.inj e)
  have n4 : some (h p) ≠ (none : Option E) := fun e => Option.some_ne_none _ e
  have n5 : some (h p) ≠ some q := fun e => hqh (Option.some.inj e)
  have n6 : (none : Option E) ≠ some q := fun e => Option.some_ne_none _ e.symm
  have tail : ∀ {a b c d : Option E} (e : E), some e ≠ a → some e ≠ b → some e ≠ c →
      (d = some q) → H.center.χ a b c = 0 → H.center.circuitVec a b c d (some e) = 0 := by
    intro a b c d e ha hb hc hd h0
    unfold Chirotope3.circuitVec
    rw [if_neg ha, if_neg hb, if_neg hc]
    split
    · rw [h0, neg_zero]
    · rfl
  rcases sign_cases (M.χ p (h p) q) with hs | hs | hs
  · exact absurd hs hq
  · refine ⟨H.center.circuitVec (some (h p)) (some p) none (some q), ⟨⟨some (h p), ?_⟩,
      _, _, _, _, n1.symm, n4, n5, n2, n3, n6, rfl⟩, ?_, ?_, ?_, ?_⟩
    · rw [H.center.circuitVec_a, s2, hs]; decide
    · rw [H.center.circuitVec_b _ _ _ n1.symm, s1, hs]; decide
    · rw [H.center.circuitVec_a, s2, hs]
    · rw [H.center.circuitVec_c _ _ _ n4 n2, s3', hs]
    · intro e he he'
      exact tail e (fun h0 => he' (Option.some.inj h0)) (fun h0 => he (Option.some.inj h0))
        (Option.some_ne_none _) rfl s4'
  · refine ⟨H.center.circuitVec (some p) (some (h p)) none (some q), ⟨⟨some p, ?_⟩,
      _, _, _, _, n1, n2, n3, n4, n5, n6, rfl⟩, ?_, ?_, ?_, ?_⟩
    · rw [H.center.circuitVec_a, s1, hs]; decide
    · rw [H.center.circuitVec_a, s1, hs]; decide
    · rw [H.center.circuitVec_b _ _ _ n1, s2, hs]; decide
    · rw [H.center.circuitVec_c _ _ _ n2 n4, s3, hs]
    · intro e he he'
      exact tail e (fun h0 => he (Option.some.inj h0)) (fun h0 => he' (Option.some.inj h0))
        (Option.some_ne_none _) rfl s4

/-! ### Cocircuits -/

/-- Every cocircuit has a zero. -/
theorem _root_.InvolutionCenter.Chirotope3.IsCocircuit.exists_zero {X : E → SignType}
    (hX : M.IsCocircuit X) : ∃ p, X p = 0 := by
  obtain ⟨-, r, s, rfl⟩ := hX
  exact ⟨r, M.self13 r s⟩

end HalfTurn

/-! ### The two cases of the written proof -/

/-- A simple acyclic chirotope with a fixed-point-free involution preserving it. -/
theorem HalfTurn.of_simple (hs : M.Simple) (ha : M.Acyclic) (hinv : ∀ e, h (h e) = e)
    (hfree : ∀ e, h e ≠ e) (hpres : M.Preserves h) : HalfTurn M h where
  acyclic := ha
  inv := hinv
  pres := hpres
  indep := fun p => hs p (h p) (fun e => hfree p e.symm)

/-- An involution preserving a uniform chirotope and moving some element moves every element. -/
theorem free_of_uniform (hu : M.Uniform) (hinv : ∀ e, h (h e) = e) (hpres : M.Preserves h)
    (hne : ∃ e, h e ≠ e) : ∀ e, h e ≠ e := by
  intro p hp
  obtain ⟨q, hq⟩ := hne
  have e := hpres p q (h q)
  rw [hp, hinv, M.swap23 p q (h q)] at e
  refine hu p q (h q) ?_ ?_ (fun e => hq e.symm) (eq_zero_of_eq_neg e.symm)
  · rintro rfl
    exact hq hp
  · intro e'
    apply hq
    have : h p = q := by rw [e', hinv]
    rw [hp] at this
    rw [← this, hp]

/-- A uniform acyclic chirotope with a nonidentity involution preserving it. -/
theorem HalfTurn.of_uniform (hu : M.Uniform) (ha : M.Acyclic) (hinv : ∀ e, h (h e) = e)
    (hne : ∃ e, h e ≠ e) (hpres : M.Preserves h) : HalfTurn M h :=
  HalfTurn.of_simple hu.simple ha hinv (free_of_uniform hu hinv hpres hne) hpres

/-- In the uniform case the only new dependent triples are `c, p, h p`. -/
theorem HalfTurn.center_dependent_iff_uniform (H : HalfTurn M h) (hu : M.Uniform) (p q : E) :
    H.center.χ none (some p) (some q) = 0 ↔ q = p ∨ q = h p := by
  have hp : p ≠ h p := by
    obtain ⟨r, hr⟩ := H.indep p
    exact fun e => hr (by rw [← e]; exact M.self12 _ _)
  constructor
  · intro h0
    have h0' : M.χ p q (h p) = 0 := h0
    by_cases h1 : q = p
    · exact Or.inl h1
    by_cases h2 : q = h p
    · exact Or.inr h2
    exact absurd h0' (hu p q (h p) (fun e => h1 e.symm) hp h2)
  · rintro (rfl | rfl)
    · exact M.self12 _ _
    · exact M.self23 _ _

end InvolutionCenter
