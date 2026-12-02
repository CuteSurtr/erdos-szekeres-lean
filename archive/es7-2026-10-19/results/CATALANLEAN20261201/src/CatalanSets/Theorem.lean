import CatalanSets.Main
import LeanLB.Statement

/-!
# The Catalan rule (RESULTS row D7)

For every `h ≥ 1` and `m = 2h + 1` there is an `m`-fold rotationally symmetric set of `m (Cat(h+1) - Cat(h)) + 1` points in general position with no `m + 1` points in convex position.
-/

namespace CatalanSets

open ErdosSzekeres ErdosSzekeres.LowerBound

section Total

variable {h : ℕ} {C : Finset Point} {p : ℕ → Point → Point}

open Classical in
/-- The blow-up with the centre. -/
noncomputable def whole (h : ℕ) (C : Finset Point) (p : ℕ → Point → Point) : Finset Point :=
  insert 0 ((Finset.range (2 * h + 1)).biUnion fun j => C.image (p j))

theorem mem_whole {x : Point} : x ∈ whole h C p ↔ x = 0 ∨ ∃ j < 2 * h + 1, ∃ c ∈ C, p j c = x := by
  classical
  unfold whole
  rw [Finset.mem_insert, Finset.mem_biUnion]
  constructor
  · rintro (h0 | ⟨j, hj, hx⟩)
    · exact Or.inl h0
    · obtain ⟨c, hc, rfl⟩ := Finset.mem_image.1 hx
      exact Or.inr ⟨j, Finset.mem_range.1 hj, c, hc, rfl⟩
  · rintro (h0 | ⟨j, hj, c, hc, rfl⟩)
    · exact Or.inl h0
    · exact Or.inr ⟨j, Finset.mem_range.2 hj, Finset.mem_image_of_mem _ hc⟩

variable (hh : 1 ≤ h) (hC : Good (sl h) h (h + 1) 1 C) (hB : Blow h C p)

/-- `P` has at most one point more than its cells. -/
theorem card_le_cells {P : Finset Point} (hPS : P ⊆ whole h C p) :
    P.card ≤ (if (0 : Point) ∈ P then 1 else 0) + ∑ j ∈ verts h C P p, (cell C P p j).card := by
  classical
  have hsub : P ⊆ (P.filter fun x => x = 0) ∪ (verts h C P p).biUnion fun j => (cell C P p j).image (p j) := by
    intro x hx
    rcases mem_whole.1 (hPS hx) with h0 | ⟨j, hj, c, hc, rfl⟩
    · exact Finset.mem_union_left _ (Finset.mem_filter.2 ⟨hx, h0⟩)
    · have hcell : c ∈ cell C P p j := mem_cell.2 ⟨hc, hx⟩
      exact Finset.mem_union_right _ (Finset.mem_biUnion.2 ⟨j, mem_verts.2 ⟨hj, ⟨c, hcell⟩⟩, Finset.mem_image_of_mem _ hcell⟩)
  have h1 := (Finset.card_le_card hsub).trans (Finset.card_union_le _ _)
  have h2 : (P.filter fun x => x = 0).card ≤ if (0 : Point) ∈ P then 1 else 0 := by
    split_ifs with h0
    · refine (Finset.card_le_card (t := {0}) ?_).trans (Finset.card_singleton _).le
      intro x hx
      exact Finset.mem_singleton.2 (Finset.mem_filter.1 hx).2
    · rw [Finset.card_eq_zero.2]
      · exact Finset.filter_eq_empty_iff.2 fun x hx hx0 => h0 (hx0 ▸ hx)
  have h3 : ((verts h C P p).biUnion fun j => (cell C P p j).image (p j)).card ≤ ∑ j ∈ verts h C P p, (cell C P p j).card :=
    Finset.card_biUnion_le.trans (Finset.sum_le_sum fun j _ => Finset.card_image_le)
  omega

include hh hC hB

