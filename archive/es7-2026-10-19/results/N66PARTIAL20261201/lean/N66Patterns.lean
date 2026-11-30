import LemmaZ

/-! The extremal six-hole supports permitted by the geometric octagon cycles inside Z. -/
open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks
set_option maxRecDepth 100000
set_option maxHeartbeats 18000000
namespace OmissionN66Patterns

private def cycles : List (List (Fin 252)) := [
  [1, 7, 13, 22, 34, 25, 17, 11],
  [1, 7, 20, 31, 46, 35, 26, 11],
  [2, 7, 29, 42, 60, 47, 26, 17],
  [3, 13, 20, 43, 61, 48, 36, 11],
  [4, 7, 29, 42, 60, 47, 35, 25],
  [4, 7, 40, 55, 75, 47, 35, 25],
  [5, 13, 20, 31, 46, 35, 26, 17],
  [5, 13, 20, 43, 61, 48, 36, 17],
  [5, 13, 29, 42, 60, 47, 26, 17],
  [5, 13, 29, 57, 77, 62, 36, 17],
  [6, 22, 31, 43, 79, 63, 49, 11],
  [8, 13, 40, 72, 93, 62, 48, 25],
  [9, 20, 29, 57, 77, 62, 36, 26],
  [9, 20, 29, 73, 94, 78, 36, 26],
  [10, 22, 31, 43, 61, 48, 36, 17],
  [10, 22, 42, 57, 96, 80, 49, 17],
  [14, 20, 40, 72, 93, 62, 48, 35],
  [14, 20, 40, 90, 112, 78, 48, 35],
  [15, 22, 42, 57, 96, 80, 63, 25],
  [15, 22, 55, 72, 93, 62, 48, 25],
  [15, 22, 55, 72, 114, 80, 63, 25],
  [16, 31, 42, 57, 96, 80, 49, 26],
  [16, 31, 42, 73, 115, 97, 49, 26],
  [21, 29, 40, 108, 130, 78, 62, 47],
  [23, 31, 42, 73, 115, 97, 63, 35],
  [23, 31, 55, 72, 114, 80, 63, 35],
  [23, 31, 55, 90, 112, 78, 48, 35],
  [24, 43, 57, 73, 134, 116, 49, 36],
  [32, 42, 55, 90, 112, 78, 62, 47],
  [32, 42, 55, 90, 133, 97, 80, 47],
  [32, 42, 55, 108, 151, 97, 80, 47],
  [33, 43, 57, 73, 115, 97, 63, 48],
  [33, 43, 72, 90, 133, 97, 63, 48],
  [33, 43, 72, 90, 153, 116, 63, 48],
  [44, 57, 72, 90, 153, 116, 80, 62],
  [44, 57, 72, 108, 151, 97, 80, 62],
  [58, 73, 90, 108, 187, 116, 97, 78]]

/-- The surviving six-element subsets of the seventy N66 ranks. -/
def patterns : List (List (Fin 252)) := [
  [13, 31, 47, 57, 72, 78],
  [17, 35, 43, 62, 73, 80],
  [20, 25, 31, 47, 57, 90],
  [22, 26, 35, 43, 62, 97],
  [22, 31, 43, 47, 62, 78],
  [22, 31, 47, 48, 57, 73],
  [22, 31, 47, 48, 57, 78],
  [22, 31, 47, 48, 62, 73],
  [22, 35, 42, 43, 62, 73],
  [22, 35, 42, 43, 62, 78],
  [22, 35, 42, 48, 57, 78],
  [22, 35, 42, 48, 62, 73],
  [22, 35, 47, 48, 57, 73],
  [25, 31, 42, 43, 62, 78],
  [25, 31, 42, 48, 57, 78],
  [25, 31, 42, 48, 62, 73],
  [25, 31, 47, 48, 57, 73],
  [25, 31, 47, 48, 57, 78],
  [25, 35, 42, 43, 57, 78],
  [25, 35, 42, 43, 62, 73],
  [25, 35, 42, 43, 62, 78],
  [25, 35, 43, 47, 57, 73]]

