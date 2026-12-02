import Oct9.Clauses
import Oct9.Reflect

/-!
# RESULTS row D11: 128 points, rotation of order 8, no convex 9-gon

`Verdicts`: the 38 printed texts are unsatisfiable. `oct9`: then the phases of the layers of such a set are not monotone on the layers 3 to 13, and not monotone on any of the windows of twelve consecutive
layers that start at the layers 1 to 4.
-/

namespace Oct9
open EncB EncB.Geo ErdosSzekeres ErdosSzekeres.LayerLemma

/-- The windows: layers 3 to 13, 1 to 12 and 4 to 15. -/
def windows : List (ℕ × ℕ) := [(3, 13), (1, 12), (4, 15)]

/-- The cubes of a window: the number of its layers below 22.5°. -/
def cubesOf (w : ℕ × ℕ) : List Cube := (List.range (w.2 - w.1 + 2)).map fun r => ⟨w.1, w.2, r⟩

/-- The 38 cubes. -/
def cubes : List Cube := windows.flatMap cubesOf

/-- **The verdicts**: the 38 printed texts are unsatisfiable. -/
def Verdicts : Prop := ∀ q ∈ cubes, TextUnsat (textOf 8 9 16 (clausesOf q))

theorem window_bounds {w : ℕ × ℕ} (hw : w ∈ windows) : 0 < w.1 ∧ w.1 ≤ w.2 ∧ w.2 < 16 := by
  simp only [windows, List.mem_cons, List.not_mem_nil, or_false] at hw
  rcases hw with rfl | rfl | rfl <;> decide

