import MirrorGen.Main
import ErdosSzekeres.Suk.CupsCaps

/-!
# RESULTS row C8 for every `j`

`N(n, a, b)` is the largest size of a set in general position with distinct `x`-coordinates, without a convex `n`-gon, an `a`-cap and a `b`-cup;
`N_mirror(k)` is the largest size of a set in general position that is symmetric in a line and has no convex `k`-gon.
Both maxima exist, `N_mirror(2j) = 2 N(2j, j, 2j) + 2` and `N_mirror(2j - 1) = 2 N(2j - 1, j, 2j - 1)` for `j ≥ 2`.
-/

namespace MirrorGen

open ErdosSzekeres ErdosSzekeres.Omission Split

/-- The sets of the Erdős–Tuza–Valtr function `N(n, a, b)`. -/
structure ETV (n a b : ℕ) (X : Finset Point) : Prop where
  gp : GeneralPosition X
  hx : Set.InjOn (fun p : Point => p 0) X
  noGon : ¬HasConvexNGon n X
  noCap : ∀ C ⊆ X, C.card = a → ¬Cap C
  noCup : ∀ C ⊆ X, C.card = b → ¬Cup C

/-- Their sizes; `N(n, a, b)` is the greatest. -/
def etvSizes (n a b : ℕ) : Set ℕ := {m | ∃ X, ETV n a b X ∧ X.card = m}

/-- The sizes of the sets in general position that are symmetric in some line and have no convex `k`-gon; `N_mirror(k)` is the greatest. -/
def mirrorSizes (k : ℕ) : Set ℕ := {m | ∃ S : Finset Point, GeneralPosition S ∧
  (∃ n0 n1 c : ℝ, n0 ^ 2 + n1 ^ 2 = 1 ∧ ∀ p ∈ S, MirrorOdd.lineRefl n0 n1 c p ∈ S) ∧ ¬HasConvexNGon k S ∧ S.card = m}

/-- A set of natural numbers that is nonempty and bounded has a greatest element. -/
theorem exists_greatest {s : Set ℕ} (hne : s.Nonempty) {B : ℕ} (hB : ∀ m ∈ s, m ≤ B) : ∃ v, IsGreatest s v :=
  ⟨sSup s, Nat.sSup_mem hne ⟨B, hB⟩, fun _ hm => le_csSup ⟨B, hB⟩ hm⟩

/-- The maximum of the Erdős–Tuza–Valtr function exists, by the theorem of Erdős and Szekeres. -/
theorem etv_greatest {n a b : ℕ} (hn : 3 ≤ n) (ha : 2 ≤ a) (hb : 2 ≤ b) : ∃ v, IsGreatest (etvSizes n a b) v := by
  classical
  refine exists_greatest (B := (2 * n - 4).choose (n - 2)) ⟨0, ∅, ⟨?_, ?_, ?_, ?_, ?_⟩, Finset.card_empty⟩ ?_
  · intro p hp
    exact absurd hp (Finset.notMem_empty p)
  · intro p hp
    exact absurd hp (Finset.notMem_empty p)
  · rintro ⟨T, hT, hc, -⟩
    rw [Finset.subset_empty.1 hT, Finset.card_empty] at hc
    omega
  · intro C hC hc
    rw [Finset.subset_empty.1 hC, Finset.card_empty] at hc
    omega
  · intro C hC hc
    rw [Finset.subset_empty.1 hC, Finset.card_empty] at hc
    omega
  · rintro m ⟨X, hX, rfl⟩
    by_contra h
    exact hX.noGon (Suk.classical_upper_bound n hn X hX.gp (by omega))

section Configuration

variable {n : ℕ} (c : Configuration n)

theorem cfg_injective : Function.Injective c.point := fun _ _ h => c.xOrder.injective (congrFun h 0)

