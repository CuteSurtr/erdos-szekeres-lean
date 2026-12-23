import Typed.Kinds
import ES8H3.LockDisjoint

/-!
# Edges at a lock owner (Lemmas T1, T2 and S2)

`lock_no_endCap` (T1): no 6-cap ends in a lock point. `not_B_of_mirror_lock`: so no lock point of the mirror image starts one.
`lock_intervals` (T2): an open interval `(s, q(s))` and one of the mirror image have no common point, for all owners.
`owner_edge` (S2): if `u` is a lock owner and `u v` starts a 7-cup, then `v` starts a 6-cap and is no special point of the mirror image.
-/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks ErdosSzekeres.Omission.Subsets
  ErdosSzekeres.Omission.ThreeChain ES301Rows ES8H3

namespace TwoCase.Typed

variable {n : ℕ} (c : Configuration n) (nc : ¬ c.HasCap 7) (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))

/-- **T1.** -/
theorem lock_no_endCap {q : Fin n} (hq : q ∈ lockSet c nc oct) (p1 p2 p3 p4 p5 : ℕ) :
    ¬ (colorConfig c.cup false).Cup [p1, p2, p3, p4, p5, q.val] := by
  classical
  obtain ⟨s, hs, rfl⟩ := Finset.mem_image.mp hq
  intro h
  have hS := (Finset.mem_inter.mp (Finset.mem_filter.mp hs).1).1
  obtain ⟨_, _, _, r3, r4, r5, r6, cap, hr⟩ := lockOf_spec c nc oct hs
  simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at h cap
  obtain ⟨h12, c1, h23, c2, h34, c3, h45, c4, h5q⟩ := h
  obtain ⟨sq, k1, qr3, _, r34, _, r45, _, r56⟩ := cap
  have hqn := (lockOf c nc oct s).isLt
  have last (e : c.cup p5 (lockOf c nc oct s).val r3 = false) : False := by
    refine nc (ListGeometry.hasCap_of_list c ⟨[p1, p2, p3, p4, p5, (lockOf c nc oct s).val, r3],
      ⟨(false_cup_iff_cap _ _).mp ?_, rfl⟩, ?_⟩)
    · simpa only [Config.Cup.cons3, Config.Cup.pair, colorConfig] using
        ⟨h12, c1, h23, c2, h34, c3, h45, c4, h5q, e, qr3⟩
    · intro w hw; simp at hw; apply Finset.mem_range.mpr; omega
  rcases lt_trichotomy p5 s.val with lt | eq | gt
  · have e : c.cup p4 p5 s.val = false := by
      cases e : c.cup p4 p5 s.val with
      | false => rfl
      | true => have := (four c h45 lt sq hqn true e (lock_fact_F1 c nc oct hs lt)).1; rw [c4] at this; simp at this
    refine not_srcCup7_of_endCap6 c nc oct s.isLt (a := p1) (b := p2) (d := p3) (e := p4) (u := p5) ?_ hS
    simpa only [Config.Cup.cons3, Config.Cup.pair, colorConfig] using ⟨h12, c1, h23, c2, h34, c3, h45, e, lt⟩
  · exact last (by rw [eq]; exact k1)
  · exact last (lock_fact_F4 c nc oct hs gt h5q qr3 (by omega))

variable (nc' : ¬ (horizReflect c).HasCap 7) (oct' : ¬ HasConvexNGon 8 (Finset.univ.image (horizReflect c).point))

theorem not_B_of_mirror_lock {v : Fin n} (hv : v.rev ∈ lockSet (horizReflect c) nc' oct') : v ∉ srcCap6 c := by
  intro h
  rw [← horizReflect_horizReflect c, mem_srcCap6_horizReflect_iff] at h
  obtain ⟨a1, a2, a3, a4, a5, h⟩ := h
  exact lock_no_endCap _ nc' oct' hv a1 a2 a3 a4 a5 h

