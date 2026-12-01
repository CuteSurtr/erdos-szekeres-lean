import OrbitNAE.Core
import Mathlib.Logic.Function.Iterate
import Mathlib.Data.Fin.VecNotation

/-!
# Families of orbits, and sign automorphisms of order three

* `both_signs`: for a family `p : ι → ZMod 3 → Point` in general position whose orientation signs are
  invariant under the shift of the second index, the three triples `(p a i, p b j, p c (s - j))`,
  `j = 0, 1, 2`, contain a positive and a negative one. Every phase `s`, every three different orbits.
* `three_orbit_nae`: the same as "the three signs are not all equal".
* `order_three_both_signs`, `order_three_nae`: the same for any point set `P : ι → Point` in general
  position with a fixed-point-free self-map `τ` of the index set, `τ ∘ τ ∘ τ = id`, which preserves all
  orientation signs.

The symmetry is a symmetry of the signs. It need not come from an affine map.
-/

namespace OrbitNAE

open ErdosSzekeres (orient)

variable {ι : Type*}

/-- No three points `p a i` with three different index pairs `(a, i)` are collinear. -/
def GenPos (p : ι → ZMod 3 → Point) : Prop :=
  ∀ x y z : ι × ZMod 3, x ≠ y → x ≠ z → y ≠ z → orient (p x.1 x.2) (p y.1 y.2) (p z.1 z.2) ≠ 0

/-- The orientation sign of every ordered triple is unchanged when all second indices are increased by one. -/
def ShiftInvariant (p : ι → ZMod 3 → Point) : Prop :=
  ∀ (a b c : ι) (i j k : ZMod 3),
    SignType.sign (orient (p a (i + 1)) (p b (j + 1)) (p c (k + 1))) =
      SignType.sign (orient (p a i) (p b j) (p c k))

theorem ShiftInvariant.shift {p : ι → ZMod 3 → Point} (hinv : ShiftInvariant p) (a b c : ι)
    (i j k t : ZMod 3) :
    SignType.sign (orient (p a (i + t)) (p b (j + t)) (p c (k + t))) =
      SignType.sign (orient (p a i) (p b j) (p c k)) := by
  rcases zmod3_cases t with rfl | rfl | rfl
  · rw [add_zero, add_zero, add_zero]
  · exact hinv a b c i j k
  · rw [← zmod3_11 i, ← zmod3_11 j, ← zmod3_11 k, hinv, hinv]