/-- **No centre.** -/
theorem total_free {P : Finset Point} (hP : ConvexPosition P) : ∑ j ∈ verts h C P p, (cell C P p j).card ≤ 2 * h + 1 := by
  classical
  by_cases hone : ∃ j ∈ verts h C P p, ∃ k ∈ verts h C P p, j ≠ k
  · -- at least two vertices: every gap is at most `2h`
    have hgap : ∀ j ∈ verts h C P p, aft C P p j ≤ 2 * h ∧ bef h C P p j ≤ 2 * h := by
      intro j hj
      obtain ⟨k, hk, hkj⟩ : ∃ k ∈ verts h C P p, k ≠ j := by
        obtain ⟨x, hx, y, hy, hxy⟩ := hone
        by_cases hxj : x = j
        · exact ⟨y, hy, fun e => hxy (hxj.trans e.symm)⟩
        · exact ⟨x, hx, hxj⟩
      rw [mem_verts] at hj hk
      set i := (k + (2 * h + 1) - j) % (2 * h + 1) with hi
      have hi2 : i < 2 * h + 1 := Nat.mod_lt _ (by omega)
      have hmod : (j + i) % (2 * h + 1) = k % (2 * h + 1) := by
        rw [hi, Nat.add_mod_mod, show j + (k + (2 * h + 1) - j) = k + (2 * h + 1) by omega, Nat.add_mod_right]
      have hi1 : 1 ≤ i := by
        by_contra h0
        have : i = 0 := by omega
        rw [this, Nat.add_zero, Nat.mod_eq_of_lt hj.1, Nat.mod_eq_of_lt hk.1] at hmod
        exact hkj hmod.symm
      have hcell : (cell C P p (j + i)).Nonempty := by
        rw [cell_congr hB.per hmod]
        exact hk.2
      constructor
      · exact (aft_le hi1 hcell).trans (by omega)
      · refine (bef_le (i := 2 * h + 1 - i) (by omega) (by omega) ?_).trans (by omega)
        rw [show j + (2 * h + 1) - (2 * h + 1 - i) = j + i by omega]
        exact hcell
    have hterm : ∀ j ∈ verts h C P p, (cell C P p j).card + 1 ≤ min (aft C P p j) h + gcap h (bef h C P p j) := by
      intro j hj
      have hg := hgap j hj
      rw [mem_verts] at hj
      obtain ⟨a1, a2⟩ := aft_mem hB.per hj.2
      obtain ⟨b1, b2, b3⟩ := bef_mem (h := h) hj.2
      have e : j + (2 * h + 1) - bef h C P p j = j + (2 * h + 1 - bef h C P p j) := by omega
      rw [e] at b3
      have hle : aft C P p j ≤ 2 * h + 1 - bef h C P p j := aft_le (by omega) b3
      have := bound_two hh hC hB hP hj.2 a1 hle (by omega) a2 b3
      rwa [show 2 * h + 1 - (2 * h + 1 - bef h C P p j) = bef h C P p j by omega] at this
    have hs1 := Finset.sum_le_sum hterm
    have e1 : ∑ j ∈ verts h C P p, ((cell C P p j).card + 1) = ∑ j ∈ verts h C P p, (cell C P p j).card + (verts h C P p).card := by
      rw [Finset.sum_add_distrib, Finset.sum_const, smul_eq_mul, mul_one]
    have e2 : ∑ j ∈ verts h C P p, (min (aft C P p j) h + gcap h (bef h C P p j)) = ∑ j ∈ verts h C P p, (min (aft C P p j) h + gcap h (aft C P p j)) := by
      rw [Finset.sum_add_distrib, sum_bef hB.per, ← Finset.sum_add_distrib]
    have e3 : ∑ j ∈ verts h C P p, (min (aft C P p j) h + gcap h (aft C P p j)) = ∑ j ∈ verts h C P p, (aft C P p j + 1) := by
      refine Finset.sum_congr rfl fun j hj => ?_
      have hg := hgap j hj
      have ha := (aft_mem hB.per (mem_verts.1 hj).2).1
      unfold gcap
      split_ifs <;> omega
    have e4 : ∑ j ∈ verts h C P p, (aft C P p j + 1) = ∑ j ∈ verts h C P p, aft C P p j + (verts h C P p).card := by
      rw [Finset.sum_add_distrib, Finset.sum_const, smul_eq_mul, mul_one]
    have hs3 := sum_aft (C := C) (P := P) hB.per
    omega
  · -- at most one vertex
    push_neg at hone
    rcases (verts h C P p).eq_empty_or_nonempty with he | ⟨j, hj⟩
    · rw [he, Finset.sum_empty]
      omega
    · have hv : verts h C P p = {j} := Finset.eq_singleton_iff_unique_mem.2 ⟨hj, fun k hk => hone k hk j hj⟩
      rw [hv, Finset.sum_singleton]
      have hconv : ConvexPosition (cell C P p j) := by
        apply hB.conv j
        refine hP.mono ?_
        intro x hx
        obtain ⟨c, hc, rfl⟩ := Finset.mem_image.1 hx
        exact cell_P hc
      exact (hC.conv _ (cell_sub j) hconv).trans (by omega)

