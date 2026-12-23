import L13.Ferrers
import Res117.ExtraRows
import ErdosSzekeres.Omission.PopulationBounds
import Mathlib.Combinatorics.Enumerative.DoubleCounting

/-! The short residual bound from nine Ferrers sections and Baek's four-cap theorem. -/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks
  ErdosSzekeres.Omission.Subsets ErdosSzekeres.Omission.SlopePartition
open ES301Rows

namespace L13.ShortResidual

noncomputable section

open Ferrers

private abbrev height {n : Nat} (c : Configuration n) := ResidualStates.column n c.cup
private abbrev label {n : Nat} (c : Configuration n) := ResidualRanks.labels n c.cup

private theorem edge {n : Nat} {c : Configuration n} (nc : ¬ c.HasCap 6)
    (no : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) {u v : Nat} (uv : u < v) (vn : v < n) :
    let z := label c u v
    1 ≤ z.1 ∧ z.1 ≤ 4 ∧ 1 ≤ z.2 ∧
    z.2 ≤ height c v (z.1-1) ∧ height c u (z.1-1) < z.2 := by
  let z := label c u v
  have caps := fun h ↦ nc (ListGeometry.hasCap_of_list c h)
  have bd := ResidualRanks.label_bounds n c.cup caps (c.residual_avoids_cup no) u v uv vn
  have adm := StateInterface.incoming_admissible n c.cup (label c)
    (ResidualRanks.labels_increasing n c.cup caps) u v uv vn
  have hc : z.1-1+1 = z.1 := by dsimp [z, label]; omega
  have inside (w) : StateInterface.Incoming (label c) w z ↔ z.2 ≤ height c w (z.1-1) := by
    simpa only [hc, Prod.mk.eta] using
      ResidualStates.incoming_iff_column n c.cup w (z.1-1) z.2 bd.2.2.1
  exact ⟨bd.1, bd.2.1, bd.2.2.1, (inside v).mp adm.1,
    Nat.lt_of_not_ge (fun h ↦ adm.2 ((inside u).mpr h))⟩

noncomputable def low {n : Nat} (c : Configuration n) : Finset (Fin n) := by
  classical exact Finset.univ.filter fun v ↦ height c v 0 ≤ 5

noncomputable def steps {n : Nat} (c : Configuration n) (v : Fin n) : Finset Nat :=
  Finset.univ.image fun j : Fin 4 ↦ rightPos 5 (height c v) j

noncomputable def fibre {n : Nat} (c : Configuration n) (t : Nat) : Finset (Fin n) := by
  classical exact (low c).filter fun v ↦ t ∈ steps c v

private theorem fibre_info {n t x : Nat} {c : Configuration n} (hx : x ∈ natSet (fibre c t)) :
    x < n ∧ height c x 0 ≤ 5 ∧ ∃ j : Fin 4, t = rightPos 5 (height c x) j := by
  classical
  have xn := Finset.mem_range.mp (natSet_bounded _ hx)
  have hv := (natSet_member _ ⟨x,xn⟩).mp hx
  obtain ⟨lo, mem⟩ := Finset.mem_filter.mp hv
  obtain ⟨j, _, eq⟩ := Finset.mem_image.mp mem
  exact ⟨xn, (Finset.mem_filter.mp lo).2, j, eq.symm⟩

private abbrev compressed {n : Nat} (c : Configuration n) (t u v : Nat) :=
  capLabel 5 t (label c u v).1 (label c u v).2

private theorem edge_bounds {n t u v : Nat} {c : Configuration n} (nc : ¬ c.HasCap 6)
    (no : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) (uv : u < v)
    (hu : u ∈ natSet (fibre c t)) (hv : v ∈ natSet (fibre c t)) :
    1 ≤ compressed c t u v ∧ compressed c t u v < 4 := by
  obtain ⟨_, hu0, i, hi⟩ := fibre_info hu
  obtain ⟨vn, hv0, j, hj⟩ := fibre_info hv
  obtain ⟨ha, hA, _, inc, out⟩ := edge nc no uv vn
  have au := ResidualStates.column_antitone n c.cup u
  have av := ResidualStates.column_antitone n c.cup v
  exact ⟨Ferrers.lower au ((au (Nat.zero_le i.val)).trans hu0) hi ha out,
    Ferrers.upper av ((av (Nat.zero_le j.val)).trans hv0) hj j.isLt hA inc⟩

