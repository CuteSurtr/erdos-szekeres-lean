import InvolutionCenter.General

/-!
# Two involutions with the same centre

If two sign-preserving involutions of a simple acyclic chirotope define the same signs
`χ x y (h x) = χ x y (k x)`, then they agree on every element `p` with `h p ≠ p` whose orbit under
their product is finite.
-/

namespace InvolutionCenter

variable {E : Type*} {M : Chirotope3 E} {h k : E → E}

private theorem k1 : ∀ a b δ : SignType, δ ≠ 0 → Bal4 0 (-0) (a * δ) (-(b * δ)) → b = a := by
  decide

private theorem k2 : ∀ ε w : SignType, ε ≠ 0 → Bal4 0 (-ε) w (-ε) → w = ε := by decide

theorem product_fixes (H : SignInvolution M h) (K : SignInvolution M k) (hs : M.Simple)
    (heq : ∀ x y, M.χ x y (h x) = M.χ x y (k x)) {p : E} (hp : h p ≠ p) {n : Nat}
    (hn : iter (fun x => k (h x)) (n + 1) p = p) : k (h p) = p := by
  by_contra hne
  obtain ⟨t, ht⟩ : ∃ t : E → E, ∀ x, t x = k (h x) := ⟨_, fun _ => rfl⟩
  have hn' : iter t (n + 1) p = p := by
    have : t = fun x => k (h x) := funext ht
    rw [this]; exact hn
  have hne' : t p ≠ p := by rw [ht]; exact hne
  have tpres : M.Preserves t := fun a b c => by
    rw [ht, ht, ht, K.pres, H.pres]
  obtain ⟨q, hq⟩ := hs p (h p) (fun e => hp e.symm)
  have e1 : ∀ x y, M.χ x (h x) y = M.χ x (k x) y := fun x y => by
    rw [swap_image M h, heq, swap_image M k]
  -- the images of `p` and `h p` lie on the line `p, h p`
  have l1 : M.χ p (h p) (t (h p)) = 0 := by
    rw [ht, H.inv, e1]; exact M.self23 _ _
  have l2 : M.χ p (h p) (t p) = 0 := by
    have e := e1 (h p) (t p)
    rw [H.inv, ← ht p, M.self23, M.swap12 p (h p) (t p)] at e
    have k0 : ∀ x : SignType, -x = 0 → x = 0 := by decide
    exact k0 _ e
  -- `q` and its image lie on the same side of this line
  have side : M.χ p (h p) (t q) = M.χ p (h p) q := by
    rw [ht, e1, K.image_image, M.swap23 p (k p) (h q), ← e1, H.image_image, swap_image M h]
  have hq' : M.χ (t p) (t (h p)) (t q) ≠ 0 := by rw [tpres]; exact hq
  have tL : ∀ x, M.χ p (h p) x = 0 → M.χ p (h p) (t x) = 0 := by
    intro x hx
    have a1 : M.χ (t p) (t (h p)) p = 0 := M.closure hq l2 l1 (M.self13 _ _)
    have a2 : M.χ (t p) (t (h p)) (h p) = 0 := M.closure hq l2 l1 (M.self23 _ _)
    have a3 : M.χ (t p) (t (h p)) (t x) = 0 := by rw [tpres]; exact hx
    exact M.closure hq' a1 a2 a3
  have same : ∀ x y, M.χ p (h p) x = 0 → M.χ p (h p) y = 0 → M.χ x y (t q) = M.χ x y q := by
    intro x y hx hy
    have o := M.orth4 x y p (h p) q (t q)
    rw [M.closure hq hx hy (M.self13 _ _), M.closure hq hx hy (M.self23 _ _), side, zero_mul,
      zero_mul] at o
    exact k1 _ _ _ hq o
  have mono : ∀ x y, M.χ p (h p) x = 0 → M.χ p (h p) y = 0 →
      M.χ q (t x) (t y) = M.χ q x y := by
    intro x y hx hy
    rw [← tpres q x y, ← M.cyc q (t x) (t y), ← M.cyc (t q) (t x) (t y),
      same _ _ (tL x hx) (tL y hy)]
  obtain ⟨ε, hε⟩ : ∃ ε, ε = M.χ q p (t p) := ⟨_, rfl⟩
  have hε0 : ε ≠ 0 := by
    intro h0
    obtain ⟨y, hy⟩ := hs p (t p) (fun e => hne' e.symm)
    have b1 : M.χ p (t p) (h p) = 0 := by rw [M.swap23 p (h p) (t p), l2, neg_zero]
    have b2 : M.χ p (t p) q = 0 := by rw [M.cyc q p (t p), ← hε, h0]
    exact hq (M.closure hy (M.self13 p (t p)) b1 b2)
  have trans : ∀ x y z, M.χ p (h p) x = 0 → M.χ p (h p) y = 0 → M.χ p (h p) z = 0 →
      M.χ q x y = ε → M.χ q y z = ε → M.χ q x z = ε := by
    intro x y z hx hy hz hxy hyz
    have o := H.acyclic.bal4 q x y z
    rw [M.closure hq hx hy hz, hxy, hyz] at o
    exact k2 _ _ hε0 o
  have orbit : ∀ n, M.χ p (h p) (iter t n p) = 0 := by
    intro n
    induction n with
    | zero => exact M.self13 _ _
    | succ n ih => exact tL _ ih
  have step : ∀ n, M.χ q (iter t n p) (iter t (n + 1) p) = ε := by
    intro n
    induction n with
    | zero => exact hε.symm
    | succ n ih =>
      show M.χ q (t (iter t n p)) (t (iter t (n + 1) p)) = ε
      rw [mono _ _ (orbit n) (orbit (n + 1)), ih]
  have all : ∀ n, M.χ q p (iter t (n + 1) p) = ε := by
    intro n
    induction n with
    | zero => exact hε.symm
    | succ n ih =>
      exact trans p (iter t (n + 1) p) (iter t (n + 2) p) (M.self13 _ _) (orbit (n + 1))
        (orbit (n + 2)) ih (step (n + 1))
  have last := all n
  rw [hn', M.self23] at last
  exact hε0 last.symm

end InvolutionCenter