/-- **With the centre.** -/
theorem total_centre {P : Finset Point} (hP : ConvexPosition P) (h0 : (0 : Point) ∈ P) : 1 + ∑ j ∈ verts h C P p, (cell C P p j).card ≤ 2 * h + 1 := by
  classical
  rcases (verts h C P p).eq_empty_or_nonempty with he | ⟨j₀, hj₀⟩
  · rw [he, Finset.sum_empty]
    omega
  · have hterm : ∀ j ∈ verts h C P p, (cell C P p j).card ≤ min (aft C P p j) h := by
      intro j hj
      rw [mem_verts] at hj
      obtain ⟨a1, a2⟩ := aft_mem hB.per hj.2
      exact bound_centre hh hC hB hP h0 hj.2 a1 a2
    -- some gap is larger than `h`
    obtain ⟨j, hj, hbig⟩ : ∃ j ∈ verts h C P p, h < aft C P p j := by
      by_contra hcon
      push_neg at hcon
      have hall : ∀ j, (cell C P p j).Nonempty → aft C P p j ≤ h := by
        intro j hj
        have hm : j % (2 * h + 1) ∈ verts h C P p := mem_verts.2 ⟨Nat.mod_lt _ (by omega), by rwa [cell_mod hB.per]⟩
        rw [← aft_congr hB.per (Nat.mod_mod j (2 * h + 1))]
        exact hcon _ hm
      have hj₀n := (mem_verts.1 hj₀).2
      -- the last vertex within `h` steps
      set I := (Finset.Icc 1 h).filter fun i => (cell C P p (j₀ + i)).Nonempty with hI
      have hIne : I.Nonempty := by
        obtain ⟨a1, a2⟩ := aft_mem hB.per hj₀n
        exact ⟨aft C P p j₀, Finset.mem_filter.2 ⟨Finset.mem_Icc.2 ⟨a1, hall j₀ hj₀n⟩, a2⟩⟩
      set i := I.max' hIne with hi
      have hiI := I.max'_mem hIne
      rw [← hi, hI, Finset.mem_filter, Finset.mem_Icc] at hiI
      obtain ⟨⟨hi1, hi2⟩, hin⟩ := hiI
      obtain ⟨b1, b2⟩ := aft_mem hB.per hin
      have hb := hall _ hin
      set a := aft C P p (j₀ + i) with ha
      rw [Nat.add_assoc] at b2
      have hgt : h < i + a := by
        by_contra hle
        have hmem : i + a ∈ I := Finset.mem_filter.2 ⟨Finset.mem_Icc.2 ⟨by omega, by omega⟩, b2⟩
        have := I.le_max' _ hmem
        omega
      obtain ⟨x, hx⟩ := hj₀n
      obtain ⟨y, hy⟩ := hin
      obtain ⟨z, hz⟩ := b2
      have hxC := cell_sub _ hx
      have hyC := cell_sub _ hy
      have hzC := cell_sub _ hz
      have o1 := hB.tri j₀ i (i + a) hi1 (by omega) (by omega) x hxC y hyC z hzC
      have o2 := hB.cen j₀ i hi1 hi2 x hxC y hyC
      have o3 := hB.cen (j₀ + i) a b1 hb y hyC z hzC
      rw [Nat.add_assoc] at o3
      have o4 := hB.cen (j₀ + (i + a)) (2 * h + 1 - (i + a)) (by omega) (by omega) z hzC x hxC
      rw [show j₀ + (i + a) + (2 * h + 1 - (i + a)) = j₀ + (2 * h + 1) by omega, hB.per] at o4
      have ne1 : (0 : Point) ≠ p j₀ x := fun e => by rw [← e] at o2; simp only [orient] at o2; linarith
      have ne2 : (0 : Point) ≠ p (j₀ + i) y := fun e => by rw [← e] at o2; simp only [orient] at o2; linarith
      have ne3 : (0 : Point) ≠ p (j₀ + (i + a)) z := fun e => by rw [← e] at o3; simp only [orient] at o3; linarith
      refine hP.not_mem_convexHull_triple (cell_P hx) (cell_P hy) (cell_P hz) h0 ne1 ne2 ne3 (mem_convexHull_of_orient 1 _ _ _ _ ?_ ?_ ?_ ?_)
      · rw [one_mul]; exact o1
      · rw [one_mul, rot3]; exact o2
      · rw [one_mul, rot3]; exact o3
      · rw [one_mul, rot3]; exact o4
    have hs1 := Finset.sum_le_sum hterm
    have hs2 : ∑ j ∈ verts h C P p, min (aft C P p j) h < ∑ j ∈ verts h C P p, aft C P p j :=
      Finset.sum_lt_sum (fun j _ => min_le_left _ _) ⟨j, hj, by omega⟩
    have hs3 := sum_aft (C := C) (P := P) hB.per
    omega

