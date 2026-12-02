import LeanLB.Main
import LeanLB.Main7
import ErdosSzekeres.OrientationConvexity

/-!
# Centrally symmetric sets of `2^(k-2)` points without a convex `k`-gon, small `k` (RESULTS row C10)
-/

namespace Central

open ErdosSzekeres LeanLB Real

/-- Integer points symmetric about the origin, from the checks. -/
theorem of_rows (rows : List (List ℤ)) (N : List NP) (s : ℤ × ℤ) (B n : ℕ) (hB : 1 ≤ B) (hlen : N.length = n) (h3 : 3 ≤ n)
    (hlink : rows.map latXY = N.map (unshift s)) (hgp : gpOK N = true) (hchk : checkAll B N = true)
    (hclosed : ∀ w ∈ rows, negXY w ∈ rows) :
    ∃ S : Finset Point, S.card = n ∧ GeneralPosition S ∧ Invariant (rotAbout 0 (2 * Real.pi / 2)) S ∧ ¬ HasConvexNGon (B + 2) S := by
  have hl : rows.map intPoint = N.map (embed (1, 0) (0, 1) s) :=
    map_eq_of_link (lat := latXY) (g := unshift s) _ _ intPoint_eq (fun _ => rfl) hlink
  obtain ⟨hc, hg, hn⟩ := lowerBound_of_check (B := B) hB (by omega) hgp hchk (embed_scaling (1, 0) (0, 1) s (by norm_num))
  have hinv := invariant_of_rows (f := rotAbout 0 (2 * π / 2)) (P := intPoint) (R := negXY) rows
    (fun w => by rw [intPoint_eq, intPoint_eq, rot_two, latXY_negXY]) hclosed
  exact ⟨(rows.map intPoint).toFinset, by rw [hl, hc, hlen], by rw [hl]; exact hg, hinv, by rw [hl]; exact hn⟩

/-- `k = 5`: two squares. -/
def rowsK5 : List (List ℤ) := [[0, 1], [-1, 0], [0, -1], [1, 0], [-3, -1], [1, -3], [3, 1], [-1, 3]]
/-- `k = 6`: the 16 points of `SYMEVEN` (`k6_points.txt`). -/
def rowsK6 : List (List ℤ) := [[-3000000000, -27000000000], [-1000024661, -1000000007], [-1000008220, -999999997], [-999991779, -999999994], [-999975338, -999999993], [-1652, -403], [-1604, -400], [-1556, -399], [1556, 399], [1604, 400], [1652, 403], [999975338, 999999993], [999991779, 999999994], [1000008220, 999999997], [1000024661, 1000000007], [3000000000, 27000000000]]
/-- The same, translated. -/
def natK6 : List NP := [(0, 0), (1999975339, 25999999993), (1999991780, 26000000003), (2000008221, 26000000006), (2000024662, 26000000007), (2999998348, 26999999597), (2999998396, 26999999600), (2999998444, 26999999601), (3000001556, 27000000399), (3000001604, 27000000400), (3000001652, 27000000403), (3999975338, 27999999993), (3999991779, 27999999994), (4000008220, 27999999997), (4000024661, 28000000007), (6000000000, 54000000000)]

/-- The rotation by `π` about `c` is the point reflection. -/
theorem half_turn (c p : Point) : rotAbout c (2 * Real.pi / 2) p = ![2 * c 0 - p 0, 2 * c 1 - p 1] := by
  have e : 2 * Real.pi / 2 = Real.pi := by ring
  rw [e]
  funext i
  fin_cases i <;> simp [rotAbout] <;> ring

/-- **RESULTS row C10, small k.** For `k = 3, 5, 6, 7, 8` there are `2^(k-2)` points in general position, symmetric about the origin, with no `k` points
in convex position. -/
theorem sets : ∀ k ∈ ({3, 5, 6, 7, 8} : Finset ℕ), ∃ S : Finset Point, S.card = 2 ^ (k - 2) ∧ GeneralPosition S ∧
    Invariant (rotAbout 0 (2 * Real.pi / 2)) S ∧ ¬ HasConvexNGon k S := by
  intro k hk
  simp only [Finset.mem_insert, Finset.mem_singleton] at hk
  rcases hk with rfl | rfl | rfl | rfl | rfl
  · have hne : (![1, 0] : Point) ≠ ![-1, 0] := fun h => by
      have := congrFun h 0
      norm_num at this
    refine ⟨{![1, 0], ![-1, 0]}, by rw [Finset.card_pair hne]; norm_num, ?_, ?_, ?_⟩
    · intro a ha b hb d hd hab had hbd
      exfalso
      simp only [Finset.mem_insert, Finset.mem_singleton] at ha hb hd
      rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;> rcases hd with rfl | rfl <;> simp_all
    · intro p hp
      rw [half_turn]
      simp only [Finset.mem_insert, Finset.mem_singleton] at hp ⊢
      rcases hp with rfl | rfl
      · right
        funext i
        fin_cases i <;> simp
      · left
        funext i
        fin_cases i <;> simp
    · rintro ⟨T, hT, hcard, -⟩
      have := Finset.card_le_card hT
      rw [hcard, Finset.card_pair hne] at this
      omega
  · obtain ⟨S, h1, h2, h3, h4⟩ := of_rows rowsK5 [(3, 4), (2, 3), (3, 2), (4, 3), (0, 2), (4, 0), (6, 4), (2, 6)] (3, 3) 3 8 (by norm_num)
      (by decide) (by norm_num) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    exact ⟨S, by rw [h1]; norm_num, h2, h3, h4⟩
  · obtain ⟨S, h1, h2, h3, h4⟩ := of_rows rowsK6 natK6 (3000000000, 27000000000) 4 16 (by norm_num)
      (by decide) (by norm_num) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    exact ⟨S, by rw [h1]; norm_num, h2, h3, h4⟩
  · exact ⟨setC2N32, by rw [halfturn32.1]; norm_num, halfturn32.2.1, halfturn32.2.2.1, halfturn32.2.2.2⟩
  · exact ⟨setC2N64, by rw [halfturn64.1]; norm_num, halfturn64.2.1, halfturn64.2.2.1, halfturn64.2.2.2⟩

