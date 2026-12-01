import NestedOrbitsBound

/-!
# The bound `h + 2` is attained for every `h`, in general position

For every `h ≥ 1` there are `h` strictly nested threefold orbits about the origin, in general
position, whose largest subset in convex position has exactly `h + 2` points (`sharp`).

The innermost orbit is the triangle of `(-1/10, 0)`; the representatives of the outer orbits lie on
a curve.  `AdmissibleCurve` lists what is needed of the curve, and `sharp_of_admissible` is the
construction: the parameters are chosen one after the other, from the inside to the outside, each
avoiding finitely many values.  Here the curve is the parabola `t ↦ (1 - 2t, t - t²)`,
`0 < t < 1/100`; `NestedOrbitsSpiral.lean` uses the logarithmic spiral of the written proof.
-/

namespace ErdosSzekeres.NestedOrbits

/-! ## 1. General position of an orbit added outside -/

/-- A new orbit around an invariant set in general position keeps general position if the set is
strictly to the left of one edge and no line through two of its points contains one of the new
points. -/
theorem gp_orbit_union {o p : Point} {F : Finset Point} (hF : GeneralPosition F)
    (hinv : ∀ z ∈ F, rot o z ∈ F) (hp : p ≠ o) (hin : ∀ f ∈ F, 0 < orient p (rot o p) f)
    (hline : ∀ f ∈ F, ∀ g ∈ F, f ≠ g → orient p f g ≠ 0) :
    GeneralPosition (orbit3 o p ∪ F) := by
  have step1 : ∀ x : Point, (∀ f ∈ F, 0 < orient x (rot o x) f) →
      ∀ f ∈ F, 0 < orient (rot o x) (rot o (rot o x)) f := by
    intro x hx f hf
    have h1 := orient_rot o x (rot o x) (rot o (rot o f))
    rw [rot_rot_rot] at h1
    rw [h1]
    exact hx _ (hinv _ (hinv _ hf))
  have step2 : ∀ x : Point, (∀ f ∈ F, ∀ g ∈ F, f ≠ g → orient x f g ≠ 0) →
      ∀ f ∈ F, ∀ g ∈ F, f ≠ g → orient (rot o x) f g ≠ 0 := by
    intro x hx f hf g hg hfg
    have h1 := orient_rot o x (rot o (rot o f)) (rot o (rot o g))
    rw [rot_rot_rot, rot_rot_rot] at h1
    rw [h1]
    exact hx _ (hinv _ (hinv _ hf)) _ (hinv _ (hinv _ hg))
      (fun h => hfg (rot_injective o (rot_injective o h)))
  have H1 : ∀ x ∈ orbit3 o p, ∀ f ∈ F, 0 < orient x (rot o x) f := by
    intro x hx
    rcases mem_orbit3.1 hx with h | h | h
    · rw [h]; exact hin
    · rw [h]; exact step1 _ hin
    · rw [h]; exact step1 _ (step1 _ hin)
  have H2 : ∀ x ∈ orbit3 o p, ∀ f ∈ F, ∀ g ∈ F, f ≠ g → orient x f g ≠ 0 := by
    intro x hx
    rcases mem_orbit3.1 hx with h | h | h
    · rw [h]; exact hline
    · rw [h]; exact step2 _ hline
    · rw [h]; exact step2 _ (step2 _ hline)
  have other : ∀ x ∈ orbit3 o p, ∀ y ∈ orbit3 o p, x ≠ y → y = rot o x ∨ x = rot o y := by
    intro x hx y hy hxy
    rw [← orbit3_eq_of_mem hx] at hy
    rcases mem_orbit3.1 hy with h | h | h
    · exact absurd h.symm hxy
    · exact Or.inl h
    · right
      rw [h, rot_rot_rot]
  have H3 : ∀ x ∈ orbit3 o p, ∀ y ∈ orbit3 o p, x ≠ y → ∀ f ∈ F, orient x y f ≠ 0 := by
    intro x hx y hy hxy f hf
    rcases other x hx y hy hxy with h | h
    · rw [h]
      exact (H1 x hx f hf).ne'
    · have e : orient x y f = -orient y x f := by unfold orient; ring
      rw [e, h]
      exact neg_ne_zero.2 (H1 y hy f hf).ne'
  have H4 : ∀ x ∈ orbit3 o p, ∀ y ∈ orbit3 o p, ∀ z ∈ orbit3 o p, x ≠ y → x ≠ z → y ≠ z →
      orient x y z ≠ 0 := by
    intro x hx y hy z hz hxy hxz hyz
    have hxo := ne_centre_of_mem hp hx
    have hpos : 0 < orient x (rot o x) (rot o (rot o x)) := by
      rw [orient_orbit]
      linarith [orient_centre_rot_pos hxo]
    rw [← orbit3_eq_of_mem hx] at hy hz
    rcases mem_orbit3.1 hy with h1 | h1 | h1 <;> rcases mem_orbit3.1 hz with h2 | h2 | h2
    · exact absurd h1.symm hxy
    · exact absurd h1.symm hxy
    · exact absurd h1.symm hxy
    · exact absurd h2.symm hxz
    · exact absurd (h1.trans h2.symm) hyz
    · rw [h1, h2]
      exact hpos.ne'
    · exact absurd h2.symm hxz
    · have e : orient x (rot o (rot o x)) (rot o x) = -orient x (rot o x) (rot o (rot o x)) := by
        unfold orient; ring
      rw [h1, h2, e]
      exact neg_ne_zero.2 hpos.ne'
    · exact absurd (h1.trans h2.symm) hyz
  rw [generalPosition_iff_orient_ne_zero] at hF ⊢
  intro a ha b hb c hc hab hac hbc
  rcases Finset.mem_union.1 ha with ha | ha <;> rcases Finset.mem_union.1 hb with hb | hb <;>
    rcases Finset.mem_union.1 hc with hc | hc
  · exact H4 a ha b hb c hc hab hac hbc
  · exact H3 a ha b hb hab c hc
  · have e : orient a b c = -orient a c b := by unfold orient; ring
    rw [e]
    exact neg_ne_zero.2 (H3 a ha c hc hac b hb)
  · exact H2 a ha b hb c hc hbc
  · have e : orient a b c = orient b c a := by unfold orient; ring
    rw [e]
    exact H3 b hb c hc hbc a ha
  · have e : orient a b c = -orient b a c := by unfold orient; ring
    rw [e]
    exact neg_ne_zero.2 (H2 b hb a ha c hc hac)
  · have e : orient a b c = orient c a b := by unfold orient; ring
    rw [e]
    exact H2 c hc a ha b hb hab
  · exact hF a ha b hb c hc hab hac hbc