private theorem cap_growth {n t u v w : Nat} {c : Configuration n} (nc : ¬ c.HasCap 6)
    (no : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) (uv : u < v) (vw : v < w)
    (hv : v ∈ natSet (fibre c t)) (hw : w ∈ natSet (fibre c t)) (cap : c.cup u v w = false) :
    compressed c t u v < compressed c t v w := by
  obtain ⟨vn, hv0, j, hj⟩ := fibre_info hv
  have wn := Finset.mem_range.mp (natSet_bounded _ hw)
  have av := ResidualStates.column_antitone n c.cup v
  have growth := (ResidualRanks.labels_increasing n c.cup
    (fun h ↦ nc (ListGeometry.hasCap_of_list c h)) u v w uv vw wn).1 cap
  exact Ferrers.growth av ((av (Nat.zero_le j.val)).trans hv0) hj
    (edge nc no uv vn).2.2.2.1 (edge nc no vw wn).2.2.2.2 growth

theorem fibre_capacity {n C : Nat} (hC : N857Bound C) (c : Configuration n) (nc : ¬ c.HasCap 6)
    (no : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) (t : Nat) :
    (fibre c t).card ≤ C := by
  apply hC _ (restrict c (fibre c t)) _ _ (restrict_no_octagon c _ no)
  · apply restrict_no_cap
    rintro ⟨xs, ⟨cap, len⟩, inside⟩
    obtain ⟨a,b,d,e,f,rfl⟩ := five_list len
    have chain := (false_cup_iff_cap c.cup _).mpr cap
    simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at chain
    obtain ⟨hab,c1,hbd,c2,hde,c3,hef⟩ := chain
    have aS := inside a (by simp)
    have bS := inside b (by simp)
    have dS := inside d (by simp)
    have eS := inside e (by simp)
    have fS := inside f (by simp)
    have h1 := (edge_bounds nc no hab aS bS).1
    have h2 := cap_growth nc no hab hbd bS dS c1
    have h3 := cap_growth nc no hbd hde dS eS c2
    have h4 := cap_growth nc no hde hef eS fS c3
    have h5 := (edge_bounds nc no hef eS fS).2
    omega
  · apply restrict_no_cup
    rintro ⟨xs, ⟨cup, len⟩, inside⟩
    obtain ⟨a,b,d,e,f,g,h,rfl⟩ := seven_list len
    simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at cup
    obtain ⟨ab,c1,bd,c2,de,c3,ef,c4,fg,c5,gh⟩ := cup
    have last := fibre_info (inside h (by simp))
    have path : EndingPath c.cup true g h 7 :=
      .step (.step (.step (.step (.step (.pair ab) bd c1) de c2) ef c3) fg c4) gh c5
    have big := six_le_res_col0_of_cup (fun q ↦ nc (ListGeometry.hasCap_of_list c q)) gh last.1 path
    exact (Nat.not_succ_le_self 5) (big.trans last.2.1)

private theorem steps_four {n : Nat} {c : Configuration n} {v : Fin n} (hv : v ∈ low c) :
    (steps c v).card = 4 ∧ steps c v ⊆ Finset.range 9 := by
  classical
  have small : height c v 0 ≤ 5 := (Finset.mem_filter.mp hv).2
  have anti := ResidualStates.column_antitone n c.cup v
  have mono : StrictMono (fun j : Fin 4 ↦ rightPos 5 (height c v) j) := by
    intro i j ij
    have a : height c v j.val ≤ height c v i.val := anti (Nat.le_of_lt ij)
    have b : height c v i.val ≤ 5 := (anti (Nat.zero_le i.val)).trans small
    change i.val < j.val at ij
    change i.val + 5 - height c v i.val < j.val + 5 - height c v j.val
    omega
  constructor
  · simp [steps, Finset.card_image_of_injective _ mono.injective]
  · intro t ht
    obtain ⟨j,_,rfl⟩ := Finset.mem_image.mp ht
    apply Finset.mem_range.mpr
    have := j.isLt
    dsimp [rightPos]
    omega