theorem cfg_gp : GeneralPosition (Finset.univ.image c.point) := by
  classical
  have key : ∀ i j k : Fin n, i ≠ j → i ≠ k → j ≠ k → orient (c.point i) (c.point j) (c.point k) ≠ 0 := by
    intro i j k hij hik hjk
    rcases lt_or_gt_of_ne hij with h1 | h1 <;> rcases lt_or_gt_of_ne hik with h2 | h2 <;> rcases lt_or_gt_of_ne hjk with h3 | h3
    · exact c.generalPosition i j k h1 h3
    · rw [show orient (c.point i) (c.point j) (c.point k) = -orient (c.point i) (c.point k) (c.point j) by simp only [orient]; ring, neg_ne_zero]
      exact c.generalPosition i k j h2 h3
    · exact absurd (h1.trans h3) (not_lt.2 h2.le)
    · rw [show orient (c.point i) (c.point j) (c.point k) = orient (c.point k) (c.point i) (c.point j) by simp only [orient]; ring]
      exact c.generalPosition k i j h2 h1
    · rw [show orient (c.point i) (c.point j) (c.point k) = -orient (c.point j) (c.point i) (c.point k) by simp only [orient]; ring, neg_ne_zero]
      exact c.generalPosition j i k h1 h2
    · exact absurd (h3.trans h1) (not_lt.2 h2.le)
    · rw [show orient (c.point i) (c.point j) (c.point k) = orient (c.point j) (c.point k) (c.point i) by simp only [orient]; ring]
      exact c.generalPosition j k i h3 h2
    · rw [show orient (c.point i) (c.point j) (c.point k) = -orient (c.point k) (c.point j) (c.point i) by simp only [orient]; ring, neg_ne_zero]
      exact c.generalPosition k j i h3 h1
  rw [generalPosition_iff_orient_ne_zero]
  intro p hp q hq r hr hpq hpr hqr
  obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hp
  obtain ⟨j, -, rfl⟩ := Finset.mem_image.1 hq
  obtain ⟨k, -, rfl⟩ := Finset.mem_image.1 hr
  exact key i j k (fun e => hpq (by rw [e])) (fun e => hpr (by rw [e])) (fun e => hqr (by rw [e]))

theorem cfg_x : Set.InjOn (fun p : Point => p 0) (Finset.univ.image c.point : Finset Point) := by
  classical
  intro p hp q hq h
  obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 (Finset.mem_coe.1 hp)
  obtain ⟨j, -, rfl⟩ := Finset.mem_image.1 (Finset.mem_coe.1 hq)
  rw [c.xOrder.injective h]

theorem cfg_card : (Finset.univ.image c.point).card = n := by
  classical
  rw [Finset.card_image_of_injective _ (cfg_injective c), Finset.card_univ, Fintype.card_fin]

/-- A cap among the points gives a cap of the configuration. -/
theorem cfg_noCap {j : ℕ} (h : ¬c.HasCap j) : ∀ C ⊆ Finset.univ.image c.point, C.card = j → ¬Cap C := by
  classical
  intro C hC hcard hcap
  set I := Finset.univ.filter (fun i => c.point i ∈ C) with hI
  have himg : I.image c.point = C := by
    ext p
    constructor
    · intro hp
      obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 hp
      exact (Finset.mem_filter.1 hi).2
    · intro hp
      obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 (hC hp)
      exact Finset.mem_image_of_mem _ (Finset.mem_filter.2 ⟨Finset.mem_univ _, hp⟩)
  have hIc : I.card = j := by
    rw [← hcard, ← himg, Finset.card_image_of_injective _ (cfg_injective c)]
  have hm : ∀ i, c.point (I.orderEmbOfFin hIc i) ∈ C := fun i => (Finset.mem_filter.1 (I.orderEmbOfFin_mem hIc i)).2
  refine h ⟨I.orderEmbOfFin hIc, (I.orderEmbOfFin hIc).strictMono, fun a b d hab hbd => ?_⟩
  exact hcap _ (hm a) _ (hm b) _ (hm d) (c.xOrder ((I.orderEmbOfFin hIc).strictMono hab)) (c.xOrder ((I.orderEmbOfFin hIc).strictMono hbd))

/-- A configuration without a `j`-cap and a convex `k`-gon is a set of `N(k, j, k)`. -/
theorem cfg_etv {j k : ℕ} (hk : 4 ≤ k) (hcap : ¬c.HasCap j) (hgon : ¬HasConvexNGon k (Finset.univ.image c.point)) :
    ETV k j k (Finset.univ.image c.point) where
  gp := cfg_gp c
  hx := cfg_x c
  noGon := hgon
  noCap := cfg_noCap c hcap
  noCup := fun C hC hcard hcup => hgon ((cup_convex ((cfg_x c).mono (by exact_mod_cast hC)) hcup hk hcard.ge).imp fun _ h => ⟨h.1.trans hC, h.2⟩)

end Configuration

/-! ## The sets -/

theorem refl_axis (p : Point) : MirrorOdd.lineRefl 0 1 0 p = Suk.reflectY p := by
  funext i
  fin_cases i
  · change p 0 - 2 * (0 * p 0 + 1 * p 1 - 0) * 0 = p 0
    ring
  · change p 1 - 2 * (0 * p 0 + 1 * p 1 - 0) * 1 = -p 1
    ring

theorem card_up (X : Finset Point) (H : ℝ) : (X.image (up H)).card = X.card := Finset.card_image_of_injective _ (up_injective H)

theorem card_down (X : Finset Point) (H : ℝ) : (X.image (down H)).card = X.card := by
  classical
  rw [← down_image, Finset.card_image_of_injective _ Suk.reflectY.injective, card_up]

