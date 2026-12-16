import Four.Main
import SymAll.ReductionThreeClasses
import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# RESULTS row C5 without a verdict: any rotation or isometry of order 4, at least 29 points

Provides:
- `Four.rowC5`: any primitive fourth root of unity `w : ℂ`, any centre `c : ℂ`, at least 29 points (matching
  `Five.rowC4` and `rowC2`).
- `Four.rowC5_iso`: any Euclidean isometry `g : Point → Point` of exact order 4 (`g^[4] = id`, `g^[2] ≠ id`).
- `Four.rowC5_isometry`: stated purely in Mathlib's `EuclideanSpace ℝ (Fin 2)` using only Mathlib definitions
  (`Collinear`, `Isometry`, `ConvexIndependent`), with zero hypotheses beyond the mathematical statement.
-/

open ErdosSzekeres ErdosSzekeres.SymReduction Function

namespace Four

theorem isPrimitiveRoot_rot4 : IsPrimitiveRoot (Complex.exp (((2 * Real.pi / 4 : ℝ) : ℂ) * Complex.I)) 4 := by
  have h := Complex.isPrimitiveRoot_exp 4 (by norm_num)
  convert h using 2
  push_cast
  ring

/-- **RESULTS row C5:** at least 29 points in general position, any rotation of order 4 about any point. -/
theorem rowC5 {S : Finset Point} {c w : ℂ} (hgp : GeneralPosition S)
    (hcard : 29 ≤ S.card) (hprim : IsPrimitiveRoot w 4) (hinvw : Invariant (crot c w) S) : HasConvexNGon 7 S := by
  obtain ⟨e, -, he⟩ := hprim.eq_pow_of_pow_eq_one isPrimitiveRoot_rot4.pow_eq_one
  have hinv : ErdosSzekeres.LayerLemma.Invariant (ErdosSzekeres.LayerLemma.rotAbout (ofC c) (2 * Real.pi / 4)) S := by
    change Invariant (rotAbout (ofC c) (2 * Real.pi / 4)) S
    rw [rotAbout_eq_crot, toC_ofC, ← he, ← crot_iterate]
    exact hinvw.iterate e
  exact fourfold_heptagon S (ofC c) hgp hinv hcard

/-- **RESULTS row C5 for any Euclidean isometry of exact order 4 (`g^[4] = id`, `g^[2] ≠ id`).** -/
theorem rowC5_iso {S : Finset Point} {g : Point → Point} (hgp : GeneralPosition S)
    (hcard : 29 ≤ S.card) (hg : IsEucIsometry g) (h4 : g^[4] = id) (hne2 : g^[2] ≠ id)
    (hinv : Invariant g S) : HasConvexNGon 7 S := by
  have hne : g ≠ id := by
    intro h
    apply hne2
    simp [h]
  rcases isometry_structure (by omega) hg hne hinv with ⟨c, a, hgrot, ha1, -⟩ | ⟨A, u, hu1, hgrefl⟩
  · have ha4 : a ^ 4 = 1 := by
      have h' := congrFun h4 (ofC (c + 1))
      rw [hgrot, crot_iterate] at h'
      have h'' := congrArg toC h'
      rw [toC_crot] at h''
      simp only [toC_ofC, id] at h''
      linear_combination h''
    have ha2 : a ^ 2 ≠ 1 := by
      intro h2
      apply hne2
      funext p
      rw [hgrot, crot_iterate, h2, crot_one]
    have hprim : IsPrimitiveRoot a 4 := by
      refine IsPrimitiveRoot.mk_of_lt a (by norm_num) ha4 ?_
      intro l hl0 hl4 hal
      interval_cases l
      · exact ha1 (by simpa using hal)
      · exact ha2 hal
      · apply ha1
        have : a ^ 4 = a ^ 3 * a := by ring
        rw [this, hal, one_mul] at ha4
        exact ha4
    exact rowC5 hgp hcard hprim (hgrot ▸ hinv)
  · exfalso
    apply hne2
    funext p
    have h2 : ∀ q, g (g q) = q := fun q => by rw [hgrefl]; exact reflLine_involutive hu1 q
    simpa [Function.iterate_succ] using h2 p