/-- The number of layers of the window below 22.5°. -/
theorem exists_cube {T : Finset Point} {c : Point} (L : PolarLabelling 8 16 T c) {w : ℕ × ℕ} (hw : w ∈ windows) (hmono : ∀ i j, w.1 ≤ i → i < j → j ≤ w.2 → L.ψ i < L.ψ j) :
    ∃ q ∈ cubes, CubeOk q L := by
  classical
  obtain ⟨h0, h1, h2⟩ := window_bounds hw
  have hX : ∀ i j, w.1 ≤ i → i ≤ j → j ≤ w.2 → lx L i ≤ lx L j := by
    intro i j hi hij hj
    rcases hij.lt_or_eq with h | h
    · exact ((lx_lt_lx L).2 (hmono i j hi h hj)).le
    · rw [h]
  have hr : ∃ r, r < w.2 - w.1 + 2 ∧ ∀ i, w.1 ≤ i → i ≤ w.2 → (i < w.1 + r ↔ lx L i < 1) := by
    by_cases hex : ∃ i, w.1 ≤ i ∧ i ≤ w.2 ∧ 1 ≤ lx L i
    · have hs := Nat.find_spec hex
      refine ⟨Nat.find hex - w.1, by omega, fun i hi hi2 => ⟨fun h => ?_, fun h => ?_⟩⟩
      · by_contra hge
        exact absurd (Nat.find_min' hex ⟨hi, hi2, not_lt.1 hge⟩) (by omega)
      · by_contra hge
        exact absurd (hX (Nat.find hex) i hs.1 (by omega) hi2) (by linarith [hs.2.2])
    · push_neg at hex
      exact ⟨w.2 - w.1 + 1, by omega, fun i hi hi2 => ⟨fun _ => hex i hi hi2, fun _ => by omega⟩⟩
  obtain ⟨r, hr1, hr2⟩ := hr
  refine ⟨⟨w.1, w.2, r⟩, List.mem_flatMap.2 ⟨w, hw, List.mem_map.2 ⟨r, List.mem_range.2 hr1, rfl⟩⟩, ⟨h0, h2, hmono, hr2⟩⟩

/-- The phases do not increase on a window. -/
theorem not_increasing (V : Verdicts) {T : Finset Point} {c : Point} (hgp : GeneralPosition T) (hc : c ∉ T) (hinv : Invariant (rotAbout c (2 * Real.pi / (8 : ℕ))) T) (hno : ¬HasConvexNGon 9 T)
    (L : PolarLabelling 8 16 T c) {w : ℕ × ℕ} (hw : w ∈ windows) : ¬∀ i j, w.1 ≤ i → i < j → j ≤ w.2 → L.ψ i < L.ψ j := by
  intro hmono
  obtain ⟨q, hq, hok⟩ := exists_cube L hw hmono
  exact cube_false L hgp hc hinv hno (V q hq) hok

/-- The phases do not decrease on a window. -/
theorem not_decreasing (V : Verdicts) {T : Finset Point} {c : Point} (hgp : GeneralPosition T) (hc : c ∉ T) (hinv : Invariant (rotAbout c (2 * Real.pi / (8 : ℕ))) T) (hno : ¬HasConvexNGon 9 T)
    (L : PolarLabelling 8 16 T c) {w : ℕ × ℕ} (hw : w ∈ windows) : ¬∀ i j, w.1 ≤ i → i < j → j ≤ w.2 → L.ψ j < L.ψ i := by
  classical
  intro hanti
  obtain ⟨h0, -, -⟩ := window_bounds hw
  refine not_increasing V (T := T.image (rf c L.φ)) (c := c) (gp_rf c L.φ hgp) ?_ (invariant_rf L.φ hinv) ?_ (reflect L) hw ?_
  · intro h
    obtain ⟨p, hp, hpc⟩ := Finset.mem_image.1 h
    have : p = c := rf_injective c L.φ (hpc.trans (rf_centre c L.φ).symm)
    exact hc (this ▸ hp)
  · intro h
    have h2 := ngon_rf c L.φ h
    rw [image_image] at h2
    exact hno h2
  · intro i j hi hij hj
    rw [reflect_ψ L (by omega), reflect_ψ L (by omega)]
    linarith [hanti i j hi hij hj]

/-- The centre is not a point of the set. -/
theorem centre_not_mem {T : Finset Point} {c : Point} (hgp : GeneralPosition T) (hcard : T.card = 128) (hinv : Invariant (rotAbout c (2 * Real.pi / (8 : ℕ))) T) : c ∉ T := by
  have h1 : 1 < T.card := by omega
  obtain ⟨p, hp, hpc⟩ := Finset.exists_mem_ne h1 c
  exact centre_not_mem_of_even (by norm_num) (by decide) hinv hgp hp hpc

/-- Such a set has sixteen layers with a polar labelling. -/
theorem labelling {T : Finset Point} {c : Point} (hgp : GeneralPosition T) (hcard : T.card = 128) (hinv : Invariant (rotAbout c (2 * Real.pi / (8 : ℕ))) T) (hno : ¬HasConvexNGon 9 T) :
    Nonempty (PolarLabelling 8 16 T c) :=
  labelling_of_counterexample (by norm_num) (by decide) (by norm_num) hgp (centre_not_mem hgp hcard hinv) hinv hno (by rw [hcard])

/-- The phases of the layers are neither weakly increasing nor weakly decreasing on `lo … hi`. -/
def NotMonotone {T : Finset Point} {c : Point} (L : PolarLabelling 8 16 T c) (lo hi : ℕ) : Prop := ¬MonotoneOn L.ψ (Set.Icc lo hi) ∧ ¬AntitoneOn L.ψ (Set.Icc lo hi)

theorem notMonotone_window (V : Verdicts) {T : Finset Point} {c : Point} (hgp : GeneralPosition T) (hcard : T.card = 128) (hinv : Invariant (rotAbout c (2 * Real.pi / (8 : ℕ))) T) (hno : ¬HasConvexNGon 9 T)
    (L : PolarLabelling 8 16 T c) {w : ℕ × ℕ} (hw : w ∈ windows) : NotMonotone L w.1 w.2 := by
  have hc := centre_not_mem hgp hcard hinv
  obtain ⟨-, -, h16⟩ := window_bounds hw
  constructor
  · intro h
    refine not_increasing V hgp hc hinv hno L hw fun i j hi hij hj => lt_of_le_of_ne (h ⟨hi, by omega⟩ ⟨by omega, hj⟩ hij.le) fun e => ?_
    exact absurd (L.ψ_inj i j (by omega) (by omega) e) (by omega)
  · intro h
    refine not_decreasing V hgp hc hinv hno L hw fun i j hi hij hj => lt_of_le_of_ne (h ⟨hi, by omega⟩ ⟨by omega, hj⟩ hij.le) fun e => ?_
    exact absurd (L.ψ_inj j i (by omega) (by omega) e) (by omega)

theorem NotMonotone.mono {T : Finset Point} {c : Point} {L : PolarLabelling 8 16 T c} {lo hi lo' hi' : ℕ} (h : NotMonotone L lo hi) (h1 : lo' ≤ lo) (h2 : hi ≤ hi') : NotMonotone L lo' hi' :=
  ⟨fun hm => h.1 (hm.mono (Set.Icc_subset_Icc h1 h2)), fun hm => h.2 (hm.mono (Set.Icc_subset_Icc h1 h2))⟩

/-- **RESULTS row D11.** Let `T` be a set of 128 points in general position, invariant under the rotation by 45° about `c`, without a convex 9-gon. Then `T` has a polar labelling of its sixteen layers, and for
every such labelling the phases are neither weakly increasing nor weakly decreasing on the layers 3 to 13, nor on the twelve layers `a, …, a + 11` for `a = 1, 2, 3, 4`. -/
theorem oct9 (V : Verdicts) {T : Finset Point} {c : Point} (hgp : GeneralPosition T) (hcard : T.card = 128) (hinv : Invariant (rotAbout c (2 * Real.pi / (8 : ℕ))) T) (hno : ¬HasConvexNGon 9 T) :
    Nonempty (PolarLabelling 8 16 T c) ∧ ∀ L : PolarLabelling 8 16 T c, NotMonotone L 3 13 ∧ ∀ a ∈ [1, 2, 3, 4], NotMonotone L a (a + 11) := by
  refine ⟨labelling hgp hcard hinv hno, fun L => ?_⟩
  have hw := fun w hw => notMonotone_window V hgp hcard hinv hno L (w := w) hw
  have h3 : NotMonotone L 3 13 := hw (3, 13) (by simp [windows])
  refine ⟨h3, fun a ha => ?_⟩
  simp only [List.mem_cons, List.not_mem_nil, or_false] at ha
  rcases ha with rfl | rfl | rfl | rfl
  · exact hw (1, 12) (by simp [windows])
  · exact h3.mono (by norm_num) (by norm_num)
  · exact h3.mono (by norm_num) (by norm_num)
  · exact hw (4, 15) (by simp [windows])

/-- Invariance under a rotation of order 8 (by `j · 45°`, `j` odd) gives invariance under the rotation by 45°. -/
theorem invariant_of_order8 {T : Finset Point} {c : Point} {j : ℕ} (hj : j ∈ [1, 3, 5, 7]) (h : Invariant (rotAbout c (2 * Real.pi * j / 8)) T) : Invariant (rotAbout c (2 * Real.pi / (8 : ℕ))) T := by
  have per : ∀ (n : ℕ) (θ : ℝ), rotAbout c (θ + n * (2 * Real.pi)) = rotAbout c θ := by
    intro n θ
    funext p
    simp only [rotAbout, Real.cos_add_nat_mul_two_pi, Real.sin_add_nat_mul_two_pi]
  intro p hp
  have hi := iterate_mem h hp j
  rw [rotAbout_iterate] at hi
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hj
  rcases hj with rfl | rfl | rfl | rfl
  · convert hi using 2; push_cast; ring
  · rw [show ((3 : ℕ) : ℝ) * (2 * Real.pi * (3 : ℕ) / 8) = 2 * Real.pi / (8 : ℕ) + ((1 : ℕ) : ℝ) * (2 * Real.pi) by push_cast; ring, per] at hi
    exact hi
  · rw [show ((5 : ℕ) : ℝ) * (2 * Real.pi * (5 : ℕ) / 8) = 2 * Real.pi / (8 : ℕ) + ((3 : ℕ) : ℝ) * (2 * Real.pi) by push_cast; ring, per] at hi
    exact hi
  · rw [show ((7 : ℕ) : ℝ) * (2 * Real.pi * (7 : ℕ) / 8) = 2 * Real.pi / (8 : ℕ) + ((6 : ℕ) : ℝ) * (2 * Real.pi) by push_cast; ring, per] at hi
    exact hi

/-- `oct9` for every rotation of order 8. -/
theorem oct9_order8 (V : Verdicts) {T : Finset Point} {c : Point} (hgp : GeneralPosition T) (hcard : T.card = 128) {j : ℕ} (hj : j ∈ [1, 3, 5, 7])
    (hinv : Invariant (rotAbout c (2 * Real.pi * j / 8)) T) (hno : ¬HasConvexNGon 9 T) :
    Nonempty (PolarLabelling 8 16 T c) ∧ ∀ L : PolarLabelling 8 16 T c, NotMonotone L 3 13 ∧ ∀ a ∈ [1, 2, 3, 4], NotMonotone L a (a + 11) :=
  oct9 V hgp hcard (invariant_of_order8 hj hinv) hno

end Oct9

#print axioms Oct9.oct9