include nc oct in
/-- **T2.** -/
theorem lock_intervals {s v k : Fin n} (hs : s ∈ lockOwners c) (hk : k ∈ lockOwners (horizReflect c)) (sv : s < v)
    (vq : v < lockOf c nc oct s) (kv : k < v.rev) (vl : v.rev < lockOf (horizReflect c) nc' oct' k) : False := by
  classical
  have lv : (lockOf (horizReflect c) nc' oct' k).rev < v := by have := Fin.rev_lt_rev.mpr vl; rwa [Fin.rev_rev] at this
  have h1 : s ≤ (lockOf (horizReflect c) nc' oct' k).rev := by
    by_contra h
    have a : s.rev < lockOf (horizReflect c) nc' oct' k := by
      have := Fin.rev_lt_rev.mpr (lt_of_not_ge h); rwa [Fin.rev_rev] at this
    have b := lock_interval_subset_B _ nc' oct' hk (le_of_lt (kv.trans (Fin.rev_lt_rev.mpr sv))) a
    refine Finset.disjoint_left.mp (seam_S_disjoint_B' c nc oct) (Finset.mem_inter.mp (Finset.mem_filter.mp hs).1).1 ?_
    simpa only [Fin.rev_rev] using Finset.mem_image_of_mem Fin.rev b
  refine not_B_of_mirror_lock c nc' oct' ?_ (lock_interval_subset_B c nc oct hs h1 (lv.trans vq))
  rw [Fin.rev_rev]; exact Finset.mem_image_of_mem _ hk

include nc oct in
/-- **S2.** -/
theorem owner_edge {u v : Fin n} (uv : u < v) (hu : u ∈ lockOwners c) (h : 7 ≤ ResidualRanks.rank n c.cup true u.val v.val) :
    v ∈ srcCap6 c ∧ v.rev ∉ lockOwners (horizReflect c) ∧ v.rev ∉ penultUnion (horizReflect c) nc' oct' ∧
      v.rev ∉ lockSet (horizReflect c) nc' oct' := by
  classical
  have p := ResidualRanks.truncate (ResidualRanks.rank_attained n c.cup true u.val v.val uv v.isLt) 7 (by omega) h
  obtain ⟨xs, len, chain, inside⟩ := ResidualRanks.list_witness p
  obtain ⟨b, d, w, z, t, rfl⟩ := ES301Rows.five_list (show xs.length = 5 by simp at len; omega)
  have ht := (lockOf_spec c nc oct hu).1 _ _ _ _ _ _ chain (Finset.mem_range.mp (inside t (by simp)))
  have ord := chain.1
  simp only [List.isChain_cons_cons] at ord
  have vq : v < lockOf c nc oct u := by rw [Fin.lt_def, ← ht]; omega
  have hB := lock_interval_subset_B c nc oct hu uv.le vq
  refine ⟨hB, fun h' => ?_, fun h' => ?_, fun h' => not_B_of_mirror_lock c nc' oct' h' hB⟩
  · have hS := (Finset.mem_inter.mp (Finset.mem_filter.mp h').1).1
    refine Finset.disjoint_left.mp (seam_S'_disjoint_B c nc oct) ?_ hB
    simpa only [Fin.rev_rev] using Finset.mem_image_of_mem Fin.rev hS
  · obtain ⟨q, hq, hvq⟩ := Finset.mem_biUnion.mp h'
    have ⟨hk, e⟩ := latestOwner_mem _ nc' oct' hq
    simp only [penultSet, dif_pos hq, Finset.mem_filter, Finset.mem_univ, true_and] at hvq
    obtain ⟨a1, a2, a3, a4, cup⟩ := hvq
    have ord := cup.1
    simp only [List.isChain_cons_cons] at ord
    exact lock_intervals c nc oct nc' oct' hu hk uv vq (by rw [Fin.lt_def]; omega) (by rw [e, Fin.lt_def]; omega)

end TwoCase.Typed

#print axioms TwoCase.Typed.lock_no_endCap
#print axioms TwoCase.Typed.lock_intervals
#print axioms TwoCase.Typed.owner_edge
