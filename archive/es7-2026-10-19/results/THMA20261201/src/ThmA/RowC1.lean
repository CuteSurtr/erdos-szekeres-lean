-- written by the reviewer of 30 Nov 2026 (an AI model, not a person); kept as received except for this line
import ThmA.Main
import Mathlib.Analysis.InnerProductSpace.PiL2
/-! Reviewer's file: row C1 stated in Mathlib's Euclidean plane only (Mathlib's `Collinear`, `Isometry`, `ConvexIndependent`,
affine equivalences); none of the project's definitions occurs in the conclusions or hypotheses except the verdict structure. -/

abbrev E2 := EuclideanSpace ℝ (Fin 2)

/-- transport of the statement "no three collinear" and "7 points in convex position" along the coordinate map -/
theorem rowC1_aux (S : Finset E2) (hgp : ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, a ≠ b → a ≠ c → b ≠ c → ¬Collinear ℝ ({a, b, c} : Set E2)) :
    ErdosSzekeres.GeneralPosition (S.map (EuclideanSpace.equiv (Fin 2) ℝ).toEquiv.toEmbedding) ∧
    (ErdosSzekeres.HasConvexNGon 7 (S.map (EuclideanSpace.equiv (Fin 2) ℝ).toEquiv.toEmbedding) →
      ∃ T : Finset E2, T ⊆ S ∧ T.card = 7 ∧ ConvexIndependent ℝ (fun p : (T : Set E2) => (p : E2))) := by
  classical
  set e := EuclideanSpace.equiv (Fin 2) ℝ with he
  constructor
  · intro a ha b hb c hc hab hac hbc hcol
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
  · rintro ⟨T, hTS, hT7, hTc⟩
    refine ⟨T.map e.symm.toEquiv.toEmbedding, ?_, by rw [Finset.card_map, hT7], ?_⟩
    · intro x hx
      rw [Finset.mem_map] at hx
      obtain ⟨y, hy, rfl⟩ := hx
      have := hTS hy
      rw [Finset.mem_map] at this
      obtain ⟨z, hz, rfl⟩ := this
      have : e.symm.toEquiv.toEmbedding (e.toEquiv.toEmbedding z) = z := e.symm_apply_apply z
      rw [this]
      exact hz
    · have hTc' : ∀ p ∈ (T : Set (Fin 2 → ℝ)), p ∉ convexHull ℝ ((T : Set (Fin 2 → ℝ)) \ {p}) :=
        convexIndependent_set_iff_notMem_convexHull_diff.1 hTc
      refine convexIndependent_set_iff_notMem_convexHull_diff.2 ?_
      intro p hp hmem
      have hpT : e p ∈ (T : Set (Fin 2 → ℝ)) := by
        rw [Finset.mem_coe, Finset.mem_map] at hp
        obtain ⟨y, hy, rfl⟩ := hp
        have : e (e.symm.toEquiv.toEmbedding y) = y := e.apply_symm_apply y
        rw [this]
        exact hy
      apply hTc' _ hpT
      have h1 : e p ∈ (e : E2 →ₗ[ℝ] (Fin 2 → ℝ)) '' convexHull ℝ ((↑(T.map e.symm.toEquiv.toEmbedding) : Set E2) \ {p}) :=
        ⟨p, hmem, rfl⟩
      rw [LinearMap.image_convexHull] at h1
      refine convexHull_mono ?_ h1
      rintro _ ⟨x, ⟨hx, hxp⟩, rfl⟩
      rw [Finset.mem_coe, Finset.mem_map] at hx
      obtain ⟨y, hy, rfl⟩ := hx
      have hey : (e : E2 →ₗ[ℝ] (Fin 2 → ℝ)) (e.symm.toEquiv.toEmbedding y) = y := e.apply_symm_apply y
      rw [hey]
      refine ⟨hy, ?_⟩
      intro h
      apply hxp
      have : e.symm.toEquiv.toEmbedding y = p := by
        apply e.injective
        have : e (e.symm.toEquiv.toEmbedding y) = y := e.apply_symm_apply y
        rw [this]
        exact h
      exact this

