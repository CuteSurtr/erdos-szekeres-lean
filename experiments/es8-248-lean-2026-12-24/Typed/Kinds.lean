import Typed.Delete

/-!
# Types of points

`typing_all`, `typing_exists`: Theorem B (`TwoCase/Lock.lean`) as a function `kd` that gives every point its kind (`K` lock owners, `V` last-but-one points,
`L` lock points, `o` the others), with what the count needs: the conditions on the two words, (B3), (B4), `|L| ≤ |K|`, `|L| ≤ |V|`.
`compat_ok`: incoming word ≤ outgoing word letterwise; in heights `hgt o j + hgt i (4 - j) ≥ 6`.
-/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.Subsets ErdosSzekeres.Omission.ResidualRanks
  L13.WordDeletion ES301Rows ES8H3

namespace TwoCase.Typed

deriving instance DecidableEq for Kind

variable {n : ℕ}

/-! ### The mirror image exchanges the two words -/

theorem rootWord_mirror (c : Configuration n) (v : Fin n) : rootWord (horizReflect c) v.rev = inWord c v := rfl

theorem inWord_mirror (c : Configuration n) (v : Fin n) : inWord (horizReflect c) v.rev = rootWord c v := by
  rw [inWord, horizReflect_horizReflect, Fin.rev_rev]

/-! ### Conditions on a type -/

/-- Incoming word `i` and outgoing word `o` of one point: no 7-cap and no 8-cup through the point. -/
def compat (i o : List ℕ) : Bool :=
  Nat.ble 6 (hgt o 0 + hgt i 4) && Nat.ble 6 (hgt o 1 + hgt i 3) && Nat.ble 6 (hgt o 2 + hgt i 2) &&
    Nat.ble 6 (hgt o 3 + hgt i 1) && Nat.ble 6 (hgt o 4 + hgt i 0)

/-- What the kind says about the two words. `hgt i 4 ≤ 1`: the point ends a 6-cup; `= 0`: it ends a 7-cup. -/
def kindOK (k : Kind) (i o : List ℕ) : Bool :=
  match k with
  | .o => !isB o || Nat.ble 2 (hgt i 4)
  | .K => Nat.beq (hgt o 0) 5 && Nat.beq (hgt o 4) 0 && Nat.ble (hgt i 4) 1
  | .V => Nat.beq (hgt o 0) 5 && !Nat.beq (hgt o 4) 0 && Nat.ble (hgt i 4) 1
  | .L => Nat.beq (hgt o 0) 6 && !Nat.beq (hgt o 1) 6 && Nat.beq (hgt i 4) 0

/-- Number of points of kind `k`. -/
def cnt (kd : Fin n → Kind) (k : Kind) : ℕ := (Finset.univ.filter fun v => kd v = k).card

structure Typing (c : Configuration n) (kd : Fin n → Kind) : Prop where
  lock : Lock c kd
  ok (v) : kindOK (kd v) (inWord c v) (rootWord c v) = true
  b3 : (Finset.univ.filter fun v => isB (rootWord c v) = true).card ≤ 54 + cnt kd .K
  b4 : (Finset.univ.filter fun v => isP (rootWord c v) = true).card + cnt kd .K + cnt kd .V ≤
    94 + (Finset.univ.filter fun v => kd v = .L ∧ isP (rootWord c v) = true).card
  lk : cnt kd .L ≤ cnt kd .K
  lv : cnt kd .L ≤ cnt kd .V

section Main

variable (c : Configuration n) (nc : ¬ c.HasCap 7) (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))