theorem four_mul_low {n C : Nat} (hC : N857Bound C) (c : Configuration n) (nc : ¬ c.HasCap 6)
    (no : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) : 4 * (low c).card ≤ 9 * C := by
  classical
  have h := Finset.card_nsmul_le_card_nsmul (R := Nat) (s := low c) (t := Finset.range 9)
    (m := 4) (n := C) (fun v t ↦ t ∈ steps c v) (fun v hv ↦ ?_) (fun t _ ↦ fibre_capacity hC c nc no t)
  · simpa [nsmul_eq_mul, Nat.mul_comm] using h
  · have props := steps_four hv
    have sets : (Finset.range 9).bipartiteAbove (fun (w : Fin n) t ↦ t ∈ steps c w) v = steps c v := by
      ext t
      rw [Finset.mem_bipartiteAbove]
      exact ⟨And.right, fun a ↦ ⟨props.2 a, a⟩⟩
    simp [sets, props.1]

/-- The complement consists of owners whose first column has height six. -/
theorem high_capacity {n : Nat} (c : Configuration n) (nc : ¬ c.HasCap 6)
    (no : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    (nj : NoJunctionOn c.cup (Finset.range n)) : (low c)ᶜ.card ≤ 22 := by
  classical
  let S := (low c)ᶜ
  change S.card ≤ 22
  rw [← show (natSet S).card = S.card from Finset.card_image_of_injective S Fin.val_injective]
  apply BaekGeometry.geometric_capacity22 c (natSet S) (natSet_bounded S) _ no
  rintro ⟨xs, ⟨cap, len⟩, inside⟩
  have chain := (false_cup_iff_cap c.cup xs).mpr cap
  obtain ⟨a,b,d,e,rfl⟩ := Res117.four_list len
  simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at chain
  obtain ⟨ab,c1,bd,c2,de⟩ := chain
  have an := Finset.mem_range.mp (natSet_bounded _ (inside a (by simp)))
  have bn := Finset.mem_range.mp (natSet_bounded _ (inside b (by simp)))
  have en := Finset.mem_range.mp (natSet_bounded _ (inside e (by simp)))
  have hs := (natSet_member S ⟨a,an⟩).mp (inside a (by simp))
  have high : 6 ≤ height c a 0 := by simpa [S, low] using hs
  obtain ⟨u,ua,short,p7⟩ := Res117.f0_eq_six_witness c nc no nj an high
  cases turn : c.cup u a b
  · have path : ResidualRanks.StartingPath n c.cup false u a 5 :=
      .step (.step (.step (.pair de en) bd c2) ab c1) ua turn
    have := ResidualRanks.rank_ge path
    omega
  · exact c.residual_avoids_cup no a b bn (.step p7 ab turn)

/-- A residual population bound for any available value of the N857 population bound. -/
theorem residual_of_n857 {C : Nat} (hC : N857Bound C) :
    Partition.ResidualBound (9*C/4 + 22) := by
  intro n c nc no nj
  have d := four_mul_low hC c nc no
  have rr := high_capacity c nc no nj
  have partition := Finset.card_add_card_compl (low c)
  simp only [Fintype.card_fin] at partition
  omega

theorem residual_116 (h : N857Bound 42) : Partition.ResidualBound 116 := residual_of_n857 h

theorem residual_114 (h : N857Bound 41) : Partition.ResidualBound 114 := residual_of_n857 h

theorem forces_300 (hb : Partition.BalancedBound 182) (h : N857Bound 42) :
    ForcesConvexNGon 300 8 :=
  Partition.forces_of_population_bounds (by decide) hb (residual_116 h)

end
end L13.ShortResidual
