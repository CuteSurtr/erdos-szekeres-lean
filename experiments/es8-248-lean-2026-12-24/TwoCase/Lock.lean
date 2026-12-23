import TwoCase.System

/-!
# The two cases (Lemma 2 and Theorem B)

`K` = points that start a 7-cup and a 6-cap and end a 6-cup (`lockOwners`), `L` = their lock points (`lockSet`),
`V` = all last-but-one points of the 7-cups from the latest owner of a lock point (`penultUnion`).
One such point for every lock point would be enough; the whole set `V` has the same properties and is disjoint in parts.

Heights: `h 0 = 6` iff the letter 11 is in the word, `h 0 = 5` gives the letter 10, `h 4 = 0` iff the letter 1 is in it.
-/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks ErdosSzekeres.Omission.Subsets L13.WordDeletion ES301Rows ES8H3

namespace TwoCase

variable {n : ℕ}

/-! ### The root system -/

/-- Outgoing word of `v` as a list of five heights. -/
noncomputable def rootWord (c : Configuration n) (v : Fin n) : List ℕ :=
  [outCol c v 0, outCol c v 1, outCol c v 2, outCol c v 3, outCol c v 4]

theorem hgt_rootWord (c : Configuration n) (v : Fin n) (i : ℕ) :
    hgt (rootWord c v) i = if i < 5 then outCol c v i else 0 := by
  match i with
  | 0 | 1 | 2 | 3 | 4 => rfl
  | i + 5 => simp [rootWord, hgt]

/-- The Boolean word of the existing development is the boundary path of `rootWord`. -/
theorem path_rootWord (c : Configuration n) (v : Fin n) :
    outWord c v = L13.Boundary.path 5 6 (hgt (rootWord c v)) := by
  simp [outWord, L13.Boundary.path_succ, rootWord]

theorem isWord_rootWord (c : Configuration n) (v : Fin n) : IsWord 5 6 (rootWord c v) := by
  refine ⟨rfl, fun i j ij => ?_, fun i => ?_⟩
  · rw [hgt_rootWord, hgt_rootWord]
    have := outCol_antitone c v ij
    split <;> split <;> omega
  · rw [hgt_rootWord]; have := outCol_le_six c v i; split <;> omega