include nc oct in
theorem compat_ok (v : Fin n) : compat (inWord c v) (rootWord c v) = true := by
  have key {j : ℕ} (hj : j < 5) : 6 ≤ hgt (rootWord c v) j + hgt (inWord c v) (4 - j) := by
    by_contra h
    obtain ⟨y, vy, yn, a1, a2⟩ := (lt_out c v hj (Nat.succ_le_succ (Nat.zero_le _)) (by omega)).mp
      (Nat.lt_succ_self (hgt (rootWord c v) j))
    obtain ⟨q, vq, qn, b1, b2⟩ := (lt_out (horizReflect c) v.rev (i := 4 - j) (b := hgt (inWord c v) (4 - j) + 1) (by omega)
      (by omega) (by omega)).mp (Nat.lt_succ_self _)
    cases hc : c.cup (n - 1 - q) v y with
    | false => have := seam_cap c nc vq qn vy yn hc; omega
    | true => have := seam_cup c oct vq qn vy yn hc; omega
  simp only [compat, Bool.and_eq_true, Nat.ble_eq]
  exact ⟨⟨⟨⟨key (j := 0) (by omega), key (j := 1) (by omega)⟩, key (j := 2) (by omega)⟩, key (j := 3) (by omega)⟩,
    key (j := 4) (by omega)⟩

/-- The point ends a 6-cup iff the letter 1 or 2 is in the word of the mirror image. -/
theorem in_four_iff (v : Fin n) : hgt (inWord c v) 4 < 2 ↔ ∃ u, ActualRanks.EndingPath c.cup true u v.val 6 := by
  have e := endCup6_horizReflect_iff (horizReflect c) true v
  rw [horizReflect_horizReflect] at e
  rw [e, inWord, lt_out (horizReflect c) v.rev (by omega) (by omega) (by omega)]
  constructor
  · rintro ⟨y, vy, yn, _, h⟩; exact ⟨y, truncate (rank_attained n _ true _ _ vy yn) 6 (by omega) (by omega)⟩
  · rintro ⟨w, p⟩
    have b := path_bounds p
    exact ⟨w, b.2.2.1, b.2.2.2, rank_two b.2.2.1 b.2.2.2, rank_ge p⟩

include nc oct in
/-- The last point of a 7-cup. -/
theorem in_four_zero {v : Fin n} {a1 a2 a3 a4 a5 a6 : ℕ}
    (h : (ActualRanks.colorConfig c.cup true).Cup [a1, a2, a3, a4, a5, a6, v.val]) : hgt (inWord c v) 4 = 0 := by
  have m : v.rev ∈ srcCup7 (horizReflect c) :=
    (mem_srcCup7_horizReflect_iff c v.rev).mpr ⟨a1, a2, a3, a4, a5, a6, by rwa [Fin.rev_rev]⟩
  have := (col_four_iff (horizReflect c) (fun h => nc ((horizReflect_hasCap_iff c).mp h)) (horizReflect_no_gon c oct) v.rev).mpr m
  rw [inWord, hgt_rootWord, if_pos (by omega)]; exact this

