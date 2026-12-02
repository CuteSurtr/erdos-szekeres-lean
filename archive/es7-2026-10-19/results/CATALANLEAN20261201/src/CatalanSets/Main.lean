import CatalanSets.Blowup
import CatalanSets.Count

/-!
# Convex subsets of the blow-up (RESULTS row D7; Proposition C of `PRIMEFOLD/cluster/PROOFS.md` for the tree clusters)
-/

namespace CatalanSets

open ErdosSzekeres ErdosSzekeres.LowerBound

/-! ## A convex subset in one cluster, seen from one far point -/

theorem rot3 (a b c : Point) : orient b c a = orient a b c := by simp only [orient]; ring
theorem swap3 (a b c : Point) : orient a c b = -orient a b c := by simp only [orient]; ring

section OnePoint

variable {P T : Finset Point} {π : Point → Point} {q : Point} {β w : ℝ} (hP : ConvexPosition P) (hT : ∀ c ∈ T, π c ∈ P) (hq : q ∈ P)
  (hqT : ∀ c ∈ T, π c ≠ q) (hw : 0 < w) (hor : ∀ c c' c'', orient (π c) (π c') (π c'') = w * orient c c' c'') (hinj : ∀ c c', π c = π c' → c = c')
  (gp : GeneralPosition T)
  (hlt : ∀ c ∈ T, ∀ c' ∈ T, c 0 < c' 0 → c' 1 - c 1 < β * (c' 0 - c 0) → 0 < orient (π c) (π c') q)
  (hgt : ∀ c ∈ T, ∀ c' ∈ T, c 0 < c' 0 → β * (c' 0 - c 0) < c' 1 - c 1 → orient (π c) (π c') q < 0)
  (hgen : ∀ c ∈ T, ∀ c' ∈ T, c 0 < c' 0 → c' 1 - c 1 ≠ β * (c' 0 - c 0))

include gp in
theorem orient_ne {a b c : Point} (ha : a ∈ T) (hb : b ∈ T) (hc : c ∈ T) (hab : a 0 < b 0) (hbc : b 0 < c 0) : orient a b c ≠ 0 := by
  refine (generalPosition_iff_orient_ne_zero T).1 gp a ha b hb c hc ?_ ?_ ?_
  · rintro rfl; exact lt_irrefl _ hab
  · rintro rfl; exact lt_irrefl _ (hab.trans hbc)
  · rintro rfl; exact lt_irrefl _ hbc

include hP hT hq hqT hw hor hinj in
/-- A point of the cluster inside the triangle of two others and the far point. -/
theorem inside {s : ℝ} {a b d : Point} (ha : a ∈ T) (hb : b ∈ T) (hd : d ∈ T) (hda : d ≠ a) (hdb : d ≠ b) (h1 : 0 < s * orient (π a) (π b) q)
    (h2 : 0 < s * orient a b d) (h3 : 0 < s * orient (π b) q (π d)) (h4 : 0 < s * orient q (π a) (π d)) : False := by
  refine hP.not_mem_convexHull_triple (hT a ha) (hT b hb) hq (hT d hd) (fun e => hda (hinj _ _ e)) (fun e => hdb (hinj _ _ e)) (hqT d hd)
    (mem_convexHull_of_orient s _ _ _ _ h1 ?_ h3 h4)
  rw [hor, show s * (w * orient a b d) = w * (s * orient a b d) by ring]
  exact mul_pos hw h2

include hP hT hq hqT hw hor hinj gp hlt hgt hgen in
/-- **Cup lemma.** If the slopes from the leftmost point are smaller than `β`, the subset is a cup with all slopes smaller than `β`. -/
theorem cup_lemma {y : Point} (hy : y ∈ T) (hmin : ∀ c ∈ T, c ≠ y → y 0 < c 0) (hys : ∀ c ∈ T, c ≠ y → c 1 - y 1 < β * (c 0 - y 0)) :
    IsChain 1 T ∧ SlopeLT β T := by
  have hne : ∀ {a b : Point}, a 0 < b 0 → b ≠ a := by
    rintro a b hab rfl
    exact lt_irrefl _ hab
  have hsl : SlopeLT β T := by
    intro c hc c' hc' hcc
    by_cases hcy : c = y
    · rw [hcy] at hcc ⊢
      exact hys c' hc' (hne hcc)
    · have hyc := hmin c hc hcy
      have hc'y : c' ≠ y := hne (hyc.trans hcc)
      rcases lt_or_gt_of_ne (hgen c hc c' hc' hcc) with h | h
      · exact h
      · exfalso
        have s1 := hys c hc hcy
        have s2 := hys c' hc' hc'y
        rcases lt_or_gt_of_ne (orient_ne gp hy hc hc' hyc hcc) with ho | ho
        · -- cap: the slope from `c` to `c'` is small
          have e1 : 0 < (c' 0 - c 0) * (β * (c' 0 - y 0) - (c' 1 - y 1)) := mul_pos (by linarith) (by linarith)
          have e2 : 0 < (c' 0 - y 0) * (c' 1 - c 1 - β * (c' 0 - c 0)) := mul_pos (by linarith) (by linarith)
          simp only [orient] at ho
          nlinarith
        · refine inside hP hT hq hqT hw hor hinj (s := 1) hy hc hc' hc'y (hne hcc) ?_ ?_ ?_ ?_
          · rw [one_mul]; exact hlt y hy c hc hyc s1
          · rw [one_mul]; exact ho
          · rw [one_mul, swap3, neg_pos, ← rot3, ← rot3, ← rot3]
            have := hgt c hc c' hc' hcc h
            rwa [← rot3, ← rot3, ← rot3] at this
          · rw [one_mul, ← rot3]
            exact hlt y hy c' hc' (hyc.trans hcc) s2
  refine ⟨?_, hsl⟩
  intro a ha b hb c hc hab hbc
  rw [one_mul]
  rcases lt_or_gt_of_ne (orient_ne gp ha hb hc hab hbc) with ho | ho
  · exfalso
    refine inside hP hT hq hqT hw hor hinj (s := 1) ha hc hb (hne hab) (hne hbc).symm ?_ ?_ ?_ ?_
    · rw [one_mul]; exact hlt a ha c hc (hab.trans hbc) (hsl a ha c hc (hab.trans hbc))
    · rw [one_mul, swap3]; linarith
    · rw [one_mul, rot3]
      exact hlt b hb c hc hbc (hsl b hb c hc hbc)
    · rw [one_mul, ← rot3]
      exact hlt a ha b hb hab (hsl a ha b hb hab)
  · exact ho

include hP hT hq hqT hw hor hinj gp hlt hgt hgen in
/-- **Cap lemma.** If the slopes from the leftmost point are larger than `β`, the subset is a cap with all slopes larger than `β`. -/
theorem cap_lemma {y : Point} (hy : y ∈ T) (hmin : ∀ c ∈ T, c ≠ y → y 0 < c 0) (hys : ∀ c ∈ T, c ≠ y → β * (c 0 - y 0) < c 1 - y 1) :
    IsChain (-1) T ∧ SlopeGT β T := by
  have hne : ∀ {a b : Point}, a 0 < b 0 → b ≠ a := by
    rintro a b hab rfl
    exact lt_irrefl _ hab
  have hsl : SlopeGT β T := by
    intro c hc c' hc' hcc
    by_cases hcy : c = y
    · rw [hcy] at hcc ⊢
      exact hys c' hc' (hne hcc)
    · have hyc := hmin c hc hcy
      have hc'y : c' ≠ y := hne (hyc.trans hcc)
      rcases lt_or_gt_of_ne (hgen c hc c' hc' hcc) with h | h
      · exfalso
        have s1 := hys c hc hcy
        have s2 := hys c' hc' hc'y
        rcases lt_or_gt_of_ne (orient_ne gp hy hc hc' hyc hcc) with ho | ho
        · refine inside hP hT hq hqT hw hor hinj (s := -1) hy hc hc' hc'y (hne hcc) ?_ ?_ ?_ ?_
          · have := hgt y hy c hc hyc s1
            linarith
          · linarith
          · have := hlt c hc c' hc' hcc h
            rw [swap3, ← rot3, ← rot3, ← rot3]
            rw [← rot3, ← rot3, ← rot3] at this
            linarith
          · have := hgt y hy c' hc' (hyc.trans hcc) s2
            rw [← rot3]
            linarith
        · -- cup: the slope from `c` to `c'` is large
          have e1 : 0 < (c' 0 - c 0) * ((c' 1 - y 1) - β * (c' 0 - y 0)) := mul_pos (by linarith) (by linarith)
          have e2 : 0 < (c' 0 - y 0) * (β * (c' 0 - c 0) - (c' 1 - c 1)) := mul_pos (by linarith) (by linarith)
          simp only [orient] at ho
          nlinarith
      · exact h
  refine ⟨?_, hsl⟩
  intro a ha b hb c hc hab hbc
  rcases lt_or_gt_of_ne (orient_ne gp ha hb hc hab hbc) with ho | ho
  · linarith
  · exfalso
    refine inside hP hT hq hqT hw hor hinj (s := -1) ha hc hb (hne hab) (hne hbc).symm ?_ ?_ ?_ ?_
    · have := hgt a ha c hc (hab.trans hbc) (hsl a ha c hc (hab.trans hbc))
      linarith
    · rw [swap3]; linarith
    · have := hgt b hb c hc hbc (hsl b hb c hc hbc)
      rw [rot3]
      linarith
    · have := hgt a ha b hb hab (hsl a ha b hb hab)
      rw [← rot3]
      linarith

end OnePoint

/-! ## Gaps -/

section Cells

variable (h : ℕ) (C P : Finset Point) (p : ℕ → Point → Point)

open Classical in
/-- The cluster points at the vertex `j` that are in `P`. -/
noncomputable def cell (j : ℕ) : Finset Point := C.filter fun c => p j c ∈ P

/-- The next vertex after `j` with a point of `P`. -/
noncomputable def aft (j : ℕ) : ℕ := sInf {i | 1 ≤ i ∧ (cell C P p (j + i)).Nonempty}

/-- The previous vertex before `j` with a point of `P`. -/
noncomputable def bef (j : ℕ) : ℕ := sInf {i | 1 ≤ i ∧ i ≤ 2 * h + 1 ∧ (cell C P p (j + (2 * h + 1) - i)).Nonempty}

variable {h C P p}

theorem mem_cell {j : ℕ} {c : Point} : c ∈ cell C P p j ↔ c ∈ C ∧ p j c ∈ P := by
  unfold cell
  rw [Finset.mem_filter]

variable (hper : ∀ j c, p (j + (2 * h + 1)) c = p j c)

include hper

theorem per_mul (k j : ℕ) (c : Point) : p (j + k * (2 * h + 1)) c = p j c := by
  induction k with
  | zero => rw [Nat.zero_mul, Nat.add_zero]
  | succ k ih => rw [Nat.succ_mul, ← Nat.add_assoc, hper, ih]

theorem p_mod (j : ℕ) (c : Point) : p (j % (2 * h + 1)) c = p j c := by
  rw [← per_mul hper (j / (2 * h + 1)) (j % (2 * h + 1)) c, Nat.mod_add_div']

theorem cell_congr {i j : ℕ} (hij : i % (2 * h + 1) = j % (2 * h + 1)) : cell C P p i = cell C P p j := by
  ext c
  rw [mem_cell, mem_cell, ← p_mod hper i, hij, p_mod hper j]

theorem cell_mod (j : ℕ) : cell C P p (j % (2 * h + 1)) = cell C P p j := cell_congr hper (Nat.mod_mod _ _)

theorem aft_mem {j : ℕ} (hj : (cell C P p j).Nonempty) : 1 ≤ aft C P p j ∧ (cell C P p (j + aft C P p j)).Nonempty := by
  have hne : {i | 1 ≤ i ∧ (cell C P p (j + i)).Nonempty}.Nonempty := by
    refine ⟨2 * h + 1, by omega, ?_⟩
    rw [cell_congr hper (show (j + (2 * h + 1)) % (2 * h + 1) = j % (2 * h + 1) by rw [Nat.add_mod_right])]
    exact hj
  exact Nat.sInf_mem hne

omit hper in
theorem aft_le {j i : ℕ} (h1 : 1 ≤ i) (hi : (cell C P p (j + i)).Nonempty) : aft C P p j ≤ i := Nat.sInf_le ⟨h1, hi⟩

theorem aft_le_m {j : ℕ} (hj : (cell C P p j).Nonempty) : aft C P p j ≤ 2 * h + 1 := by
  refine aft_le (by omega) ?_
  rw [cell_congr hper (show (j + (2 * h + 1)) % (2 * h + 1) = j % (2 * h + 1) by rw [Nat.add_mod_right])]
  exact hj

theorem aft_congr {i j : ℕ} (hij : i % (2 * h + 1) = j % (2 * h + 1)) : aft C P p i = aft C P p j := by
  unfold aft
  congr 1
  ext k
  simp only [Set.mem_setOf_eq]
  rw [cell_congr hper (show (i + k) % (2 * h + 1) = (j + k) % (2 * h + 1) by rw [Nat.add_mod, hij, ← Nat.add_mod])]

omit hper in
theorem bef_mem {j : ℕ} (hj : (cell C P p j).Nonempty) :
    1 ≤ bef h C P p j ∧ bef h C P p j ≤ 2 * h + 1 ∧ (cell C P p (j + (2 * h + 1) - bef h C P p j)).Nonempty := by
  have hne : {i | 1 ≤ i ∧ i ≤ 2 * h + 1 ∧ (cell C P p (j + (2 * h + 1) - i)).Nonempty}.Nonempty := by
    refine ⟨2 * h + 1, by omega, le_rfl, ?_⟩
    rw [Nat.add_sub_cancel]
    exact hj
  exact Nat.sInf_mem hne

omit hper in
theorem bef_le {j i : ℕ} (h1 : 1 ≤ i) (h2 : i ≤ 2 * h + 1) (hi : (cell C P p (j + (2 * h + 1) - i)).Nonempty) : bef h C P p j ≤ i :=
  Nat.sInf_le ⟨h1, h2, hi⟩

omit hper in
/-- Indices modulo `m`. -/
theorem shift_eq {j k i i' : ℕ} (hmod : (j + i) % (2 * h + 1) = (k + i') % (2 * h + 1)) (hii : i' ≤ i) :
    (j + (i - i')) % (2 * h + 1) = k % (2 * h + 1) := by
  have h1 : j + (i - i') + i' ≡ k + i' [MOD (2 * h + 1)] := by
    rw [show j + (i - i') + i' = j + i by omega]
    exact hmod
  exact Nat.ModEq.add_right_cancel' i' h1

open Classical in
/-- The set of vertices with a point of `P`. -/
noncomputable def verts (h : ℕ) (C P : Finset Point) (p : ℕ → Point → Point) : Finset ℕ :=
  (Finset.range (2 * h + 1)).filter fun j => (cell C P p j).Nonempty

omit hper in
theorem mem_verts {j : ℕ} : j ∈ verts h C P p ↔ j < 2 * h + 1 ∧ (cell C P p j).Nonempty := by
  unfold verts
  rw [Finset.mem_filter, Finset.mem_range]

/-- Two vertices with the same shifted index. -/
theorem shift_inj {j k i i' : ℕ} (hj : j ∈ verts h C P p) (hk : k ∈ verts h C P p) (hi : i < aft C P p j) (hi' : i' < aft C P p k)
    (hmod : (j + i) % (2 * h + 1) = (k + i') % (2 * h + 1)) : j = k ∧ i = i' := by
  rw [mem_verts] at hj hk
  have key : ∀ {j k i i' : ℕ}, j < 2 * h + 1 → k < 2 * h + 1 → (cell C P p k).Nonempty → i < aft C P p j → i' ≤ i →
      (j + i) % (2 * h + 1) = (k + i') % (2 * h + 1) → j = k ∧ i = i' := by
    intro j k i i' hj hk hkn hi hii hmod
    have h1 := shift_eq hmod hii
    have h2 : i - i' = 0 := by
      by_contra hne
      have h3 : aft C P p j ≤ i - i' := aft_le (by omega) (by rw [cell_congr hper h1]; exact hkn)
      omega
    rw [h2, Nat.add_zero, Nat.mod_eq_of_lt hj, Nat.mod_eq_of_lt hk] at h1
    exact ⟨h1, by omega⟩
  rcases le_total i' i with hii | hii
  · exact key hj.1 hk.1 hk.2 hi hii hmod
  · obtain ⟨h1, h2⟩ := key hk.1 hj.1 hj.2 hi' hii hmod.symm
    exact ⟨h1.symm, h2.symm⟩

/-- The gaps add up to at most `m`. -/
theorem sum_aft : ∑ j ∈ verts h C P p, aft C P p j ≤ 2 * h + 1 := by
  classical
  have h1 : ((verts h C P p).sigma fun j => Finset.range (aft C P p j)).card ≤ (Finset.range (2 * h + 1)).card := by
    refine Finset.card_le_card_of_injOn (fun x => (x.1 + x.2) % (2 * h + 1)) ?_ ?_
    · intro x _
      exact Finset.mem_coe.2 (Finset.mem_range.2 (Nat.mod_lt _ (by omega)))
    · rintro ⟨j, i⟩ hx ⟨k, i'⟩ hy he
      rw [Finset.mem_coe, Finset.mem_sigma] at hx hy
      obtain ⟨h1, h2⟩ := shift_inj hper hx.1 hy.1 (Finset.mem_range.1 hx.2) (Finset.mem_range.1 hy.2) he
      simp only at h1 h2
      subst h1 h2
      rfl
  rw [Finset.card_sigma, Finset.card_range] at h1
  simpa using h1

/-- The gap before the next vertex is the gap after the vertex. -/
theorem bef_next {j : ℕ} (hj : j ∈ verts h C P p) : bef h C P p ((j + aft C P p j) % (2 * h + 1)) = aft C P p j := by
  rw [mem_verts] at hj
  obtain ⟨ha1, ha2⟩ := aft_mem hper hj.2
  have ham := aft_le_m hper hj.2
  have hcell : ∀ i, 1 ≤ i → i ≤ aft C P p j → cell C P p ((j + aft C P p j) % (2 * h + 1) + (2 * h + 1) - i) = cell C P p (j + (aft C P p j - i)) := by
    intro i hi1 hi2
    apply cell_congr hper
    have hlt := Nat.mod_lt (j + aft C P p j) (show 0 < 2 * h + 1 by omega)
    have h1 : (j + aft C P p j) % (2 * h + 1) + (2 * h + 1) - i + i ≡ j + (aft C P p j - i) + i [MOD (2 * h + 1)] := by
      rw [show (j + aft C P p j) % (2 * h + 1) + (2 * h + 1) - i + i = (j + aft C P p j) % (2 * h + 1) + (2 * h + 1) by omega,
        show j + (aft C P p j - i) + i = j + aft C P p j by omega]
      unfold Nat.ModEq
      rw [Nat.add_mod_right, Nat.mod_mod]
    exact Nat.ModEq.add_right_cancel' i h1
  have hnn : (cell C P p ((j + aft C P p j) % (2 * h + 1))).Nonempty := by
    rw [cell_mod hper]
    exact ha2
  obtain ⟨hb1, hb2, hb3⟩ := bef_mem hnn
  have hle : bef h C P p ((j + aft C P p j) % (2 * h + 1)) ≤ aft C P p j := by
    refine bef_le ha1 ham ?_
    rw [hcell _ ha1 le_rfl, Nat.sub_self, Nat.add_zero]
    exact hj.2
  by_contra hne
  rw [hcell _ hb1 hle] at hb3
  have := aft_le (show 1 ≤ aft C P p j - bef h C P p ((j + aft C P p j) % (2 * h + 1)) by omega) hb3
  omega

/-- Sums over the gaps before and after the vertices are equal. -/
theorem sum_bef (g : ℕ → ℕ) : ∑ j ∈ verts h C P p, g (bef h C P p j) = ∑ j ∈ verts h C P p, g (aft C P p j) := by
  classical
  set nxt : ℕ → ℕ := fun j => (j + aft C P p j) % (2 * h + 1) with hnxt
  have hmaps : ∀ j ∈ verts h C P p, nxt j ∈ verts h C P p := by
    intro j hj
    rw [mem_verts] at hj ⊢
    refine ⟨Nat.mod_lt _ (by omega), ?_⟩
    rw [hnxt, cell_mod hper]
    exact (aft_mem hper hj.2).2
  have hinj : Set.InjOn nxt (verts h C P p) := by
    intro j hj k hk he
    rw [Finset.mem_coe] at hj hk
    have e1 := bef_next hper hj
    have e2 := bef_next hper hk
    have hgap : aft C P p j = aft C P p k := by
      rw [← e1, ← e2]
      exact congrArg _ he
    have h1 := shift_eq (show (j + aft C P p j) % (2 * h + 1) = (k + aft C P p k) % (2 * h + 1) from he) hgap.ge
    rw [hgap, Nat.sub_self, Nat.add_zero, Nat.mod_eq_of_lt (mem_verts.1 hj).1, Nat.mod_eq_of_lt (mem_verts.1 hk).1] at h1
    exact h1
  have himg : (verts h C P p).image nxt = verts h C P p := by
    apply Finset.eq_of_subset_of_card_le
    · intro x hx
      obtain ⟨j, hj, rfl⟩ := Finset.mem_image.1 hx
      exact hmaps j hj
    · rw [Finset.card_image_of_injOn hinj]
  calc ∑ j ∈ verts h C P p, g (bef h C P p j) = ∑ j ∈ (verts h C P p).image nxt, g (bef h C P p j) := by rw [himg]
    _ = ∑ j ∈ verts h C P p, g (bef h C P p (nxt j)) := Finset.sum_image hinj
    _ = ∑ j ∈ verts h C P p, g (aft C P p j) := Finset.sum_congr rfl fun j hj => by rw [hnxt, bef_next hper hj]

end Cells

/-! ## The bounds for one cluster -/

/-- The cap bound, in terms of the gap before the vertex. -/
def gcap (h x : ℕ) : ℕ := if x ≤ h then 1 else x - h + 1

section Bounds

variable {h : ℕ} {C P : Finset Point} {p : ℕ → Point → Point} (hh : 1 ≤ h) (hC : Good (sl h) h (h + 1) 1 C) (hB : Blow h C p) (hP : ConvexPosition P)

include hC in
theorem slopes_pos : ∀ c ∈ C, ∀ c' ∈ C, c 0 < c' 0 → c' 1 - c 1 < sl h h * (c' 0 - c 0) := by
  intro c hc c' hc' hlt
  have := hC.lt c hc c' hc' hlt
  rwa [show 1 + h - 1 = h by omega] at this

include hh hC in
/-- A cup whose slopes are smaller than `sl b` (`1 ≤ b ≤ 2h`) has at most `min b h` points. -/
theorem cup_bound {T : Finset Point} (hT : T ⊆ C) {b : ℕ} (hb : 1 ≤ b) (hch : IsChain 1 T) (hsl : SlopeLT (sl h b) T) : T.card ≤ min b h := by
  rcases Nat.lt_or_ge 1 b with h2 | h2
  · refine (hC.cup b (by omega) T hT hch hsl).trans (le_of_eq ?_)
    rw [show b - 1 + 1 = b by omega]
  · obtain rfl : b = 1 := by omega
    rw [show min 1 h = 1 by omega]
    by_contra hgt
    obtain ⟨x, hx, y, hy, hxy⟩ := Finset.one_lt_card.1 (not_le.1 hgt)
    rcases lt_trichotomy (x 0) (y 0) with hl | hl | hl
    · have e1 := hC.gt x (hT hx) y (hT hy) hl
      have e2 := hsl x hx y hy hl
      linarith
    · exact hxy (hC.dx (Finset.mem_coe.2 (hT hx)) (Finset.mem_coe.2 (hT hy)) hl)
    · have e1 := hC.gt y (hT hy) x (hT hx) hl
      have e2 := hsl y hy x hx hl
      linarith

include hh hC in
/-- A cap whose slopes are larger than `sl t` (`1 ≤ t ≤ 2h`). -/
theorem cap_bound {T : Finset Point} (hT : T ⊆ C) {t : ℕ} (ht : 1 ≤ t) (ht2 : t ≤ 2 * h) (hch : IsChain (-1) T) (hsl : SlopeGT (sl h t) T) :
    T.card ≤ gcap h (2 * h + 1 - t) := by
  have hmono := (sl_strictMono hh).monotone
  unfold gcap
  split_ifs with hx
  · -- `t ≥ h + 1`: there are no such slopes
    by_contra hgt
    obtain ⟨x, hx', y, hy, hxy⟩ := Finset.one_lt_card.1 (not_le.1 hgt)
    have key : ∀ x ∈ T, ∀ y ∈ T, x 0 < y 0 → False := by
      intro x hx y hy hl
      have e1 := slopes_pos hC x (hT hx) y (hT hy) hl
      have e2 := hsl x hx y hy hl
      have e3 := mul_le_mul_of_nonneg_right (hmono (show h ≤ t by omega)) (sub_nonneg.2 hl.le)
      linarith
    rcases lt_trichotomy (x 0) (y 0) with hl | hl | hl
    · exact key x hx' y hy hl
    · exact hxy (hC.dx (Finset.mem_coe.2 (hT hx')) (Finset.mem_coe.2 (hT hy)) hl)
    · exact key y hy x hx' hl
  · rcases Nat.lt_or_ge 1 t with h2 | h2
    · refine (hC.cap' t (by omega) (by omega) T hT hch hsl).trans ?_
      omega
    · refine (hC.cap t h2 T hT hch hsl).trans ?_
      omega

omit hh in
/-- The leftmost point of a nonempty cell. -/
theorem exists_left (hC : Good (sl h) h (h + 1) 1 C) {T : Finset Point} (hT : T ⊆ C) (hne : T.Nonempty) : ∃ y ∈ T, ∀ c ∈ T, c ≠ y → y 0 < c 0 := by
  obtain ⟨y, hy, hmin⟩ := T.exists_min_image (fun p => p 0) hne
  refine ⟨y, hy, fun c hc hcy => ?_⟩
  refine lt_of_le_of_ne (hmin c hc) fun he => hcy ?_
  exact (hC.dx (Finset.mem_coe.2 (hT hy)) (Finset.mem_coe.2 (hT hc)) he).symm

theorem cell_sub (j : ℕ) : cell C P p j ⊆ C := fun _ hc => (mem_cell.1 hc).1
theorem cell_P {j : ℕ} {c : Point} (hc : c ∈ cell C P p j) : p j c ∈ P := (mem_cell.1 hc).2

include hh hC hB hP in
/-- **Two directions.** The points at a vertex with other points of `P` at the vertices `j + b` and `j + t`, `b ≤ t`. -/
theorem bound_two {j b t : ℕ} (hj : (cell C P p j).Nonempty) (hb : 1 ≤ b) (hbt : b ≤ t) (ht : t ≤ 2 * h) (hcb : (cell C P p (j + b)).Nonempty)
    (hct : (cell C P p (j + t)).Nonempty) : (cell C P p j).card + 1 ≤ min b h + gcap h (2 * h + 1 - t) := by
  classical
  obtain ⟨w, hw, hor⟩ := hB.same
  set T := cell C P p j with hTdef
  have hTC : T ⊆ C := cell_sub j
  obtain ⟨y, hy, hmin⟩ := exists_left hC hTC hj
  obtain ⟨d, hd⟩ := hcb
  obtain ⟨d', hd'⟩ := hct
  have hdC := cell_sub _ hd
  have hdC' := cell_sub _ hd'
  have hgen : ∀ c ∈ C, ∀ c' ∈ C, c 0 < c' 0 → ∀ e, c' 1 - c 1 ≠ sl h e * (c' 0 - c 0) := fun c hc c' hc' hlt e => hC.gen c hc c' hc' hlt e
  have qne : ∀ i, 1 ≤ i → i ≤ 2 * h → ∀ c ∈ C, ∀ d ∈ C, p j c ≠ p (j + i) d := by
    intro i hi1 hi2 c hc d hd he
    rcases Nat.lt_or_ge i (2 * h) with h' | h'
    · have := hB.tri j i (i + 1) hi1 (Nat.lt_succ_self i) (by omega) c hc d hd d hd
      rw [he] at this
      simp only [orient] at this
      linarith
    · have := hB.tri j 1 i le_rfl (by omega) hi2 c hc d hd d hd
      rw [← he] at this
      simp only [orient] at this
      linarith
  -- the two parts
  set T1 := T.filter fun c => c = y ∨ c 1 - y 1 < sl h b * (c 0 - y 0) with hT1
  set T2 := T.filter fun c => c = y ∨ sl h t * (c 0 - y 0) < c 1 - y 1 with hT2
  have h1T : T1 ⊆ T := Finset.filter_subset _ _
  have h2T : T2 ⊆ T := Finset.filter_subset _ _
  have hy1 : y ∈ T1 := Finset.mem_filter.2 ⟨hy, Or.inl rfl⟩
  have hy2 : y ∈ T2 := Finset.mem_filter.2 ⟨hy, Or.inl rfl⟩
  have hcover : T ⊆ T1 ∪ T2 := by
    intro c hc
    by_cases hcy : c = y
    · rw [hcy]; exact Finset.mem_union_left _ hy1
    · have hyc := hmin c hc hcy
      rcases lt_or_gt_of_ne (hgen y (hTC hy) c (hTC hc) hyc b) with h' | h'
      · exact Finset.mem_union_left _ (Finset.mem_filter.2 ⟨hc, Or.inr h'⟩)
      · rcases lt_or_gt_of_ne (hgen y (hTC hy) c (hTC hc) hyc t) with h'' | h''
        · exfalso
          -- `c` lies in the triangle of `y` and the two far points
          have hbt' : b < t := by
            refine lt_of_le_of_ne hbt fun he => ?_
            rw [he] at h'
            linarith
          have o1 := hB.tri j b t hb hbt' ht y (hTC hy) d hdC d' hdC'
          have o2 := hB.gt j b hb (by omega) y (hTC hy) c (hTC hc) d hdC hyc h'
          have o3 := hB.tri j b t hb hbt' ht c (hTC hc) d hdC d' hdC'
          have o4 := hB.lt j t (by omega) ht y (hTC hy) c (hTC hc) d' hdC' hyc h''
          refine hP.not_mem_convexHull_triple (cell_P hy) (cell_P hd) (cell_P hd') (cell_P hc) (fun e => hcy (hB.inj _ _ _ e))
            (qne b hb (by omega) c (hTC hc) d hdC) (qne t (by omega) ht c (hTC hc) d' hdC') (mem_convexHull_of_orient 1 _ _ _ _ ?_ ?_ ?_ ?_)
          · rw [one_mul]; exact o1
          · rw [one_mul, swap3]; linarith
          · rw [one_mul, rot3]; exact o3
          · rw [one_mul, ← rot3]; exact o4
        · exact Finset.mem_union_right _ (Finset.mem_filter.2 ⟨hc, Or.inr h''⟩)
  -- the cup
  have c1 : T1.card ≤ min b h := by
    obtain ⟨e1, e2⟩ := cup_lemma (q := p (j + b) d) (β := sl h b) hP (fun c hc => cell_P (h1T hc)) (cell_P hd) (fun c hc => qne b hb (by omega) c (hTC (h1T hc)) d hdC) hw
      (hor j) (hB.inj j) (hC.gp.mono (h1T.trans hTC)) 
      (fun c hc c' hc' => hB.lt j b hb (by omega) c (hTC (h1T hc)) c' (hTC (h1T hc')) d hdC)
      (fun c hc c' hc' => hB.gt j b hb (by omega) c (hTC (h1T hc)) c' (hTC (h1T hc')) d hdC)
      (fun c hc c' hc' hlt => hgen c (hTC (h1T hc)) c' (hTC (h1T hc')) hlt b) hy1 (fun c hc => hmin c (h1T hc))
      (fun c hc hcy => ((Finset.mem_filter.1 hc).2).resolve_left hcy)
    exact cup_bound hh hC (h1T.trans hTC) hb e1 e2
  -- the cap
  have c2 : T2.card ≤ gcap h (2 * h + 1 - t) := by
    obtain ⟨e1, e2⟩ := cap_lemma (q := p (j + t) d') (β := sl h t) hP (fun c hc => cell_P (h2T hc)) (cell_P hd') (fun c hc => qne t (by omega) ht c (hTC (h2T hc)) d' hdC') hw
      (hor j) (hB.inj j) (hC.gp.mono (h2T.trans hTC)) 
      (fun c hc c' hc' => hB.lt j t (by omega) ht c (hTC (h2T hc)) c' (hTC (h2T hc')) d' hdC')
      (fun c hc c' hc' => hB.gt j t (by omega) ht c (hTC (h2T hc)) c' (hTC (h2T hc')) d' hdC')
      (fun c hc c' hc' hlt => hgen c (hTC (h2T hc)) c' (hTC (h2T hc')) hlt t) hy2 (fun c hc => hmin c (h2T hc))
      (fun c hc hcy => ((Finset.mem_filter.1 hc).2).resolve_left hcy)
    exact cap_bound hh hC (h2T.trans hTC) (by omega) ht e1 e2
  have c3 := Finset.card_union_add_card_inter T1 T2
  have c4 := Finset.card_le_card hcover
  have c5 : 1 ≤ (T1 ∩ T2).card := Finset.card_pos.2 ⟨y, Finset.mem_inter.2 ⟨hy1, hy2⟩⟩
  omega

include hh hC hB hP in
/-- **With the centre.** If the centre is in `P`, a vertex whose next gap is `a` has at most `min a h` points. -/
theorem bound_centre (h0 : (0 : Point) ∈ P) {j : ℕ} (hj : (cell C P p j).Nonempty) {a : ℕ} (ha : 1 ≤ a) (hca : (cell C P p (j + a)).Nonempty) :
    (cell C P p j).card ≤ min a h := by
  classical
  obtain ⟨w, hw, hor⟩ := hB.same
  set T := cell C P p j with hTdef
  have hTC : T ⊆ C := cell_sub j
  obtain ⟨y, hy, hmin⟩ := exists_left hC hTC hj
  have hgen : ∀ c ∈ C, ∀ c' ∈ C, c 0 < c' 0 → ∀ e, c' 1 - c 1 ≠ sl h e * (c' 0 - c 0) := fun c hc c' hc' hlt e => hC.gen c hc c' hc' hlt e
  have zne : ∀ c ∈ C, p j c ≠ 0 := by
    intro c hc he
    have := hB.cen j 1 le_rfl hh c hc c hc
    rw [he] at this
    simp only [orient] at this
    linarith
  rcases Nat.lt_or_ge h a with hah | hah
  · -- the centre is the next point
    obtain ⟨e1, e2⟩ := cup_lemma (q := (0 : Point)) (β := sl h h) hP (fun c hc => cell_P hc) h0 (fun c hc => zne c (hTC hc)) hw (hor j) (hB.inj j)
      (hC.gp.mono hTC) (fun c hc c' hc' hlt _ => hB.ctr j c (hTC hc) c' (hTC hc') hlt)
      (fun c hc c' hc' hlt hg => absurd (slopes_pos hC c (hTC hc) c' (hTC hc') hlt) (not_lt.2 hg.le))
      (fun c hc c' hc' hlt => hgen c (hTC hc) c' (hTC hc') hlt h) hy hmin
      (fun c hc hcy => slopes_pos hC y (hTC hy) c (hTC hc) (hmin c hc hcy))
    have := cup_bound hh hC hTC hh e1 e2
    omega
  · obtain ⟨d, hd⟩ := hca
    have hdC := cell_sub _ hd
    have qne : ∀ c ∈ C, p j c ≠ p (j + a) d := by
      intro c hc he
      have := hB.cen j a ha hah c hc d hdC
      rw [he] at this
      simp only [orient] at this
      linarith
    obtain ⟨e1, e2⟩ := cup_lemma (q := p (j + a) d) (β := sl h a) hP (fun c hc => cell_P hc) (cell_P hd) (fun c hc => qne c (hTC hc)) hw (hor j) (hB.inj j)
      (hC.gp.mono hTC) (fun c hc c' hc' => hB.lt j a ha (by omega) c (hTC hc) c' (hTC hc') d hdC)
      (fun c hc c' hc' => hB.gt j a ha (by omega) c (hTC hc) c' (hTC hc') d hdC) (fun c hc c' hc' hlt => hgen c (hTC hc) c' (hTC hc') hlt a) hy hmin
      (fun c hc hcy => by
        have hyc := hmin c hc hcy
        rcases lt_or_gt_of_ne (hgen y (hTC hy) c (hTC hc) hyc a) with h' | h'
        · exact h'
        · exfalso
          -- `c` lies in the triangle of `y`, the next point and the centre
          have o1 := hB.cen j a ha hah y (hTC hy) d hdC
          have o2 := hB.gt j a ha (by omega) y (hTC hy) c (hTC hc) d hdC hyc h'
          have o3 := hB.cen j a ha hah c (hTC hc) d hdC
          have o4 := hB.ctr j y (hTC hy) c (hTC hc) hyc
          refine hP.not_mem_convexHull_triple (cell_P hy) (cell_P hd) h0 (cell_P hc) (fun e => hcy (hB.inj _ _ _ e)) (qne c (hTC hc)) (zne c (hTC hc))
            (mem_convexHull_of_orient 1 _ _ _ _ ?_ ?_ ?_ ?_)
          · rw [one_mul, rot3]; exact o1
          · rw [one_mul, swap3]; linarith
          · rw [one_mul, rot3, rot3]; exact o3
          · rw [one_mul, ← rot3]; exact o4)
    exact cup_bound hh hC hTC ha e1 e2

end Bounds

end CatalanSets
