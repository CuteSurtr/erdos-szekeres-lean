import InvolutionCenter.General
import Mathlib.Logic.Equiv.Option
import Mathlib.Logic.ExistsUnique
import Mathlib.Algebra.Group.End
import Mathlib.Algebra.Group.Commute.Defs

/-!
# The theorem

Statements in terms of permutations of the ground set.  `M` is a chirotope of rank three on `E`.
An automorphism here is a permutation which preserves all signs or reverses all signs; an
involution is a permutation `h` with `h * h = 1`.
-/

namespace InvolutionCenter

variable {E : Type*}

/-- `N` is an acyclic one-element extension of `M` (with new element `none`), and the permutation
`h` of the old elements, extended by fixing the new element, is an automorphism of `N`. -/
def IsFixedExtension (M : Chirotope3 E) (h : Equiv.Perm E) (N : Chirotope3 (Option E)) : Prop :=
  N.Extends M ∧ N.Acyclic ∧
    (N.Preserves (Equiv.optionCongr h) ∨ N.Reverses (Equiv.optionCongr h))

theorem involution_apply {h : Equiv.Perm E} (hinv : h * h = 1) (e : E) : h (h e) = e := by
  have : (h * h) e = e := by rw [hinv]; rfl
  exact this

theorem exists_moved {h : Equiv.Perm E} (hne : h ≠ 1) : ∃ e, h e ≠ e := by
  by_contra hcon
  apply hne
  ext e
  by_contra he
  exact hcon ⟨e, he⟩

theorem signInvolution {M : Chirotope3 E} (ha : M.Acyclic) {h : Equiv.Perm E}
    (hinv : h * h = 1) (hpres : M.Preserves h) : SignInvolution M h where
  acyclic := ha
  inv := involution_apply hinv
  pres := hpres

/-- **Existence and uniqueness, uniform case.**  Let `M` be a uniform acyclic oriented matroid of
rank three and `h` a nonidentity involution of its elements which preserves the chirotope.  Then
`M` has exactly one acyclic one-element extension in which `h` fixes the new element. -/
theorem existsUnique_of_uniform (M : Chirotope3 E) (hu : M.Uniform) (ha : M.Acyclic)
    (h : Equiv.Perm E) (hinv : h * h = 1) (hne : h ≠ 1) (hpres : M.Preserves h) :
    ∃! N : Chirotope3 (Option E), IsFixedExtension M h N := by
  have H := HalfTurn.of_uniform hu ha (involution_apply hinv) (exists_moved hne) hpres
  exact ⟨H.center, ⟨H.center_extends, H.center_acyclic, Or.inl H.center_fixed⟩,
    fun N hN => H.eq_center hN.1 hN.2.1 hN.2.2⟩

/-- **Existence and uniqueness, simple case.**  Let `M` be a simple acyclic oriented matroid of
rank three and `h` a fixed-point-free involution of its elements which preserves the chirotope.
Then `M` has exactly one acyclic one-element extension in which `h` fixes the new element. -/
theorem existsUnique_of_free (M : Chirotope3 E) (hs : M.Simple) (ha : M.Acyclic)
    (h : Equiv.Perm E) (hinv : h * h = 1) (hfree : ∀ e, h e ≠ e) (hpres : M.Preserves h) :
    ∃! N : Chirotope3 (Option E), IsFixedExtension M h N := by
  have H := HalfTurn.of_simple hs ha (involution_apply hinv) hfree hpres
  exact ⟨H.center, ⟨H.center_extends, H.center_acyclic, Or.inl H.center_fixed⟩,
    fun N hN => H.eq_center hN.1 hN.2.1 hN.2.2⟩

/-- **Existence and uniqueness, general form.**  Neither uniformity nor simplicity is needed, and
the involution may have fixed elements: it is enough that some element `p` is independent of its
image `h p`. -/
theorem existsUnique_of_moves (M : Chirotope3 E) (ha : M.Acyclic) (h : Equiv.Perm E)
    (hinv : h * h = 1) (hm : ∃ p q, M.χ p (h p) q ≠ 0) (hpres : M.Preserves h) :
    ∃! N : Chirotope3 (Option E), IsFixedExtension M h N := by
  obtain ⟨N, h1, h2, h3, h4⟩ := (signInvolution ha hinv hpres).exists_extension hm
  exact ⟨N, ⟨h1, h2, Or.inl h3⟩, fun N' hN' => h4 N' hN'.1 hN'.2.1 hN'.2.2⟩