private def listed (H : Finset (Fin 252)) := patterns.any fun p => decide (p.toFinset = H)

/-- Search for an unlisted transversal extending the choices made so far. An early cover conservatively stays open. -/
private def escape : Nat → List (List (Fin 252)) → List (Fin 252) → Bool
  | 0, rows, chosen => rows.isEmpty && !(listed chosen.toFinset)
  | _ + 1, [], _ => true
  | k + 1, r :: rs, chosen => r.any fun x =>
      escape k (rs.filter fun q => !(q.contains x)) (x :: chosen)

private theorem escape_of {k : Nat} {rest : Finset (Fin 252)}
    {rows : List (List (Fin 252))} {chosen : List (Fin 252)}
    (bound : rest.card ≤ k) (hit : ∀ r ∈ rows, ∃ i ∈ r, i ∈ rest)
    (outside : listed (chosen.toFinset ∪ rest) = false) : escape k rows chosen = true := by
  induction k generalizing rest rows chosen with
  | zero =>
    have empty : rest = ∅ := Finset.card_eq_zero.mp (by omega)
    subst rest
    cases rows with
    | nil => simpa [escape] using outside
    | cons r rs =>
      obtain ⟨_, _, h⟩ := hit r (by simp)
      simp at h
  | succ k ih =>
    cases rows with
    | nil => rfl
    | cons r rs =>
      obtain ⟨x, hxr, hx⟩ := hit r (by simp)
      apply List.any_eq_true.mpr
      refine ⟨x, hxr, ih (rest := rest.erase x) (by rw [Finset.card_erase_of_mem hx]; omega) ?_ ?_⟩
      · intro q hq
        obtain ⟨mem, neg⟩ := List.mem_filter.mp hq
        have absent : x ∉ q := by simpa using neg
        obtain ⟨y, hy, hrest⟩ := hit q (by simp [mem])
        exact ⟨y, hy, Finset.mem_erase.mpr ⟨fun eq => absent (eq ▸ hy), hrest⟩⟩
      · have same : (x :: chosen).toFinset ∪ rest.erase x = chosen.toFinset ∪ rest := by
          ext j
          by_cases eq : j = x
          · subst j; simp [hx]
          · simp [eq]
        simpa only [same] using outside

private theorem geometry : ∀ r ∈ cycles,
    CycleValid r ∧ r.length = 8 ∧ ∀ i ∈ r, i.val ∈ OmissionZRow.zIndices := by
  decide +kernel

private theorem exhaustive : escape 6 cycles [] = false := by decide +kernel

/-- Every balanced, octagon-free configuration missing at most six Z ranks has one of the 22 literal omission sets. -/
theorem classified {n : ℕ} (c : Configuration n) (cap : ¬ c.HasCap 7) (cup : ¬ c.HasCup 7)
    (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) (low : (OmissionZRow.Z \ c.occupied cap cup).card ≤ 6) :
    ∃ p ∈ patterns, p.toFinset = OmissionZRow.Z \ c.occupied cap cup := by
  let H := OmissionZRow.Z \ c.occupied cap cup
  have hit : ∀ r ∈ cycles, ∃ i ∈ r, i ∈ H := by
    intro r hr
    obtain ⟨valid, len, inside⟩ := geometry r hr
    have missing := c.list_cycle_hole_bound cap cup oct r valid
    rw [len] at missing
    obtain ⟨i, hi⟩ := Finset.card_pos.mp (show 0 < (r.toFinset \ c.occupied cap cup).card by omega)
    obtain ⟨inRow, out⟩ := Finset.mem_sdiff.mp hi
    have mem : i ∈ r := by simpa using inRow
    exact ⟨i, mem, Finset.mem_sdiff.mpr ⟨(OmissionZRow.Z_eq i).mpr (inside _ mem), out⟩⟩
  have ok : listed H = true := by
    cases h : listed H with
    | true => rfl
    | false =>
      have bad := escape_of (chosen := []) (k := 6) (rest := H) low hit (by simpa using h)
      rw [exhaustive] at bad
      contradiction
  obtain ⟨p, hp, hmatch⟩ := List.any_eq_true.mp ok
  exact ⟨p, hp, of_decide_eq_true hmatch⟩

