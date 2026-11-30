import PlanarDirect
import OctagonAnchor

/-! Examples which show that some hypotheses cannot be dropped, all from the two explicit integer point sets. -/

namespace PlanarSharpness

open ErdosSzekeres PlanarCupExtension

/-- The bound ten of `OmissionSearch.card_le_ten` is attained (so its hypotheses are satisfiable). -/
theorem covering_attained : ∃ (W C : Finset Point) (T : Finset Point → Prop), OmissionSearch.Covering W C T ∧ W.card = 10 := by
  classical
  have gp := PlanarTenWitness.general_position
  have size := PlanarTenWitness.size
  have none : ¬ HasConvexNGon (PlanarTenWitness.W.card-2) PlanarTenWitness.W := by
    rw [size]; exact PlanarTenWitness.avoids_octagon
  have minimal : ∀ v ∈ PlanarTenWitness.W, HasConvexNGon (PlanarTenWitness.W.card-3) (PlanarTenWitness.W.erase v) := by
    intro v hv
    rw [size]; exact PlanarTenWitness.each_erasure hv
  have noOne : ¬ HasConvexNGon (PlanarTenWitness.W.card-1) PlanarTenWitness.W := by
    rintro ⟨Q,qW,qSize,cvx⟩
    obtain ⟨A,aq,card⟩ := Finset.exists_subset_card_eq (show PlanarTenWitness.W.card-2 ≤ Q.card by omega)
    exact none ⟨A,aq.trans qW,card,cvx.mono aq⟩
  obtain ⟨C,sub,six,core⟩ := PlanarUnconditional.six_point_core gp (by omega) noOne
  exact ⟨_,C,_,PlanarDirect.covering_of_obstruction gp (by omega) none minimal sub six core,size⟩

/-- `transversal` fails for n = 8 and ten points: no single point meets all convex heptagons. -/
theorem transversal_fails_for_eight : ∃ W : Finset Point, GeneralPosition W ∧ W.card = 8+2 ∧ ¬ HasConvexNGon 8 W ∧
    ¬ ∃ D ⊆ W, D.card = W.card-8-1 ∧ ¬ HasConvexNGon (8-1) (W \ D) := by
  classical
  refine ⟨PlanarTenWitness.W,PlanarTenWitness.general_position,PlanarTenWitness.size,PlanarTenWitness.avoids_octagon,?_⟩
  rintro ⟨D,sub,one,none⟩
  rw [PlanarTenWitness.size] at one
  obtain ⟨v,rfl⟩ := Finset.card_eq_one.mp one
  apply none
  rw [Finset.sdiff_singleton_eq_erase]
  exact PlanarTenWitness.each_erasure (sub (Finset.mem_singleton_self v))

/-- A four-chain of the seventeen-point example in the sense of `OctagonAnchor` is a four-cap. -/
theorem four_cap_of_chain {D : Finset Point} (within : D ⊆ OctagonAnchor.W) (chain : OctagonAnchor.HasChain false 4 D) :
    HasFourCap D := by
  classical
  obtain ⟨Q,sub,card,turns⟩ := chain
  obtain ⟨s,_,eq⟩ := Finset.subset_image_iff.mp (sub.trans within)
  have size : s.card = 4 := by
    rwa [← eq,Finset.card_image_of_injective _ OctagonAnchor.injective] at card
  let e := s.orderEmbOfFin size
  have mem (i : Fin 4) : OctagonAnchor.point (e i) ∈ Q := by
    rw [← eq]
    exact Finset.mem_image_of_mem _ (Finset.orderEmbOfFin_mem s size i)
  have lt {i j : Fin 4} (h : i < j) : OctagonAnchor.point (e i) 0 < OctagonAnchor.point (e j) 0 :=
    (OctagonAnchor.x_lt _ _).2 (e.strictMono h)
  have turn {i j k : Fin 4} (ij : i < j) (jk : j < k) :
      orient (OctagonAnchor.point (e i)) (OctagonAnchor.point (e j)) (OctagonAnchor.point (e k)) < 0 := by
    simpa using turns _ (mem i) _ (mem j) _ (mem k) (lt ij) (lt jk)
  exact ⟨_,sub (mem 0),_,sub (mem 1),_,sub (mem 2),_,sub (mem 3),lt (by decide),lt (by decide),lt (by decide),
    turn (by decide) (by decide),turn (by decide) (by decide),turn (by decide) (by decide),turn (by decide) (by decide)⟩

/-- `cup_extension` fails for n = 8: here a cup with n+2 points outside it has no extension by at most one point. -/
theorem cup_extension_fails_for_eight : ∃ W K : Finset Point, GeneralPosition W ∧ ¬ HasConvexNGon 8 W ∧ K ⊆ W ∧ Cup K ∧
    (W \ K).card ≤ 8+2 ∧ ¬ ∃ D, K ⊆ D ∧ (D \ K).card ≤ 1 ∧ WeakDelta 8 W D := by
  classical
  refine ⟨OctagonAnchor.W,OctagonAnchor.anchor.image OctagonAnchor.point,OctagonAnchor.general_position,
    OctagonAnchor.avoids.1,Finset.image_subset_image (Finset.subset_univ _),?_,?_,?_⟩
  · intro a ha b hb c hc ab bc
    simpa using OctagonAnchor.anchor_cup.2 a ha b hb c hc ab bc
  · rw [OctagonAnchor.difference_image,Finset.card_image_of_injective _ OctagonAnchor.injective]
    decide
  · rintro ⟨D,sub,one,within,free,gon⟩
    exact OctagonAnchor.no_single_repair within sub one ⟨within,fun h => free (four_cap_of_chain within h),gon⟩

end PlanarSharpness

assert_no_sorry PlanarSharpness.covering_attained
assert_no_sorry PlanarSharpness.cup_extension_fails_for_eight
#print axioms PlanarSharpness.covering_attained
#print axioms PlanarSharpness.transversal_fails_for_eight
#print axioms PlanarSharpness.four_cap_of_chain
#print axioms PlanarSharpness.cup_extension_fails_for_eight