/-- A simple chirotope with a nonidentity involution, which may have a fixed element. -/
theorem existsUnique_of_simple (M : Chirotope3 E) (hs : M.Simple) (ha : M.Acyclic)
    (h : Equiv.Perm E) (hinv : h * h = 1) (hne : h ≠ 1) (hpres : M.Preserves h) :
    ∃! N : Chirotope3 (Option E), IsFixedExtension M h N :=
  existsUnique_of_moves M ha h hinv (moves_of_simple hs (exists_moved hne)) hpres

section properties

variable {M : Chirotope3 E} {h : Equiv.Perm E} {N : Chirotope3 (Option E)}

/-- The extended involution preserves the chirotope of the extension. -/
theorem IsFixedExtension.preserves (hN : IsFixedExtension M h N) (hpres : M.Preserves h) :
    N.Preserves (Option.map h) :=
  preserves_of_automorphism hN.1 hpres hN.2.2

theorem IsFixedExtension.eq_center (hN : IsFixedExtension M h N) (H : HalfTurn M h) :
    N = H.center := H.eq_center hN.1 hN.2.1 hN.2.2

/-- The sign formula: `c` has the same sign as `h p` with respect to every line through `p`. -/
theorem IsFixedExtension.sign_formula (ha : M.Acyclic) (hinv : h * h = 1) (hm : ∃ p q, M.χ p (h p) q ≠ 0)
    (hpres : M.Preserves h) (hN : IsFixedExtension M h N) (p q : E) :
    N.χ (some p) (some q) none = M.χ p q (h p) :=
  (signInvolution ha hinv hpres).sign_formula hm hN.1 hN.2.1 (hN.preserves hpres) p q

/-- The localization of the extension is `σ X = X (h p)` for any zero `p` of the cocircuit `X`:
this value does not depend on the zero, the cocircuit `X` of `M` with this value at the new element
is a cocircuit of `N`, and it is the only sign vector extending `X` to a cocircuit of `N`. -/
theorem IsFixedExtension.localization (ha : M.Acyclic) (hinv : h * h = 1)
    (hm : ∃ p q, M.χ p (h p) q ≠ 0) (hpres : M.Preserves h) (hN : IsFixedExtension M h N)
    {X : E → SignType} (hX : M.IsCocircuit X) :
    (∃ p, X p = 0) ∧ (∀ p q, X p = 0 → X q = 0 → X (h p) = X (h q)) ∧
      ∀ p, X p = 0 → N.IsCocircuit (fun e => e.elim (X (h p)) X) ∧
        ∀ Y : Option E → SignType, N.IsCocircuit Y → (∀ e, Y (some e) = X e) →
          Y none = X (h p) := by
  have H := signInvolution ha hinv hpres
  have hfix := hN.preserves hpres
  exact ⟨hX.exists_zero, fun p q hp hq => H.localization_wellDefined hm hX hp hq,
    fun p hp => ⟨H.localization hm hN.1 hN.2.1 hfix hX hp,
      fun Y hY hYX => H.localization_unique hm hN.1 hN.2.1 hfix hY hYX hp⟩⟩

/-- The extension is simple. -/
theorem IsFixedExtension.simple (hs : M.Simple) (ha : M.Acyclic) (hinv : h * h = 1) (hfree : ∀ e, h e ≠ e)
    (hpres : M.Preserves h) (hN : IsFixedExtension M h N) : N.Simple := by
  have H := HalfTurn.of_simple hs ha (involution_apply hinv) hfree hpres
  obtain rfl := hN.eq_center H
  exact H.center_simple hs

/-- The new element lies in the convex hull of every pair `p, h p`: there is a signed circuit
with the signs `(+, +, -)` on `(p, h p, c)` and zero elsewhere. -/
theorem IsFixedExtension.circuit (hs : M.Simple) (ha : M.Acyclic) (hinv : h * h = 1) (hfree : ∀ e, h e ≠ e)
    (hpres : M.Preserves h) (hN : IsFixedExtension M h N) (p : E) :
    ∃ C, N.IsCircuit C ∧ C (some p) = 1 ∧ C (some (h p)) = 1 ∧ C none = -1 ∧
      ∀ e, e ≠ p → e ≠ h p → C (some e) = 0 := by
  have H := HalfTurn.of_simple hs ha (involution_apply hinv) hfree hpres
  obtain rfl := hN.eq_center H
  exact H.center_circuit p