/-- With no six-cap and no six-cup, every occupied state is one of the seventy N66 states. -/
private theorem occupied_subset {n : ℕ} (c : Configuration n) (cap6 : ¬ c.HasCap 6)
    (cup6 : ¬ c.HasCup 6) (cap7 : ¬ c.HasCap 7) (cup7 : ¬ c.HasCup 7) :
    c.occupied cap7 cup7 ⊆ OmissionZRow.Z := by
  intro i hi
  obtain ⟨v, _, rfl⟩ := Finset.mem_image.mp hi
  have labels4 : ∀ u < v.val, (labels c.cup u v).1 ≤ 4 ∧ (labels c.cup u v).2 ≤ 4 := by
    intro u hu
    have a := rank_lt_of_avoids n c.cup false 6 (by omega) (c.avoids_of_noCap cap6) u v hu v.isLt
    have b := rank_lt_of_avoids n c.cup true 6 (by omega) (c.avoids_of_noCup cup6) u v hu v.isLt
    simp only [labels]; omega
  have h0 : column c.cup v 0 ≤ 4 := by
    unfold column
    apply Finset.sup_le
    intro u hu
    have h := (labels4 _ (Finset.mem_range.mp hu)).2
    split_ifs <;> omega
  have h4 : column c.cup v 4 = 0 := by
    apply Nat.eq_zero_of_le_zero
    unfold column
    apply Finset.sup_le
    intro u hu
    have h := (labels4 _ (Finset.mem_range.mp hu)).1
    split_ifs <;> omega
  simp only [OmissionZRow.Z, Finset.mem_filter, Finset.mem_univ, true_and]
  rw [OmissionZRow.owner_profile c cap7 cup7 v]
  simpa [OmissionZRow.zProfile, List.ofFn_succ] using And.intro h0 h4

/-- At the geometric upper bound of 64 points, the missing ranks form one of the 22 specific patterns. -/
theorem extremal_64 (c : Configuration 64) (cap6 : ¬ c.HasCap 6) (cup6 : ¬ c.HasCup 6)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    ∃ (cap : ¬ c.HasCap 7) (cup : ¬ c.HasCup 7) (p : List (Fin 252)),
      p ∈ patterns ∧ p.toFinset = OmissionZRow.Z \ c.occupied cap cup := by
  have cap7 : ¬ c.HasCap 7 := by
    rintro ⟨f, hf, h⟩
    exact cap6 ⟨fun i : Fin 6 => f i.castSucc, hf.comp Fin.strictMono_castSucc,
      fun i j k hij hjk => h i.castSucc j.castSucc k.castSucc hij hjk⟩
  have cup7 : ¬ c.HasCup 7 := by
    rintro ⟨f, hf, h⟩
    exact cup6 ⟨fun i : Fin 6 => f i.castSucc, hf.comp Fin.strictMono_castSucc,
      fun i j k hij hjk => h i.castSucc j.castSucc k.castSucc hij hjk⟩
  have card := Finset.card_sdiff_add_card_eq_card (occupied_subset c cap6 cup6 cap7 cup7)
  rw [c.occupied_card, OmissionZRow.Z_card] at card
  obtain ⟨p, hp, eq⟩ := classified c cap7 cup7 noOct (by omega)
  exact ⟨cap7, cup7, p, hp, eq⟩

theorem pattern_count : (patterns.map List.toFinset).Nodup ∧ patterns.length = 22 ∧
    ∀ p ∈ patterns, p.toFinset.card = 6 := by decide +kernel

end OmissionN66Patterns

#print axioms OmissionN66Patterns.classified
#print axioms OmissionN66Patterns.pattern_count

#print axioms OmissionN66Patterns.extremal_64
