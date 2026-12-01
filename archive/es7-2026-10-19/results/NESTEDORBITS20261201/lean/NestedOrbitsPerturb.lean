import NestedOrbitsSpiral
import NestedOrbitsWeak

/-!
# Small perturbations into general position

Every strictly nested family of three-point orbits has arbitrarily small perturbations of its
representatives (the rotated copies move along) that are still strictly nested, are in general
position, and keep every subset in convex position (`exists_generic_near`).  This is the
perturbation step of the written sharpness proof.  `spiral_generic_near` applies it to the spiral
for all parameters.
-/

namespace ErdosSzekeres.NestedOrbits

open Filter Topology

/-! ## 1. Labels -/

/-- The point with label `(i, a)`: the `a`-th rotated copy of the `i`-th representative. -/
noncomputable def pt (o : Point) {h : ℕ} (p : Fin h → Point) (x : Fin h × Fin 3) : Point :=
  (rot o)^[(x.2 : ℕ)] (p x.1)

theorem pt_mem (o : Point) {h : ℕ} (p : Fin h → Point) (x : Fin h × Fin 3) :
    pt o p x ∈ orbit3 o (p x.1) := by
  obtain ⟨i, a⟩ := x
  fin_cases a
  · exact self_mem_orbit3 o (p i)
  · exact rot_mem_orbit3 o (p i)
  · exact rot_rot_mem_orbit3 o (p i)

theorem exists_label {o : Point} {h : ℕ} {p : Fin h → Point} {x : Point}
    (hx : x ∈ config o p) : ∃ l : Fin h × Fin 3, pt o p l = x := by
  obtain ⟨i, -, hi⟩ := Finset.mem_biUnion.1 hx
  rcases mem_orbit3.1 hi with h1 | h1 | h1
  · exact ⟨(i, 0), h1.symm⟩
  · exact ⟨(i, 1), h1.symm⟩
  · exact ⟨(i, 2), h1.symm⟩

theorem pt_ne {o : Point} {h : ℕ} {p : Fin h → Point}
    (hp : ∀ i j, i < j → StrictlyNested o (p i) (p j)) (h0 : ∀ i, p i ≠ o)
    {x y : Fin h × Fin 3} (hxy : x ≠ y) : pt o p x ≠ pt o p y := by
  by_cases hi : x.1 = y.1
  · obtain ⟨i, a⟩ := x
    obtain ⟨j, b⟩ := y
    have hij : i = j := hi
    subst hij
    have hab : a ≠ b := fun h => hxy (by rw [h])
    have h1 : p i ≠ rot o (p i) := (rot_ne_self (h0 i)).symm
    have h2 : rot o (p i) ≠ rot o (rot o (p i)) := (rot_ne_self (rot_ne_centre (h0 i))).symm
    have h3 : p i ≠ rot o (rot o (p i)) := by
      intro h
      have h4 := congrArg (rot o) h
      rw [rot_rot_rot] at h4
      exact h1 h4.symm
    fin_cases a <;> fin_cases b <;>
      first
        | exact absurd rfl hab
        | exact h1
        | exact h2
        | exact h3
        | exact h1.symm
        | exact h2.symm
        | exact h3.symm
  · intro h
    have hx := pt_mem o p x
    have hy := pt_mem o p y
    rw [← h] at hy
    rcases lt_or_gt_of_ne hi with h1 | h1
    · exact (Finset.disjoint_left.1 (hp _ _ h1).disjoint) hx hy
    · exact (Finset.disjoint_left.1 (hp _ _ h1).disjoint) hy hx

/-! ## 2. Continuity -/

theorem continuous_rot (o : Point) : Continuous (rot o) := by
  refine continuous_pi (fun i => ?_)
  have c : ∀ j : Fin 2, Continuous (fun x : Point => x j) := fun j => continuous_apply j
  fin_cases i
  · show Continuous (fun x => rot o x 0)
    simp only [rot_zero]
    exact (continuous_const.sub (((c 0).sub continuous_const).div_const 2)).sub
      (continuous_const.mul ((c 1).sub continuous_const))
  · show Continuous (fun x => rot o x 1)
    simp only [rot_one]
    exact (continuous_const.add (continuous_const.mul ((c 0).sub continuous_const))).sub
      (((c 1).sub continuous_const).div_const 2)

theorem continuous_pt (o : Point) {h : ℕ} (l : Fin h × Fin 3) :
    Continuous (fun p : Fin h → Point => pt o p l) :=
  ((continuous_rot o).iterate _).comp (continuous_apply l.1)