/-- The new dependent triples: `c, p, q` are dependent exactly when `p, q, h p` are. -/
theorem IsFixedExtension.dependent_iff (ha : M.Acyclic) (hinv : h * h = 1) (hm : ∃ p q, M.χ p (h p) q ≠ 0)
    (hpres : M.Preserves h) (hN : IsFixedExtension M h N) (p q : E) :
    N.χ none (some p) (some q) = 0 ↔ M.χ p q (h p) = 0 := by
  rw [← N.cyc none (some p) (some q), hN.sign_formula ha hinv hm hpres]

/-- In the uniform case the only new dependent triples are `c, p, h p`. -/
theorem IsFixedExtension.dependent_iff_of_uniform (hu : M.Uniform) (ha : M.Acyclic) (hinv : h * h = 1)
    (hne : h ≠ 1) (hpres : M.Preserves h) (hN : IsFixedExtension M h N) (p q : E) :
    N.χ none (some p) (some q) = 0 ↔ q = p ∨ q = h p := by
  have H := HalfTurn.of_uniform hu ha (involution_apply hinv) (exists_moved hne) hpres
  obtain rfl := hN.eq_center H
  exact H.center_dependent_iff_uniform hu p q

/-- The lines through the new element are the lines which are invariant under `h`. -/
theorem IsFixedExtension.line_iff (hs : M.Simple) (ha : M.Acyclic) (hinv : h * h = 1) (hfree : ∀ e, h e ≠ e)
    (hpres : M.Preserves h) (hN : IsFixedExtension M h N) (p q : E) :
    N.χ none (some p) (some q) = 0 ↔ ∀ x, M.χ p q x = 0 → M.χ p q (h x) = 0 := by
  have H := HalfTurn.of_simple hs ha (involution_apply hinv) hfree hpres
  obtain rfl := hN.eq_center H
  exact H.center_line_iff p q

/-- Uniqueness as an oriented matroid: without normalizing the chirotope on the old elements, an
acyclic extension for which the extended `h` is an automorphism is `N` or its negative. -/
theorem IsFixedExtension.unique_up_to_sign (ha : M.Acyclic) (hinv : h * h = 1) (hm : ∃ p q, M.χ p (h p) q ≠ 0)
    (hpres : M.Preserves h) (hN : IsFixedExtension M h N) (N' : Chirotope3 (Option E))
    (hN' : (∀ a b c, N'.χ (some a) (some b) (some c) = M.χ a b c) ∨
      ∀ a b c, N'.χ (some a) (some b) (some c) = -M.χ a b c) (hac : N'.Acyclic)
    (hfix : N'.Preserves (Equiv.optionCongr h) ∨ N'.Reverses (Equiv.optionCongr h)) :
    N' = N ∨ N' = N.neg :=
  (signInvolution ha hinv hpres).unique_up_to_sign hm hN.1 hN.2.1 (hN.preserves hpres) hN' hac hfix

/-- The extension is invariant under every automorphism of `M` which commutes with `h`, and the
extended permutation has the same orientation character. -/
theorem IsFixedExtension.invariant (ha : M.Acyclic) (hinv : h * h = 1) (hm : ∃ p q, M.χ p (h p) q ≠ 0)
    (hpres : M.Preserves h) (hN : IsFixedExtension M h N) (g : Equiv.Perm E) (hc : Commute g h) :
    (M.Preserves g → N.Preserves (Equiv.optionCongr g)) ∧
      (M.Reverses g → N.Reverses (Equiv.optionCongr g)) := by
  have hc' : ∀ e, g (h e) = h (g e) := fun e => by
    have : (g * h) e = (h * g) e := by rw [hc.eq]
    exact this
  have H := signInvolution ha hinv hpres
  exact ⟨fun hg => H.extension_preserves hm hN.1 hN.2.1 (hN.preserves hpres) hg hc',
    fun hg => H.extension_reverses hm hN.1 hN.2.1 (hN.preserves hpres) hg hc'⟩

/-- The extension is never uniform. -/
theorem IsFixedExtension.not_uniform (ha : M.Acyclic) (hinv : h * h = 1) (hm : ∃ p q, M.χ p (h p) q ≠ 0)
    (hpres : M.Preserves h) (hN : IsFixedExtension M h N) : ¬ N.Uniform :=
  (signInvolution ha hinv hpres).not_uniform hm hN.1 hN.2.1 (hN.preserves hpres)