/-- **A convex subset has at most `m` points.** -/
theorem total {P : Finset Point} (hPS : P ⊆ whole h C p) (hP : ConvexPosition P) : P.card ≤ 2 * h + 1 := by
  have h1 := card_le_cells hPS
  split_ifs at h1 with h0
  · exact h1.trans (total_centre hh hC hB hP h0)
  · exact h1.trans (by rw [Nat.zero_add]; exact total_free hh hC hB hP)

/-! ## General position and the number of points -/

omit hC in
theorem p_ne_zero {j : ℕ} {c : Point} (hc : c ∈ C) : p j c ≠ 0 := by
  intro he
  have := hB.cen j 1 le_rfl hh c hc c hc
  rw [he] at this
  simp only [orient] at this
  linarith

omit hh hC in
/-- The centre and two different vertices. -/
theorem orient_centre {j k : ℕ} (hj : j < 2 * h + 1) (hk : k < 2 * h + 1) (hjk : j ≠ k) {c d : Point} (hc : c ∈ C) (hd : d ∈ C) :
    orient 0 (p j c) (p k d) ≠ 0 := by
  have key : ∀ {j k : ℕ} {c d : Point}, j < k → k < 2 * h + 1 → c ∈ C → d ∈ C → orient 0 (p j c) (p k d) ≠ 0 := by
    intro j k c d hjk hk hc hd
    rcases Nat.lt_or_ge h (k - j) with h1 | h1
    · have := hB.cen k (2 * h + 1 - (k - j)) (by omega) (by omega) d hd c hc
      rw [show k + (2 * h + 1 - (k - j)) = j + (2 * h + 1) by omega, hB.per] at this
      rw [swap3]
      exact (neg_neg_of_pos this).ne
    · have := hB.cen j (k - j) (by omega) h1 c hc d hd
      rw [show j + (k - j) = k by omega] at this
      exact this.ne'
  rcases lt_or_gt_of_ne hjk with h1 | h1
  · exact key h1 hk hc hd
  · rw [swap3, neg_ne_zero]
    exact key h1 hj hd hc