theorem mem_low_of_up {X : Finset Point} {H : ℝ} {p : Point} (hp : p ∈ X.image (up H)) : Suk.reflectY p ∈ X.image (down H) := by
  classical
  rw [← down_image]
  exact Finset.mem_image_of_mem _ hp

theorem mem_up_of_low {X : Finset Point} {H : ℝ} {p : Point} (hp : p ∈ X.image (down H)) : Suk.reflectY p ∈ X.image (up H) := by
  classical
  obtain ⟨q, hq, rfl⟩ := Finset.mem_image.1 hp
  rw [reflect_down]
  exact Finset.mem_image_of_mem _ hq

/-- **Lower bound for even `k`:** a set of `N(2j, j, 2j)` gives a symmetric set with twice as many points and two more. -/
theorem even_lower {j : ℕ} (hj : 2 ≤ j) {X : Finset Point} (hX : ETV (2 * j) j (2 * j) X) : 2 * X.card + 2 ∈ mirrorSizes (2 * j) := by
  classical
  obtain ⟨W, hW'⟩ := (X.image fun p => p 0).exists_le
  have hW : ∀ p ∈ X, p 0 ≤ W := fun p hp => hW' _ (Finset.mem_image_of_mem _ hp)
  obtain ⟨H, hdeep⟩ := exists_height X W hW
  refine ⟨evenSet X W H, gp_union hdeep (x_up hX.hx) (x_low hX.hx hW) (gp_up H hX.gp) (low_gp hX.hx hX.gp hW hdeep),
    ⟨0, 1, 0, by norm_num, ?_⟩, even_noGon hj hX.gp hX.hx hW hX.noCap hX.noGon hdeep, ?_⟩
  · intro p hp
    rw [refl_axis]
    change p ∈ X.image (up H) ∪ (X.image (down H) ∪ Finset.univ.image (ax W)) at hp
    change Suk.reflectY p ∈ X.image (up H) ∪ (X.image (down H) ∪ Finset.univ.image (ax W))
    rcases Finset.mem_union.1 hp with h | h
    · exact Finset.mem_union_right _ (Finset.mem_union_left _ (mem_low_of_up h))
    · rcases Finset.mem_union.1 h with h | h
      · exact Finset.mem_union_left _ (mem_up_of_low h)
      · obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 h
        rw [reflect_ax]
        exact Finset.mem_union_right _ (Finset.mem_union_right _ (Finset.mem_image_of_mem _ (Finset.mem_univ _)))
  · change (X.image (up H) ∪ (X.image (down H) ∪ Finset.univ.image (ax W))).card = _
    have hd : Disjoint (X.image (down H)) (Finset.univ.image (ax W)) := by
      rw [Finset.disjoint_left]
      intro x hx1 hx2
      obtain ⟨q, hq, rfl⟩ := Finset.mem_image.1 hx1
      obtain ⟨i, -, hi⟩ := Finset.mem_image.1 hx2
      have h0 : W + 1 + ((i : ℕ) : ℝ) = q 0 := congrFun hi 0
      have hi0 : (0 : ℝ) ≤ ((i : ℕ) : ℝ) := Nat.cast_nonneg _
      linarith [hW q hq]
    rw [Finset.card_union_of_disjoint (disj_up_low hdeep), Finset.card_union_of_disjoint hd, card_up, card_down, ax_card]
    omega

/-- **Lower bound for odd `k`:** a set of `N(2j - 1, j, 2j - 1)` gives a symmetric set with twice as many points. -/
theorem odd_lower {j : ℕ} (hj : 2 ≤ j) {X : Finset Point} (hX : ETV (2 * j - 1) j (2 * j - 1) X) : 2 * X.card ∈ mirrorSizes (2 * j - 1) := by
  classical
  obtain ⟨W, hW'⟩ := (X.image fun p => p 0).exists_le
  have hW : ∀ p ∈ X, p 0 ≤ W := fun p hp => hW' _ (Finset.mem_image_of_mem _ hp)
  obtain ⟨H, hdeep⟩ := exists_height X W hW
  have hd : Deep (X.image (up H)) (X.image (down H)) := Deep.mono hdeep (Finset.Subset.refl _) Finset.subset_union_left
  have hxd : Set.InjOn (fun p : Point => p 0) (X.image (down H) : Finset Point) :=
    (x_low (H := H) hX.hx hW).mono (by exact_mod_cast Finset.subset_union_left)
  have hgpd : GeneralPosition (X.image (down H)) := (low_gp hX.hx hX.gp hW hdeep).mono Finset.subset_union_left
  refine ⟨oddSet X H, gp_union hd (x_up hX.hx) hxd (gp_up H hX.gp) hgpd, ⟨0, 1, 0, by norm_num, ?_⟩,
    odd_noGon hj hX.gp hX.noCap (Or.inr hX.noGon) hdeep ?_, ?_⟩
  · intro p hp
    rw [refl_axis]
    change p ∈ X.image (up H) ∪ X.image (down H) at hp
    change Suk.reflectY p ∈ X.image (up H) ∪ X.image (down H)
    rcases Finset.mem_union.1 hp with h | h
    · exact Finset.mem_union_right _ (mem_low_of_up h)
    · exact Finset.mem_union_left _ (mem_up_of_low h)
  · rintro rfl
    by_contra hgt
    obtain ⟨C, hC, hC2, hcap⟩ := exists_cap_two (X := X) (by omega)
    exact hX.noCap C hC hC2 hcap
  · change (X.image (up H) ∪ X.image (down H)).card = _
    rw [Finset.card_union_of_disjoint (Finset.disjoint_of_subset_right Finset.subset_union_left (disj_up_low hdeep)), card_up, card_down]
    omega

