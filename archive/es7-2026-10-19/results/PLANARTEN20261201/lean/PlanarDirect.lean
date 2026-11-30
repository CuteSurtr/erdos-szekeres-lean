import PlanarUnconditional

/-! The bound ten once more, without the triple formulas: a minimal two-deletion obstruction gives a covering
family of omissions directly, and `OmissionSearch.card_le_ten` bounds it. -/

namespace PlanarDirect

open ErdosSzekeres PolygonTransversals TenPointReduction TwoDeletions OmissionSearch

theorem covering_of_obstruction {W C : Finset Point} (gp : GeneralPosition W) (large : 7 ≤ W.card)
    (none : ¬ HasConvexNGon (W.card-2) W) (minimal : ∀ v ∈ W, HasConvexNGon (W.card-3) (W.erase v))
    (sub : C ⊆ W) (six : C.card = 6) (core : ¬ HasConvexNGon 5 C) : Covering W C (omission ConvexPosition W) := by
  classical
  refine ⟨sub,six,fun t h => h.2.1,fun t h => h.1,
    fun t h => two_core_vertices (P := ConvexPosition) (fun i c => c.mono i) sub six core h,
    omission_at_every_vertex (P := ConvexPosition) (by omega) minimal,?_⟩
  intro a ha b hb ab u hu ua ub
  have hit {q : Finset Point} (qw : q ⊆ W) (bad : ¬ ConvexPosition q) (t : Finset Point)
      (om : omission ConvexPosition W t) : ∃ z ∈ t, z ∈ q := by
    by_contra! away
    exact bad (om.2.2.mono fun z hz => Finset.mem_sdiff.mpr ⟨qw hz,fun h => away z h hz⟩)
  have pair : ({a,b} : Finset Point) ⊆ W := by simp [Finset.insert_subset_iff,ha,hb]
  have size : (W \ {a,b}).card = W.card-2 := by rw [Finset.card_sdiff_of_subset pair,Finset.card_pair ab]
  have bad : ¬ ConvexPosition (W \ {a,b}) := fun c => none ⟨_,Finset.sdiff_subset,size,c⟩
  obtain ⟨q,qs,four,qbad⟩ := TenPointPlane.plane_has_bad_four W _ Finset.sdiff_subset (by omega) bad
  have out {z : Point} (hz : z ∈ ({a,b} : Finset Point)) : z ∉ q := fun h => (Finset.mem_sdiff.mp (qs h)).2 hz
  have aq := out (Finset.mem_insert_self a _)
  have bq := out (Finset.mem_insert_of_mem (Finset.mem_singleton_self b))
  have qw : q ⊆ W := qs.trans Finset.sdiff_subset
  by_cases uq : u ∈ q
  · exact ⟨q,four,uq,aq,bq,hit qw qbad⟩
  have fw : insert u q ⊆ W := Finset.insert_subset hu qw
  obtain ⟨r,rs,rfour,ne,rbad⟩ := TenPointPlane.plane_five_companion gp _ fw
    (by rw [Finset.card_insert_of_notMem uq,four]) q (Finset.subset_insert _ _) four qbad
  refine ⟨r,rfour,?_,?_,?_,hit (rs.trans fw) rbad⟩
  · by_contra ur
    apply ne
    apply Finset.eq_of_subset_of_card_le _ (by omega)
    intro z hz
    exact (Finset.mem_insert.mp (rs hz)).resolve_left (fun e => ur (e ▸ hz))
  · exact fun h => (Finset.mem_insert.mp (rs h)).elim (fun e => ua e.symm) aq
  · exact fun h => (Finset.mem_insert.mp (rs h)).elim (fun e => ub e.symm) bq

/-- The same statement as `PlanarUnconditional.minimal_bound`. -/
theorem minimal_bound : MinimalBound 10 := by
  intro W gp none minimal
  by_contra! big
  have noOne : ¬ HasConvexNGon (W.card-1) W := by
    rintro ⟨Q,qW,qSize,cvx⟩
    obtain ⟨A,aq,size⟩ := Finset.exists_subset_card_eq (show W.card-2 ≤ Q.card by omega)
    exact none ⟨A,aq.trans qW,size,cvx.mono aq⟩
  obtain ⟨C,sub,six,core⟩ := PlanarUnconditional.six_point_core gp (by omega) noOne
  classical
  have bound := card_le_ten (covering_of_obstruction gp (by omega) none minimal sub six core)
  omega

end PlanarDirect

assert_no_sorry PlanarDirect.minimal_bound
#print axioms PlanarDirect.covering_of_obstruction
#print axioms PlanarDirect.minimal_bound
