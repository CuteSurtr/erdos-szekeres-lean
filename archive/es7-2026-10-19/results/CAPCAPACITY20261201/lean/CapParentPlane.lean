import CapMore
import CapParent
import CapCore

/-!
# Parent width seven and the common core in the plane
-/

namespace ErdosSzekeres.CapOrbit

open ErdosSzekeres

section

variable {Pt : Type} {G : HullGeo Pt}

/-- At most two orbits lie in every triangle of an antichain of eight orbits. -/
theorem antichain_eight_core (F : List Pt) (hm : ∀ x ∈ F, G.mem x ∧ G.Pos G.O x (G.R x))
    (hp : F.Pairwise (Incomp G)) (h8 : 8 ≤ F.length) (E : List Pt)
    (hmE : ∀ x ∈ E, G.mem x ∧ G.Pos G.O x (G.R x)) (ho : E.Pairwise (fun x y => ¬ Rot G.toGeo x y))
    (hin : ∀ x ∈ E, ∀ y ∈ F, G.In1 y x) : E.length ≤ 2 := by
  obtain ⟨a, b, K, ha, ⟨b0, hb0, hrb⟩, L, hn, hlen, hns, hL⟩ := antichain_reps F hm hp (by omega)
  have cmp : ∀ u ∈ L, ∀ v ∈ L, u ≠ v → (capSys K).prec u v ∨ (capSys K).prec v u := by
    intro u hu v hv hne
    rcases (capSys K).trich hne with k | k | k | k
    · exact (hns u hu v hv k).elim
    · exact (hns v hv u hu k).elim
    · exact Or.inl k
    · exact Or.inr k
  have one : ∀ k : Bool, (∀ u ∈ L, (capSys K).col u = k) → False := by
    intro k hk
    have := (capSys K).no_five hn hk cmp
    omega
  have inL : ∀ u ∈ L, ∀ x ∈ E, G.In1 u.1 x := by
    intro u hu x hx
    obtain ⟨y, hy, hr⟩ := hL u hu
    exact hr.symm.in1_l (hin x hx y hy)
  by_cases hT : ∃ u ∈ L, (capSys K).col u = true
  · by_cases hF : ∃ v ∈ L, (capSys K).col v = false
    · obtain ⟨u, hu, cu⟩ := hT
      obtain ⟨v, hv, cv⟩ := hF
      exact (common_core K (capCol_true cu) (capCol_false cv) E hmE ho (fun x hx =>
        ⟨hin x hx a ha, hrb.symm.in1_l (hin x hx b0 hb0), inL u hu x hx, inL v hv x hx⟩)).2
    · exact (one true (fun v hv => by
        cases h : (capSys K).col v
        · exact (hF ⟨v, hv, h⟩).elim
        · rfl)).elim
  · exact (one false (fun v hv => by
      cases h : (capSys K).col v
      · rfl
      · exact (hT ⟨v, hv, h⟩).elim)).elim