/-! ## The identities -/

/-- **RESULTS row C8, even `k = 2j`:** both maxima exist and `N_mirror(2j) = 2 N(2j, j, 2j) + 2`. -/
theorem mirror_even (j : ℕ) (hj : 2 ≤ j) :
    ∃ v, IsGreatest (etvSizes (2 * j) j (2 * j)) v ∧ IsGreatest (mirrorSizes (2 * j)) (2 * v + 2) := by
  obtain ⟨v, hv⟩ := etv_greatest (n := 2 * j) (a := j) (b := 2 * j) (by omega) hj (by omega)
  refine ⟨v, hv, ?_, ?_⟩
  · obtain ⟨X, hX, rfl⟩ := hv.1
    exact even_lower hj hX
  · rintro m ⟨S, gp, ⟨n0, n1, c, hn, sym⟩, hno, rfl⟩
    refine MirrorOdd.mirror_even_general_line j v hj (fun n cfg hcap hgon => ?_) hn S gp sym hno
    exact hv.2 ⟨_, cfg_etv cfg (by omega) hcap hgon, cfg_card cfg⟩

/-- **RESULTS row C8, odd `k = 2j - 1`:** both maxima exist and `N_mirror(2j - 1) = 2 N(2j - 1, j, 2j - 1)`. -/
theorem mirror_odd (j : ℕ) (hj : 2 ≤ j) :
    ∃ v, IsGreatest (etvSizes (2 * j - 1) j (2 * j - 1)) v ∧ IsGreatest (mirrorSizes (2 * j - 1)) (2 * v) := by
  classical
  obtain ⟨v, hv⟩ := etv_greatest (n := 2 * j - 1) (a := j) (b := 2 * j - 1) (by omega) hj (by omega)
  refine ⟨v, hv, ?_, ?_⟩
  · obtain ⟨X, hX, rfl⟩ := hv.1
    exact odd_lower hj hX
  · rintro m ⟨S, gp, ⟨n0, n1, c, hn, sym⟩, hno, rfl⟩
    rcases eq_or_lt_of_le hj with rfl | h3
    · -- `k = 3`: one point has no 2-cap, three points are in convex position
      have h1 : 1 ≤ v := by
        refine hv.2 ⟨{0}, ⟨?_, ?_, ?_, ?_, ?_⟩, Finset.card_singleton _⟩
        · intro a ha b hb d hd hab
          rw [Finset.mem_singleton] at ha hb
          exact absurd (ha.trans hb.symm) hab
        · intro a ha b hb _
          rw [Finset.mem_coe, Finset.mem_singleton] at ha hb
          rw [ha, hb]
        · rintro ⟨T, hT, hc, -⟩
          have := Finset.card_le_card hT
          rw [Finset.card_singleton] at this
          omega
        · intro C hC hc
          have := Finset.card_le_card hC
          rw [Finset.card_singleton] at this
          omega
        · intro C hC hc
          have := Finset.card_le_card hC
          rw [Finset.card_singleton] at this
          omega
      by_contra hgt
      obtain ⟨t, hts, ht⟩ := Finset.exists_subset_card_eq (n := 3) (s := S) (by omega)
      exact hno ⟨t, hts, ht, convexPosition_of_card_three (gp.mono hts) ht⟩
    · obtain ⟨i, rfl⟩ : ∃ i, j = i + 1 := ⟨j - 1, by omega⟩
      have e : 2 * (i + 1) - 1 = 2 * i + 1 := by omega
      rw [e] at hno hv
      refine MirrorOdd.mirror_odd_general_line i v (by omega) (fun n cfg hcap hgon => ?_) hn S gp sym hno
      exact hv.2 ⟨_, cfg_etv cfg (by omega) hcap hgon, cfg_card cfg⟩

end MirrorGen
