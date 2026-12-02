import SymAll.ReductionThreeClasses
import LeanLB.Main
import LeanLB.Main7

/-!
# The largest mirror-symmetric sets without a convex `k`-gon, `k = 3, …, 8` (RESULTS row C8, the values)

Upper bounds: `MirrorOdd.mirror_four_line`, …, `mirror_eight_line` (from Baek's theorem, no SAT input). Lower bounds: explicit sets.
The sets for `k = 4, 5, 6` are those of `MIRRORETV/sets/mirror_S_k*.txt` with the coordinates exchanged (mirror line `x = 0`).
-/

namespace MirrorValues

open ErdosSzekeres LeanLB

/-- The largest size of a set in general position that is symmetric in some line and has no convex `k`-gon is `v`. -/
def MirrorMax (k v : ℕ) : Prop :=
  (∀ n0 n1 c : ℝ, n0 ^ 2 + n1 ^ 2 = 1 → ∀ S : Finset Point, GeneralPosition S → (∀ p ∈ S, lineRefl n0 n1 c p ∈ S) →
    ¬ HasConvexNGon k S → S.card ≤ v) ∧
  ∃ S : Finset Point, S.card = v ∧ GeneralPosition S ∧ (∀ p ∈ S, lineRefl 1 0 0 p ∈ S) ∧ ¬ HasConvexNGon k S

theorem refl_eq (n0 n1 c : ℝ) (p : Point) : MirrorOdd.lineRefl n0 n1 c p = LeanLB.lineRefl n0 n1 c p := rfl

/-- The sets for `k = 4, 5, 6`. -/
def rowsK4 : List (List ℤ) := [[1, 0], [-1, 0], [0, -1], [0, -2]]
def rowsK5 : List (List ℤ) := [[19, 0], [20, 1], [22, 2], [28, 4], [-19, 0], [-20, 1], [-22, 2], [-28, 4]]
def rowsK6 : List (List ℤ) := [[41, 0], [42, 1], [44, 2], [50, 4], [66, 8], [-41, 0], [-42, 1], [-44, 2], [-50, 4], [-66, 8], [0, -1], [0, -2]]

/-- A set of integer points from the checks: `B + 2`-gon-free, symmetric in `x = 0`. -/
theorem of_rows (rows : List (List ℤ)) (N : List NP) (s : ℤ × ℤ) (B n : ℕ) (hB : 1 ≤ B) (hlen : N.length = n) (h3 : 3 ≤ n)
    (hlink : rows.map latXY = N.map (unshift s)) (hgp : gpOK N = true) (hchk : checkAll B N = true)
    (hclosed : ∀ w ∈ rows, reflXY w ∈ rows) :
    ∃ S : Finset Point, S.card = n ∧ GeneralPosition S ∧ (∀ p ∈ S, lineRefl 1 0 0 p ∈ S) ∧ ¬ HasConvexNGon (B + 2) S := by
  have hl : rows.map intPoint = N.map (embed (1, 0) (0, 1) s) :=
    map_eq_of_link (lat := latXY) (g := unshift s) _ _ intPoint_eq (fun _ => rfl) hlink
  obtain ⟨hc, hg, hn⟩ := lowerBound_of_check (B := B) hB (by omega) hgp hchk (embed_scaling (1, 0) (0, 1) s (by norm_num))
  have hinv := invariant_of_rows (f := lineRefl 1 0 0) (P := intPoint) (R := reflXY) rows
    (fun w => by rw [intPoint_eq, intPoint_eq, refl_x, latXY_reflXY]) hclosed
  exact ⟨(rows.map intPoint).toFinset, by rw [hl, hc, hlen], by rw [hl]; exact hg, hinv, by rw [hl]; exact hn⟩

theorem max3 : MirrorMax 3 2 := by
  refine ⟨fun n0 n1 c _ S gp _ hno => ?_, ?_⟩
  · by_contra h
    rw [not_le] at h
    obtain ⟨t, hts, ht⟩ := Finset.exists_subset_card_eq (n := 3) (s := S) (by omega)
    exact hno ⟨t, hts, ht, convexPosition_of_card_three (gp.mono hts) ht⟩
  · have hne : (![1, 0] : Point) ≠ ![-1, 0] := fun h => by
      have := congrFun h 0
      norm_num at this
    refine ⟨{![1, 0], ![-1, 0]}, Finset.card_pair hne, ?_, ?_, ?_⟩
    · intro a ha b hb d hd hab had hbd
      exfalso
      simp only [Finset.mem_insert, Finset.mem_singleton] at ha hb hd
      rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;> rcases hd with rfl | rfl <;> simp_all
    · intro p hp
      simp only [Finset.mem_insert, Finset.mem_singleton] at hp ⊢
      rcases hp with rfl | rfl
      · right
        funext i
        fin_cases i <;> simp [lineRefl]
        norm_num
      · left
        funext i
        fin_cases i <;> simp [lineRefl]
        norm_num
    · rintro ⟨T, hT, hcard, -⟩
      have := Finset.card_le_card hT
      rw [hcard, Finset.card_pair hne] at this
      omega

theorem max4 : MirrorMax 4 4 := ⟨fun _ _ _ hn S gp sym hno => MirrorOdd.mirror_four_line hn S gp sym hno,
  of_rows rowsK4 [(2, 2), (0, 2), (1, 1), (1, 0)] (1, 2) 2 4 (by norm_num) (by decide) (by norm_num) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel)⟩

theorem max5 : MirrorMax 5 8 := ⟨fun _ _ _ hn S gp sym hno => MirrorOdd.mirror_five_line hn S gp sym hno,
  of_rows rowsK5 [(47, 0), (48, 1), (50, 2), (56, 4), (9, 0), (8, 1), (6, 2), (0, 4)] (28, 0) 3 8 (by norm_num) (by decide) (by norm_num)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)⟩

theorem max6 : MirrorMax 6 12 := ⟨fun _ _ _ hn S gp sym hno => MirrorOdd.mirror_six_line hn S gp sym hno,
  of_rows rowsK6 [(107, 2), (108, 3), (110, 4), (116, 6), (132, 10), (25, 2), (24, 3), (22, 4), (16, 6), (0, 10), (66, 1), (66, 0)] (66, 2) 4 12
    (by norm_num) (by decide) (by norm_num) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)⟩

theorem max7 : MirrorMax 7 32 := ⟨fun _ _ _ hn S gp sym hno => MirrorOdd.mirror_seven_line hn S gp sym hno,
  ⟨setMirN32, mirror32.1, mirror32.2.1, mirror32.2.2.1, mirror32.2.2.2⟩⟩

theorem max8 : MirrorMax 8 46 := ⟨fun _ _ _ hn S gp sym hno => MirrorOdd.mirror_eight_line hn S gp sym hno,
  ⟨setMirN46, mirror46.1, mirror46.2.1, mirror46.2.2.1, mirror46.2.2.2⟩⟩

/-- **RESULTS row C8, the values:** `N_mirror(k) = 2, 4, 8, 12, 32, 46` for `k = 3, …, 8`. -/
theorem values : MirrorMax 3 2 ∧ MirrorMax 4 4 ∧ MirrorMax 5 8 ∧ MirrorMax 6 12 ∧ MirrorMax 7 32 ∧ MirrorMax 8 46 :=
  ⟨max3, max4, max5, max6, max7, max8⟩

end MirrorValues