/-- **The exception `k = 4`.** Four points in general position that are symmetric about a point are in convex position. -/
theorem four (S : Finset Point) (c : Point) (hcard : S.card = 4) (gp : GeneralPosition S)
    (hinv : Invariant (rotAbout c (2 * Real.pi / 2)) S) : HasConvexNGon 4 S := by
  classical
  set σ : Point → Point := fun p => ![2 * c 0 - p 0, 2 * c 1 - p 1] with hσ
  have hσS : ∀ p ∈ S, σ p ∈ S := fun p hp => by
    have := hinv p hp
    rwa [half_turn] at this
  have hσσ : ∀ p, σ (σ p) = p := fun p => by
    funext i
    fin_cases i <;> simp [hσ]
  have hfix : ∀ p, σ p = p → p = c := fun p h => by
    funext i
    fin_cases i
    · have := congrFun h 0
      simp [hσ] at this
      change p 0 = c 0
      linarith
    · have := congrFun h 1
      simp [hσ] at this
      change p 1 = c 1
      linarith
  have hne := (generalPosition_iff_orient_ne_zero S).1 gp
  -- two points `p, q` with `q ∉ {p, σ p}`, both different from the centre
  have hc : (S.erase c).Nonempty := by
    rw [← Finset.card_pos]
    have := Finset.pred_card_le_card_erase (s := S) (a := c)
    omega
  obtain ⟨p, hp⟩ := hc
  rw [Finset.mem_erase] at hp
  have hpσ : σ p ≠ p := fun h => hp.1 (hfix p h)
  have hq : (((S.erase c).erase p).erase (σ p)).Nonempty := by
    rw [← Finset.card_pos]
    have h1 := Finset.pred_card_le_card_erase (s := S) (a := c)
    have h2 := Finset.pred_card_le_card_erase (s := S.erase c) (a := p)
    have h3 := Finset.pred_card_le_card_erase (s := (S.erase c).erase p) (a := σ p)
    omega
  obtain ⟨q, hq⟩ := hq
  simp only [Finset.mem_erase] at hq
  obtain ⟨hq1, hq2, hq3, hq4⟩ := hq
  have hqσ : σ q ≠ q := fun h => hq3 (hfix q h)
  have h1 : σ q ≠ p := fun h => hq1 (by rw [← h, hσσ])
  have h2 : σ q ≠ σ p := fun h => hq2 (by rw [← hσσ q, h, hσσ])
  have hD : orient p q (σ p) ≠ 0 := hne p hp.2 q hq4 (σ p) (hσS p hp.2) (Ne.symm hq2) (Ne.symm hpσ) hq1
  have e1 : orient p q (σ q) = orient p q (σ p) := by simp only [orient, hσ, Matrix.cons_val_zero, Matrix.cons_val_one]; ring
  have e2 : orient p (σ p) (σ q) = orient p q (σ p) := by simp only [orient, hσ, Matrix.cons_val_zero, Matrix.cons_val_one]; ring
  have e3 : orient q (σ p) (σ q) = orient p q (σ p) := by simp only [orient, hσ, Matrix.cons_val_zero, Matrix.cons_val_one]; ring
  refine ⟨{p, q, σ p, σ q}, ?_, ?_, ?_⟩
  · intro x hx
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with rfl | rfl | rfl | rfl
    · exact hp.2
    · exact hq4
    · exact hσS _ hp.2
    · exact hσS _ hq4
  · rw [Finset.card_insert_of_notMem, Finset.card_insert_of_notMem, Finset.card_pair (Ne.symm h2)]
    · simp only [Finset.mem_insert, Finset.mem_singleton, not_or]
      exact ⟨hq1, Ne.symm hqσ⟩
    · simp only [Finset.mem_insert, Finset.mem_singleton, not_or]
      exact ⟨Ne.symm hq2, Ne.symm hpσ, Ne.symm h1⟩
  · rw [convexPosition_four_iff_signs p q (σ p) (σ q) hD (by rw [e1]; exact hD) (by rw [e2]; exact hD) (by rw [e3]; exact hD), e1, e2, e3]
    exact Or.inl ⟨rfl, rfl⟩

end Central
