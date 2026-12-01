import InvolutionCenter.SignCount
import InvolutionCenter.Commuting
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.GroupTheory.Perm.Cycle.Type

/-!
# Groups of automorphisms

On a finite ground set a simple acyclic chirotope of rank three has at most one sign-preserving
involution other than the identity.  Consequently every group of automorphisms which contains such
an involution has exactly one acyclic one-element extension in which all its elements fix the new
element.  This is the even-order case of the common-centre theorem for groups.
-/

namespace InvolutionCenter

variable {E : Type*} {M : Chirotope3 E}

/-- There is at most one sign-preserving involution. -/
theorem involution_unique [Finite E] (hs : M.Simple) (ha : M.Acyclic) {h k : Equiv.Perm E}
    (hinv : h * h = 1) (hne : h ≠ 1) (hpres : M.Preserves h)
    (kinv : k * k = 1) (kne : k ≠ 1) (kpres : M.Preserves k) : h = k := by
  classical
  have := Fintype.ofFinite E
  have key : ∀ {h k : Equiv.Perm E}, h * h = 1 → h ≠ 1 → M.Preserves h → k * k = 1 → k ≠ 1 →
      M.Preserves k → ∀ p, h p ≠ p → k (h p) = p := by
    intro h k hinv hne hpres kinv kne kpres p hp
    have H := signInvolution ha hinv hpres
    have K := signInvolution ha kinv kpres
    have heq : ∀ x y, M.χ x y (h x) = M.χ x y (k x) := fun x y => by
      rw [← H.sign_sum (moves_of_simple hs (exists_moved hne)) x y,
        K.sign_sum (moves_of_simple hs (exists_moved kne)) x y]
    have hiter : ∀ (n : ℕ) (e : E), iter (fun x => k (h x)) n e = ((k * h) ^ n : Equiv.Perm E) e := by
      intro n
      induction n with
      | zero => intro e; rw [pow_zero]; rfl
      | succ n ih =>
        intro e
        show k (h (iter (fun x => k (h x)) n e)) = ((k * h) ^ (n + 1) : Equiv.Perm E) e
        rw [ih, pow_succ']
        rfl
    refine product_fixes H K hs heq hp (n := orderOf (k * h) - 1) ?_
    rw [hiter, Nat.sub_add_cancel (orderOf_pos (k * h)), pow_orderOf_eq_one]
    rfl
  ext p
  by_cases hp : h p = p
  · by_cases kp : k p = p
    · rw [hp, kp]
    · have e := key kinv kne kpres hinv hne hpres p kp
      have e' : h (h (k p)) = h p := congrArg h e
      rw [involution_apply hinv, hp] at e'
      exact absurd e' kp
  · have e := key hinv hne hpres kinv kne kpres p hp
    have e' : k (k (h p)) = k p := congrArg k e
    rw [involution_apply kinv] at e'
    exact e'

/-- The group of sign-preserving permutations. -/
def rotations (M : Chirotope3 E) : Subgroup (Equiv.Perm E) where
  carrier := {g | M.Preserves g}
  mul_mem' := by
    intro a b ha hb x y z
    show M.χ (a (b x)) (a (b y)) (a (b z)) = M.χ x y z
    rw [ha, hb]
  one_mem' := fun _ _ _ => rfl
  inv_mem' := by
    intro a ha x y z
    have e := ha (a⁻¹ x) (a⁻¹ y) (a⁻¹ z)
    rw [Equiv.Perm.apply_inv_self, Equiv.Perm.apply_inv_self, Equiv.Perm.apply_inv_self] at e
    exact e.symm

/-- Conjugation by an automorphism maps sign-preserving permutations to such permutations. -/
theorem preserves_conj {g h : Equiv.Perm E} (hg : M.Preserves g ∨ M.Reverses g)
    (hh : M.Preserves h) : M.Preserves (g * h * g⁻¹ : Equiv.Perm E) := by
  intro x y z
  show M.χ (g (h (g⁻¹ x))) (g (h (g⁻¹ y))) (g (h (g⁻¹ z))) = M.χ x y z
  have e : ∀ x, x = g (g⁻¹ x) := fun x => (Equiv.Perm.apply_inv_self g x).symm
  rcases hg with hg | hg
  · conv_rhs => rw [e x, e y, e z]
    rw [hg, hh, hg]
  · conv_rhs => rw [e x, e y, e z]
    rw [hg, hh, hg]

/-- **Common centre, even case.**  Let `G` be a group of automorphisms of a finite simple acyclic
oriented matroid of rank three which contains a sign-preserving involution other than the identity.
Then there is exactly one acyclic one-element extension in which every element of `G`, extended by
fixing the new element, is an automorphism. -/
theorem existsUnique_of_group [Finite E] (M : Chirotope3 E) (hs : M.Simple) (ha : M.Acyclic)
    (G : Subgroup (Equiv.Perm E)) (hG : ∀ g ∈ G, M.Preserves g ∨ M.Reverses g)
    {h : Equiv.Perm E} (hh : h ∈ G) (hinv : h * h = 1) (hne : h ≠ 1) (hpres : M.Preserves h) :
    ∃! N : Chirotope3 (Option E), N.Extends M ∧ N.Acyclic ∧
      ∀ g ∈ G, N.Preserves (Equiv.optionCongr g) ∨ N.Reverses (Equiv.optionCongr g) := by
  have hm := moves_of_simple hs (exists_moved hne)
  have comm : ∀ g ∈ G, Commute g h := by
    intro g hg
    have e : g * h * g⁻¹ = h := by
      refine involution_unique hs ha ?_ ?_ (preserves_conj (hG g hg) hpres) hinv hne hpres
      · have : g * h * g⁻¹ * (g * h * g⁻¹) = g * (h * h) * g⁻¹ := by group
        rw [this, hinv, mul_one, mul_inv_cancel]
      · intro e
        apply hne
        have : h = g⁻¹ * (g * h * g⁻¹) * g := by group
        rw [this, e, mul_one, inv_mul_cancel]
    show g * h = h * g
    calc g * h = g * h * g⁻¹ * g := by group
      _ = h * g := by rw [e]
  obtain ⟨N, hN, huniq⟩ := existsUnique_of_simple M hs ha h hinv hne hpres
  refine ⟨N, ⟨hN.1, hN.2.1, fun g hg => ?_⟩, fun N' hN' => ?_⟩
  · have inv := hN.invariant ha hinv hm hpres g (comm g hg)
    rcases hG g hg with k | k
    · exact Or.inl (inv.1 k)
    · exact Or.inr (inv.2 k)
  · exact huniq N' ⟨hN'.1, hN'.2.1, hN'.2.2 h hh⟩

/-- The same if the group of sign-preserving elements of `G` has even order. -/
theorem existsUnique_of_even_group [Finite E] (M : Chirotope3 E) (hs : M.Simple) (ha : M.Acyclic)
    (G : Subgroup (Equiv.Perm E)) (hG : ∀ g ∈ G, M.Preserves g ∨ M.Reverses g)
    (heven : 2 ∣ Nat.card (G ⊓ rotations M : Subgroup (Equiv.Perm E))) :
    ∃! N : Chirotope3 (Option E), N.Extends M ∧ N.Acyclic ∧
      ∀ g ∈ G, N.Preserves (Equiv.optionCongr g) ∨ N.Reverses (Equiv.optionCongr g) := by
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨x, hx⟩ := exists_prime_orderOf_dvd_card' 2 heven
  have hx2 : (x : Equiv.Perm E) * x = 1 := by
    have e : x ^ 2 = 1 := by rw [← hx]; exact pow_orderOf_eq_one x
    have e' : ((x ^ 2 : (G ⊓ rotations M : Subgroup (Equiv.Perm E))) : Equiv.Perm E) = 1 := by
      rw [e]; rfl
    rw [Subgroup.coe_pow, pow_two] at e'
    exact e'
  have hx1 : (x : Equiv.Perm E) ≠ 1 := by
    intro e
    have : x = 1 := Subtype.ext e
    rw [this, orderOf_one] at hx
    exact absurd hx (by decide)
  exact existsUnique_of_group M hs ha G hG (Subgroup.mem_inf.mp x.2).1 hx2 hx1
    (Subgroup.mem_inf.mp x.2).2

end InvolutionCenter