omit hh in
/-- Two points of one cluster and a point that is not in the cluster. -/
theorem orient_pair {j k : ℕ} (hj : j < 2 * h + 1) (hk : k < 2 * h + 1) (hjk : j ≠ k) {c c' d : Point} (hc : c ∈ C) (hc' : c' ∈ C) (hcc : c ≠ c') (hd : d ∈ C) :
    orient (p j c) (p j c') (p k d) ≠ 0 := by
  set i := (k + (2 * h + 1) - j) % (2 * h + 1) with hi
  have hi2 : i < 2 * h + 1 := Nat.mod_lt _ (by omega)
  have hmod : (j + i) % (2 * h + 1) = k % (2 * h + 1) := by
    rw [hi, Nat.add_mod_mod, show j + (k + (2 * h + 1) - j) = k + (2 * h + 1) by omega, Nat.add_mod_right]
  have hi1 : 1 ≤ i := by
    by_contra h0
    have : i = 0 := by omega
    rw [this, Nat.add_zero, Nat.mod_eq_of_lt hj, Nat.mod_eq_of_lt hk] at hmod
    exact hjk hmod
  have hpk : p k d = p (j + i) d := by rw [← p_mod hB.per k, ← hmod, p_mod hB.per]
  rw [hpk]
  have key : ∀ {c c' : Point}, c ∈ C → c' ∈ C → c 0 < c' 0 → orient (p j c) (p j c') (p (j + i) d) ≠ 0 := by
    intro c c' hc hc' hlt
    rcases lt_or_gt_of_ne (hC.gen c hc c' hc' hlt i) with h1 | h1
    · exact (hB.lt j i hi1 (by omega) c hc c' hc' d hd hlt h1).ne'
    · exact (hB.gt j i hi1 (by omega) c hc c' hc' d hd hlt h1).ne
  rcases lt_trichotomy (c 0) (c' 0) with h1 | h1 | h1
  · exact key hc hc' h1
  · exact absurd (hC.dx (Finset.mem_coe.2 hc) (Finset.mem_coe.2 hc') h1) hcc
  · have := key hc' hc h1
    rw [← rot3, ← rot3, swap3, neg_ne_zero, ← rot3] at this
    exact this

omit hh in
/-- Two points of one cluster and the centre. -/
theorem orient_pair_centre {j : ℕ} {c c' : Point} (hc : c ∈ C) (hc' : c' ∈ C) (hcc : c ≠ c') : orient 0 (p j c) (p j c') ≠ 0 := by
  rcases lt_trichotomy (c 0) (c' 0) with h1 | h1 | h1
  · have := hB.ctr j c hc c' hc' h1
    rw [rot3] at this
    exact this.ne'
  · exact absurd (hC.dx (Finset.mem_coe.2 hc) (Finset.mem_coe.2 hc') h1) hcc
  · have := hB.ctr j c' hc' c hc h1
    rw [rot3] at this
    rw [swap3]
    exact (neg_neg_of_pos this).ne

omit hh hC in
/-- Three different vertices. -/
theorem orient_three {j k l : ℕ} (hj : j < 2 * h + 1) (hk : k < 2 * h + 1) (hl : l < 2 * h + 1) (hjk : j ≠ k) (hjl : j ≠ l) (hkl : k ≠ l) {c d e : Point}
    (hc : c ∈ C) (hd : d ∈ C) (he : e ∈ C) : orient (p j c) (p k d) (p l e) ≠ 0 := by
  have key : ∀ k, k < 2 * h + 1 → j ≠ k → ∃ i, 1 ≤ i ∧ i ≤ 2 * h ∧ (j + i) % (2 * h + 1) = k % (2 * h + 1) := by
    intro k hk hjk
    have hmod : (j + (k + (2 * h + 1) - j) % (2 * h + 1)) % (2 * h + 1) = k % (2 * h + 1) := by
      rw [Nat.add_mod_mod, show j + (k + (2 * h + 1) - j) = k + (2 * h + 1) by omega, Nat.add_mod_right]
    have hlt := Nat.mod_lt (k + (2 * h + 1) - j) (show 0 < 2 * h + 1 by omega)
    refine ⟨(k + (2 * h + 1) - j) % (2 * h + 1), ?_, by omega, hmod⟩
    by_contra h0
    have h1 : (k + (2 * h + 1) - j) % (2 * h + 1) = 0 := by omega
    rw [h1, Nat.add_zero, Nat.mod_eq_of_lt hj, Nat.mod_eq_of_lt hk] at hmod
    exact hjk hmod
  obtain ⟨i, hi1, hi2, hi3⟩ := key k hk hjk
  obtain ⟨i', hi1', hi2', hi3'⟩ := key l hl hjl
  have hpk : p k d = p (j + i) d := by rw [← p_mod hB.per k, ← hi3, p_mod hB.per]
  have hpl : p l e = p (j + i') e := by rw [← p_mod hB.per l, ← hi3', p_mod hB.per]
  rw [hpk, hpl]
  rcases lt_trichotomy i i' with h1 | h1 | h1
  · exact (hB.tri j i i' hi1 h1 hi2' c hc d hd e he).ne'
  · rw [h1, hi3', Nat.mod_eq_of_lt hk, Nat.mod_eq_of_lt hl] at hi3
    exact absurd hi3.symm hkl
  · rw [swap3, neg_ne_zero]
    exact (hB.tri j i' i hi1' h1 hi2 c hc e he d hd).ne'

omit hh in
/-- **General position.** -/
theorem gp_whole : GeneralPosition (whole h C p) := by
  obtain ⟨w, hw, hor⟩ := hB.same
  rw [generalPosition_iff_orient_ne_zero]
  -- the centre first
  have key0 : ∀ q ∈ whole h C p, ∀ r ∈ whole h C p, (0 : Point) ≠ q → (0 : Point) ≠ r → q ≠ r → orient 0 q r ≠ 0 := by
    intro q hq r hr h1 h2 h3
    rcases mem_whole.1 hq with rfl | ⟨j, hj, c, hc, rfl⟩
    · exact absurd rfl h1
    rcases mem_whole.1 hr with rfl | ⟨k, hk, d, hd, rfl⟩
    · exact absurd rfl h2
    by_cases hjk : j = k
    · subst hjk
      exact orient_pair_centre hC hB hc hd fun e => h3 (by rw [e])
    · exact orient_centre hB hj hk hjk hc hd
  intro x hx q hq r hr hxq hxr hqr
  rcases mem_whole.1 hx with rfl | ⟨j, hj, c, hc, rfl⟩
  · exact key0 q hq r hr hxq hxr hqr
  rcases mem_whole.1 hq with rfl | ⟨k, hk, d, hd, rfl⟩
  · rw [← rot3]
    exact key0 _ hr _ hx hqr hxq.symm hxr.symm
  rcases mem_whole.1 hr with rfl | ⟨l, hl, e, he, rfl⟩
  · rw [rot3]
    exact key0 _ hx _ hq hxr.symm hqr.symm hxq
  by_cases hjk : j = k
  · subst hjk
    have hcd : c ≠ d := fun e' => hxq (by rw [e'])
    by_cases hjl : j = l
    · subst hjl
      rw [hor]
      exact mul_ne_zero hw.ne' ((generalPosition_iff_orient_ne_zero C).1 hC.gp c hc d hd e he hcd (fun e' => hxr (by rw [e'])) (fun e' => hqr (by rw [e'])))
    · exact orient_pair hC hB hj hl hjl hc hd hcd he
  · by_cases hjl : j = l
    · subst hjl
      rw [← rot3, ← rot3]
      exact orient_pair hC hB hj hk hjk he hc (fun e' => hxr (by rw [e'])) hd
    · by_cases hkl : k = l
      · subst hkl
        rw [← rot3]
        exact orient_pair hC hB hk hj (Ne.symm hjk) hd he (fun e' => hqr (by rw [e'])) hc
      · exact orient_three hB hj hk hl hjk hjl hkl hc hd he

omit hC in
/-- **The number of points.** -/
theorem card_whole : (whole h C p).card = (2 * h + 1) * C.card + 1 := by
  classical
  unfold whole
  rw [Finset.card_insert_of_notMem, Finset.card_biUnion]
  · rw [Finset.sum_congr rfl fun j _ => Finset.card_image_of_injective C fun c c' he => hB.inj j c c' he]
    rw [Finset.sum_const, Finset.card_range, smul_eq_mul]
  · intro j hj k hk hjk
    have hj' := Finset.mem_range.1 (Finset.mem_coe.1 hj)
    have hk' := Finset.mem_range.1 (Finset.mem_coe.1 hk)
    change Disjoint (C.image (p j)) (C.image (p k))
    rw [Finset.disjoint_left]
    intro x hx hx'
    obtain ⟨c, hc, rfl⟩ := Finset.mem_image.1 hx
    obtain ⟨d, hd, he⟩ := Finset.mem_image.1 hx'
    have := orient_centre hB hj' hk' hjk hc hd
    rw [he] at this
    apply this
    simp only [orient]
    ring
  · intro h0
    obtain ⟨j, -, hx⟩ := Finset.mem_biUnion.1 h0
    obtain ⟨c, hc, he⟩ := Finset.mem_image.1 hx
    exact p_ne_zero hh hB hc he

end Total

/-- **RESULTS row D7 (the Catalan rule).** For every `h ≥ 1` and `m = 2h + 1` there is a set of `m (Cat(h+1) - Cat(h)) + 1` points in general position that is
invariant under the rotation by `2π/m` about the origin and has no `m + 1` points in convex position. -/
theorem catalan_rule (h : ℕ) (hh : 1 ≤ h) : ∃ S : Finset Point, S.card = (2 * h + 1) * (catalan (h + 1) - catalan h) + 1 ∧ GeneralPosition S ∧
    LeanLB.Invariant (LeanLB.rotAbout 0 (2 * Real.pi / (2 * h + 1 : ℕ))) S ∧ ¬HasConvexNGon (2 * h + 1 + 1) S := by
  obtain ⟨C, hC⟩ := exists_good (sl h) (sl_strictMono hh) h (h + 1) 1 hh (by omega) le_rfl
  have hneg : ∀ c ∈ C, ∀ c' ∈ C, c 0 < c' 0 → c' 1 < c 1 := by
    intro c hc c' hc' hlt
    have h1 := slopes_pos hC c hc c' hc' hlt
    have h2 := mul_neg_of_neg_of_pos (sl_neg hh) (sub_pos.2 hlt)
    linarith
  obtain ⟨κ, -, hB⟩ := exists_blow h C hneg
  refine ⟨whole h C (bp h κ), ?_, gp_whole hC hB, ?_, ?_⟩
  · rw [card_whole hh hB, hC.card]
    have := leaves_catalan h hh
    rw [show catalan (h + 1) - catalan h = leaves h (h + 1) by omega]
  · -- the rotation
    have hrot : ∀ q : Point, LeanLB.rotAbout 0 (2 * Real.pi / (2 * h + 1 : ℕ)) q = rotP (2 * al h) q := by
      intro q
      have e : 2 * Real.pi / ((2 * h + 1 : ℕ) : ℝ) = 2 * al h := by
        rw [al]
        push_cast
        ring
      rw [e]
      funext i
      fin_cases i
      · change (0 : ℝ) + Real.cos (2 * al h) * (q 0 - 0) - Real.sin (2 * al h) * (q 1 - 0) = Real.cos (2 * al h) * q 0 - Real.sin (2 * al h) * q 1
        ring
      · change (0 : ℝ) + Real.sin (2 * al h) * (q 0 - 0) + Real.cos (2 * al h) * (q 1 - 0) = Real.sin (2 * al h) * q 0 + Real.cos (2 * al h) * q 1
        ring
    intro q hq
    rw [hrot]
    rcases mem_whole.1 hq with rfl | ⟨j, hj, c, hc, rfl⟩
    · rw [rotP_zero]
      exact mem_whole.2 (Or.inl rfl)
    · have e : rotP (2 * al h) (bp h κ j c) = bp h κ ((j + 1) % (2 * h + 1)) c := by
        rw [p_mod hB.per, Nat.add_comm j 1, bp_add, Nat.cast_one, one_mul]
      rw [e]
      exact mem_whole.2 (Or.inr ⟨_, Nat.mod_lt _ (by omega), c, hc, rfl⟩)
  · rintro ⟨P, hPS, hPc, hP⟩
    have := total hh hC hB hPS hP
    omega

end CatalanSets