theorem gp_orbit {o p : Point} (hp : p ≠ o) : GeneralPosition (orbit3 o p) := by
  have h := gp_orbit_union (o := o) (p := p) (F := ∅) (by intro a ha; simp at ha)
    (by intro z hz; simp at hz) hp (by intro f hf; simp at hf) (by intro f hf; simp at hf)
  rwa [Finset.union_empty] at h

/-! ## 2. Coordinates about the origin -/

theorem rot0_zero (p : Point) : rot 0 p 0 = -(p 0) / 2 - √3 / 2 * p 1 := by
  simp only [rot_zero, Pi.zero_apply]
  ring

theorem rot0_one (p : Point) : rot 0 p 1 = √3 / 2 * p 0 - p 1 / 2 := by
  simp only [rot_one, Pi.zero_apply]
  ring

theorem sqrt_three_gt : (17 / 10 : ℝ) < √3 := by
  rw [Real.lt_sqrt (by norm_num)]
  norm_num

theorem nested_of_dot {p z : Point}
    (h1 : 3 * (p 0 * z 1 - p 1 * z 0) <
      √3 * (p 0 ^ 2 + p 1 ^ 2 - (p 0 * z 0 + p 1 * z 1)))
    (h2 : -(3 * (p 0 * z 1 - p 1 * z 0)) <
      √3 * (p 0 ^ 2 + p 1 ^ 2 - (p 0 * z 0 + p 1 * z 1)))
    (h3 : 0 < p 0 ^ 2 + p 1 ^ 2 + 2 * (p 0 * z 0 + p 1 * z 1)) : StrictlyNested 0 p z := by
  rw [strictlyNested_iff_orient]
  have hs := sqrt_three_mul_self
  have hs0 := sqrt_three_pos
  refine ⟨?_, ?_, ?_⟩
  · have e : orient p (rot 0 p) z = (√3 * (p 0 ^ 2 + p 1 ^ 2 - (p 0 * z 0 + p 1 * z 1)) -
        3 * (p 0 * z 1 - p 1 * z 0)) / 2 := by
      simp only [orient, rot0_zero, rot0_one]
      ring
    rw [e]
    linarith
  · have e : orient (rot 0 p) (rot 0 (rot 0 p)) z =
        √3 / 2 * (p 0 ^ 2 + p 1 ^ 2 + 2 * (p 0 * z 0 + p 1 * z 1)) := by
      simp only [orient, rot0_zero, rot0_one]
      linear_combination (-(-(√3 / 2 * (p 0 ^ 2 + p 1 ^ 2)) + (p 0 * z 1 - p 1 * z 0)) / 4) * hs
    rw [e]
    exact mul_pos (half_pos hs0) h3
  · have e : orient (rot 0 (rot 0 p)) p z = (√3 * (p 0 ^ 2 + p 1 ^ 2 - (p 0 * z 0 + p 1 * z 1)) +
        3 * (p 0 * z 1 - p 1 * z 0)) / 2 := by
      simp only [orient, rot0_zero, rot0_one]
      linear_combination ((p 0 * z 1 - p 1 * z 0) / 4) * hs
    rw [e]
    linarith

/-! ## 3. The innermost orbit -/

/-- A representative of the innermost orbit. -/
noncomputable def inner : Point := ![-(1 / 10), 0]

theorem inner_zero : inner 0 = -(1 / 10) := rfl

theorem inner_one : inner 1 = 0 := rfl

theorem rot_inner_zero : rot 0 inner 0 = 1 / 20 := by
  rw [rot0_zero, inner_zero, inner_one]; ring

theorem rot_inner_one : rot 0 inner 1 = -(√3 / 20) := by
  rw [rot0_one, inner_zero, inner_one]; ring

theorem rot_rot_inner_zero : rot 0 (rot 0 inner) 0 = 1 / 20 := by
  have hs := sqrt_three_mul_self
  rw [rot0_zero, rot_inner_zero, rot_inner_one]
  linear_combination (1 / 40) * hs

theorem rot_rot_inner_one : rot 0 (rot 0 inner) 1 = √3 / 20 := by
  rw [rot0_one, rot_inner_zero, rot_inner_one]; ring

/-- The innermost orbit is the triangle `(1/20, √3/20), (-1/10, 0), (1/20, -√3/20)`. -/
theorem inner_orbit : orbit3 0 inner =
    {(![1 / 20, √3 / 20] : Point), ![-(1 / 10), 0], ![1 / 20, -(√3 / 20)]} := by
  have e1 : rot 0 inner = ![1 / 20, -(√3 / 20)] := point_ext rot_inner_zero rot_inner_one
  have e2 : rot 0 (rot 0 inner) = ![1 / 20, √3 / 20] :=
    point_ext rot_rot_inner_zero rot_rot_inner_one
  ext x
  rw [mem_orbit3, e2, e1, Finset.mem_insert, Finset.mem_insert, Finset.mem_singleton]
  unfold inner
  tauto

theorem inner_ne : inner ≠ 0 := by
  intro h
  have h0 := congrFun h 0
  rw [inner_zero, Pi.zero_apply] at h0
  norm_num at h0