theorem continuous_orient {X : Type*} [TopologicalSpace X] {f g k : X → Point}
    (hf : Continuous f) (hg : Continuous g) (hk : Continuous k) :
    Continuous (fun x => orient (f x) (g x) (k x)) := by
  have c : ∀ (u : X → Point), Continuous u → ∀ i : Fin 2, Continuous (fun x => u x i) :=
    fun u hu i => (continuous_apply i).comp hu
  unfold orient
  exact (((c g hg 0).sub (c f hf 0)).mul ((c k hk 1).sub (c f hf 1))).sub
    (((c g hg 1).sub (c f hf 1)).mul ((c k hk 0).sub (c f hf 0)))

theorem nested_eventually {o : Point} {h : ℕ} {p : Fin h → Point}
    (hp : ∀ i j, i < j → StrictlyNested o (p i) (p j)) (h0 : ∀ i, p i ≠ o) :
    ∀ᶠ q in 𝓝 p, (∀ i j, i < j → StrictlyNested o (q i) (q j)) ∧ ∀ i, q i ≠ o := by
  have c : ∀ i : Fin h, Continuous (fun q : Fin h → Point => q i) := fun i => continuous_apply i
  have c1 : ∀ i : Fin h, Continuous (fun q : Fin h → Point => rot o (q i)) :=
    fun i => (continuous_rot o).comp (c i)
  have c2 : ∀ i : Fin h, Continuous (fun q : Fin h → Point => rot o (rot o (q i))) :=
    fun i => (continuous_rot o).comp (c1 i)
  have e1 : ∀ᶠ q in 𝓝 p, ∀ i j, i < j → StrictlyNested o (q i) (q j) := by
    rw [Filter.eventually_all]
    intro i
    rw [Filter.eventually_all]
    intro j
    by_cases hij : i < j
    · obtain ⟨h1, h2, h3⟩ := strictlyNested_iff_orient.1 (hp i j hij)
      have k1 := (continuous_const (y := (0 : ℝ))).continuousAt.eventually_lt
        (continuous_orient (c i) (c1 i) (c j)).continuousAt h1
      have k2 := (continuous_const (y := (0 : ℝ))).continuousAt.eventually_lt
        (continuous_orient (c1 i) (c2 i) (c j)).continuousAt h2
      have k3 := (continuous_const (y := (0 : ℝ))).continuousAt.eventually_lt
        (continuous_orient (c2 i) (c i) (c j)).continuousAt h3
      filter_upwards [k1, k2, k3] with q q1 q2 q3 _
      exact strictlyNested_iff_orient.2 ⟨q1, q2, q3⟩
    · exact Filter.Eventually.of_forall (fun q h1 => absurd h1 hij)
  have e2 : ∀ᶠ q in 𝓝 p, ∀ i, q i ≠ o := by
    rw [Filter.eventually_all]
    intro i
    exact (c i).continuousAt.eventually_ne (h0 i)
  exact e1.and e2

/-! ## 3. Leaving one collinearity -/

theorem iterate_three (o x : Point) : (rot o)^[3] x = x := rot_rot_rot o x