/-- **Equality patterns.** Eight external orbits of a pair in normal form: the numbers of maximal and nonmaximal orbits in
the two caps form one of eleven patterns, up to exchanging the caps. -/
theorem external_equality_levels {a b : Pt} (K : Config G a b) (L : List {x : Pt // Ext G a b x}) (hn : L.Nodup)
    (h8 : L.length = 8) :
    Sys.EqualityPattern ((capSys K).maxOf L true).length ((capSys K).nonmaxOf L true).length
      ((capSys K).maxOf L false).length ((capSys K).nonmaxOf L false).length ∨
    Sys.EqualityPattern ((capSys K).maxOf L false).length ((capSys K).nonmaxOf L false).length
      ((capSys K).maxOf L true).length ((capSys K).nonmaxOf L true).length :=
  (capSys K).equality_levels L hn h8

end

/-- **Parent width seven.** In a heptagon-free set in general position with a rotation of order three, the triangle of
one orbit contains at most seven pairwise incomparable noncentral orbits (`S` contains one point of each). -/
theorem parent_width_plane (T : TriRot) (P : Finset Point) (hgp : GeneralPosition P)
    (hR : ∀ p ∈ P, T.R p ∈ P) (h7 : ¬ HasConvexNGon 7 P) (S : Finset Point) (hS : S ⊆ P)
    (h0 : (0 : Point) ∉ S) (hinc : ∀ x ∈ S, ∀ y ∈ S, x ≠ y → y ∉ H1 T x) {y : Point} (hy : y ∈ P)
    (hin : ∀ x ∈ S, x ∈ H1 T y) : S.card ≤ 7 := by
  have hl := parent_width (G := hullGeo T P hgp hR h7) S.toList
    (fun x hx => by
      have hx' := Finset.mem_toList.mp hx
      exact ⟨hS hx', T.pos x (fun e => h0 (by rw [← e]; exact hx'))⟩)
    (by
      refine List.Pairwise.imp_of_mem (R := (· ≠ ·)) ?_ S.nodup_toList
      intro u v hu hv hne
      have hu' := Finset.mem_toList.mp hu
      have hv' := Finset.mem_toList.mp hv
      exact ⟨hinc u hu' v hv' hne, hinc v hv' u hu' (Ne.symm hne)⟩)
    (y := y) hy (fun x hx => hin x (Finset.mem_toList.mp hx))
  rwa [Finset.length_toList] at hl

/-- Points of a finite set without two points of one orbit, as a list with the same property. -/
theorem list_of_orbits (T : TriRot) (E : Finset Point) (hd : ∀ x ∈ E, ∀ y ∈ E, x ≠ y → y ∉ orb T x) :
    E.toList.Pairwise (fun x y => ¬ Rot (geo T) x y) := by
  refine List.Pairwise.imp_of_mem (R := (· ≠ ·)) ?_ E.nodup_toList
  intro x y hx hy hne hr
  apply hd x (Finset.mem_toList.mp hx) y (Finset.mem_toList.mp hy) hne
  rcases hr with h | h | h
  · rw [h]; simp [orb]
  · rw [h]; exact Or.inr (Or.inl rfl)
  · rw [h]; exact Or.inr (Or.inr rfl)

/-- **Common core of a mixed four-antichain.** `a, b` a pair in normal form, `c, d` in opposite caps: at most two orbits lie
in all four triangles (`E` contains one point of each). -/
theorem common_core_plane (T : TriRot) (P : Finset Point) (hgp : GeneralPosition P)
    (hR : ∀ p ∈ P, T.R p ∈ P) (h7 : ¬ HasConvexNGon 7 P) {a b c d : Point}
    (K : Config (hullGeo T P hgp hR h7) a b) (hc : c ∈ P) (hcC : Ccap (geo T) a b c) (hd : d ∈ P)
    (hdD : Dcap (geo T) a b d) (E : Finset Point) (hE : E ⊆ P) (h0 : (0 : Point) ∉ E)
    (horb : ∀ x ∈ E, ∀ y ∈ E, x ≠ y → y ∉ orb T x)
    (hin : ∀ x ∈ E, x ∈ H1 T a ∧ x ∈ H1 T b ∧ x ∈ H1 T c ∧ x ∈ H1 T d) : E.card ≤ 2 := by
  have h := common_core K ⟨hc, hcC⟩ ⟨hd, hdD⟩ E.toList
    (fun x hx => by
      have hx' := Finset.mem_toList.mp hx
      exact ⟨hE hx', T.pos x (fun e => h0 (by rw [← e]; exact hx'))⟩)
    (list_of_orbits T E horb) (fun x hx => hin x (Finset.mem_toList.mp hx))
  have h2 := h.2
  rwa [Finset.length_toList] at h2

