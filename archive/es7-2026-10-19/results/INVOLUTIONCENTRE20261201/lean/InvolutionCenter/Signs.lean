import Mathlib.Data.Sign.Defs

/-!
# Sign algebra

A finite family of signs is *balanced* when it can be the family of signs of real numbers
with sum zero: all signs vanish, or both `+` and `-` occur.  This file contains the finite
sign computations, closed by `decide` over at most six signs, and the rank-two orthogonality
lemma `orth_of_rank_two`.
-/

namespace InvolutionCenter

/-- Three signs are all zero, or both signs occur among them. -/
def Bal3 (x y z : SignType) : Prop :=
  (x = 0 ∧ y = 0 ∧ z = 0) ∨ ((x = 1 ∨ y = 1 ∨ z = 1) ∧ (x = -1 ∨ y = -1 ∨ z = -1))

/-- Four signs are all zero, or both signs occur among them. -/
def Bal4 (x y z w : SignType) : Prop :=
  (x = 0 ∧ y = 0 ∧ z = 0 ∧ w = 0) ∨
    ((x = 1 ∨ y = 1 ∨ z = 1 ∨ w = 1) ∧ (x = -1 ∨ y = -1 ∨ z = -1 ∨ w = -1))

instance (x y z : SignType) : Decidable (Bal3 x y z) :=
  inferInstanceAs (Decidable ((x = 0 ∧ y = 0 ∧ z = 0) ∨
    ((x = 1 ∨ y = 1 ∨ z = 1) ∧ (x = -1 ∨ y = -1 ∨ z = -1))))

instance (x y z w : SignType) : Decidable (Bal4 x y z w) :=
  inferInstanceAs (Decidable ((x = 0 ∧ y = 0 ∧ z = 0 ∧ w = 0) ∨
    ((x = 1 ∨ y = 1 ∨ z = 1 ∨ w = 1) ∧ (x = -1 ∨ y = -1 ∨ z = -1 ∨ w = -1))))

theorem sign_cases : ∀ x : SignType, x = 0 ∨ x = 1 ∨ x = -1 := by decide

theorem eq_zero_of_eq_neg : ∀ {x : SignType}, x = -x → x = 0 := by decide

theorem neg_ne_zero_of_ne : ∀ {x : SignType}, x ≠ 0 → -x ≠ 0 := by decide

theorem eq_of_mul_eq_one : ∀ {x y : SignType}, x * y = 1 → y = x ∧ x ≠ 0 := by decide

theorem mul_self_of_ne_zero : ∀ {x : SignType}, x ≠ 0 → x * x = 1 := by decide

theorem Bal3.scale : ∀ (t : SignType) {x y z : SignType}, Bal3 x y z →
    Bal3 (t * x) (t * y) (t * z) := by decide

theorem Bal4.toBal3 : ∀ {x y z : SignType}, Bal4 x y z 0 → Bal3 x y z := by decide

theorem Bal4.left_zero : ∀ {x y z : SignType}, Bal4 0 x y z → Bal3 x y z := by decide

/-! ### The rank-two lemma -/

private theorem sl1 : ∀ x y p q u v : SignType, p * u = 1 → q * v ≠ -1 → x * v = -(y * u) →
    Bal3 0 (-(p * x)) (q * y) → y = 0 := by decide

private theorem sl2 : ∀ p x : SignType, p ≠ 0 → Bal3 0 (-(p * x)) 0 → x = 0 := by decide

private theorem sl3 : ∀ bi bj bk aij ajk aik : SignType,
    Bal3 (bi * ajk) (-(bj * aik)) (bk * aij) → bi * bj * aij = 1 → bj * bk * ajk = 1 →
    bi * bk * aik = 1 := by decide

private theorem sl4 : ∀ bm bi bj x y : SignType, bm ≠ 0 → bi ≠ 0 → bj ≠ 0 →
    bi * bm * -x ≠ 1 → bj * bm * -y ≠ 1 → y * bj = -(x * bi) → x = 0 := by decide

private theorem sl5 : ∀ bm x : SignType, bm ≠ 0 → Bal3 (bm * x) 0 0 → x = 0 := by decide

private theorem sl6 : ∀ bi bj x y : SignType, bi ≠ 0 → bj ≠ 0 → y * bj = -(x * bi) →
    Bal3 0 (-(bi * y)) (bj * x) → x = 0 := by decide

private theorem sl7 : ∀ x y : SignType, x * y ≠ 0 → x * y ≠ -1 → x * y = 1 := by decide