end properties

/-- The conclusions of the written theorem, for an extension `N` of `M` by a new element `c`
(`none`) and a permutation `h` of the elements of `M`. -/
structure CenterProperties (M : Chirotope3 E) (h : Equiv.Perm E) (N : Chirotope3 (Option E)) :
    Prop where
  /-- the extension is simple -/
  simple : N.Simple
  /-- the involution, extended by fixing `c`, preserves all signs -/
  preserves : N.Preserves (Equiv.optionCongr h)
  /-- the new signs -/
  sign : ∀ p q, N.χ (some p) (some q) none = M.χ p q (h p)
  /-- every cocircuit `X` of `M` has a zero -/
  zero : ∀ X, M.IsCocircuit X → ∃ p, X p = 0
  /-- the value `X (h p)` does not depend on the zero `p` -/
  wellDefined : ∀ X, M.IsCocircuit X → ∀ p q, X p = 0 → X q = 0 → X (h p) = X (h q)
  /-- the localization: `X`, with the value `X (h p)` at `c`, is a cocircuit of `N` -/
  localization : ∀ X, M.IsCocircuit X → ∀ p, X p = 0 →
    N.IsCocircuit (fun e => e.elim (X (h p)) X)
  /-- no other value at `c` gives a cocircuit of `N` -/
  localization_unique : ∀ X, M.IsCocircuit X → ∀ p, X p = 0 → ∀ Y : Option E → SignType,
    N.IsCocircuit Y → (∀ e, Y (some e) = X e) → Y none = X (h p)
  /-- `c` lies in the convex hull of every pair `p, h p` -/
  circuit : ∀ p, ∃ C, N.IsCircuit C ∧ C (some p) = 1 ∧ C (some (h p)) = 1 ∧ C none = -1 ∧
    ∀ e, e ≠ p → e ≠ h p → C (some e) = 0
  /-- the new dependent triples -/
  dependent : ∀ p q, N.χ none (some p) (some q) = 0 ↔ M.χ p q (h p) = 0
  /-- the lines of `M` through `c` are the lines invariant under `h` -/
  line : ∀ p q, N.χ none (some p) (some q) = 0 ↔ ∀ x, M.χ p q x = 0 → M.χ p q (h x) = 0
  /-- every orientation-preserving automorphism commuting with `h` extends -/
  preserving : ∀ g : Equiv.Perm E, Commute g h → M.Preserves g →
    N.Preserves (Equiv.optionCongr g)
  /-- every orientation-reversing automorphism commuting with `h` extends -/
  reversing : ∀ g : Equiv.Perm E, Commute g h → M.Reverses g → N.Reverses (Equiv.optionCongr g)
  /-- the extension is not uniform -/
  not_uniform : ¬ N.Uniform