/-- In every open set of families, a determinant of three labels can be made nonzero if the third
label belongs to an orbit of its own. -/
theorem exists_nonzero {o : Point} {h : ℕ} {O : Set (Fin h → Point)} (hO : IsOpen O)
    {p : Fin h → Point} (hpO : p ∈ O) {x y z : Fin h × Fin 3} (hxy : pt o p x ≠ pt o p y)
    (hzx : z.1 ≠ x.1) (hzy : z.1 ≠ y.1) :
    ∃ q ∈ O, orient (pt o q x) (pt o q y) (pt o q z) ≠ 0 := by
  by_cases hD : orient (pt o p x) (pt o p y) (pt o p z) = 0
  swap
  · exact ⟨p, hpO, hD⟩
  obtain ⟨w, hw⟩ : ∃ w : Point, w = ![-(pt o p y 1 - pt o p x 1), pt o p y 0 - pt o p x 0] :=
    ⟨_, rfl⟩
  obtain ⟨γ, hγ⟩ : ∃ γ : ℝ → Fin h → Point, γ = fun s =>
      Function.update p z.1 ((rot o)^[3 - (z.2 : ℕ)] (pt o p z + s • w)) := ⟨_, rfl⟩
  have hz3 : (z.2 : ℕ) + (3 - (z.2 : ℕ)) = 3 := by
    have := z.2.isLt
    omega
  have hz3' : (3 - (z.2 : ℕ)) + (z.2 : ℕ) = 3 := by
    have := z.2.isLt
    omega
  have hγ0 : γ 0 = p := by
    rw [hγ]
    show Function.update p z.1 ((rot o)^[3 - (z.2 : ℕ)] (pt o p z + (0 : ℝ) • w)) = p
    have e : (rot o)^[3 - (z.2 : ℕ)] (pt o p z + (0 : ℝ) • w) = p z.1 := by
      rw [zero_smul, add_zero]
      unfold pt
      rw [← Function.iterate_add_apply, hz3', iterate_three]
    rw [e, Function.update_eq_self]
  have hγc : Continuous γ := by
    rw [hγ]
    exact continuous_const.update z.1 (((continuous_rot o).iterate _).comp
      (continuous_const.add (continuous_id.smul continuous_const)))
  have hother : ∀ s : ℝ, ∀ l : Fin h × Fin 3, z.1 ≠ l.1 → pt o (γ s) l = pt o p l := by
    intro s l hl
    unfold pt
    rw [hγ]
    show (rot o)^[(l.2 : ℕ)] (Function.update p z.1 _ l.1) = _
    rw [Function.update_of_ne (Ne.symm hl)]
  have hself : ∀ s : ℝ, pt o (γ s) z = pt o p z + s • w := by
    intro s
    have e : pt o (γ s) z = (rot o)^[(z.2 : ℕ)] (γ s z.1) := rfl
    rw [e, hγ]
    show (rot o)^[(z.2 : ℕ)] (Function.update p z.1
      ((rot o)^[3 - (z.2 : ℕ)] (pt o p z + s • w)) z.1) = _
    rw [Function.update_self, ← Function.iterate_add_apply, hz3, iterate_three]
  have hopen : IsOpen (γ ⁻¹' O) := hO.preimage hγc
  have h0mem : (0 : ℝ) ∈ γ ⁻¹' O := by
    show γ 0 ∈ O
    rw [hγ0]
    exact hpO
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hopen 0 h0mem
  have hmem : ε / 2 ∈ Metric.ball (0 : ℝ) ε := by
    rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos (half_pos hε)]
    exact half_lt_self hε
  refine ⟨γ (ε / 2), hball hmem, ?_⟩
  rw [hother _ x hzx, hother _ y hzy, hself]
  have e : orient (pt o p x) (pt o p y) (pt o p z + (ε / 2) • w) =
      orient (pt o p x) (pt o p y) (pt o p z) +
        ε / 2 * ((pt o p y 0 - pt o p x 0) ^ 2 + (pt o p y 1 - pt o p x 1) ^ 2) := by
    rw [hw]
    simp only [orient, Pi.add_apply, Pi.smul_apply, vec_zero, vec_one, smul_eq_mul]
    ring
  rw [e, hD, zero_add]
  exact (mul_pos (half_pos hε) (sq_pos_of_ne hxy.symm)).ne'

/-- Finitely many such determinants can be made nonzero at the same time. -/
theorem exists_all_nonzero {o : Point} {h : ℕ}
    (S : Finset ((Fin h × Fin 3) × (Fin h × Fin 3) × (Fin h × Fin 3)))
    (hS : ∀ t ∈ S, t.1 ≠ t.2.1 ∧ t.2.2.1 ≠ t.1.1 ∧ t.2.2.1 ≠ t.2.1.1)
    {O : Set (Fin h → Point)} (hO : IsOpen O) (hne : O.Nonempty)
    (hU : ∀ p ∈ O, (∀ i j, i < j → StrictlyNested o (p i) (p j)) ∧ ∀ i, p i ≠ o) :
    ∃ O' : Set (Fin h → Point), IsOpen O' ∧ O'.Nonempty ∧ O' ⊆ O ∧
      ∀ p ∈ O', ∀ t ∈ S, orient (pt o p t.1) (pt o p t.2.1) (pt o p t.2.2) ≠ 0 := by
  classical
  induction S using Finset.induction_on with
  | empty => exact ⟨O, hO, hne, subset_rfl, fun p _ t ht => absurd ht (Finset.notMem_empty t)⟩
  | insert t S ht ih =>
    obtain ⟨O1, hO1, ⟨p, hp⟩, hsub, hall⟩ :=
      ih (fun t' ht' => hS t' (Finset.mem_insert_of_mem ht'))
    obtain ⟨h1, h2, h3⟩ := hS t (Finset.mem_insert_self t S)
    obtain ⟨hn, h0⟩ := hU p (hsub hp)
    obtain ⟨q, hq, hD⟩ := exists_nonzero hO1 hp (pt_ne hn h0 h1) h2 h3
    refine ⟨O1 ∩ {r | orient (pt o r t.1) (pt o r t.2.1) (pt o r t.2.2) ≠ 0},
      hO1.inter (isOpen_ne_fun (continuous_orient (continuous_pt o _) (continuous_pt o _)
        (continuous_pt o _)) continuous_const), ⟨q, hq, hD⟩,
      Set.inter_subset_left.trans hsub, ?_⟩
    rintro r ⟨hr1, hr2⟩ t' ht'
    rcases Finset.mem_insert.1 ht' with h4 | h4
    · rw [h4]; exact hr2
    · exact hall r hr1 t' h4