/-! ## 4. Admissible curves -/

/-- What the construction needs of the curve `q` on the parameters `0 < t < 1/100`: later points
are strictly inside, the innermost triangle is strictly inside, every point of the curve has a line
through it with the other points of the curve and the innermost triangle strictly on its left, and
the curve stays to the right of the axis and below the upper vertex, above the lower vertex, of the
innermost triangle. -/
structure AdmissibleCurve (q : ℝ → Point) : Prop where
  nested : ∀ t u, 0 < t → t < u → u < 1 / 100 → StrictlyNested 0 (q t) (q u)
  inside : ∀ t, 0 < t → t < 1 / 100 → StrictlyNested 0 (q t) inner
  tangent : ∀ t, 0 < t → t < 1 / 100 → ∃ d : Point,
    (∀ u, 0 < u → u < 1 / 100 → u ≠ t → 0 < orient (q t) (q t + d) (q u)) ∧
    ∀ z ∈ orbit3 0 inner, 0 < orient (q t) (q t + d) z
  bounds : ∀ t, 0 < t → t < 1 / 100 → 0 < q t 0 ∧ -(√3 / 20) < q t 1 ∧ q t 1 < √3 / 20

theorem orient_dir (p d r : Point) :
    orient p (p + d) r = d 0 * (r 1 - p 1) - d 1 * (r 0 - p 0) := by
  simp only [orient, Pi.add_apply]
  ring

/-- A point of the line `fg` is `f` plus a multiple of `g - f`, up to the factor `|g - f|²`. -/
theorem on_line {f g A : Point} (h : orient A f g = 0) :
    (((g 0 - f 0) ^ 2 + (g 1 - f 1) ^ 2) * (A 0 - f 0) =
      ((A 0 - f 0) * (g 0 - f 0) + (A 1 - f 1) * (g 1 - f 1)) * (g 0 - f 0)) ∧
    (((g 0 - f 0) ^ 2 + (g 1 - f 1) ^ 2) * (A 1 - f 1) =
      ((A 0 - f 0) * (g 0 - f 0) + (A 1 - f 1) * (g 1 - f 1)) * (g 1 - f 1)) := by
  unfold orient at h
  constructor
  · linear_combination (-(g 1 - f 1)) * h
  · linear_combination (g 0 - f 0) * h

theorem line_sign {f g A B C d : Point} (hfg : f ≠ g) (hA : orient A f g = 0)
    (hB : orient B f g = 0) (hC : orient C f g = 0) (h1 : 0 < orient A (A + d) B)
    (h2 : 0 < orient A (A + d) C) :
    0 < (((B 0 - f 0) * (g 0 - f 0) + (B 1 - f 1) * (g 1 - f 1)) -
        ((A 0 - f 0) * (g 0 - f 0) + (A 1 - f 1) * (g 1 - f 1))) *
      (((C 0 - f 0) * (g 0 - f 0) + (C 1 - f 1) * (g 1 - f 1)) -
        ((A 0 - f 0) * (g 0 - f 0) + (A 1 - f 1) * (g 1 - f 1))) := by
  have hN : 0 < (g 0 - f 0) ^ 2 + (g 1 - f 1) ^ 2 := sq_pos_of_ne hfg.symm
  obtain ⟨a0, a1⟩ := on_line hA
  obtain ⟨b0, b1⟩ := on_line hB
  obtain ⟨c0, c1⟩ := on_line hC
  rw [orient_dir] at h1 h2
  generalize ((A 0 - f 0) * (g 0 - f 0) + (A 1 - f 1) * (g 1 - f 1)) = α at *
  generalize ((B 0 - f 0) * (g 0 - f 0) + (B 1 - f 1) * (g 1 - f 1)) = β at *
  generalize ((C 0 - f 0) * (g 0 - f 0) + (C 1 - f 1) * (g 1 - f 1)) = γ at *
  generalize ((g 0 - f 0) ^ 2 + (g 1 - f 1) ^ 2) = N at *
  have k1 : N * (d 0 * (B 1 - A 1) - d 1 * (B 0 - A 0)) =
      (d 0 * (g 1 - f 1) - d 1 * (g 0 - f 0)) * (β - α) := by
    linear_combination d 0 * b1 - d 0 * a1 - d 1 * b0 + d 1 * a0
  have k2 : N * (d 0 * (C 1 - A 1) - d 1 * (C 0 - A 0)) =
      (d 0 * (g 1 - f 1) - d 1 * (g 0 - f 0)) * (γ - α) := by
    linear_combination d 0 * c1 - d 0 * a1 - d 1 * c0 + d 1 * a0
  have p1 := mul_pos hN h1
  have p2 := mul_pos hN h2
  rw [k1] at p1
  rw [k2] at p2
  have p3 := mul_pos p1 p2
  generalize (d 0 * (g 1 - f 1) - d 1 * (g 0 - f 0)) = D at *
  have p4 : 0 < D ^ 2 * ((β - α) * (γ - α)) := by
    calc 0 < D * (β - α) * (D * (γ - α)) := p3
      _ = D ^ 2 * ((β - α) * (γ - α)) := by ring
  by_contra hcon
  push_neg at hcon
  have p5 := mul_nonpos_of_nonneg_of_nonpos (sq_nonneg D) hcon
  linarith