/-- **The canonical centre, simple case** (all conclusions in one statement).  Let `M` be a simple
acyclic oriented matroid of rank three and `h` a fixed-point-free involution of its elements which
preserves the chirotope.  There is exactly one acyclic one-element extension in which `h` fixes the
new element, and it has the listed properties. -/
theorem canonical_center_of_free (M : Chirotope3 E) (hs : M.Simple) (ha : M.Acyclic)
    (h : Equiv.Perm E) (hinv : h * h = 1) (hfree : ∀ e, h e ≠ e) (hpres : M.Preserves h) :
    ∃ N : Chirotope3 (Option E), IsFixedExtension M h N ∧
      (∀ N' : Chirotope3 (Option E), IsFixedExtension M h N' → N' = N) ∧
      CenterProperties M h N := by
  obtain ⟨N, hN, huniq⟩ := existsUnique_of_free M hs ha h hinv hfree hpres
  have H := HalfTurn.of_simple hs ha (involution_apply hinv) hfree hpres
  have hm : ∃ p q, M.χ p (h p) q ≠ 0 := by
    obtain ⟨a, b, c, habc⟩ := M.nonzero
    exact ⟨a, H.indep a⟩
  refine ⟨N, hN, huniq, ?_⟩
  exact
    { simple := hN.simple hs ha hinv hfree hpres
      preserves := hN.preserves hpres
      sign := hN.sign_formula ha hinv hm hpres
      zero := fun X hX => (hN.localization ha hinv hm hpres hX).1
      wellDefined := fun X hX => (hN.localization ha hinv hm hpres hX).2.1
      localization := fun X hX p hp => ((hN.localization ha hinv hm hpres hX).2.2 p hp).1
      localization_unique := fun X hX p hp =>
        ((hN.localization ha hinv hm hpres hX).2.2 p hp).2
      circuit := hN.circuit hs ha hinv hfree hpres
      dependent := hN.dependent_iff ha hinv hm hpres
      line := hN.line_iff hs ha hinv hfree hpres
      preserving := fun g hc => (hN.invariant ha hinv hm hpres g hc).1
      reversing := fun g hc => (hN.invariant ha hinv hm hpres g hc).2
      not_uniform := hN.not_uniform ha hinv hm hpres }

/-- **The canonical centre, uniform case** (all conclusions in one statement).  Let `M` be a
uniform acyclic oriented matroid of rank three and `h` a nonidentity involution of its elements
which preserves the chirotope.  There is exactly one acyclic one-element extension in which `h`
fixes the new element; it has the listed properties, and its only dependent triples with the new
element `c` are `c, p, h p`. -/
theorem canonical_center_of_uniform (M : Chirotope3 E) (hu : M.Uniform) (ha : M.Acyclic)
    (h : Equiv.Perm E) (hinv : h * h = 1) (hne : h ≠ 1) (hpres : M.Preserves h) :
    ∃ N : Chirotope3 (Option E), IsFixedExtension M h N ∧
      (∀ N' : Chirotope3 (Option E), IsFixedExtension M h N' → N' = N) ∧
      CenterProperties M h N ∧
      ∀ p q, N.χ none (some p) (some q) = 0 ↔ q = p ∨ q = h p := by
  obtain ⟨N, hN, huniq, hprop⟩ := canonical_center_of_free M hu.simple ha h hinv
    (free_of_uniform hu (involution_apply hinv) hpres (exists_moved hne)) hpres
  exact ⟨N, hN, huniq, hprop, hN.dependent_iff_of_uniform hu ha hinv hne hpres⟩

/-- **Even order.**  Let `g` be a permutation of the elements of a simple acyclic oriented matroid
of rank three which preserves the chirotope, with `g ^ (2 m) = 1` and `g ^ m ≠ 1`.  Then there is
exactly one acyclic one-element extension in which `g` fixes the new element and preserves the
chirotope; it is not uniform. -/
theorem existsUnique_of_even_order (M : Chirotope3 E) (hs : M.Simple) (ha : M.Acyclic)
    (g : Equiv.Perm E) (hg : M.Preserves g) (m : ℕ) (h1 : g ^ (2 * m) = 1) (h2 : g ^ m ≠ 1) :
    (∃! N : Chirotope3 (Option E),
      N.Extends M ∧ N.Acyclic ∧ N.Preserves (Equiv.optionCongr g)) ∧
    ∀ N : Chirotope3 (Option E), N.Extends M → N.Acyclic → N.Preserves (Equiv.optionCongr g) →
      ¬ N.Uniform := by
  have hiter : ∀ (n : ℕ) (e : E), iter g n e = (g ^ n : Equiv.Perm E) e := by
    intro n
    induction n with
    | zero => intro e; rw [pow_zero]; rfl
    | succ n ih =>
      intro e
      show g (iter g n e) = (g ^ (n + 1) : Equiv.Perm E) e
      rw [ih, pow_succ']
      rfl
  have hinv : g ^ m * g ^ m = 1 := by rw [← pow_add, ← Nat.two_mul, h1]
  have i1 : ∀ e, iter g m (iter g m e) = e := fun e => by
    rw [hiter, hiter]
    exact involution_apply hinv e
  have i2 : ∃ p q, M.χ p (iter g m p) q ≠ 0 := by
    refine moves_of_simple hs ?_
    obtain ⟨e, he⟩ := exists_moved h2
    exact ⟨e, by rw [hiter]; exact he⟩
  obtain ⟨N, n1, n2, n3⟩ := even_order ha hg m i1 i2
  refine ⟨⟨N, n1, fun N' k => n2 N' k.1 k.2.1 k.2.2⟩, fun N' k1 k2 k3 => ?_⟩
  rw [n2 N' k1 k2 k3]
  exact n3

end InvolutionCenter
