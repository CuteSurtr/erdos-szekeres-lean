import ErdosSzekeres.Minimal12.Combinatorics
import ErdosSzekeres.OrientationConvexity
import ErdosSzekeres.LowerBound.Triangle
import ErdosSzekeres.Suk.FourPoint

/-! Point realizations of the deletions, with convexity in the ordinary
real affine plane. The finite certificate uses only the orientation signs. -/

namespace ErdosSzekeres.Minimal12

private theorem orient_ne {s : Set Vertex} {p : Plane} (h : RealizesOn s p)
    {a b c : Vertex} (ha : a ∈ s) (hb : b ∈ s) (hc : c ∈ s)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) : orient (p a) (p b) (p c) ≠ 0 := by
  have hs := (uniform a b c).mpr ⟨hab,hac,hbc⟩
  rcases lt_or_gt_of_ne hs with hn | hp
  · exact ne_of_lt ((h a ha b hb c hc).2.mpr hn)
  · exact ne_of_gt ((h a ha b hb c hc).1.mpr hp)

/-- On any realized restriction, ordinary convex independence rules out all
strict interior circuits in the sign table. -/
theorem abstract_of_real_convex {s : Finset Vertex} {p : Plane} (h : RealizesOn s p)
    (hc : ConvexPosition (s.image p)) : AbstractlyConvex s := by
  intro v hv a ha b hb c hcm hi
  have product (x y z : Vertex) (hx : x ∈ s) (hy : y ∈ s) (hz : z ∈ s) :
      0 < orient (p a) (p b) (p c) * orient (p x) (p y) (p z) ↔
        0 < chi ⟨a,b,c⟩ * chi ⟨x,y,z⟩ := by
    simp only [mul_pos_iff,(h a ha b hb c hcm).1,(h a ha b hb c hcm).2,
      (h x hx y hy z hz).1,(h x hx y hy z hz).2]
  obtain ⟨ab,bc,ca⟩ := hi
  have hab := (product a b v ha hb hv).mpr ab
  have hbc := (product b c v hb hcm hv).mpr bc
  have hca := (product c a v hcm ha hv).mpr ca
  have mem := LowerBound.mem_convexHull_of_orient _ _ _ _ _
    (mul_self_pos.mpr (left_ne_zero_of_mul hab.ne')) hab hbc hca
  apply hc.not_mem_convexHull_triple (Finset.mem_image_of_mem p ha) (Finset.mem_image_of_mem p hb)
    (Finset.mem_image_of_mem p hcm) (Finset.mem_image_of_mem p hv) _ _ _ mem
  · intro e; simp [e,orient,mul_comm] at hab
  · intro e; simp [e,orient,mul_comm] at hab
  · intro e; simp [e,orient,mul_comm] at hbc

private def QuadTest (a b c d : Vertex) : Prop :=
  (a < b ∧ b < c ∧ c < d) →
  (¬(InteriorWitness.mk a b c d).Strict ∧ ¬(InteriorWitness.mk b a c d).Strict ∧
    ¬(InteriorWitness.mk c a b d).Strict ∧ ¬(InteriorWitness.mk d a b c).Strict) →
  QuadConvexSigns (decide (0 < chi ⟨a,b,c⟩)) (decide (0 < chi ⟨a,b,d⟩))
    (decide (0 < chi ⟨a,c,d⟩)) (decide (0 < chi ⟨b,c,d⟩))
private instance (a b c d : Vertex) : Decidable (QuadTest a b c d) := by unfold QuadTest; infer_instance

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
private theorem convex_signs : ∀ a b c d : Vertex, QuadTest a b c d := by decide +kernel

/-- Conversely, abstract and ordinary convexity agree on a realized set of
four or more distinct labels. -/
theorem real_convex_iff {s : Finset Vertex} {p : Plane} (h : RealizesOn s p)
    (inj : Set.InjOn p s) (hs : 4 ≤ s.card) : ConvexPosition (s.image p) ↔ AbstractlyConvex s := by
  refine ⟨abstract_of_real_convex h,?_⟩
  intro hc
  apply Suk.convexPosition_of_four_subsets (by rwa [Finset.card_image_of_injOn inj])
  intro t ht ht4
  obtain ⟨u,hus,hu⟩ := Finset.subset_image_iff.mp ht
  have uc : u.card = 4 := by rwa [← hu,Finset.card_image_of_injOn (inj.mono (by simpa using hus))] at ht4
  let e := u.orderEmbOfFin uc
  have hem (i : Fin 4) : e i ∈ s := hus (Finset.orderEmbOfFin_mem u uc i)
  have label (i j k : Fin 4) (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) :=
    orient_ne h (hem i) (hem j) (hem k) (e.injective.ne hij) (e.injective.ne hik) (e.injective.ne hjk)
  have repr : t = {p (e 0),p (e 1),p (e 2),p (e 3)} := by
    rw [← hu,← Finset.image_orderEmbOfFin_univ u uc,Finset.image_image]
    have hf : (Finset.univ : Finset (Fin 4)) = {0,1,2,3} := by decide
    rw [hf]; simp [e]
  rw [repr,convexPosition_four_iff_signs _ _ _ _ (label 0 1 2 (by decide) (by decide) (by decide))
    (label 0 1 3 (by decide) (by decide) (by decide)) (label 0 2 3 (by decide) (by decide) (by decide))
    (label 1 2 3 (by decide) (by decide) (by decide))]
  have positive (i j k : Fin 4) := propext (h _ (hem i) _ (hem j) _ (hem k)).1
  simp only [positive]
  exact convex_signs _ _ _ _ ⟨e.strictMono (by decide : (0 : Fin 4) < 1)
    , e.strictMono (by decide : (1 : Fin 4) < 2), e.strictMono (by decide : (2 : Fin 4) < 3)⟩
    ⟨hc _ (hem 0) _ (hem 1) _ (hem 2) _ (hem 3),
     hc _ (hem 1) _ (hem 0) _ (hem 2) _ (hem 3),
     hc _ (hem 2) _ (hem 0) _ (hem 1) _ (hem 3),
     hc _ (hem 3) _ (hem 0) _ (hem 1) _ (hem 2)⟩

def deletionLabels (v : Vertex) : Finset Vertex := Finset.univ.erase v

def realDeletionPoint (v a : Vertex) : Point := integerToReal (deletionPoint v a)

noncomputable def deletionConfiguration (v : Vertex) : Finset Point :=
  (deletionLabels v).image (realDeletionPoint v)

private theorem injective_at : ∀ v a b : Vertex, a ≠ v → b ≠ v →
    deletionPoint v a 0 = deletionPoint v b 0 → deletionPoint v a 1 = deletionPoint v b 1 → a = b := by
  decide +kernel

private theorem deletion_inj (v : Vertex) : Set.InjOn (realDeletionPoint v) (deletionLabels v) := by
  intro a ha b hb he
  have h := integerToReal_injective he
  exact injective_at v a b (Finset.mem_erase.mp ha).1 (Finset.mem_erase.mp hb).1 (congrFun h 0) (congrFun h 1)

private theorem realizes_subset (v : Vertex) (s : Finset Vertex) (hs : s ⊆ deletionLabels v) :
    RealizesOn s (realDeletionPoint v) := by
  intro a ha b hb c hc
  exact deletion_realizes v a (Finset.mem_erase.mp (hs ha)).1 b (Finset.mem_erase.mp (hs hb)).1
    c (Finset.mem_erase.mp (hs hc)).1

private def hex (v : Vertex) : Finset Vertex :=
  if v.val < 6 then {6,7,8,9,10,11} else {0,1,2,3,4,5}

set_option maxRecDepth 10000 in
private theorem hex_data : ∀ v : Vertex,
    hex v ⊆ deletionLabels v ∧ (hex v).card = 6 ∧ AbstractlyConvex (hex v) := by decide +kernel

/-- Every deletion gives eleven real points in general position whose largest
ordinary convex polygon has exactly six vertices. -/
theorem deletion_geometry (v : Vertex) :
    (deletionConfiguration v).card = 11 ∧ GeneralPosition (deletionConfiguration v) ∧
    IsGreatest {n : ℕ | HasConvexNGon n (deletionConfiguration v)} 6 := by
  classical
  let p := realDeletionPoint v
  have inj := deletion_inj v
  have real := realizes_subset v _ (Finset.Subset.refl _)
  have hsub {s : Finset Vertex} (hs : s ⊆ deletionLabels v) : Set.InjOn p s := inj.mono (by simpa using hs)
  refine ⟨?_,?_,?_,?_⟩
  · change ((deletionLabels v).image p).card = 11
    rw [Finset.card_image_of_injOn inj]
    simp [deletionLabels]
  · apply (generalPosition_iff_orient_ne_zero _).mpr
    intro x hx y hy z hz hxy hxz hyz
    obtain ⟨a,ha,rfl⟩ := Finset.mem_image.mp hx
    obtain ⟨b,hb,rfl⟩ := Finset.mem_image.mp hy
    obtain ⟨c,hc,rfl⟩ := Finset.mem_image.mp hz
    exact orient_ne real ha hb hc (fun q => hxy (congrArg p q)) (fun q => hxz (congrArg p q))
      (fun q => hyz (congrArg p q))
  · obtain ⟨hs,hc,hx⟩ := hex_data v
    refine ⟨(hex v).image p,Finset.image_subset_image hs,?_,?_⟩
    · rw [Finset.card_image_of_injOn (hsub hs),hc]
    · exact (real_convex_iff (realizes_subset v _ hs) (hsub hs) (by omega)).2 hx
  · rintro n ⟨t,ht,rfl,hc⟩
    obtain ⟨s,hs,rfl⟩ := Finset.subset_image_iff.mp ht
    rw [Finset.card_image_of_injOn (hsub hs)]
    exact convex_card_le_six s (abstract_of_real_convex (realizes_subset v s hs) hc)

end ErdosSzekeres.Minimal12