/-- A line meets an admissible curve in finitely many points (in fact in at most two). -/
theorem bad_finite {q : ℝ → Point} (hq : AdmissibleCurve q) (f g : Point) :
    {t : ℝ | (0 < t ∧ t < 1 / 100) ∧ f ≠ g ∧ orient (q t) f g = 0}.Finite := by
  by_contra hinf
  obtain ⟨s, hs, hcard⟩ := Set.Infinite.exists_subset_card_eq hinf 3
  obtain ⟨a, b, c, hab, hac, hbc, hsabc⟩ := Finset.card_eq_three.1 hcard
  rw [hsabc] at hs
  obtain ⟨⟨a0, a1⟩, hfg, ha⟩ := hs (show a ∈ (↑({a, b, c} : Finset ℝ) : Set ℝ) by simp)
  obtain ⟨⟨b0, b1⟩, -, hb⟩ := hs (show b ∈ (↑({a, b, c} : Finset ℝ) : Set ℝ) by simp)
  obtain ⟨⟨c0, c1⟩, -, hc⟩ := hs (show c ∈ (↑({a, b, c} : Finset ℝ) : Set ℝ) by simp)
  obtain ⟨da, hda, -⟩ := hq.tangent a a0 a1
  obtain ⟨db, hdb, -⟩ := hq.tangent b b0 b1
  obtain ⟨dc, hdc, -⟩ := hq.tangent c c0 c1
  have s1 := line_sign hfg ha hb hc (hda b b0 b1 hab.symm) (hda c c0 c1 hac.symm)
  have s2 := line_sign hfg hb ha hc (hdb a a0 a1 hab) (hdb c c0 c1 hbc.symm)
  have s3 := line_sign hfg hc ha hb (hdc a a0 a1 hac) (hdc b b0 b1 hbc)
  generalize ((q a 0 - f 0) * (g 0 - f 0) + (q a 1 - f 1) * (g 1 - f 1)) = α at *
  generalize ((q b 0 - f 0) * (g 0 - f 0) + (q b 1 - f 1) * (g 1 - f 1)) = β at *
  generalize ((q c 0 - f 0) * (g 0 - f 0) + (q c 1 - f 1) * (g 1 - f 1)) = γ at *
  have h := mul_pos (mul_pos s1 s2) s3
  have e : (β - α) * (γ - α) * ((α - β) * (γ - β)) * ((α - γ) * (β - γ)) =
      -((β - α) * (γ - α) * (γ - β)) ^ 2 := by ring
  rw [e] at h
  linarith [sq_nonneg ((β - α) * (γ - α) * (γ - β))]

/-! ## 5. The choice of the parameters -/

/-- The union of the innermost orbit and of the orbits of the parameters `τ`. -/
noncomputable def cloud (q : ℝ → Point) (τ : Finset ℝ) : Finset Point :=
  orbit3 0 inner ∪ τ.biUnion (fun t => orbit3 0 (q t))

theorem cloud_empty (q : ℝ → Point) : cloud q ∅ = orbit3 0 inner := by
  unfold cloud
  rw [Finset.biUnion_empty, Finset.union_empty]

theorem cloud_insert (q : ℝ → Point) (t : ℝ) (τ : Finset ℝ) :
    cloud q (insert t τ) = orbit3 0 (q t) ∪ cloud q τ := by
  unfold cloud
  rw [Finset.biUnion_insert, Finset.union_left_comm]

theorem rot_mem_cloud {q : ℝ → Point} {τ : Finset ℝ} {z : Point} (hz : z ∈ cloud q τ) :
    rot 0 z ∈ cloud q τ := by
  rcases Finset.mem_union.1 hz with h | h
  · exact Finset.mem_union_left _ (rot_mem_of_mem h)
  · obtain ⟨t, ht, hzt⟩ := Finset.mem_biUnion.1 h
    exact Finset.mem_union_right _ (Finset.mem_biUnion.2 ⟨t, ht, rot_mem_of_mem hzt⟩)