/-! ## 4. The perturbation theorem -/

/-- **Perturbation into general position.** -/
theorem exists_generic_near {h : ℕ} {o : Point} {p : Fin h → Point}
    (hp : ∀ i j, i < j → StrictlyNested o (p i) (p j)) (h0 : ∀ i, p i ≠ o) {ε : ℝ}
    (hε : 0 < ε) : ∃ q : Fin h → Point, (∀ i, dist (q i) (p i) < ε) ∧
      (∀ i j, i < j → StrictlyNested o (q i) (q j)) ∧ (∀ i, q i ≠ o) ∧
      GeneralPosition (config o q) ∧
      ∀ A : Finset (Fin h × Fin 3), ConvexPosition (A.image (pt o p)) →
        Set.InjOn (pt o q) (A : Set (Fin h × Fin 3)) ∧ ConvexPosition (A.image (pt o q)) := by
  classical
  have ev1 : ∀ᶠ q in 𝓝 p, ∀ i, dist (q i) (p i) < ε := by
    rw [Filter.eventually_all]
    intro i
    exact Metric.tendsto_nhds.1 ((continuous_apply i).tendsto p) ε hε
  have ev2 := nested_eventually hp h0
  have ev3 : ∀ᶠ q in 𝓝 p, ∀ A : Finset (Fin h × Fin 3), ConvexPosition (A.image (pt o p)) →
      Set.InjOn (pt o q) (A : Set (Fin h × Fin 3)) ∧ ConvexPosition (A.image (pt o q)) := by
    rw [Filter.eventually_all]
    intro A
    by_cases hA : ConvexPosition (A.image (pt o p))
    · have hinj : Set.InjOn (pt o p) (A : Set (Fin h × Fin 3)) := by
        intro x _ y _ hxy
        by_contra hne
        exact pt_ne hp h0 hne hxy
      have hev := convexPosition_eventually (x₀ := p) (T := A) (φ := fun q => pt o q) hinj hA
        (fun l _ => (continuous_pt o l).continuousAt)
      filter_upwards [hev] with q hq _ using hq
    · exact Filter.Eventually.of_forall (fun q h1 => absurd h1 hA)
  obtain ⟨O, hOall, hO, hpO⟩ := eventually_nhds_iff.1 (ev1.and (ev2.and ev3))
  obtain ⟨O', -, ⟨q, hq⟩, hsub, hall⟩ := exists_all_nonzero (o := o)
    (Finset.univ.filter (fun t : (Fin h × Fin 3) × (Fin h × Fin 3) × (Fin h × Fin 3) =>
      t.1 ≠ t.2.1 ∧ t.2.2.1 ≠ t.1.1 ∧ t.2.2.1 ≠ t.2.1.1))
    (fun t ht => (Finset.mem_filter.1 ht).2) hO ⟨p, hpO⟩ (fun r hr => (hOall r hr).2.1)
  obtain ⟨q1, ⟨q2, q3⟩, q4⟩ := hOall q (hsub hq)
  refine ⟨q, q1, q2, q3, ?_, q4⟩
  have key : ∀ x y z : Fin h × Fin 3, x ≠ y → z.1 ≠ x.1 → z.1 ≠ y.1 →
      orient (pt o q x) (pt o q y) (pt o q z) ≠ 0 := fun x y z h1 h2 h3 =>
    hall q hq (x, y, z) (Finset.mem_filter.2 ⟨Finset.mem_univ _, h1, h2, h3⟩)
  rw [generalPosition_iff_orient_ne_zero]
  intro a ha b hb c hc hab hac hbc
  obtain ⟨x, hx⟩ := exists_label ha
  obtain ⟨y, hy⟩ := exists_label hb
  obtain ⟨z, hz⟩ := exists_label hc
  have hxy : x ≠ y := fun h1 => hab (by rw [← hx, ← hy, h1])
  have hxz : x ≠ z := fun h1 => hac (by rw [← hx, ← hz, h1])
  have hyz : y ≠ z := fun h1 => hbc (by rw [← hy, ← hz, h1])
  by_cases h1 : z.1 = x.1
  · by_cases h2 : y.1 = x.1
    · have hgp := gp_orbit (q3 x.1)
      rw [generalPosition_iff_orient_ne_zero] at hgp
      have ma : a ∈ orbit3 o (q x.1) := by rw [← hx]; exact pt_mem o q x
      have mb : b ∈ orbit3 o (q x.1) := by rw [← hy, ← h2]; exact pt_mem o q y
      have mc : c ∈ orbit3 o (q x.1) := by rw [← hz, ← h1]; exact pt_mem o q z
      exact hgp a ma b mb c mc hab hac hbc
    · have e : orient a b c = -orient a c b := by unfold orient; ring
      rw [e, ← hx, ← hy, ← hz]
      exact neg_ne_zero.2 (key x z y hxz h2 (by rw [h1]; exact h2))
  · by_cases h2 : z.1 = y.1
    · have e : orient a b c = orient b c a := by unfold orient; ring
      rw [e, ← hx, ← hy, ← hz]
      exact key y z x hyz (by rw [← h2]; exact Ne.symm h1) (Ne.symm h1)
    · rw [← hx, ← hy, ← hz]
      exact key x y z hxy h1 h2

