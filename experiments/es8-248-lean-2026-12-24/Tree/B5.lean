import Tree.Reverse

/-!
# Caps for sets of rows, and the cap B5

`RowSetCap A B R m`: in every labelled system of the box `A × B` on real points without convex octagon, the points whose
words all lie in the rows `R_C`, `C ∈ R`, number at most `m`. It has the shape of `WindowCap`.
-/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.Subsets L13.WordDeletion ES301Rows ES8H3

namespace TwoCase

def RowSetCap (A B : ℕ) (R : Finset (Finset ℕ)) (m : ℕ) : Prop :=
  ∀ (n : ℕ) (c : Configuration n) (s : Fin n → List Bool) (f : Fin n → Fin n → ℕ × ℕ),
    ¬ HasConvexNGon 8 (Finset.univ.image c.point) →
    Admissible (· < ·) (fun u v z : Fin n => c.cup u v z = false) (fun u v z : Fin n => c.cup u v z = true) s A B f →
    (∀ v, ∃ C ∈ R, InRow (A + B) C (letters (s v))) → n ≤ m

/-- **The input B5** (23 points). Root box, `D` two letters of `{2, …, 6}`: the five rows `D + {7,9}`,
`D + {7,10}`, `D + {8,9}`, `D + {8,10}`, `D + {9,10}` hold at most 23 points. -/
def B5Cap : Prop :=
  ∀ D : Finset ℕ, D.card = 2 → D ⊆ Finset.Icc 2 6 →
    RowSetCap 5 6 (({{7, 9}, {7, 10}, {8, 9}, {8, 10}, {9, 10}} : Finset (Finset ℕ)).image (D ∪ ·)) 23

/-- Membership test: rows `D7 + {9 or 10}`, `D8 + {9 or 10}`, `D9 + 10`. -/
def inB5 (D : List ℕ) (w : List ℕ) : Bool :=
  inWin 11 (7 :: D) 9 2 w || inWin 11 (8 :: D) 9 2 w || inWin 11 (9 :: D) 10 1 w

theorem B5Cap.valid (H : B5Cap) {D : List ℕ} (nd : D.Nodup) (hl : D.length = 2) (hD : ∀ d ∈ D, 2 ≤ d ∧ d ≤ 6) :
    Valid 5 6 (inB5 D) 23 := by
  intro n c w f oct S hw
  refine H D.toFinset (by rw [List.toFinset_card_of_nodup nd, hl])
    (fun d hd => Finset.mem_Icc.mpr (hD d (List.mem_toFinset.mp hd))) n c _ _ oct S.admissible fun v => ?_
  rw [letters_path (S.word v)]
  have sound (x a k : ℕ) (hx : 7 ≤ x ∧ x < a) (ha : a + k ≤ 11) (hk : 0 < k)
      (h : inWin (5 + 6) (x :: D) a k (w v) = true) :
      ∃ y ∈ Finset.Ico a (a + k), InRow (5 + 6) (insert y (x :: D).toFinset) (lets (w v)).toFinset := by
    refine inWin_sound (S.word v) hk (List.nodup_cons.mpr ⟨fun h => by have := hD x h; omega, nd⟩) (by simp [hl]) ?_ ?_ ?_ h
    · intro d hd
      rcases List.mem_cons.mp (List.mem_toFinset.mp hd) with rfl | hd
      · exact Finset.mem_Icc.mpr (by omega)
      · have := hD d hd; exact Finset.mem_Icc.mpr (by omega)
    · intro d hd; have := Finset.mem_Ico.mp hd; exact Finset.mem_Icc.mpr (by omega)
    · refine Finset.disjoint_left.mpr fun d hd hd' => ?_
      have := Finset.mem_Ico.mp hd'
      rcases List.mem_cons.mp (List.mem_toFinset.mp hd) with rfl | hd
      · omega
      · have := hD d hd; omega
  have key (x y : ℕ) (h : ({x, y} : Finset ℕ) ∈ ({{7, 9}, {7, 10}, {8, 9}, {8, 10}, {9, 10}} : Finset (Finset ℕ)))
      (r : InRow (5 + 6) (insert y (x :: D).toFinset) (lets (w v)).toFinset) :
      ∃ C ∈ ({{7, 9}, {7, 10}, {8, 9}, {8, 10}, {9, 10}} : Finset (Finset ℕ)).image (D.toFinset ∪ ·),
        InRow (5 + 6) C (lets (w v)).toFinset := by
    refine ⟨_, Finset.mem_image_of_mem _ h, ?_⟩
    have e : D.toFinset ∪ {x, y} = insert y (x :: D).toFinset := by ext l; simp; tauto
    rwa [e]
  have h := hw v
  simp only [inB5, Bool.or_eq_true] at h
  rcases h with (h | h) | h
  · obtain ⟨y, hy, r⟩ := sound 7 9 2 (by omega) (by omega) (by omega) h
    obtain rfl | rfl : y = 9 ∨ y = 10 := by have := Finset.mem_Ico.mp hy; omega
    exacts [key 7 9 (by decide) r, key 7 10 (by decide) r]
  · obtain ⟨y, hy, r⟩ := sound 8 9 2 (by omega) (by omega) (by omega) h
    obtain rfl | rfl : y = 9 ∨ y = 10 := by have := Finset.mem_Ico.mp hy; omega
    exacts [key 8 9 (by decide) r, key 8 10 (by decide) r]
  · obtain ⟨y, hy, r⟩ := sound 9 10 1 (by omega) (by omega) (by omega) h
    obtain rfl : y = 10 := by have := Finset.mem_Ico.mp hy; omega
    exact key 9 10 (by decide) r

end TwoCase