include nc oct in
/-- The kinds are the sets `K`, `V`, `L`. -/
theorem typing_all (h66 : N66Bound 54) (h67 : N67Bound 94) :
    ∃ kd : Fin n → Kind, Typing c kd ∧ (∀ v, kd v = .L ↔ v ∈ lockSet c nc oct) ∧ (∀ v, kd v = .K ↔ v ∈ lockOwners c) ∧
      ∀ v, kd v = .V ↔ v ∈ penultUnion c nc oct := by
  classical
  set K := lockOwners c with hK
  set V := penultUnion c nc oct with hV
  set L := lockSet c nc oct with hL
  have wK {v} (h : v ∈ K) := lemma2_K c nc oct h
  have wV {v} (h : v ∈ V) := lemma2_V c nc oct h
  have wL {v} (h : v ∈ L) := lemma2_L c nc oct h
  have KV {v} (h : v ∈ K) : v ∉ V := fun h' => (wV h').2 (wK h).2
  have KL {v} (h : v ∈ K) : v ∉ L := fun h' => by have := (wK h).1; have := (wL h').1; omega
  have VL {v} (h : v ∈ V) : v ∉ L := fun h' => by have := (wV h).1; have := (wL h').1; omega
  let kd : Fin n → Kind := fun v => if v ∈ K then .K else if v ∈ V then .V else if v ∈ L then .L else .o
  have eK (v) : kd v = .K ↔ v ∈ K := by
    simp only [kd]; split
    · simp_all
    · split
      · simp_all
      · split <;> simp_all
  have eV (v) : kd v = .V ↔ v ∈ V := by
    simp only [kd]; split
    · next h => simp [KV h]
    · split
      · simp_all
      · split <;> simp_all
  have eL (v) : kd v = .L ↔ v ∈ L := by
    simp only [kd]; split
    · next h => simp [KL h]
    · split
      · next h => simp [VL h]
      · split <;> simp_all
  have cK : cnt kd .K = K.card := by simp only [cnt, eK, Finset.filter_mem_eq_inter, Finset.univ_inter]
  have cV : cnt kd .V = V.card := by simp only [cnt, eV, Finset.filter_mem_eq_inter, Finset.univ_inter]
  have cL : cnt kd .L = L.card := by simp only [cnt, eL, Finset.filter_mem_eq_inter, Finset.univ_inter]
  have eB : (Finset.univ.filter fun v => isB (rootWord c v) = true) = srcCup7 c ∩ srcCap6 c := by
    ext v; simp only [Finset.mem_filter, Finset.mem_univ, true_and, isB_iff c nc oct]
  have eP : (Finset.univ.filter fun v => isP (rootWord c v) = true) = sectorO c := by
    ext v; simp only [Finset.mem_filter, Finset.mem_univ, true_and, isP_iff c nc oct]
  have notO {v} (h : outCol c v 0 = 5) : v ∉ sectorO c := fun h' => by
    simp only [sectorO, Finset.mem_compl, Finset.mem_union, not_or] at h'
    have := (col_zero_iff c nc oct v).mpr h'.2; omega
  have eLP : (Finset.univ.filter fun v => kd v = .L ∧ isP (rootWord c v) = true) = (sectorO c ∪ K ∪ V) ∩ L := by
    ext v
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, eL, isP_iff c nc oct, Finset.mem_inter, Finset.mem_union]
    constructor
    · rintro ⟨h1, h2⟩; exact ⟨Or.inl (Or.inl h2), h1⟩
    · rintro ⟨(h | h) | h, h2⟩
      exacts [⟨h2, h⟩, absurd h2 (KL h), absurd h2 (VL h)]
  refine ⟨kd, ⟨⟨fun {u v} uv h0 hu => ?_⟩, fun v => ?_, ?_, ?_, ?_, ?_⟩, eL, eK, eV⟩
  · obtain ⟨r3, r4, r5, r6, cap, hr⟩ := first_column_cap c nc uv (by change (lab c u v).1 < 1; omega)
    rw [eK, eV] at hu
    rw [eL]
    rcases hu with hu | hu
    · have e := (lockOf_spec c nc oct hu).2.1 v.val r3 r4 r5 r6 cap hr
      rw [show v = lockOf c nc oct u from Fin.ext e]
      exact Finset.mem_image_of_mem _ hu
    · obtain ⟨q, hq, huq⟩ := Finset.mem_biUnion.mp hu
      have e := (penult_props c nc oct hq huq).2.2.2 v.val r3 r4 r5 r6 cap hr
      rw [show v = q from Fin.ext e]; exact hq
  · have r0 : hgt (rootWord c v) 0 = outCol c v 0 := rfl
    have r1 : hgt (rootWord c v) 1 = outCol c v 1 := rfl
    have r4 : hgt (rootWord c v) 4 = outCol c v 4 := rfl
    cases h : kd v with
    | o =>
      have hn : v ∉ K := fun h' => by rw [← eK, h] at h'; simp at h'
      simp only [kindOK, Bool.or_eq_true, Bool.not_eq_true', Nat.ble_eq]
      by_cases hb : isB (rootWord c v) = true
      · right
        by_contra h2
        exact hn (Finset.mem_filter.mpr ⟨(isB_iff c nc oct v).mp hb, (in_four_iff c v).mp (by omega)⟩)
      · left; simpa using hb
    | K =>
      have hv := (eK v).mp h
      have e6 := (in_four_iff c v).mpr (Finset.mem_filter.mp hv).2
      have w := wK hv
      simp only [kindOK, Bool.and_eq_true, Nat.beq_eq, Nat.ble_eq, r0, r4]
      exact ⟨w, by omega⟩
    | V =>
      have hv := (eV v).mp h
      have w := wV hv
      obtain ⟨q, hq, hvq⟩ := Finset.mem_biUnion.mp hv
      simp only [penultSet, dif_pos hq, Finset.mem_filter, Finset.mem_univ, true_and] at hvq
      obtain ⟨a, b, d, u, cup⟩ := hvq
      simp only [Config.Cup.cons3, Config.Cup.pair, ActualRanks.colorConfig] at cup
      obtain ⟨h12, c1, h23, c2, h34, c3, h45, c4, h56, _, _⟩ := cup
      have e6 := (in_four_iff c v).mpr ⟨u, .step (.step (.step (.step (.pair h12) h23 c1) h34 c2) h45 c3) h56 c4⟩
      simp only [kindOK, Bool.and_eq_true, Bool.not_eq_true', Nat.beq_eq, Nat.ble_eq, r0, r4]
      exact ⟨⟨w.1, by rw [← Bool.not_eq_true, Nat.beq_eq]; exact w.2⟩, by omega⟩
    | L =>
      have hv := (eL v).mp h
      have w := wL hv
      obtain ⟨s, hs, rfl⟩ := Finset.mem_image.mp hv
      obtain ⟨_, _, ⟨a, b, d, x, u, cup⟩, _⟩ := lockOf_spec c nc oct hs
      simp only [kindOK, Bool.and_eq_true, Bool.not_eq_true', Nat.beq_eq, r0, r1]
      exact ⟨⟨w.1, by rw [← Bool.not_eq_true, Nat.beq_eq]; exact w.2⟩, in_four_zero c nc oct cup⟩
  · -- (B3)
    have h1 : (domainI c).card ≤ 54 := domainI_card_le h66 c nc oct
    have h2 := Finset.card_sdiff_add_card_eq_card (s := K) (t := srcCup7 c ∩ srcCap6 c) (Finset.filter_subset _ _)
    rw [eB, cK]; rw [domainI, ← hK] at h1; omega
  · -- (B4)
    have h1 : (domainY c nc oct).card ≤ 94 := domainY_card_le h67 c nc oct
    have h2 := Finset.card_sdiff_add_card_inter (sectorO c ∪ K ∪ V) L
    have disOK : Disjoint (sectorO c) K := Finset.disjoint_left.mpr fun v h h' => notO (wK h').1 h
    have disOV : Disjoint (sectorO c) V := Finset.disjoint_left.mpr fun v h h' => notO (wV h').1 h
    have disKV : Disjoint K V := Finset.disjoint_left.mpr fun v h h' => KV h h'
    have h3 : (sectorO c ∪ K ∪ V).card = (sectorO c).card + K.card + V.card := by
      rw [Finset.card_union_of_disjoint (Finset.disjoint_union_left.mpr ⟨disOV, disKV⟩),
        Finset.card_union_of_disjoint disOK]
    rw [domainY, ← hK, ← hV, ← hL] at h1
    rw [eP, eLP, cK, cV]; omega
  · rw [cL, cK]; exact Finset.card_image_le
  · have h : V.card = ∑ q ∈ L, (penultSet c nc oct q).card :=
      Finset.card_biUnion (penultSet_pairwiseDisjoint c nc oct)
    rw [cL, cV, h, Finset.card_eq_sum_ones]
    exact Finset.sum_le_sum fun q hq => Finset.Nonempty.card_pos (penultSet_nonempty c nc oct hq)

include nc oct in
/-- The points of kind `L` are the lock points. -/
theorem typing_lock (h66 : N66Bound 54) (h67 : N67Bound 94) :
    ∃ kd : Fin n → Kind, Typing c kd ∧ ∀ v, kd v = .L ↔ v ∈ lockSet c nc oct :=
  (typing_all c nc oct h66 h67).imp fun _ h => ⟨h.1, h.2.1⟩

include nc oct in
theorem typing_exists (h66 : N66Bound 54) (h67 : N67Bound 94) : ∃ kd : Fin n → Kind, Typing c kd :=
  (typing_lock c nc oct h66 h67).imp fun _ h => h.1

end Main

end TwoCase.Typed

#print axioms TwoCase.Typed.compat_ok
#print axioms TwoCase.Typed.typing_all
#print axioms TwoCase.Typed.typing_lock
#print axioms TwoCase.Typed.typing_exists