theorem root_system (c : Configuration n) (nc : ¬ c.HasCap 7)
    (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    LSys c 5 6 (rootWord c) (fun u v => ((outLabel c u v).1 - 1, (outLabel c u v).2)) := by
  have E {u v : Fin n} (uv : u < v) : hgt (rootWord c u) ((outLabel c u v).1 - 1) < (outLabel c u v).2 ∧
      (outLabel c u v).2 ≤ hgt (rootWord c v) ((outLabel c u v).1 - 1) := by
    obtain ⟨a1, a5, b1, b6⟩ := outLabel_bounds c nc oct uv v.isLt
    have idx : (outLabel c u v).1 - 1 + 1 = (outLabel c u v).1 := by omega
    have eq (z : Fin n) := outCol_iff c z ((outLabel c u v).1 - 1) (outLabel c u v).2 b1 b6
    rw [hgt_rootWord, hgt_rootWord, if_pos (by omega), if_pos (by omega)]
    constructor
    · refine Nat.lt_of_not_ge fun h => (eq u).mpr h v.val uv v.isLt ⟨?_, le_rfl⟩
      dsimp only; omega
    · refine (eq v).mp fun z vz zn bad => ?_
      dsimp only at bad
      rw [idx] at bad
      have g := outLabel_growth c nc oct uv vz zn
      cases hc : c.cup u v z with
      | false => have := g.1 hc; omega
      | true => have := g.2 hc; omega
  refine ⟨isWord_rootWord c, fun uv => (E uv).1, fun uv => (E uv).2, ?_, ?_⟩
  · intro u v z uv vz h
    have := (outLabel_growth c nc oct uv vz z.isLt).1 h
    have := (outLabel_bounds c nc oct uv v.isLt).1
    dsimp only; omega
  · intro u v z uv vz h; exact (outLabel_growth c nc oct uv vz z.isLt).2 h

/-! ### Sectors and heights -/

section Heights

variable (c : Configuration n) (nc : ¬ c.HasCap 7) (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
include nc oct

/-- The letter 11 is in the word iff the point starts no 6-cap. -/
theorem col_zero_iff (v : Fin n) : outCol c v 0 = 6 ↔ v ∉ srcCap6 c := by
  have h1 := outCol_iff c v 0 6 (by omega) le_rfl
  have h2 := outCol_le_six c v 0
  rw [show outCol c v 0 = 6 ↔ 6 ≤ outCol c v 0 by omega, ← h1]
  simp only [OutState, srcCap6, Finset.mem_filter, Finset.mem_univ, true_and, not_exists]
  constructor
  · rintro h y p
    have pb := ResidualRanks.path_bounds p
    have hge := ResidualRanks.rank_ge p
    have hbd := outLabel_bounds c nc oct pb.2.2.1 pb.2.2.2
    exact h y pb.2.2.1 pb.2.2.2 ⟨by simp only [outLabel]; omega, hbd.2.2.2⟩
  · rintro h y vy yn ⟨h1, _⟩
    have hb := start_rank_lt_cap7 c nc vy yn
    have hr : ResidualRanks.rank n c.cup false v.val y = 6 := by simp only [outLabel] at h1; omega
    exact h y (hr ▸ ResidualRanks.rank_attained n c.cup false v.val y vy yn)

/-- The letter 1 is in the word iff the point starts a 7-cup. -/
theorem col_four_iff (v : Fin n) : outCol c v 4 = 0 ↔ v ∈ srcCup7 c := by
  have h1 := outCol_iff c v 4 1 le_rfl (by omega)
  rw [show outCol c v 4 = 0 ↔ ¬ 1 ≤ outCol c v 4 by omega, ← h1]
  simp only [OutState, srcCup7, Finset.mem_filter, Finset.mem_univ, true_and, not_forall, not_not]
  constructor
  · rintro ⟨y, vy, yn, _, h2⟩
    have hr := start_rank_lt_cup8 c oct vy yn
    have heq : ResidualRanks.rank n c.cup true v.val y = 7 := by simp only [outLabel] at h2; omega
    exact ⟨y, heq ▸ ResidualRanks.rank_attained n c.cup true v.val y vy yn⟩
  · rintro ⟨y, p⟩
    have pb := ResidualRanks.path_bounds p
    have hge := ResidualRanks.rank_ge p
    have hbd := outLabel_bounds c nc oct pb.2.2.1 pb.2.2.2
    exact ⟨y, pb.2.2.1, pb.2.2.2, hbd.2.1, by simp only [outLabel]; omega⟩

omit oct in
/-- A label in the first column is the first edge of a 6-cap. -/
theorem first_column_cap {u v : Fin n} (uv : u < v) (h : (outLabel c u v).1 - 1 < 1) :
    ∃ r3 r4 r5 r6, (colorConfig c.cup false).Cup [u.val, v.val, r3, r4, r5, r6] ∧ r6 < n := by
  have hb := start_rank_lt_cap7 c nc uv v.isLt
  have hr : ResidualRanks.rank n c.cup false u.val v.val = 6 := by simp only [outLabel] at h; omega
  have p := hr ▸ ResidualRanks.rank_attained n c.cup false u.val v.val uv v.isLt
  obtain ⟨xs, len, chain, inside⟩ := ResidualRanks.list_witness p
  have hlen : xs.length = 4 := by simp at len; omega
  obtain ⟨r3, r4, r5, r6, rfl⟩ := List.length_eq_four.mp hlen
  exact ⟨r3, r4, r5, r6, chain, Finset.mem_range.mp (inside r6 (by simp))⟩

/-- If every 6-cap from `v` runs through `q`, and `v q` starts no 3-cup, then the letter 10 is in the word of `v`. -/
theorem col_zero_eq_five {v q : Fin n} (hv : v ∈ srcCap6 c)
    (uniq : ∀ y r3 r4 r5 r6, (colorConfig c.cup false).Cup [v.val, y, r3, r4, r5, r6] → r6 < n → y = q.val)
    (flat : ∀ t, q.val < t → t < n → c.cup v.val q.val t = false) : outCol c v 0 = 5 := by
  have h6 : outCol c v 0 ≠ 6 := fun h => (col_zero_iff c nc oct v).mp h hv
  have hle := outCol_le_six c v 0
  have h5 : 5 ≤ outCol c v 0 := by
    rw [← outCol_iff c v 0 5 (by omega) (by omega)]
    rintro y vy yn ⟨h1, h2⟩
    obtain ⟨r3, r4, r5, r6, cap, hr⟩ := first_column_cap c nc (u := v) (v := ⟨y, yn⟩) vy (by dsimp only at h1 ⊢; omega)
    have hy : y = q.val := uniq y r3 r4 r5 r6 cap hr
    have hr3 : 3 ≤ ResidualRanks.rank n c.cup true v.val y := by simp only [outLabel] at h2; omega
    have p := ResidualRanks.truncate (ResidualRanks.rank_attained n c.cup true v.val y vy yn) 3 (by omega) hr3
    cases p with
    | step p' _ same =>
      have b := ResidualRanks.path_bounds p'
      subst hy
      rw [flat _ b.2.2.1 b.2.2.2] at same
      exact Bool.noConfusion same
  omega

/-! ### Lemma 2 -/

omit nc oct in
theorem owner_mem {s : Fin n} (hs : s ∈ lockOwners c) : s ∈ srcCup7 c ∧ s ∈ srcCap6 c := by
  classical exact Finset.mem_inter.mp (Finset.mem_filter.mp hs).1

theorem lemma2_K {s : Fin n} (hs : s ∈ lockOwners c) : outCol c s 0 = 5 ∧ outCol c s 4 = 0 :=
  ⟨col_zero_eq_five c nc oct (owner_mem c hs).2 (lockOf_spec c nc oct hs).2.1
      fun _ h1 h2 => lock_fact_F2 c nc oct hs h1 h2,
    (col_four_iff c nc oct s).mpr (owner_mem c hs).1⟩

theorem lemma2_V {v : Fin n} (hv : v ∈ penultUnion c nc oct) : outCol c v 0 = 5 ∧ outCol c v 4 ≠ 0 := by
  classical
  obtain ⟨q, hq, hvq⟩ := Finset.mem_biUnion.mp hv
  have P := penult_props c nc oct hq hvq
  refine ⟨col_zero_eq_five c nc oct P.1 P.2.2.2 ?_, fun h => P.2.1 ((col_four_iff c nc oct v).mp h)⟩
  intro t h1 h2
  have ⟨hsK, hsq⟩ := latestOwner_mem c nc oct hq
  simp only [penultSet, dif_pos hq, Finset.mem_filter, Finset.mem_univ, true_and] at hvq
  obtain ⟨a, b, d, u, cup⟩ := hvq
  have ord := cup.1
  simp only [List.isChain_cons_cons] at ord
  have := lock_fact_F4 c nc oct hsK (x := v.val) (t := t) (by omega) (by rw [hsq]; omega) (by rw [hsq]; exact h1) h2
  rwa [hsq] at this

theorem lemma2_L {q : Fin n} (hq : q ∈ lockSet c nc oct) : outCol c q 0 = 6 ∧ outCol c q 1 ≠ 6 := by
  classical
  refine ⟨(col_zero_iff c nc oct q).mpr (Finset.disjoint_left.mp (lockSet_disjoint_B c nc oct) hq), fun h => ?_⟩
  obtain ⟨s, hs, rfl⟩ := Finset.mem_image.mp hq
  obtain ⟨_, _, _, r3, r4, r5, r6, cap, hr⟩ := lockOf_spec c nc oct hs
  simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at cap
  obtain ⟨_, _, q3, k2, r34, k3, r45, k4, r56⟩ := cap
  have p : ResidualRanks.StartingPath n c.cup false (lockOf c nc oct s).val r3 5 :=
    .step (.step (.step (.pair r56 hr) r45 k4) r34 k3) q3 k2
  have hge := ResidualRanks.rank_ge p
  have st := (outCol_iff c (lockOf c nc oct s) 1 6 (by omega) le_rfl).mpr (by omega)
  have b := outLabel_bounds c nc oct q3 (by omega)
  exact st r3 q3 (by omega) ⟨by simp only [outLabel]; omega, b.2.2.2⟩

/-! ### Theorem B -/

/-- Words with 1 in, 11 out. -/
def isB (w : List ℕ) : Bool := Nat.beq (hgt w 4) 0 && !Nat.beq (hgt w 0) 6
/-- Words with 11 in, 1 out. -/
def isP (w : List ℕ) : Bool := Nat.beq (hgt w 0) 6 && !Nat.beq (hgt w 4) 0

theorem isB_iff (v : Fin n) : isB (rootWord c v) = true ↔ v ∈ srcCup7 c ∩ srcCap6 c := by
  rw [Finset.mem_inter, ← col_four_iff c nc oct, ← not_not (a := v ∈ srcCap6 c), ← col_zero_iff c nc oct]
  simp [isB, rootWord, ← Bool.not_eq_true]

theorem isP_iff (v : Fin n) : isP (rootWord c v) = true ↔ v ∈ sectorO c := by
  classical
  rw [sectorO, Finset.mem_compl, Finset.mem_union, not_or, ← col_four_iff c nc oct, ← col_zero_iff c nc oct]
  simp [isP, rootWord, ← Bool.not_eq_true, and_comm]

/-- **Theorem B.** The sets `K`, `V`, `L`, their words, the inequalities (B3)-(B6), and the hybrid system (B2). In case
`K = ∅` the sets `V` and `L` are empty too, and (B3), (B4) say `b ≤ 54`, `p ≤ 94`. -/
theorem theoremB (h66 : N66Bound 54) (h67 : N67Bound 94) :
    ∃ K V L : Finset (Fin n), K = lockOwners c ∧
      (∀ v ∈ K, hgt (rootWord c v) 0 = 5 ∧ hgt (rootWord c v) 4 = 0) ∧
      (∀ v ∈ V, hgt (rootWord c v) 0 = 5 ∧ hgt (rootWord c v) 4 ≠ 0) ∧
      (∀ v ∈ L, hgt (rootWord c v) 0 = 6 ∧ hgt (rootWord c v) 1 ≠ 6) ∧
      (Finset.univ.filter fun v => isB (rootWord c v) = true).card ≤ 54 + K.card ∧
      (Finset.univ.filter fun v => isP (rootWord c v) = true).card + K.card + V.card ≤
        94 + (L.filter fun v => isP (rootWord c v) = true).card ∧
      L.card ≤ K.card ∧ L.card ≤ V.card ∧ (K.Nonempty → L.Nonempty) ∧ (K = ∅ → V = ∅ ∧ L = ∅) ∧
      LSys (restrict c Lᶜ) 5 6
        (fun v => (fun x => if x ∈ K ∪ V then raise 1 6 (rootWord c x) else rootWord c x) (Lᶜ.orderEmbOfFin rfl v))
        (fun u v => ((outLabel c (Lᶜ.orderEmbOfFin rfl u) (Lᶜ.orderEmbOfFin rfl v)).1 - 1,
          (outLabel c (Lᶜ.orderEmbOfFin rfl u) (Lᶜ.orderEmbOfFin rfl v)).2)) := by
  classical
  set K := lockOwners c with hK
  set V := penultUnion c nc oct with hV
  set L := lockSet c nc oct with hL
  have eB : (Finset.univ.filter fun v => isB (rootWord c v) = true) = srcCup7 c ∩ srcCap6 c := by
    ext v; simp only [Finset.mem_filter, Finset.mem_univ, true_and, isB_iff c nc oct]
  have eP : (Finset.univ.filter fun v => isP (rootWord c v) = true) = sectorO c := by
    ext v; simp only [Finset.mem_filter, Finset.mem_univ, true_and, isP_iff c nc oct]
  have eL : (L.filter fun v => isP (rootWord c v) = true) = (sectorO c ∪ K ∪ V) ∩ L := by
    ext v
    simp only [Finset.mem_filter, isP_iff c nc oct, Finset.mem_inter, Finset.mem_union]
    constructor
    · rintro ⟨h1, h2⟩; exact ⟨Or.inl (Or.inl h2), h1⟩
    · rintro ⟨(h | h) | h, h2⟩
      · exact ⟨h2, h⟩
      · have := (lemma2_K c nc oct h).1; have := (lemma2_L c nc oct h2).1; omega
      · have := (lemma2_V c nc oct h).1; have := (lemma2_L c nc oct h2).1; omega
  have disOK : Disjoint (sectorO c) K := Finset.disjoint_left.mpr fun v h h' => by
    have := (lemma2_K c nc oct h').1
    simp only [sectorO, Finset.mem_compl, Finset.mem_union, not_or] at h
    have := (col_zero_iff c nc oct v).mpr h.2; omega
  have disOV : Disjoint (sectorO c) V := Finset.disjoint_left.mpr fun v h h' => by
    have := (lemma2_V c nc oct h').1
    simp only [sectorO, Finset.mem_compl, Finset.mem_union, not_or] at h
    have := (col_zero_iff c nc oct v).mpr h.2; omega
  have disKV : Disjoint K V := Finset.disjoint_left.mpr fun v h h' =>
    (lemma2_V c nc oct h').2 (lemma2_K c nc oct h).2
  refine ⟨K, V, L, rfl, ?_, ?_, ?_, ?_, ?_, Finset.card_image_le, ?_, fun h => h.image _, ?_, ?_⟩
  · intro v hv; simpa [hgt_rootWord] using lemma2_K c nc oct hv
  · intro v hv; simpa [hgt_rootWord] using lemma2_V c nc oct hv
  · intro v hv; simpa [hgt_rootWord] using lemma2_L c nc oct hv
  · -- (B3)
    have h1 : (domainI c).card ≤ 54 := domainI_card_le h66 c nc oct
    have h2 := Finset.card_sdiff_add_card_eq_card (s := K) (t := srcCup7 c ∩ srcCap6 c) (Finset.filter_subset _ _)
    rw [eB]; rw [domainI, ← hK] at h1; omega
  · -- (B4)
    have h1 : (domainY c nc oct).card ≤ 94 := domainY_card_le h67 c nc oct
    have h2 := Finset.card_sdiff_add_card_inter (sectorO c ∪ K ∪ V) L
    have h3 : (sectorO c ∪ K ∪ V).card = (sectorO c).card + K.card + V.card := by
      rw [Finset.card_union_of_disjoint (Finset.disjoint_union_left.mpr ⟨disOV, disKV⟩),
        Finset.card_union_of_disjoint disOK]
    rw [domainY, ← hK, ← hV, ← hL] at h1
    rw [eP, eL]; omega
  · -- `|L| ≤ |V|`
    have h : V.card = ∑ q ∈ L, (penultSet c nc oct q).card :=
      Finset.card_biUnion (penultSet_pairwiseDisjoint c nc oct)
    rw [h, Finset.card_eq_sum_ones]
    exact Finset.sum_le_sum fun q hq => Finset.Nonempty.card_pos (penultSet_nonempty c nc oct hq)
  · intro h
    have hL0 : L = ∅ := by rw [hL, lockSet, ← hK, h, Finset.image_empty]
    exact ⟨by rw [hV, penultUnion, ← hL, hL0, Finset.biUnion_empty], hL0⟩
  · -- (B2): Theorem A for the first column
    refine (root_system c nc oct).raise 1 (by omega) L (K ∪ V) fun u hu v uv h => ?_
    obtain ⟨r3, r4, r5, r6, cap, hr⟩ := first_column_cap c nc uv h
    rcases Finset.mem_union.mp hu with hu | hu
    · have e := (lockOf_spec c nc oct hu).2.1 v.val r3 r4 r5 r6 cap hr
      rw [show v = lockOf c nc oct u from Fin.ext e]
      exact Finset.mem_image_of_mem _ hu
    · obtain ⟨q, hq, huq⟩ := Finset.mem_biUnion.mp hu
      have e := (penult_props c nc oct hq huq).2.2.2 v.val r3 r4 r5 r6 cap hr
      rw [show v = q from Fin.ext e]; exact hq

end Heights

end TwoCase