/-- **RESULTS row C5 in Mathlib's `EuclideanSpace ℝ (Fin 2)`**, using only Mathlib definitions and zero SAT
verdicts or hypotheses. -/
theorem rowC5_isometry (S : Finset (EuclideanSpace ℝ (Fin 2)))
    (hgp : ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, a ≠ b → a ≠ c → b ≠ c →
      ¬Collinear ℝ ({a, b, c} : Set (EuclideanSpace ℝ (Fin 2))))
    (h29 : 29 ≤ S.card) (g : EuclideanSpace ℝ (Fin 2) → EuclideanSpace ℝ (Fin 2))
    (hg : Isometry g) (h4 : g^[4] = id) (hne2 : g^[2] ≠ id) (hinv : ∀ p ∈ S, g p ∈ S) :
    ∃ T : Finset (EuclideanSpace ℝ (Fin 2)), T ⊆ S ∧ T.card = 7 ∧
      ConvexIndependent ℝ (fun p : (T : Set (EuclideanSpace ℝ (Fin 2))) => (p : EuclideanSpace ℝ (Fin 2))) := by
  classical
  set e := EuclideanSpace.equiv (Fin 2) ℝ with he
  have hgp' : GeneralPosition (S.map e.toEquiv.toEmbedding) := by
    intro a ha b hb c hc hab hac hbc hcol
    rw [Finset.mem_map] at ha hb hc
    obtain ⟨a, ha, rfl⟩ := ha
    obtain ⟨b, hb, rfl⟩ := hb
    obtain ⟨c, hc, rfl⟩ := hc
    refine hgp a ha b hb c hc (fun h => hab (by rw [h])) (fun h => hac (by rw [h])) (fun h => hbc (by rw [h])) ?_
    have hc' : Collinear ℝ ({e a, e b, e c} : Set (Fin 2 → ℝ)) := hcol
    rw [collinear_iff_of_mem (p₀ := e a) (by simp)] at hc'
    rw [collinear_iff_of_mem (p₀ := a) (by simp)]
    obtain ⟨v, hv⟩ := hc'
    refine ⟨e.symm v, ?_⟩
    intro p hp
    have hp' : e p ∈ ({e a, e b, e c} : Set (Fin 2 → ℝ)) := by
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hp ⊢
      rcases hp with rfl | rfl | rfl <;> simp
    obtain ⟨r, hr⟩ := hv _ hp'
    refine ⟨r, e.injective ?_⟩
    rw [hr]
    simp
  let g' : Point → Point := fun p => e (g (e.symm p))
  have hg'it : ∀ n p, g'^[n] p = e (g^[n] (e.symm p)) := by
    intro n
    induction n with
    | zero => intro p; simp [e.apply_symm_apply]
    | succ n ih =>
      intro p
      simp only [Function.iterate_succ_apply', ih, g', e.symm_apply_apply]
  have key : ∀ x y : EuclideanSpace ℝ (Fin 2), eDist2 (e x) (e y) = dist x y ^ 2 := by
    intro x y
    rw [EuclideanSpace.dist_eq, Real.sq_sqrt (by positivity), Fin.sum_univ_two, Real.dist_eq, Real.dist_eq,
      sq_abs, sq_abs]
    rfl
  have hiso : IsEucIsometry g' := by
    intro p q
    simp only [g']
    rw [key, hg.dist_eq, ← key, e.apply_symm_apply, e.apply_symm_apply]
  have h4' : g'^[4] = id := by
    funext p
    rw [hg'it, h4]
    simp [e.apply_symm_apply]
  have hne2' : g'^[2] ≠ id := by
    intro h
    apply hne2
    funext x
    have := congrFun h (e x)
    rw [hg'it] at this
    simp only [e.symm_apply_apply, id] at this
    exact e.injective this
  have hinv' : Invariant g' (S.map e.toEquiv.toEmbedding) := by
    intro p hp
    rw [Finset.mem_map] at hp ⊢
    obtain ⟨x, hx, rfl⟩ := hp
    refine ⟨g x, hinv x hx, ?_⟩
    simp only [g']
    have : e.symm (e.toEquiv.toEmbedding x) = x := e.symm_apply_apply x
    rw [this]
    rfl
  obtain ⟨T, hTS, hT7, hTc⟩ := rowC5_iso hgp' (by rw [Finset.card_map]; exact h29) hiso h4' hne2' hinv'
  refine ⟨T.map e.symm.toEquiv.toEmbedding, ?_, by rw [Finset.card_map, hT7], ?_⟩
  · intro x hx
    rw [Finset.mem_map] at hx
    obtain ⟨y, hy, rfl⟩ := hx
    have := hTS hy
    rw [Finset.mem_map] at this
    obtain ⟨z, hz, rfl⟩ := this
    have : e.symm.toEquiv.toEmbedding (e.toEquiv.toEmbedding z) = z := e.symm_apply_apply z
    rwa [this]
  · have hTc' : ∀ p ∈ (T : Set (Fin 2 → ℝ)), p ∉ convexHull ℝ ((T : Set (Fin 2 → ℝ)) \ {p}) :=
      convexIndependent_set_iff_notMem_convexHull_diff.1 hTc
    refine convexIndependent_set_iff_notMem_convexHull_diff.2 ?_
    intro p hp hmem
    have hpT : e p ∈ (T : Set (Fin 2 → ℝ)) := by
      rw [Finset.mem_coe, Finset.mem_map] at hp
      obtain ⟨y, hy, rfl⟩ := hp
      have : e (e.symm.toEquiv.toEmbedding y) = y := e.apply_symm_apply y
      rwa [this]
    apply hTc' _ hpT
    have h1 : e p ∈ (e : EuclideanSpace ℝ (Fin 2) →ₗ[ℝ] (Fin 2 → ℝ)) ''
        convexHull ℝ ((↑(T.map e.symm.toEquiv.toEmbedding) : Set (EuclideanSpace ℝ (Fin 2))) \ {p}) :=
      ⟨p, hmem, rfl⟩
    rw [LinearMap.image_convexHull] at h1
    refine convexHull_mono ?_ h1
    rintro _ ⟨x, ⟨hx, hxp⟩, rfl⟩
    rw [Finset.mem_coe, Finset.mem_map] at hx
    obtain ⟨y, hy, rfl⟩ := hx
    have hey : (e : EuclideanSpace ℝ (Fin 2) →ₗ[ℝ] (Fin 2 → ℝ)) (e.symm.toEquiv.toEmbedding y) = y :=
      e.apply_symm_apply y
    rw [hey]
    refine ⟨hy, ?_⟩
    intro h
    apply hxp
    apply e.injective
    have : e (e.symm.toEquiv.toEmbedding y) = y := e.apply_symm_apply y
    rw [this]
    exact h

end Four