/-- The written sharpness proof, perturbation step included: for **all** parameters
`0 < t 0 < … < t (k-1) < 1/100`, arbitrarily near the representatives on the spiral and the
innermost representative there are representatives of `k + 1` strictly nested orbits in general
position whose largest subset in convex position has exactly `k + 3` points. -/
theorem spiral_generic_near {k : ℕ} {t : Fin k → ℝ} (ht : StrictMono t)
    (hb : ∀ i, 0 < t i ∧ t i < 1 / 100) {ε : ℝ} (hε : 0 < ε) :
    ∃ q : Fin (k + 1) → Point, (∀ i, dist (q i) (family spiral t i) < ε) ∧
      (∀ i j, i < j → StrictlyNested 0 (q i) (q j)) ∧
      (config 0 q).card = 3 * (k + 1) ∧ GeneralPosition (config 0 q) ∧
      IsGreatest {n | HasConvexNGon n (config 0 q)} (k + 3) := by
  classical
  have hp := family_nested spiral_admissible ht hb
  have h0 := family_ne spiral_admissible hb
  obtain ⟨q, q1, q2, q3, q4, q5⟩ := exists_generic_near hp h0 hε
  refine ⟨q, q1, q2, config_card q2 q3, q4, ?_, ?_⟩
  · obtain ⟨T, hTS, hTn, hT⟩ := (family_greatest spiral_admissible ht hb).1
    have hAT : (Finset.univ.filter (fun l => pt 0 (family spiral t) l ∈ T)).image
        (pt 0 (family spiral t)) = T := by
      ext x
      constructor
      · intro hx
        obtain ⟨l, hl, hlx⟩ := Finset.mem_image.1 hx
        rw [← hlx]
        exact (Finset.mem_filter.1 hl).2
      · intro hx
        obtain ⟨l, hl⟩ := exists_label (hTS hx)
        refine Finset.mem_image.2 ⟨l, Finset.mem_filter.2 ⟨Finset.mem_univ _, ?_⟩, hl⟩
        rw [hl]
        exact hx
    obtain ⟨hinj, hconv⟩ := q5 (Finset.univ.filter (fun l => pt 0 (family spiral t) l ∈ T))
      (by rw [hAT]; exact hT)
    refine ⟨_, ?_, ?_, hconv⟩
    · intro x hx
      obtain ⟨l, -, hlx⟩ := Finset.mem_image.1 hx
      rw [← hlx]
      exact Finset.mem_biUnion.2 ⟨l.1, Finset.mem_univ _, pt_mem 0 q l⟩
    · rw [Finset.card_image_of_injOn hinj, ← hTn]
      conv_rhs => rw [← hAT]
      rw [Finset.card_image_of_injOn]
      intro x _ y _ hxy
      by_contra hne
      exact pt_ne hp h0 hne hxy
  · rintro n ⟨T, hTS, hTn, hT⟩
    rw [← hTn]
    exact card_le_add_two q2 hTS hT

end ErdosSzekeres.NestedOrbits