/-- A family in general position consists of different points. -/
theorem GenPos.injective {p : ι → ZMod 3 → Point} (hgp : GenPos p) :
    Function.Injective fun x : ι × ZMod 3 => p x.1 x.2 := by
  intro x y hxy
  by_contra hne
  have h3 : ∀ i j : ZMod 3, ∃ k : ZMod 3, i ≠ k ∧ j ≠ k := by decide
  obtain ⟨k, hk1, hk2⟩ := h3 x.2 y.2
  have hxz : x ≠ (x.1, k) := fun h => hk1 (congrArg Prod.snd h)
  have hyz : y ≠ (x.1, k) := fun h => hk2 (congrArg Prod.snd h)
  apply hgp x y (x.1, k) hne hxz hyz
  have hxy' : p x.1 x.2 = p y.1 y.2 := hxy
  rw [hxy']
  unfold orient; ring

/-- **Main theorem.** Every phase of every three different orbits contains both signs. -/
theorem both_signs (p : ι → ZMod 3 → Point) (hgp : GenPos p) (hinv : ShiftInvariant p)
    {a b c : ι} (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) (i s : ZMod 3) :
    (∃ j, 0 < orient (p a i) (p b j) (p c (s - j))) ∧
      ∃ j, orient (p a i) (p b j) (p c (s - j)) < 0 := by
  -- general position for the triples that are used
  have h01 : (0 : ZMod 3) ≠ 1 := by decide
  have h02 : (0 : ZMod 3) ≠ 2 := by decide
  have h12 : (1 : ZMod 3) ≠ 2 := by decide
  have hr : ∀ r : ZMod 3, r + 1 ≠ r + 2 := by decide
  have hA : orient (p a 0) (p a 1) (p a 2) ≠ 0 :=
    hgp (a, 0) (a, 1) (a, 2) (fun h => h01 (congrArg Prod.snd h))
      (fun h => h02 (congrArg Prod.snd h)) (fun h => h12 (congrArg Prod.snd h))
  have hAX : ∀ {x : ι}, a ≠ x → ∀ r j : ZMod 3, orient (p a (r + 1)) (p a (r + 2)) (p x j) ≠ 0 := by
    intro x hx r j
    exact hgp (a, r + 1) (a, r + 2) (x, j) (fun h => hr r (congrArg Prod.snd h))
      (fun h => hx (congrArg Prod.fst h)) (fun h => hx (congrArg Prod.fst h))
  have hAXs : ∀ x : ι, ∀ r j : ZMod 3,
      SignType.sign (orient (p a (r + 1 + 1)) (p a (r + 1 + 2)) (p x (j + 1))) =
        SignType.sign (orient (p a (r + 1)) (p a (r + 2)) (p x j)) := by
    intro x r j
    have e : r + 1 + 2 = r + 2 + 1 := by ring
    rw [e]
    exact hinv a a x (r + 1) (r + 2) j
  have hABC : ∀ i j k : ZMod 3, orient (p a i) (p b j) (p c k) ≠ 0 := fun i j k =>
    hgp (a, i) (b, j) (c, k) (fun h => hab (congrArg Prod.fst h))
      (fun h => hac (congrArg Prod.fst h)) (fun h => hbc (congrArg Prod.fst h))
  obtain ⟨hp, hn⟩ := nine_not_monochromatic (p a) (p b) (p c) hA (hAX hab) (hAX hac)
    (hAXs b) (hAXs c) (i + s)
  -- the nine signs of the phase are the three signs with first index `i`
  have hsign : ∀ i' j' : ZMod 3,
      SignType.sign (orient (p a i') (p b j') (p c (i + s - i' - j'))) =
        SignType.sign (orient (p a i) (p b (j' - (i' - i))) (p c (s - (j' - (i' - i))))) := by
    intro i' j'
    have h := hinv.shift a b c i (j' - (i' - i)) (s - (j' - (i' - i))) (i' - i)
    rw [← zmod3_phase i s i' j', sub_add_cancel, add_sub_cancel] at h
    exact h
  constructor
  · by_contra hcon
    push_neg at hcon
    apply hn
    intro i' j'
    rw [neg_iff_of_sign_eq (hsign i' j')]
    exact lt_of_le_of_ne (hcon _) (hABC _ _ _)
  · by_contra hcon
    push_neg at hcon
    apply hp
    intro i' j'
    rw [pos_iff_of_sign_eq (hsign i' j')]
    exact lt_of_le_of_ne (hcon _) (Ne.symm (hABC _ _ _))

/-- A function that takes a positive and a negative value does not have constant sign. -/
theorem not_const_sign {f : ZMod 3 → ℝ} (h : (∃ j, 0 < f j) ∧ ∃ j, f j < 0) :
    ¬ ∃ ε : SignType, ∀ j, SignType.sign (f j) = ε := by
  rintro ⟨ε, hε⟩
  obtain ⟨⟨j, hj⟩, j', hj'⟩ := h
  have h1 := hε j
  have h2 := hε j'
  rw [sign_pos hj] at h1
  rw [sign_neg hj'] at h2
  rw [← h1] at h2
  exact absurd h2 (by decide)

/-- **The three not-all-equal conditions.** For three different orbits and each `s`, the three signs
`χ(p a 0, p b j, p c (s - j))`, `j = 0, 1, 2`, are not all equal. -/
theorem three_orbit_nae (p : ι → ZMod 3 → Point) (hgp : GenPos p) (hinv : ShiftInvariant p)
    {a b c : ι} (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) (s : ZMod 3) :
    ¬ ∃ ε : SignType, ∀ j : ZMod 3, SignType.sign (orient (p a 0) (p b j) (p c (s - j))) = ε :=
  not_const_sign (both_signs p hgp hinv hab hac hbc 0 s)

/-! ### Sign automorphisms of order three -/

/-- **Order-three sign automorphisms.** `P` is a point set in general position, `τ` a self-map of its index
set without fixed points, with `τ ∘ τ ∘ τ = id`, which preserves the orientation sign of every ordered
triple. Let `x, y, z` lie in three different orbits of `τ`. Then, for each `s`, the three triples
`(x, τ^j y, τ^(s-j) z)`, `j = 0, 1, 2` (exponents modulo three), contain a positive and a negative one. -/
theorem order_three_both_signs (P : ι → Point)
    (hgp : ∀ x y z, x ≠ y → x ≠ z → y ≠ z → orient (P x) (P y) (P z) ≠ 0)
    (τ : ι → ι) (h3 : ∀ x, τ (τ (τ x)) = x) (hfree : ∀ x, τ x ≠ x)
    (hτ : ∀ x y z, SignType.sign (orient (P (τ x)) (P (τ y)) (P (τ z))) =
      SignType.sign (orient (P x) (P y) (P z)))
    {x y z : ι} (hxy : ∀ n : ℕ, τ^[n] x ≠ y) (hxz : ∀ n : ℕ, τ^[n] x ≠ z)
    (hyz : ∀ n : ℕ, τ^[n] y ≠ z) (s : ZMod 3) :
    (∃ j : ZMod 3, 0 < orient (P x) (P (τ^[j.val] y)) (P (τ^[(s - j).val] z))) ∧
      ∃ j : ZMod 3, orient (P x) (P (τ^[j.val] y)) (P (τ^[(s - j).val] z)) < 0 := by
  -- the orbits as functions on `ZMod 3`
  have hsucc : ∀ (w : ι) (i : ZMod 3), τ^[(i + 1).val] w = τ (τ^[i.val] w) := by
    intro w i
    rcases zmod3_cases i with rfl | rfl | rfl
    · rfl
    · rfl
    · exact (h3 w).symm
  have h2ne : ∀ w, τ (τ w) ≠ w := fun w h => hfree w (by
    have h' := congrArg τ h
    rw [h3] at h'
    exact h'.symm)
  -- the three points of one orbit are different
  have hpow : ∀ (w : ι) (i j : ZMod 3), τ^[i.val] w = τ^[j.val] w → i = j := by
    intro w i j h
    rcases zmod3_cases i with rfl | rfl | rfl <;> rcases zmod3_cases j with rfl | rfl | rfl
    · rfl
    · exact absurd (show w = τ w from h).symm (hfree w)
    · exact absurd (show w = τ (τ w) from h).symm (h2ne w)
    · exact absurd (show τ w = w from h) (hfree w)
    · rfl
    · exact absurd (show τ w = τ (τ w) from h).symm (hfree (τ w))
    · exact absurd (show τ (τ w) = w from h) (h2ne w)
    · exact absurd (show τ (τ w) = τ w from h) (hfree (τ w))
    · rfl
  -- points of different orbits are different
  have hcross : ∀ {u v : ι}, (∀ n : ℕ, τ^[n] u ≠ v) → ∀ i j : ZMod 3, τ^[i.val] u ≠ τ^[j.val] v := by
    intro u v huv i j h
    rcases zmod3_cases j with rfl | rfl | rfl
    · exact huv i.val h
    · apply huv (2 + i.val)
      rw [Function.iterate_add_apply, h]
      exact h3 v
    · apply huv (1 + i.val)
      rw [Function.iterate_add_apply, h]
      exact h3 v
  let w : Fin 3 → ι := ![x, y, z]
  let p : Fin 3 → ZMod 3 → Point := fun a i => P (τ^[i.val] (w a))
  have hww : ∀ a b : Fin 3, a ≠ b → ∀ i j : ZMod 3, τ^[i.val] (w a) ≠ τ^[j.val] (w b) := by
    intro a b hab i j
    fin_cases a <;> fin_cases b
    · exact absurd rfl hab
    · exact hcross hxy i j
    · exact hcross hxz i j
    · exact (hcross hxy j i).symm
    · exact absurd rfl hab
    · exact hcross hyz i j
    · exact (hcross hxz j i).symm
    · exact (hcross hyz j i).symm
    · exact absurd rfl hab
  have hne : ∀ u v : Fin 3 × ZMod 3, u ≠ v → τ^[u.2.val] (w u.1) ≠ τ^[v.2.val] (w v.1) := by
    rintro ⟨a, i⟩ ⟨b, j⟩ huv h
    by_cases hab : a = b
    · subst hab
      exact huv (by rw [hpow (w a) i j h])
    · exact hww a b hab i j h
  have hgp' : GenPos p := fun u v t huv hut hvt => hgp _ _ _ (hne u v huv) (hne u t hut) (hne v t hvt)
  have hinv' : ShiftInvariant p := by
    intro a b c i j k
    show SignType.sign (orient (P (τ^[(i + 1).val] (w a))) (P (τ^[(j + 1).val] (w b)))
      (P (τ^[(k + 1).val] (w c)))) = _
    rw [hsucc, hsucc, hsucc]
    exact hτ _ _ _
  exact both_signs p hgp' hinv' (a := 0) (b := 1) (c := 2) (by decide) (by decide) (by decide) 0 s

/-- The same in the form "the three signs are not all equal". -/
theorem order_three_nae (P : ι → Point)
    (hgp : ∀ x y z, x ≠ y → x ≠ z → y ≠ z → orient (P x) (P y) (P z) ≠ 0)
    (τ : ι → ι) (h3 : ∀ x, τ (τ (τ x)) = x) (hfree : ∀ x, τ x ≠ x)
    (hτ : ∀ x y z, SignType.sign (orient (P (τ x)) (P (τ y)) (P (τ z))) =
      SignType.sign (orient (P x) (P y) (P z)))
    {x y z : ι} (hxy : ∀ n : ℕ, τ^[n] x ≠ y) (hxz : ∀ n : ℕ, τ^[n] x ≠ z)
    (hyz : ∀ n : ℕ, τ^[n] y ≠ z) (s : ZMod 3) :
    ¬ ∃ ε : SignType, ∀ j : ZMod 3,
      SignType.sign (orient (P x) (P (τ^[j.val] y)) (P (τ^[(s - j).val] z))) = ε :=
  not_const_sign (order_three_both_signs P hgp τ h3 hfree hτ hxy hxz hyz s)

/-! ### Geometric symmetries are a special case -/

/-- The affine map with linear part `(α, β; γ, δ)` and translation `(e, f)`. -/
def affineMap (α β γ δ e f : ℝ) (v : Point) : Point :=
  ![α * v 0 + β * v 1 + e, γ * v 0 + δ * v 1 + f]

theorem orient_affineMap (α β γ δ e f : ℝ) (u v w : Point) :
    orient (affineMap α β γ δ e f u) (affineMap α β γ δ e f v) (affineMap α β γ δ e f w) =
      (α * δ - β * γ) * orient u v w := by
  have h0 : ∀ t, affineMap α β γ δ e f t 0 = α * t 0 + β * t 1 + e := fun _ => rfl
  have h1 : ∀ t, affineMap α β γ δ e f t 1 = γ * t 0 + δ * t 1 + f := fun _ => rfl
  unfold orient
  rw [h0, h0, h0, h1, h1, h1]
  ring

/-- If an affine map of positive determinant (for instance a rotation by 120 degrees about any centre)
carries every `p a i` to `p a (i + 1)`, the orientation signs are shift invariant. -/
theorem shiftInvariant_of_affine (p : ι → ZMod 3 → Point) (α β γ δ e f : ℝ)
    (hdet : 0 < α * δ - β * γ) (h : ∀ a i, p a (i + 1) = affineMap α β γ δ e f (p a i)) :
    ShiftInvariant p := by
  intro a b c i j k
  rw [h a i, h b j, h c k, orient_affineMap, sign_mul, sign_pos hdet, one_mul]

end OrbitNAE