/-- A transitive irreflexive relation has a minimal element in every nonempty list. -/
theorem list_minimal {ι : Type*} {R : ι → ι → Prop} (irr : ∀ i, ¬ R i i)
    (tr : ∀ i j k, R i j → R j k → R i k) : ∀ (l : List ι), l ≠ [] →
    ∃ m, m ∈ l ∧ ∀ i, i ∈ l → ¬ R i m
  | [], h => absurd rfl h
  | [a], _ => ⟨a, by simp, fun i hi => by
      have : i = a := by simpa using hi
      rw [this]; exact irr a⟩
  | a :: c :: t, _ => by
      obtain ⟨m, hm, hmin⟩ := list_minimal irr tr (c :: t) (by simp)
      by_cases h : R a m
      · refine ⟨a, by simp, fun i hi hia => ?_⟩
        rcases List.mem_cons.mp hi with rfl | hi'
        · exact irr _ hia
        · exact hmin i hi' (tr _ _ _ hia h)
      · refine ⟨m, List.mem_cons_of_mem _ hm, fun i hi => ?_⟩
        rcases List.mem_cons.mp hi with rfl | hi'
        · exact h
        · exact hmin i hi'

section RankTwo

variable {ι : Type*} {b s : ι → SignType} {α : ι → ι → SignType}

