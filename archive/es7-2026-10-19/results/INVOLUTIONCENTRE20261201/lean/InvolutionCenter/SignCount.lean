import InvolutionCenter.Main
import Mathlib.Data.Sign.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Tactic.Linarith

/-!
# The sign-count rule

On a finite ground set the localization `σ X = X (h p)` of the theorem is the sign of
`|X⁺| - |X⁻|`.  According to the written note this is the rule proposed by Miyata
(arXiv:1301.6451, version 1, 2013) for rotation groups of matroid polytopes.  In particular the
extension does not depend on the involution.
-/

namespace InvolutionCenter

variable {E : Type*} {M : Chirotope3 E}

private theorem pos_key : ∀ a b : SignType, Bal3 a b (-1) → (0 : ℤ) ≤ (a : ℤ) + (b : ℤ) := by
  decide

private theorem neg_key : ∀ a b : SignType, Bal3 a b (- -1) → (a : ℤ) + (b : ℤ) ≤ 0 := by
  decide

private theorem zero_key : ∀ a b : SignType, Bal3 a b (-0) → (a : ℤ) + (b : ℤ) = 0 := by
  decide

/-- The sign of the sum of the signs `χ x y e` over all elements `e` is `χ x y (h x)`. -/
theorem SignInvolution.sign_sum [Fintype E] {h : Equiv.Perm E} (H : SignInvolution M h)
    (hm : ∃ p q, M.χ p (h p) q ≠ 0) (x y : E) :
    SignType.sign (∑ e, ((M.χ x y e : SignType) : ℤ)) = M.χ x y (h x) := by
  have hcomp : ∑ e, ((M.χ x y (h e) : SignType) : ℤ) = ∑ e, ((M.χ x y e : SignType) : ℤ) :=
    Equiv.sum_comp h (fun e => ((M.χ x y e : SignType) : ℤ))
  have hsum : ∑ e, (((M.χ x y e : SignType) : ℤ) + ((M.χ x y (h e) : SignType) : ℤ)) =
      2 * ∑ e, ((M.χ x y e : SignType) : ℤ) := by
    rw [Finset.sum_add_distrib, hcomp, two_mul]
  obtain ⟨N, h1, h2, h3, -⟩ := H.exists_extension hm
  have hb : ∀ e, Bal3 (M.χ x y e) (M.χ x y (h e)) (-M.χ x y (h x)) :=
    H.between hm h1 h2 h3 x y
  have hterm : ((M.χ x y x : SignType) : ℤ) + ((M.χ x y (h x) : SignType) : ℤ) =
      ((M.χ x y (h x) : SignType) : ℤ) := by
    rw [M.self13]
    simp
  rcases sign_cases (M.χ x y (h x)) with hs | hs | hs
  · rw [hs, sign_eq_zero_iff]
    have : ∑ e, (((M.χ x y e : SignType) : ℤ) + ((M.χ x y (h e) : SignType) : ℤ)) = 0 :=
      Finset.sum_eq_zero fun e _ => zero_key _ _ (by rw [← hs]; exact hb e)
    linarith
  · rw [hs, sign_eq_one_iff]
    have : 0 < ∑ e, (((M.χ x y e : SignType) : ℤ) + ((M.χ x y (h e) : SignType) : ℤ)) := by
      refine Finset.sum_pos' (fun e _ => pos_key _ _ (by rw [← hs]; exact hb e))
        ⟨x, Finset.mem_univ x, ?_⟩
      rw [hterm, hs]
      decide
    linarith
  · rw [hs, sign_eq_neg_one_iff]
    have : ∑ e, (((M.χ x y e : SignType) : ℤ) + ((M.χ x y (h e) : SignType) : ℤ)) < 0 := by
      refine Finset.sum_neg' (fun e _ => neg_key _ _ (by rw [← hs]; exact hb e))
        ⟨x, Finset.mem_univ x, ?_⟩
      rw [hterm, hs]
      decide
    linarith

private theorem count_key : ∀ s : SignType,
    (s : ℤ) = (if s = 1 then 1 else 0) - (if s = -1 then 1 else 0) := by decide

/-- **The sign-count rule.**  For every cocircuit `X` of `M` and every zero `p` of `X`, the value
`X (h p)` of the localization is the sign of the number of positive elements minus the number of
negative elements of `X`. -/
theorem sign_count [Fintype E] (ha : M.Acyclic) {h : Equiv.Perm E} (hinv : h * h = 1)
    (hm : ∃ p q, M.χ p (h p) q ≠ 0) (hpres : M.Preserves h) {X : E → SignType}
    (hX : M.IsCocircuit X) {p : E} (hp : X p = 0) :
    X (h p) = SignType.sign ((((Finset.univ.filter fun e => X e = 1).card : ℕ) : ℤ) -
      (((Finset.univ.filter fun e => X e = -1).card : ℕ) : ℤ)) := by
  have H := signInvolution ha hinv hpres
  obtain ⟨-, x, y, rfl⟩ := hX
  rw [H.side hm hp, ← H.sign_sum hm x y]
  congr 1
  rw [Finset.sum_congr rfl fun e _ => count_key (M.χ x y e), Finset.sum_sub_distrib,
    Finset.sum_boole, Finset.sum_boole]

end InvolutionCenter