/-- **Core of a widest antichain.** At most two orbits lie in every triangle of an antichain of eight orbits. -/
theorem antichain_eight_core_plane (T : TriRot) (P : Finset Point) (hgp : GeneralPosition P)
    (hR : ∀ p ∈ P, T.R p ∈ P) (h7 : ¬ HasConvexNGon 7 P) (S : Finset Point) (hS : S ⊆ P)
    (hS0 : (0 : Point) ∉ S) (hinc : ∀ x ∈ S, ∀ y ∈ S, x ≠ y → y ∉ H1 T x) (h8 : 8 ≤ S.card)
    (E : Finset Point) (hE : E ⊆ P) (h0 : (0 : Point) ∉ E) (horb : ∀ x ∈ E, ∀ y ∈ E, x ≠ y → y ∉ orb T x)
    (hin : ∀ x ∈ E, ∀ y ∈ S, x ∈ H1 T y) : E.card ≤ 2 := by
  have h := antichain_eight_core (G := hullGeo T P hgp hR h7) S.toList
    (fun x hx => by
      have hx' := Finset.mem_toList.mp hx
      exact ⟨hS hx', T.pos x (fun e => hS0 (by rw [← e]; exact hx'))⟩)
    (by
      refine List.Pairwise.imp_of_mem (R := (· ≠ ·)) ?_ S.nodup_toList
      intro u v hu hv hne
      have hu' := Finset.mem_toList.mp hu
      have hv' := Finset.mem_toList.mp hv
      exact ⟨hinc u hu' v hv' hne, hinc v hv' u hu' (Ne.symm hne)⟩)
    (by rw [Finset.length_toList]; exact h8) E.toList
    (fun x hx => by
      have hx' := Finset.mem_toList.mp hx
      exact ⟨hE hx', T.pos x (fun e => h0 (by rw [← e]; exact hx'))⟩)
    (list_of_orbits T E horb)
    (fun x hx y hy => hin x (Finset.mem_toList.mp hx) y (Finset.mem_toList.mp hy))
  rwa [Finset.length_toList] at h

/-- **Containment intervals.** If `y` lies between `x` and `z` in an antichain (`y` in the hull of `x` and `z`), every point of the
set in the triangles of `x` and of `z` lies in the triangle of `y`. -/
theorem below_interval_plane (T : TriRot) (P : Finset Point) (hgp : GeneralPosition P)
    (hR : ∀ p ∈ P, T.R p ∈ P) (h7 : ¬ HasConvexNGon 7 P) {x y z w : Point} (hx : x ∈ P) (hy : y ∈ P)
    (hz : z ∈ P) (hw : w ∈ P) (hxy : y ∉ H1 T x) (hyx : x ∉ H1 T y) (hxz : z ∉ H1 T x) (hzx : x ∉ H1 T z)
    (hyz : z ∉ H1 T y) (hzy : y ∉ H1 T z) (hb : y ∈ H2 T x z) (h1 : w ∈ H1 T x) (h2 : w ∈ H1 T z) :
    w ∈ H1 T y := by
  have nx : x ≠ 0 := fun e => hyx (by rw [e]; exact zero_mem_H1 y)
  have ny : y ≠ 0 := fun e => hxy (by rw [e]; exact zero_mem_H1 x)
  have nz : z ≠ 0 := fun e => hxz (by rw [e]; exact zero_mem_H1 x)
  exact below_interval (G := hullGeo T P hgp hR h7) (x := x) (y := y) (z := z) (w := w) hx hy hz hw
    (T.pos x nx) (T.pos y ny) (T.pos z nz) ⟨hxy, hyx⟩ ⟨hxz, hzx⟩ ⟨hyz, hzy⟩ hb h1 h2

#print axioms parent_width_plane
#print axioms common_core_plane
#print axioms external_equality_levels
#print axioms below_interval_plane
#print axioms antichain_eight_core_plane

end ErdosSzekeres.CapOrbit