/-- **Row C1, isometries.** -/
theorem rowC1_isometry {d : ℕ} (V : ThmA.Verdicts d) (S : Finset E2)
    (hgp : ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, a ≠ b → a ≠ c → b ≠ c → ¬Collinear ℝ ({a, b, c} : Set E2))
    (h33 : 33 ≤ S.card) (g : E2 → E2) (hg : Isometry g) (hne : g ≠ id) (hinv : ∀ p ∈ S, g p ∈ S) :
    ∃ T : Finset E2, T ⊆ S ∧ T.card = 7 ∧ ConvexIndependent ℝ (fun p : (T : Set E2) => (p : E2)) := by
  classical
  obtain ⟨h1, h2⟩ := rowC1_aux S hgp
  set e := EuclideanSpace.equiv (Fin 2) ℝ with he
  have key : ∀ x y : E2, ErdosSzekeres.SymReduction.eDist2 (e x) (e y) = dist x y ^ 2 := by
    intro x y
    rw [EuclideanSpace.dist_eq, Real.sq_sqrt (by positivity), Fin.sum_univ_two, Real.dist_eq, Real.dist_eq, sq_abs, sq_abs]
    rfl
  refine h2 (ThmA.theoremA V _ (fun p => e (g (e.symm p))) h1 (by rw [Finset.card_map]; exact h33) ?_ ?_ ?_)
  · intro p q
    rw [key, hg.dist_eq, ← key, e.apply_symm_apply, e.apply_symm_apply]
  · intro hid
    apply hne
    funext x
    have := congrFun hid (e x)
    simp only [e.symm_apply_apply, id] at this
    exact e.injective this
  · intro p hp
    rw [Finset.mem_map] at hp ⊢
    obtain ⟨x, hx, rfl⟩ := hp
    refine ⟨g x, hinv x hx, ?_⟩
    have : e.symm (e.toEquiv.toEmbedding x) = x := e.symm_apply_apply x
    simp only [this]
    rfl

/-- **Row C1, affine bijections.** -/
theorem rowC1_affine {d : ℕ} (V : ThmA.Verdicts d) (S : Finset E2)
    (hgp : ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, a ≠ b → a ≠ c → b ≠ c → ¬Collinear ℝ ({a, b, c} : Set E2))
    (h33 : 33 ≤ S.card) (g : E2 ≃ᵃ[ℝ] E2) (hne : g ≠ AffineEquiv.refl ℝ E2) (hinv : ∀ p ∈ S, g p ∈ S) :
    ∃ T : Finset E2, T ⊆ S ∧ T.card = 7 ∧ ConvexIndependent ℝ (fun p : (T : Set E2) => (p : E2)) := by
  classical
  obtain ⟨h1, h2⟩ := rowC1_aux S hgp
  set e := EuclideanSpace.equiv (Fin 2) ℝ with he
  let E : E2 ≃ᵃ[ℝ] (Fin 2 → ℝ) := e.toLinearEquiv.toAffineEquiv
  have hE : ∀ x, E x = e x := fun _ => rfl
  let g' : (Fin 2 → ℝ) ≃ᵃ[ℝ] (Fin 2 → ℝ) := (E.symm.trans g).trans E
  have hg' : ∀ x : E2, g' (e x) = e (g x) := by
    intro x
    change E (g (E.symm (E x))) = e (g x)
    rw [E.symm_apply_apply, hE]
  refine h2 (ThmA.theoremA_affine V _ g' h1 (by rw [Finset.card_map]; exact h33) ?_ ?_)
  · intro hid
    apply hne
    ext1 x
    have : g' (e x) = e x := by rw [hid]; rfl
    rw [hg'] at this
    exact e.injective this
  · intro p hp
    rw [Finset.mem_map] at hp ⊢
    obtain ⟨x, hx, rfl⟩ := hp
    exact ⟨g x, hinv x hx, (hg' x).symm⟩

#print axioms rowC1_isometry
#print axioms rowC1_affine