theorem exists_params {q : ℝ → Point} (hq : AdmissibleCurve q) (k : ℕ) :
    ∃ τ : Finset ℝ, τ.card = k ∧ (∀ t ∈ τ, 0 < t ∧ t < 1 / 100) ∧
      GeneralPosition (cloud q τ) := by
  induction k with
  | zero =>
    refine ⟨∅, Finset.card_empty, by simp, ?_⟩
    rw [cloud_empty]
    exact gp_orbit inner_ne
  | succ k ih =>
    obtain ⟨τ, hcard, hτ, hgp⟩ := ih
    obtain ⟨ε, hε, hε1, hετ⟩ : ∃ ε : ℝ, 0 < ε ∧ ε ≤ 1 / 100 ∧ ∀ t ∈ τ, ε ≤ t := by
      by_cases hne : τ.Nonempty
      · exact ⟨τ.min' hne, (hτ _ (τ.min'_mem hne)).1, (hτ _ (τ.min'_mem hne)).2.le,
          fun t ht => τ.min'_le t ht⟩
      · exact ⟨1 / 100, by norm_num, le_rfl, fun t ht => absurd ⟨t, ht⟩ hne⟩
    have hbad : {t : ℝ | ∃ f ∈ cloud q τ, ∃ g ∈ cloud q τ,
        (0 < t ∧ t < 1 / 100) ∧ f ≠ g ∧ orient (q t) f g = 0}.Finite := by
      refine Set.Finite.subset ((cloud q τ).finite_toSet.biUnion (fun f _ =>
        (cloud q τ).finite_toSet.biUnion (fun g _ => bad_finite hq f g))) ?_
      rintro t ⟨f, hf, g, hg, hfg⟩
      exact Set.mem_biUnion (Finset.mem_coe.2 hf) (Set.mem_biUnion (Finset.mem_coe.2 hg) hfg)
    obtain ⟨t, ⟨ht0, htε⟩, htbad⟩ := ((Set.Ioo_infinite hε).diff hbad).nonempty
    have htτ : t ∉ τ := fun h => absurd (hετ t h) (not_le.2 htε)
    have ht1 : t < 1 / 100 := lt_of_lt_of_le htε hε1
    refine ⟨insert t τ, by rw [Finset.card_insert_of_notMem htτ, hcard], ?_, ?_⟩
    · intro u hu
      rcases Finset.mem_insert.1 hu with h | h
      · rw [h]; exact ⟨ht0, ht1⟩
      · exact hτ u h
    · rw [cloud_insert]
      refine gp_orbit_union hgp (fun z hz => rot_mem_cloud hz) (hq.inside t ht0 ht1).ne_centre
        ?_ ?_
      · intro f hf
        rcases Finset.mem_union.1 hf with h | h
        · exact (hq.inside t ht0 ht1).orient_pos h
        · obtain ⟨u, hu, hfu⟩ := Finset.mem_biUnion.1 h
          exact (hq.nested t u ht0 (lt_of_lt_of_le htε (hετ u hu)) (hτ u hu).2).orient_pos hfu
      · intro f hf g hg hfg h0
        exact htbad ⟨f, hf, g, hg, ⟨ht0, ht1⟩, hfg, h0⟩

/-! ## 6. The large subset in convex position -/

/-- One point of every outer orbit and the whole innermost orbit. -/
noncomputable def chosen (q : ℝ → Point) (τ : Finset ℝ) : Finset Point :=
  orbit3 0 inner ∪ τ.image q

theorem chosen_subset (q : ℝ → Point) (τ : Finset ℝ) : chosen q τ ⊆ cloud q τ := by
  intro x hx
  rcases Finset.mem_union.1 hx with h | h
  · exact Finset.mem_union_left _ h
  · obtain ⟨t, ht, hxt⟩ := Finset.mem_image.1 h
    refine Finset.mem_union_right _ (Finset.mem_biUnion.2 ⟨t, ht, ?_⟩)
    rw [← hxt]
    exact self_mem_orbit3 0 (q t)

/-- Strictly nested orbits are disjoint. -/
theorem StrictlyNested.disjoint {o a b : Point} (h : StrictlyNested o a b) :
    Disjoint (orbit3 o a) (orbit3 o b) := by
  rw [Finset.disjoint_left]
  intro y hya hyb
  exact ne_left ((h.congr hya hyb).orient_pos (self_mem_orbit3 o y)) rfl

theorem chosen_card {q : ℝ → Point} (hq : AdmissibleCurve q) {τ : Finset ℝ}
    (hτ : ∀ t ∈ τ, 0 < t ∧ t < 1 / 100) : (chosen q τ).card = τ.card + 3 := by
  unfold chosen
  have hdisj : Disjoint (orbit3 0 inner) (τ.image q) := by
    rw [Finset.disjoint_left]
    intro x hx hx'
    obtain ⟨t, ht, hxt⟩ := Finset.mem_image.1 hx'
    have h := (hq.inside t (hτ t ht).1 (hτ t ht).2).disjoint
    rw [Finset.disjoint_left] at h
    refine h ?_ hx
    rw [← hxt]
    exact self_mem_orbit3 0 (q t)
  have hinj : Set.InjOn q (τ : Set ℝ) := by
    intro t ht u hu htu
    obtain ⟨t0, t1⟩ := hτ t (Finset.mem_coe.1 ht)
    obtain ⟨u0, u1⟩ := hτ u (Finset.mem_coe.1 hu)
    by_contra hne
    obtain ⟨d, hd, -⟩ := hq.tangent t t0 t1
    have h := hd u u0 u1 (Ne.symm hne)
    exact ne_left h htu
  rw [Finset.card_union_of_disjoint hdisj, card_orbit3 inner_ne, Finset.card_image_of_injOn hinj,
    add_comm]

theorem chosen_convex {q : ℝ → Point} (hq : AdmissibleCurve q) {τ : Finset ℝ}
    (hτ : ∀ t ∈ τ, 0 < t ∧ t < 1 / 100) : ConvexPosition (chosen q τ) := by
  have hs0 := sqrt_three_pos
  have cases4 : ∀ r ∈ chosen q τ, r = inner ∨ r = rot 0 inner ∨ r = rot 0 (rot 0 inner) ∨
      ∃ u ∈ τ, r = q u := by
    intro r hr
    rcases Finset.mem_union.1 hr with h | h
    · rcases mem_orbit3.1 h with h | h | h
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr (Or.inl h))
    · obtain ⟨u, hu, hru⟩ := Finset.mem_image.1 h
      exact Or.inr (Or.inr (Or.inr ⟨u, hu, hru.symm⟩))
  apply Suk.convexPosition_of_strict_supports
  intro p hp
  rcases cases4 p hp with h | h | h | ⟨t, ht, h⟩
  · -- the left inner point
    refine ⟨p + (![0, -1] : Point), fun r hr hrp => ?_⟩
    rw [orient_dir, vec_zero, vec_one, h, inner_zero, inner_one]
    rw [h] at hrp
    rcases cases4 r hr with h' | h' | h' | ⟨u, hu, h'⟩
    · exact absurd h' hrp
    · rw [h', rot_inner_zero]; norm_num
    · rw [h', rot_rot_inner_zero]; norm_num
    · rw [h']
      have := (hq.bounds u (hτ u hu).1 (hτ u hu).2).1
      linarith
  · -- the lower inner point
    refine ⟨p + (![1, 0] : Point), fun r hr hrp => ?_⟩
    rw [orient_dir, vec_zero, vec_one, h, rot_inner_zero, rot_inner_one]
    rw [h] at hrp
    rcases cases4 r hr with h' | h' | h' | ⟨u, hu, h'⟩
    · rw [h', inner_one]; linarith
    · exact absurd h' hrp
    · rw [h', rot_rot_inner_one]; linarith
    · rw [h']
      have := (hq.bounds u (hτ u hu).1 (hτ u hu).2).2.1
      linarith
  · -- the upper inner point
    refine ⟨p + (![-1, 0] : Point), fun r hr hrp => ?_⟩
    rw [orient_dir, vec_zero, vec_one, h, rot_rot_inner_zero, rot_rot_inner_one]
    rw [h] at hrp
    rcases cases4 r hr with h' | h' | h' | ⟨u, hu, h'⟩
    · rw [h', inner_one]; linarith
    · rw [h', rot_inner_one]; linarith
    · exact absurd h' hrp
    · rw [h']
      have := (hq.bounds u (hτ u hu).1 (hτ u hu).2).2.2
      linarith
  · -- a point of the curve
    obtain ⟨t0, t1⟩ := hτ t ht
    obtain ⟨d, hd1, hd2⟩ := hq.tangent t t0 t1
    refine ⟨q t + d, fun r hr hrp => ?_⟩
    rw [h] at hrp ⊢
    rcases Finset.mem_union.1 hr with h' | h'
    · exact hd2 r h'
    · obtain ⟨u, hu, hru⟩ := Finset.mem_image.1 h'
      rw [← hru]
      refine hd1 u (hτ u hu).1 (hτ u hu).2 ?_
      intro hut
      apply hrp
      rw [← hru, hut]

/-! ## 7. Sharpness -/

theorem config_card {h : ℕ} {o : Point} {p : Fin h → Point}
    (hp : ∀ i j, i < j → StrictlyNested o (p i) (p j)) (h0 : ∀ i, p i ≠ o) :
    (config o p).card = 3 * h := by
  have hd : ((Finset.univ : Finset (Fin h)) : Set (Fin h)).PairwiseDisjoint
      (fun i => orbit3 o (p i)) := by
    intro i _ j _ hij
    rcases lt_or_gt_of_ne hij with h1 | h1
    · exact (hp i j h1).disjoint
    · exact (hp j i h1).disjoint.symm
  have e : ∑ i : Fin h, (orbit3 o (p i)).card = ∑ _i : Fin h, 3 :=
    Finset.sum_congr rfl (fun i _ => card_orbit3 (h0 i))
  unfold config
  rw [Finset.card_biUnion hd, e, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    smul_eq_mul, mul_comm]

/-- The representatives `q (t 0), …, q (t (k-1))`, from the outside to the inside, followed by the
representative of the innermost orbit. -/
noncomputable def family (q : ℝ → Point) {k : ℕ} (t : Fin k → ℝ) : Fin (k + 1) → Point :=
  Fin.snoc (α := fun _ => Point) (fun i => q (t i)) inner

theorem family_castSucc (q : ℝ → Point) {k : ℕ} (t : Fin k → ℝ) (i : Fin k) :
    family q t i.castSucc = q (t i) := by
  simp [family]

theorem family_last (q : ℝ → Point) {k : ℕ} (t : Fin k → ℝ) :
    family q t (Fin.last k) = inner := by
  simp [family]

/-- For all parameters `0 < t 0 < … < t (k-1) < 1/100` the orbits are strictly nested. -/
theorem family_nested {q : ℝ → Point} (hq : AdmissibleCurve q) {k : ℕ} {t : Fin k → ℝ}
    (ht : StrictMono t) (hb : ∀ i, 0 < t i ∧ t i < 1 / 100) :
    ∀ i j, i < j → StrictlyNested 0 (family q t i) (family q t j) := by
  intro i j hij
  obtain ⟨i', rfl⟩ : ∃ i', Fin.castSucc i' = i :=
    Fin.exists_castSucc_eq.2 (ne_of_lt (lt_of_lt_of_le hij (Fin.le_last j)))
  rw [family_castSucc]
  by_cases hj : j = Fin.last k
  · rw [hj, family_last]
    exact hq.inside _ (hb i').1 (hb i').2
  · obtain ⟨j', rfl⟩ : ∃ j', Fin.castSucc j' = j := Fin.exists_castSucc_eq.2 hj
    rw [family_castSucc]
    have hij' : i' < j' := Fin.castSucc_lt_castSucc_iff.1 hij
    exact hq.nested _ _ (hb i').1 (ht hij') (hb j').2

theorem family_ne {q : ℝ → Point} (hq : AdmissibleCurve q) {k : ℕ} {t : Fin k → ℝ}
    (hb : ∀ i, 0 < t i ∧ t i < 1 / 100) (i : Fin (k + 1)) : family q t i ≠ 0 := by
  by_cases hi : i = Fin.last k
  · rw [hi, family_last]; exact inner_ne
  · obtain ⟨i', rfl⟩ : ∃ i', Fin.castSucc i' = i := Fin.exists_castSucc_eq.2 hi
    rw [family_castSucc]
    exact (hq.inside _ (hb i').1 (hb i').2).ne_centre

theorem config_family (q : ℝ → Point) {k : ℕ} (t : Fin k → ℝ) :
    config 0 (family q t) = cloud q (Finset.univ.image t) := by
  ext x
  constructor
  · intro hx
    obtain ⟨i, -, hxi⟩ := Finset.mem_biUnion.1 hx
    by_cases hi : i = Fin.last k
    · rw [hi, family_last] at hxi
      exact Finset.mem_union_left _ hxi
    · obtain ⟨i', rfl⟩ : ∃ i', Fin.castSucc i' = i := Fin.exists_castSucc_eq.2 hi
      rw [family_castSucc] at hxi
      exact Finset.mem_union_right _ (Finset.mem_biUnion.2
        ⟨t i', Finset.mem_image.2 ⟨i', Finset.mem_univ _, rfl⟩, hxi⟩)
  · intro hx
    rcases Finset.mem_union.1 hx with h1 | h1
    · refine Finset.mem_biUnion.2 ⟨Fin.last k, Finset.mem_univ _, ?_⟩
      rw [family_last]; exact h1
    · obtain ⟨s, hs, hxs⟩ := Finset.mem_biUnion.1 h1
      obtain ⟨i, -, hi⟩ := Finset.mem_image.1 hs
      refine Finset.mem_biUnion.2 ⟨i.castSucc, Finset.mem_univ _, ?_⟩
      rw [family_castSucc, hi]; exact hxs

/-- For all parameters `0 < t 0 < … < t (k-1) < 1/100` the largest subset in convex position has
exactly `k + 3` points. -/
theorem family_greatest {q : ℝ → Point} (hq : AdmissibleCurve q) {k : ℕ} {t : Fin k → ℝ}
    (ht : StrictMono t) (hb : ∀ i, 0 < t i ∧ t i < 1 / 100) :
    IsGreatest {n | HasConvexNGon n (config 0 (family q t))} (k + 3) := by
  have hτ : ∀ s ∈ Finset.univ.image t, 0 < s ∧ s < 1 / 100 := by
    intro s hs
    obtain ⟨i, -, hi⟩ := Finset.mem_image.1 hs
    rw [← hi]
    exact hb i
  constructor
  · refine ⟨chosen q (Finset.univ.image t), ?_, ?_, chosen_convex hq hτ⟩
    · rw [config_family]
      exact chosen_subset q _
    · rw [chosen_card hq hτ, Finset.card_image_of_injective _ ht.injective, Finset.card_univ,
        Fintype.card_fin]
  · rintro n ⟨T, hTS, hTn, hT⟩
    rw [← hTn]
    exact card_le_add_two (family_nested hq ht hb) hTS hT

/-- The parameters can be chosen so that the configuration is in general position. -/
theorem sharp_of_admissible {q : ℝ → Point} (hq : AdmissibleCurve q) (k : ℕ) :
    ∃ t : Fin k → ℝ, StrictMono t ∧ (∀ i, 0 < t i ∧ t i < 1 / 100) ∧
      (∀ i j, i < j → StrictlyNested 0 (family q t i) (family q t j)) ∧
      (∀ i, (orbit3 0 (family q t i)).card = 3) ∧
      (config 0 (family q t)).card = 3 * (k + 1) ∧
      GeneralPosition (config 0 (family q t)) ∧
      IsGreatest {n | HasConvexNGon n (config 0 (family q t))} (k + 3) := by
  obtain ⟨τ, hcard, hτ, hgp⟩ := exists_params hq k
  obtain ⟨t, ht, himg⟩ : ∃ t : Fin k → ℝ, StrictMono t ∧ Finset.univ.image t = τ := by
    refine ⟨τ.orderEmbOfFin hcard, (τ.orderEmbOfFin hcard).strictMono, ?_⟩
    exact Finset.image_orderEmbOfFin_univ τ hcard
  have hb : ∀ i, 0 < t i ∧ t i < 1 / 100 := by
    intro i
    apply hτ
    rw [← himg]
    exact Finset.mem_image.2 ⟨i, Finset.mem_univ _, rfl⟩
  have hp := family_nested hq ht hb
  have h0 := family_ne hq hb
  refine ⟨t, ht, hb, hp, fun i => card_orbit3 (h0 i), config_card hp h0, ?_,
    family_greatest hq ht hb⟩
  rw [config_family, himg]
  exact hgp

/-! ## 8. The parabola -/

/-- The parabola `t ↦ (1 - 2t, t - t²)`. -/
noncomputable def curve (t : ℝ) : Point := ![1 - 2 * t, t - t ^ 2]

theorem curve_zero (t : ℝ) : curve t 0 = 1 - 2 * t := rfl

theorem curve_one (t : ℝ) : curve t 1 = t - t ^ 2 := rfl

theorem curve_nested {t u : ℝ} (ht : 0 < t) (htu : t < u) (hu : u < 1 / 100) :
    StrictlyNested 0 (curve t) (curve u) := by
  have hs0 := sqrt_three_pos
  have hs1 := sqrt_three_gt
  have hd : 0 < u - t := sub_pos.2 htu
  have a1 : 0 ≤ t - t ^ 2 := by
    have h := mul_pos ht (show 0 < 1 - t by linarith)
    linarith
  have a2 : t - t ^ 2 ≤ 1 / 100 := by linarith [sq_nonneg t]
  have a3 : 0 ≤ 1 - t - u := by linarith
  have a4 : 1 - t - u ≤ 1 := by linarith
  have a5 : 0 ≤ 1 - 2 * t := by linarith
  have a6 : 1 - 2 * t ≤ 1 := by linarith
  have hA : 19 / 10 ≤ 2 * (1 - 2 * t) - (1 - t - u) * (t - t ^ 2) := by
    have h := mul_le_mul a4 a2 a1 (by norm_num : (0 : ℝ) ≤ 1)
    linarith
  have hB0 : 0 ≤ (1 - 2 * t) * (1 - t - u) + 2 * (t - t ^ 2) :=
    add_nonneg (mul_nonneg a5 a3) (by linarith)
  have hB : (1 - 2 * t) * (1 - t - u) + 2 * (t - t ^ 2) ≤ 21 / 20 := by
    have h := mul_le_mul a6 a4 a3 (by norm_num : (0 : ℝ) ≤ 1)
    linarith
  have hAs : √3 * (19 / 10) ≤ √3 * (2 * (1 - 2 * t) - (1 - t - u) * (t - t ^ 2)) :=
    mul_le_mul_of_nonneg_left hA hs0.le
  have eA : curve t 0 ^ 2 + curve t 1 ^ 2 - (curve t 0 * curve u 0 + curve t 1 * curve u 1) =
      (u - t) * (2 * (1 - 2 * t) - (1 - t - u) * (t - t ^ 2)) := by
    simp only [curve_zero, curve_one]
    ring
  have eB : curve t 0 * curve u 1 - curve t 1 * curve u 0 =
      (u - t) * ((1 - 2 * t) * (1 - t - u) + 2 * (t - t ^ 2)) := by
    simp only [curve_zero, curve_one]
    ring
  apply nested_of_dot
  · rw [eA, eB]
    have h := mul_pos hd (show 0 < √3 * (2 * (1 - 2 * t) - (1 - t - u) * (t - t ^ 2)) -
      3 * ((1 - 2 * t) * (1 - t - u) + 2 * (t - t ^ 2)) by linarith)
    linarith
  · rw [eA, eB]
    have h := mul_pos hd (show 0 < √3 * (2 * (1 - 2 * t) - (1 - t - u) * (t - t ^ 2)) +
      3 * ((1 - 2 * t) * (1 - t - u) + 2 * (t - t ^ 2)) by linarith)
    linarith
  · have b1 : 0 < curve t 0 := by rw [curve_zero]; linarith
    have b2 : 0 < curve u 0 := by rw [curve_zero]; linarith
    have b3 : 0 ≤ curve t 1 := by rw [curve_one]; exact a1
    have b4 : 0 ≤ curve u 1 := by
      rw [curve_one]
      have h := mul_pos (ht.trans htu) (show 0 < 1 - u by linarith)
      linarith
    have c1 := mul_pos b1 b2
    have c2 := mul_nonneg b3 b4
    have c3 := pow_pos b1 2
    have c4 := sq_nonneg (curve t 1)
    linarith

theorem inner_nested {t : ℝ} (ht : 0 < t) (ht1 : t < 1 / 100) :
    StrictlyNested 0 (curve t) inner := by
  have hs0 := sqrt_three_pos
  have hs1 := sqrt_three_gt
  have a1 : 0 ≤ t - t ^ 2 := by
    have h := mul_pos ht (show 0 < 1 - t by linarith)
    linarith
  have a2 : t - t ^ 2 ≤ 1 / 100 := by linarith [sq_nonneg t]
  have a5 : 98 / 100 ≤ 1 - 2 * t := by linarith
  have a6 : (98 / 100) ^ 2 ≤ (1 - 2 * t) ^ 2 := by
    exact pow_le_pow_left₀ (by norm_num) a5 2
  have a7 := sq_nonneg (t - t ^ 2)
  have hA : 9 / 10 ≤ curve t 0 ^ 2 + curve t 1 ^ 2 -
      (curve t 0 * inner 0 + curve t 1 * inner 1) := by
    rw [curve_zero, curve_one, inner_zero, inner_one]
    norm_num at a6
    linarith
  have hAs := mul_le_mul_of_nonneg_left hA hs0.le
  have eB : curve t 0 * inner 1 - curve t 1 * inner 0 = (t - t ^ 2) / 10 := by
    rw [curve_zero, curve_one, inner_zero, inner_one]
    ring
  apply nested_of_dot
  · rw [eB]
    linarith
  · rw [eB]
    linarith
  · rw [curve_zero, curve_one, inner_zero, inner_one]
    norm_num at a6
    linarith

theorem curve_admissible : AdmissibleCurve curve where
  nested := fun t u ht htu hu => curve_nested ht htu hu
  inside := fun t ht ht1 => inner_nested ht ht1
  tangent := by
    intro t ht0 ht1
    have hs0 := sqrt_three_pos
    have hs := sqrt_three_mul_self
    have hs2 : √3 < 2 := by nlinarith
    have b1 : 0 ≤ t - t ^ 2 := by
      have := mul_pos ht0 (show 0 < 1 - t by linarith)
      linarith
    have b3 : 9 / 10 ≤ (1 - 2 * t) * (19 / 20 - 2 * t) := by
      have := mul_le_mul (show (98 / 100 : ℝ) ≤ 1 - 2 * t by linarith)
        (show (93 / 100 : ℝ) ≤ 19 / 20 - 2 * t by linarith) (by norm_num) (by linarith)
      norm_num at this
      linarith
    refine ⟨(![-2, 1 - 2 * t] : Point), ?_, ?_⟩
    · intro u hu0 hu1 hut
      rw [orient_dir, vec_zero, vec_one, curve_zero, curve_one, curve_zero, curve_one]
      have hut' : u - t ≠ 0 := sub_ne_zero.2 hut
      have e : -2 * (u - u ^ 2 - (t - t ^ 2)) - (1 - 2 * t) * (1 - 2 * u - (1 - 2 * t)) =
          2 * (u - t) ^ 2 := by ring
      rw [e]
      have := pow_pos (abs_pos.2 hut') 2
      rw [sq_abs] at this
      linarith
    · intro z hz
      rw [orient_dir, vec_zero, vec_one, curve_zero, curve_one]
      rcases mem_orbit3.1 hz with h | h | h
      · rw [h, inner_zero, inner_one]
        linarith
      · rw [h, rot_inner_zero, rot_inner_one]
        linarith
      · rw [h, rot_rot_inner_zero, rot_rot_inner_one]
        linarith
  bounds := by
    intro t ht0 ht1
    have hs1 := sqrt_three_gt
    have h1 := mul_pos ht0 (show 0 < 1 - t by linarith)
    have h2 := sq_nonneg t
    rw [curve_zero, curve_one]
    refine ⟨by linarith, by linarith, by linarith⟩

/-- **Sharpness.** For every `h ≥ 1` there are `h` strictly nested three-point orbits of the
rotation by a third of a turn about the origin, in general position, whose largest subset in convex
position has exactly `h + 2` points. -/
theorem sharp (h : ℕ) (hh : 1 ≤ h) : ∃ p : Fin h → Point,
    (∀ i j, i < j → StrictlyNested 0 (p i) (p j)) ∧
    (∀ i, (orbit3 0 (p i)).card = 3) ∧
    (config 0 p).card = 3 * h ∧
    GeneralPosition (config 0 p) ∧
    IsGreatest {n | HasConvexNGon n (config 0 p)} (h + 2) := by
  obtain ⟨k, rfl⟩ : ∃ k, h = k + 1 := ⟨h - 1, by omega⟩
  obtain ⟨t, -, -, h1, h2, h3, h4, h5⟩ := sharp_of_admissible curve_admissible k
  exact ⟨family curve t, h1, h2, h3, h4, h5⟩

end ErdosSzekeres.NestedOrbits