private theorem rank_two_core (l : List ι) (hl : ∀ i, i ∈ l) (halt : ∀ i j, α j i = -α i j)
    (hgp : ∀ i j k, Bal3 (b i * α j k) (-(b j * α i k)) (b k * α i j))
    (horth : ∀ i j, α i j * s j ≠ 0 → ∃ k, α i k * s k = -(α i j * s j))
    (hne : ∃ i j, α i j ≠ 0) (i₁ : ι) (h1 : b i₁ * s i₁ = 1)
    (hn : ∀ j, b j * s j ≠ -1) : False := by
  have hb1 : b i₁ ≠ 0 := (eq_of_mul_eq_one h1).2
  -- elements parallel to `b` contribute nothing
  have z1 : ∀ i, b i = 0 → α i i₁ = 0 := by
    intro i hi
    by_contra h
    have hs1 : s i₁ ≠ 0 := by rw [(eq_of_mul_eq_one h1).1]; exact hb1
    obtain ⟨j, hj⟩ := horth i i₁ (mul_ne_zero h hs1)
    have g := hgp i i₁ j
    rw [hi, zero_mul] at g
    exact h (sl1 _ _ _ _ _ _ h1 (hn j) hj g)
  have z2 : ∀ i, b i = 0 → ∀ k, α i k = 0 := by
    intro i hi k
    have g := hgp i i₁ k
    rw [hi, zero_mul, z1 i hi, mul_zero] at g
    exact sl2 _ _ hb1 g
  have z3 : ∀ i, b i = 0 → ∀ k, α k i = 0 := by
    intro i hi k
    rw [halt i k, z2 i hi k, neg_zero]
  have diag : ∀ i, α i i = 0 := fun i => eq_zero_of_eq_neg (halt i i)
  -- a minimal element of the support
  have irr : ∀ i, ¬ b i * b i * α i i = 1 := by
    intro i hi
    rw [diag i, mul_zero] at hi
    exact absurd hi (by decide)
  have min : ∃ m, b m * s m = 1 ∧ ∀ i, b i * s i = 1 → b i * b m * α i m ≠ 1 := by
    have hmem : ∀ i, i ∈ l.filter (fun i => decide (b i * s i = 1)) ↔ b i * s i = 1 := by
      intro i
      rw [List.mem_filter]
      simp [hl i]
    obtain ⟨m, hm, hmin⟩ := list_minimal (R := fun i j => b i * b j * α i j = 1) irr
      (fun i j k hij hjk => sl3 _ _ _ _ _ _ (hgp i j k) hij hjk)
      (l.filter (fun i => decide (b i * s i = 1)))
      (List.ne_nil_of_mem ((hmem i₁).mpr h1))
    exact ⟨m, (hmem m).mp hm, fun i hi => hmin i ((hmem i).mpr hi)⟩
  obtain ⟨m, hm, hmin⟩ := min
  have hbm : b m ≠ 0 := (eq_of_mul_eq_one hm).2
  -- an index with a nonzero product lies in the support
  have mem : ∀ k j, α k j * s j ≠ 0 → b j * s j = 1 := by
    intro k j hj
    have hbj : b j ≠ 0 := fun h0 => hj (by rw [z3 j h0 k, zero_mul])
    have hsj : s j ≠ 0 := fun h0 => hj (by rw [h0, mul_zero])
    exact sl7 _ _ (mul_ne_zero hbj hsj) (hn j)
  have step : ∀ i, b i * s i = 1 → α m i = 0 := by
    intro i hi
    by_contra h
    have e := eq_of_mul_eq_one hi
    have hne' : α m i * s i ≠ 0 := mul_ne_zero h (by rw [e.1]; exact e.2)
    obtain ⟨j, hj⟩ := horth m i hne'
    have hj' : b j * s j = 1 := by
      refine mem m j ?_
      rw [hj]
      exact neg_ne_zero_of_ne hne'
    have e' := eq_of_mul_eq_one hj'
    have c1 : b i * b m * -α m i ≠ 1 := by
      have := hmin i hi
      rw [← halt m i]
      exact this
    have c2 : b j * b m * -α m j ≠ 1 := by
      have := hmin j hj'
      rw [← halt m j]
      exact this
    rw [e.1, e'.1] at hj
    exact h (sl4 _ _ _ _ _ hbm e.2 e'.2 c1 c2 hj)
  have flat : ∀ i j, b i * s i = 1 → b j * s j = 1 → α i j = 0 := by
    intro i j hi hj
    have g := hgp m i j
    rw [step i hi, step j hj, mul_zero, mul_zero, neg_zero] at g
    exact sl5 _ _ hbm g
  have col : ∀ k i, b i * s i = 1 → α k i = 0 := by
    intro k i hi
    by_contra h
    have e := eq_of_mul_eq_one hi
    have hne' : α k i * s i ≠ 0 := mul_ne_zero h (by rw [e.1]; exact e.2)
    obtain ⟨j, hj⟩ := horth k i hne'
    have hj' : b j * s j = 1 := by
      refine mem k j ?_
      rw [hj]
      exact neg_ne_zero_of_ne hne'
    have e' := eq_of_mul_eq_one hj'
    have g := hgp k i j
    rw [flat i j hi hj', mul_zero] at g
    rw [e.1, e'.1] at hj
    exact h (sl6 _ _ _ _ e.2 e'.2 hj g)
  obtain ⟨k, n, hkn⟩ := hne
  have g := hgp i₁ k n
  have e1 : α i₁ n = 0 := by rw [halt n i₁, col n i₁ h1, neg_zero]
  have e2 : α i₁ k = 0 := by rw [halt k i₁, col k i₁ h1, neg_zero]
  rw [e1, e2, mul_zero, mul_zero, neg_zero] at g
  exact hkn (sl5 _ _ hb1 g)

/-- Orthogonality of sign vectors: if one product is nonzero, the opposite sign occurs too. -/
def Orth (x s : ι → SignType) : Prop := ∀ i, x i * s i ≠ 0 → ∃ j, x j * s j = -(x i * s i)

private theorem neg_of_mul : ∀ x y : SignType, x * y = -1 → y = -x := by decide

/-- A rank-two sign function `α` on a finite set together with one further element `b`: a sign
vector orthogonal to all the rows of `α` is orthogonal to the row `b`, unless `α = 0`. -/
theorem orth_of_rank_two (l : List ι) (hl : ∀ i, i ∈ l) (halt : ∀ i j, α j i = -α i j)
    (hgp : ∀ i j k, Bal3 (b i * α j k) (-(b j * α i k)) (b k * α i j))
    (horth : ∀ i, Orth (α i) s) (hne : ∃ i j, α i j ≠ 0) : Orth b s := by
  intro i hi
  by_contra hcon
  obtain ⟨ε, hε⟩ : ∃ ε, ε = b i * s i := ⟨_, rfl⟩
  refine rank_two_core (b := b) (s := fun j => ε * s j) (α := α) l hl halt hgp ?_ hne i ?_ ?_
  · intro k j hkj
    have h0 : α k j * s j ≠ 0 := by
      intro h0
      apply hkj
      show α k j * (ε * s j) = 0
      rw [mul_left_comm, h0, mul_zero]
    obtain ⟨n, hn⟩ := horth k j h0
    refine ⟨n, ?_⟩
    show α k n * (ε * s n) = -(α k j * (ε * s j))
    rw [mul_left_comm, hn, mul_left_comm (α k j), mul_neg]
  · show b i * (ε * s i) = 1
    rw [mul_left_comm, ← hε]
    exact mul_self_of_ne_zero (by rw [hε]; exact hi)
  · intro j hj
    apply hcon
    refine ⟨j, ?_⟩
    rw [← hε]
    refine neg_of_mul ε _ ?_
    rw [mul_left_comm]
    exact hj

end RankTwo

/-! ### Four indices -/

/-- Four indices. -/
inductive Idx
  | i₁ | i₂ | i₃ | i₄

/-- The function on four indices with the given values. -/
def Idx.vec {β : Type*} (p q r t : β) : Idx → β
  | .i₁ => p
  | .i₂ => q
  | .i₃ => r
  | .i₄ => t

private theorem orth_key : ∀ p q r t : SignType,
    (p ≠ 0 → p = -p ∨ q = -p ∨ r = -p ∨ t = -p) →
    (q ≠ 0 → p = -q ∨ q = -q ∨ r = -q ∨ t = -q) →
    (r ≠ 0 → p = -r ∨ q = -r ∨ r = -r ∨ t = -r) →
    (t ≠ 0 → p = -t ∨ q = -t ∨ r = -t ∨ t = -t) → Bal4 p q r t := by
  intro p q r t
  rcases sign_cases p with rfl | rfl | rfl <;> rcases sign_cases q with rfl | rfl | rfl <;>
    rcases sign_cases r with rfl | rfl | rfl <;> rcases sign_cases t with rfl | rfl | rfl <;>
    decide

/-- For four indices orthogonality is the balance of the four products. -/
theorem bal4_of_orth {x s : Idx → SignType} (h : Orth x s) :
    Bal4 (x .i₁ * s .i₁) (x .i₂ * s .i₂) (x .i₃ * s .i₃) (x .i₄ * s .i₄) := by
  have ex : ∀ i, x i * s i ≠ 0 → x .i₁ * s .i₁ = -(x i * s i) ∨ x .i₂ * s .i₂ = -(x i * s i) ∨
      x .i₃ * s .i₃ = -(x i * s i) ∨ x .i₄ * s .i₄ = -(x i * s i) := by
    intro i hi
    obtain ⟨j, hj⟩ := h i hi
    cases j
    · exact Or.inl hj
    · exact Or.inr (Or.inl hj)
    · exact Or.inr (Or.inr (Or.inl hj))
    · exact Or.inr (Or.inr (Or.inr hj))
  exact orth_key _ _ _ _ (ex .i₁) (ex .i₂) (ex .i₃) (ex .i₄)

private theorem orth_key' : ∀ p q r t : SignType, Bal4 p q r t →
    (p ≠ 0 → q = -p ∨ r = -p ∨ t = -p) ∧ (q ≠ 0 → p = -q ∨ r = -q ∨ t = -q) ∧
    (r ≠ 0 → p = -r ∨ q = -r ∨ t = -r) ∧ (t ≠ 0 → p = -t ∨ q = -t ∨ r = -t) := by decide

theorem orth_of_bal4 {x s : Idx → SignType}
    (h : Bal4 (x .i₁ * s .i₁) (x .i₂ * s .i₂) (x .i₃ * s .i₃) (x .i₄ * s .i₄)) : Orth x s := by
  obtain ⟨k0, k1, k2, k3⟩ := orth_key' _ _ _ _ h
  intro i hi
  cases i
  · rcases k0 hi with e | e | e
    · exact ⟨.i₂, e⟩
    · exact ⟨.i₃, e⟩
    · exact ⟨.i₄, e⟩
  · rcases k1 hi with e | e | e
    · exact ⟨.i₁, e⟩
    · exact ⟨.i₃, e⟩
    · exact ⟨.i₄, e⟩
  · rcases k2 hi with e | e | e
    · exact ⟨.i₁, e⟩
    · exact ⟨.i₂, e⟩
    · exact ⟨.i₄, e⟩
  · rcases k3 hi with e | e | e
    · exact ⟨.i₁, e⟩
    · exact ⟨.i₂, e⟩
    · exact ⟨.i₃, e⟩

/-! ### The three-term relation at the new element -/

private theorem pivot_aux : ∀ X Y Z u v w : SignType, Bal3 X (-u) v → Bal3 Y (-w) v →
    Bal3 Z (-w) u → Bal3 X (-Y) Z ∨ (u ≠ 0 ∧ v = u ∧ w = u) := by decide

private theorem bal3_unscale : ∀ t x y z : SignType, t ≠ 0 → Bal3 (t * x) (t * y) (t * z) →
    Bal3 x y z := by decide

private theorem solve_mul : ∀ e g C u : SignType, e * g * C = u → u ≠ 0 →
    C = u * (e * g) ∧ e ≠ 0 ∧ g ≠ 0 := by decide

private theorem rescale {e f g : SignType} (he : e ≠ 0) (hf : f ≠ 0) (hg : g ≠ 0)
    (u a b d : SignType)
    (h : Bal3 (a * (u * (e * f))) (-(b * (u * (e * g)))) (d * (u * (f * g)))) :
    Bal3 (u * (e * f * g) * (a * g)) (u * (e * f * g) * -(b * f))
      (u * (e * f * g) * (d * e)) := by
  have e1 : u * (e * f * g) * (a * g) = a * (u * (e * f)) * (g * g) := by ac_rfl
  have e2 : u * (e * f * g) * -(b * f) = -(b * (u * (e * g))) * (f * f) := by
    rw [mul_neg, neg_mul]
    exact congrArg _ (by ac_rfl)
  have e3 : u * (e * f * g) * (d * e) = d * (u * (f * g)) * (e * e) := by ac_rfl
  rw [e1, e2, e3, mul_self_of_ne_zero he, mul_self_of_ne_zero hf, mul_self_of_ne_zero hg,
    mul_one, mul_one, mul_one]
  exact h

private theorem pivot_signs_one {a b d e f g B C D : SignType}
    (hq : Bal3 a (-(e * C)) (f * D)) (hr : Bal3 b (-(e * B)) (g * D))
    (hs : Bal3 d (-(f * B)) (g * C)) (hp : Bal3 (a * B) (-(b * C)) (d * D)) :
    Bal3 (a * g) (-(b * f)) (d * e) := by
  have h1 : Bal3 (a * g) (-(e * g * C)) (f * g * D) := by
    have := hq.scale g
    rwa [mul_neg, mul_comm g a, show g * (e * C) = e * g * C by ac_rfl,
      show g * (f * D) = f * g * D by ac_rfl] at this
  have h2 : Bal3 (b * f) (-(e * f * B)) (f * g * D) := by
    have := hr.scale f
    rwa [mul_neg, mul_comm f b, show f * (e * B) = e * f * B by ac_rfl,
      show f * (g * D) = f * g * D by ac_rfl] at this
  have h3 : Bal3 (d * e) (-(e * f * B)) (e * g * C) := by
    have := hs.scale e
    rwa [mul_neg, mul_comm e d, show e * (f * B) = e * f * B by ac_rfl,
      show e * (g * C) = e * g * C by ac_rfl] at this
  rcases pivot_aux _ _ _ _ _ _ h1 h2 h3 with h | ⟨hu, hv, hw⟩
  · exact h
  · obtain ⟨u, hue⟩ : ∃ u, e * g * C = u := ⟨_, rfl⟩
    rw [hue] at hu hv hw
    obtain ⟨hC, he, hg⟩ := solve_mul _ _ _ _ hue hu
    obtain ⟨hD, hf, -⟩ := solve_mul _ _ _ _ hv hu
    obtain ⟨hB, -, -⟩ := solve_mul _ _ _ _ hw hu
    rw [hC, hD, hB] at hp
    exact bal3_unscale (u * (e * f * g)) _ _ _
      (mul_ne_zero hu (mul_ne_zero (mul_ne_zero he hf) hg)) (rescale he hf hg u a b d hp)

private theorem flip1 : ∀ x y z : SignType, Bal3 (x * -1) (-y) z → Bal3 x (- -y) (-z) := by
  decide

private theorem flip2 : ∀ x y z : SignType, Bal3 x (-y) z → Bal3 (-x) (- -y) (-z) := by decide

/-- The sign computation behind the three-term relation at the new element. -/
theorem pivot_signs {a b d e f g A B C D : SignType} (hA : A ≠ 0)
    (hq : Bal3 (a * A) (-(e * C)) (f * D)) (hr : Bal3 (b * A) (-(e * B)) (g * D))
    (hs : Bal3 (d * A) (-(f * B)) (g * C)) (hp : Bal3 (a * B) (-(b * C)) (d * D)) :
    Bal3 (a * g) (-(b * f)) (d * e) := by
  rcases sign_cases A with rfl | rfl | rfl
  · exact absurd rfl hA
  · rw [mul_one] at hq hr hs
    exact pivot_signs_one hq hr hs hp
  · have hq' := flip1 _ _ _ hq
    have hr' := flip1 _ _ _ hr
    have hs' := flip1 _ _ _ hs
    have hp' := flip2 _ _ _ hp
    refine pivot_signs_one (B := -B) (C := -C) (D := -D) ?_ ?_ ?_ ?_
    · simpa only [mul_neg] using hq'
    · simpa only [mul_neg] using hr'
    · simpa only [mul_neg] using hs'
    · simpa only [mul_neg] using hp'

end InvolutionCenter
