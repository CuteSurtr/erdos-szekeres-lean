import ES8H3.SectorDeficit

/-!
# Horizontal Reflection `(x, y) ↦ (-x, y)` on Ordered Planar Configurations

Defines `horizReflect (c : Configuration n) : Configuration n` by negating x-coordinates and
reversing index order via `Fin.rev`. Proves that horizontal reflection:
- preserves cap/cup triple color on reversed triples (`(horizReflect c).cup i j k = c.cup k.rev j.rev i.rev`),
- preserves `HasCap k`, `HasCup k`, and convex `G`-gon avoidance,
- is an involution (`horizReflect (horizReflect c) = c`),
- exchanges starting paths (`srcCup7`, `srcCap6`, `StartingPath`) with ending paths (`EndingPath`).
-/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks
  ErdosSzekeres.Omission.Subsets ES301Rows

namespace ES8H3

/-- Reflection across the vertical axis `(x, y) ↦ (-x, y)`. -/
def reflectX : Point ≃ₗ[ℝ] Point where
  toFun p := ![-p 0, p 1]
  invFun p := ![-p 0, p 1]
  left_inv p := by ext i; fin_cases i <;> simp
  right_inv p := by ext i; fin_cases i <;> simp
  map_add' p q := by ext i; fin_cases i <;> simp [add_comm]
  map_smul' r p := by ext i; fin_cases i <;> simp

@[simp] theorem reflectX_x (p : Point) : reflectX p 0 = -p 0 := rfl
@[simp] theorem reflectX_y (p : Point) : reflectX p 1 = p 1 := rfl
@[simp] theorem reflectX_reflectX (p : Point) : reflectX (reflectX p) = p := by
  ext i; fin_cases i <;> simp

@[simp] theorem orient_reflectX (a b c : Point) :
    orient (reflectX a) (reflectX b) (reflectX c) = -orient a b c := by
  simp only [orient, reflectX_x, reflectX_y]
  ring

theorem orient_reflectX_rev (a b c : Point) :
    orient (reflectX a) (reflectX b) (reflectX c) = orient c b a := by
  simp only [orient, reflectX_x, reflectX_y]
  ring

theorem hasConvexNGon_of_reflectX {S : Finset Point} {G : ℕ}
    (h : HasConvexNGon G (S.image reflectX)) : HasConvexNGon G S := by
  classical
  simpa [Finset.image_image, Function.comp_def] using h.linearEquiv reflectX

section HorizReflect

variable {n : ℕ}

/-- Horizontal reflection of an ordered configuration: maps `i ↦ reflectX (c.point i.rev)`. -/
def horizReflect (c : Configuration n) : Configuration n where
  point i := reflectX (c.point i.rev)
  xOrder := by
    intro i j hij
    simp only [reflectX_x, neg_lt_neg_iff]
    exact c.xOrder (Fin.rev_lt_rev.mpr hij)
  generalPosition := by
    intro i j k hij hjk
    rw [orient_reflectX_rev]
    exact c.generalPosition k.rev j.rev i.rev (Fin.rev_lt_rev.mpr hjk) (Fin.rev_lt_rev.mpr hij)

@[simp] theorem horizReflect_point (c : Configuration n) (i : Fin n) :
    (horizReflect c).point i = reflectX (c.point i.rev) := rfl

@[simp] theorem horizReflect_orient (c : Configuration n) (i j k : Fin n) :
    orient ((horizReflect c).point i) ((horizReflect c).point j) ((horizReflect c).point k) =
      orient (c.point k.rev) (c.point j.rev) (c.point i.rev) :=
  orient_reflectX_rev _ _ _

theorem horizReflect_horizReflect (c : Configuration n) : horizReflect (horizReflect c) = c := by
  cases c
  simp only [horizReflect, Fin.rev_rev, reflectX_reflectX]

theorem horizReflect_cup (c : Configuration n) (i j k : Fin n) :
    (horizReflect c).cup i.val j.val k.val = c.cup k.rev.val j.rev.val i.rev.val := by
  classical
  simp only [Configuration.cup, i.isLt, j.isLt, k.isLt, k.rev.isLt, j.rev.isLt, i.rev.isLt,
    and_self, ↓reduceDIte, horizReflect_orient]

theorem horizReflect_cup_nat (c : Configuration n) {i j k : ℕ}
    (hi : i < n) (hj : j < n) (hk : k < n) :
    (horizReflect c).cup i j k = c.cup (n - 1 - k) (n - 1 - j) (n - 1 - i) := by
  have h := horizReflect_cup c ⟨i, hi⟩ ⟨j, hj⟩ ⟨k, hk⟩
  simpa only [Fin.val_rev, Nat.sub_sub, Nat.add_comm] using h

theorem horizReflect_hasCap_iff {k : ℕ} (c : Configuration n) :
    (horizReflect c).HasCap k ↔ c.HasCap k := by
  constructor
  · rintro ⟨f, hf, hneg⟩
    refine ⟨fun i => (f i.rev).rev, ?_, ?_⟩
    · intro i j hij
      exact Fin.rev_lt_rev.mpr (hf (Fin.rev_lt_rev.mpr hij))
    · intro i j l hij hjl
      have h := hneg l.rev j.rev i.rev (Fin.rev_lt_rev.mpr hjl) (Fin.rev_lt_rev.mpr hij)
      simpa only [horizReflect_orient, Fin.rev_rev] using h
  · rintro ⟨f, hf, hneg⟩
    refine ⟨fun i => (f i.rev).rev, ?_, ?_⟩
    · intro i j hij
      exact Fin.rev_lt_rev.mpr (hf (Fin.rev_lt_rev.mpr hij))
    · intro i j l hij hjl
      have h := hneg l.rev j.rev i.rev (Fin.rev_lt_rev.mpr hjl) (Fin.rev_lt_rev.mpr hij)
      simpa only [horizReflect_orient, Fin.rev_rev] using h

theorem horizReflect_hasCup_iff {k : ℕ} (c : Configuration n) :
    (horizReflect c).HasCup k ↔ c.HasCup k := by
  constructor
  · rintro ⟨f, hf, hpos⟩
    refine ⟨fun i => (f i.rev).rev, ?_, ?_⟩
    · intro i j hij
      exact Fin.rev_lt_rev.mpr (hf (Fin.rev_lt_rev.mpr hij))
    · intro i j l hij hjl
      have h := hpos l.rev j.rev i.rev (Fin.rev_lt_rev.mpr hjl) (Fin.rev_lt_rev.mpr hij)
      simpa only [horizReflect_orient, Fin.rev_rev] using h
  · rintro ⟨f, hf, hpos⟩
    refine ⟨fun i => (f i.rev).rev, ?_, ?_⟩
    · intro i j hij
      exact Fin.rev_lt_rev.mpr (hf (Fin.rev_lt_rev.mpr hij))
    · intro i j l hij hjl
      have h := hpos l.rev j.rev i.rev (Fin.rev_lt_rev.mpr hjl) (Fin.rev_lt_rev.mpr hij)
      simpa only [horizReflect_orient, Fin.rev_rev] using h

theorem horizReflect_image (c : Configuration n) :
    Finset.univ.image (horizReflect c).point = (Finset.univ.image c.point).image reflectX := by
  classical
  ext p
  simp only [Finset.mem_image, Finset.mem_univ, true_and, horizReflect_point]
  constructor
  · rintro ⟨i, rfl⟩; exact ⟨c.point i.rev, ⟨i.rev, rfl⟩, rfl⟩
  · rintro ⟨_, ⟨i, rfl⟩, rfl⟩; exact ⟨i.rev, by simp⟩

theorem horizReflect_no_gon {G : ℕ} (c : Configuration n)
    (hno : ¬ HasConvexNGon G (Finset.univ.image c.point)) :
    ¬ HasConvexNGon G (Finset.univ.image (horizReflect c).point) := by
  rw [horizReflect_image]
  exact fun h => hno (hasConvexNGon_of_reflectX h)

/-! ### Exact reversal of length-6 and length-7 monochromatic chains -/

theorem horizReflect_cup6_rev (c : Configuration n) (color : Bool)
    {p1 p2 p3 p4 p5 p6 : ℕ} (hp6 : p6 < n)
    (h : (colorConfig (horizReflect c).cup color).Cup [p1, p2, p3, p4, p5, p6]) :
    (colorConfig c.cup color).Cup
      [n - 1 - p6, n - 1 - p5, n - 1 - p4, n - 1 - p3, n - 1 - p2, n - 1 - p1] := by
  simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at h ⊢
  obtain ⟨h12, c1, h23, c2, h34, c3, h45, c4, h56⟩ := h
  rw [horizReflect_cup_nat c (by omega) (by omega) (by omega)] at c1
  rw [horizReflect_cup_nat c (by omega) (by omega) (by omega)] at c2
  rw [horizReflect_cup_nat c (by omega) (by omega) (by omega)] at c3
  rw [horizReflect_cup_nat c (by omega) (by omega) (by omega)] at c4
  exact ⟨by omega, c4, by omega, c3, by omega, c2, by omega, c1, by omega⟩

theorem horizReflect_cup6_fwd (c : Configuration n) (color : Bool)
    {p1 p2 p3 p4 p5 p6 : ℕ} (hp6 : p6 < n)
    (h : (colorConfig c.cup color).Cup [p1, p2, p3, p4, p5, p6]) :
    (colorConfig (horizReflect c).cup color).Cup
      [n - 1 - p6, n - 1 - p5, n - 1 - p4, n - 1 - p3, n - 1 - p2, n - 1 - p1] := by
  have h' : (colorConfig (horizReflect (horizReflect c)).cup color).Cup [p1, p2, p3, p4, p5, p6] := by
    rwa [horizReflect_horizReflect]
  exact horizReflect_cup6_rev (horizReflect c) color hp6 h'

theorem horizReflect_cup7_rev (c : Configuration n) (color : Bool)
    {p1 p2 p3 p4 p5 p6 p7 : ℕ} (hp7 : p7 < n)
    (h : (colorConfig (horizReflect c).cup color).Cup [p1, p2, p3, p4, p5, p6, p7]) :
    (colorConfig c.cup color).Cup
      [n - 1 - p7, n - 1 - p6, n - 1 - p5, n - 1 - p4, n - 1 - p3, n - 1 - p2, n - 1 - p1] := by
  simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at h ⊢
  obtain ⟨h12, c1, h23, c2, h34, c3, h45, c4, h56, c5, h67⟩ := h
  rw [horizReflect_cup_nat c (by omega) (by omega) (by omega)] at c1
  rw [horizReflect_cup_nat c (by omega) (by omega) (by omega)] at c2
  rw [horizReflect_cup_nat c (by omega) (by omega) (by omega)] at c3
  rw [horizReflect_cup_nat c (by omega) (by omega) (by omega)] at c4
  rw [horizReflect_cup_nat c (by omega) (by omega) (by omega)] at c5
  exact ⟨by omega, c5, by omega, c4, by omega, c3, by omega, c2, by omega, c1, by omega⟩

theorem horizReflect_cup7_fwd (c : Configuration n) (color : Bool)
    {p1 p2 p3 p4 p5 p6 p7 : ℕ} (hp7 : p7 < n)
    (h : (colorConfig c.cup color).Cup [p1, p2, p3, p4, p5, p6, p7]) :
    (colorConfig (horizReflect c).cup color).Cup
      [n - 1 - p7, n - 1 - p6, n - 1 - p5, n - 1 - p4, n - 1 - p3, n - 1 - p2, n - 1 - p1] := by
  have h' : (colorConfig (horizReflect (horizReflect c)).cup color).Cup [p1, p2, p3, p4, p5, p6, p7] := by
    rwa [horizReflect_horizReflect]
  exact horizReflect_cup7_rev (horizReflect c) color hp7 h'

/-! ### Exact incoming-role equivalences via `horizReflect` -/

theorem mem_srcCup7_horizReflect_iff (c : Configuration n) (v : Fin n) :
    v ∈ srcCup7 (horizReflect c) ↔
      ∃ a1 a2 a3 a4 a5 a6 : ℕ, (colorConfig c.cup true).Cup [a1, a2, a3, a4, a5, a6, v.rev.val] := by
  classical
  constructor
  · intro hv
    obtain ⟨w, hp⟩ := (Finset.mem_filter.mp hv).2
    obtain ⟨xs, len, chain, inside⟩ := ResidualRanks.list_witness hp
    have hlen : xs.length = 5 := by simp at len; omega
    obtain ⟨b, d, e, u, t, rfl⟩ := ES301Rows.five_list hlen
    have ht : t < n := Finset.mem_range.mp (inside t (by simp))
    have hrev := horizReflect_cup7_rev c true ht chain
    exact ⟨n - 1 - t, n - 1 - u, n - 1 - e, n - 1 - d, n - 1 - b, n - 1 - w, by
      simpa only [Fin.val_rev, Nat.sub_sub, Nat.add_comm] using hrev⟩
  · rintro ⟨a1, a2, a3, a4, a5, a6, hcup⟩
    have hfwd := horizReflect_cup7_fwd c true v.rev.isLt hcup
    have hv : n - 1 - v.rev.val = v.val := by simp [Fin.val_rev]; omega
    rw [hv] at hfwd
    have hord := hfwd.1
    simp only [List.isChain_cons_cons] at hord
    have hlast : n - 1 - a1 < n := by omega
    refine Finset.mem_filter.mpr ⟨Finset.mem_univ v, ⟨n - 1 - a6, ?_⟩⟩
    simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at hfwd
    obtain ⟨h12, c1, h23, c2, h34, c3, h45, c4, h56, c5, h67⟩ := hfwd
    exact .step (.step (.step (.step (.step (.pair h67 hlast) h56 c5) h45 c4) h34 c3) h23 c2) h12 c1

theorem mem_srcCap6_horizReflect_iff (c : Configuration n) (v : Fin n) :
    v ∈ srcCap6 (horizReflect c) ↔
      ∃ a1 a2 a3 a4 a5 : ℕ, (colorConfig c.cup false).Cup [a1, a2, a3, a4, a5, v.rev.val] := by
  classical
  constructor
  · intro hv
    obtain ⟨w, hp⟩ := (Finset.mem_filter.mp hv).2
    obtain ⟨xs, len, chain, inside⟩ := ResidualRanks.list_witness hp
    have hlen : xs.length = 4 := by simp at len; omega
    obtain ⟨r3, r4, r5, r6, rfl⟩ := List.length_eq_four.mp hlen
    have hr6 : r6 < n := Finset.mem_range.mp (inside r6 (by simp))
    have hrev := horizReflect_cup6_rev c false hr6 chain
    exact ⟨n - 1 - r6, n - 1 - r5, n - 1 - r4, n - 1 - r3, n - 1 - w, by
      simpa only [Fin.val_rev, Nat.sub_sub, Nat.add_comm] using hrev⟩
  · rintro ⟨a1, a2, a3, a4, a5, hcap⟩
    have hfwd := horizReflect_cup6_fwd c false v.rev.isLt hcap
    have hv : n - 1 - v.rev.val = v.val := by simp [Fin.val_rev]; omega
    rw [hv] at hfwd
    have hlast : n - 1 - a1 < n := by omega
    refine Finset.mem_filter.mpr ⟨Finset.mem_univ v, ⟨n - 1 - a5, ?_⟩⟩
    simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at hfwd
    obtain ⟨h12, c1, h23, c2, h34, c3, h45, c4, h56⟩ := hfwd
    exact .step (.step (.step (.step (.pair h56 hlast) h45 c4) h34 c3) h23 c2) h12 c1

theorem endCup6_horizReflect_iff (c : Configuration n) (color : Bool) (v : Fin n) :
    (∃ u, ActualRanks.EndingPath (horizReflect c).cup color u v.val 6) ↔
      ∃ w, ResidualRanks.StartingPath n c.cup color v.rev.val w 6 := by
  constructor
  · rintro ⟨u, hp⟩
    obtain ⟨xs, len, chain, _⟩ := ActualRanks.list_witness hp
    have hlen : xs.length = 4 := by simp at len; omega
    obtain ⟨x1, x2, x3, x4, rfl⟩ := List.length_eq_four.mp hlen
    have hchain : (colorConfig (horizReflect c).cup color).Cup [x1, x2, x3, x4, u, v.val] := by
      simpa using chain
    have hrev := horizReflect_cup6_rev c color v.isLt hchain
    have hv : n - 1 - v.val = v.rev.val := by simp [Fin.val_rev]; omega
    rw [hv] at hrev
    have hlast : n - 1 - x1 < n := by omega
    refine ⟨n - 1 - u, ?_⟩
    simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at hrev
    obtain ⟨h12, c1, h23, c2, h34, c3, h45, c4, h56⟩ := hrev
    exact .step (.step (.step (.step (.pair h56 hlast) h45 c4) h34 c3) h23 c2) h12 c1
  · rintro ⟨w, hp⟩
    obtain ⟨xs, len, chain, inside⟩ := ResidualRanks.list_witness hp
    have hlen : xs.length = 4 := by simp at len; omega
    obtain ⟨r3, r4, r5, r6, rfl⟩ := List.length_eq_four.mp hlen
    have hr6 : r6 < n := Finset.mem_range.mp (inside r6 (by simp))
    have hfwd := horizReflect_cup6_fwd c color hr6 chain
    have hv : n - 1 - v.rev.val = v.val := by simp [Fin.val_rev]; omega
    rw [hv] at hfwd
    refine ⟨n - 1 - w, ?_⟩
    simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at hfwd
    obtain ⟨h12, c1, h23, c2, h34, c3, h45, c4, h56⟩ := hfwd
    exact .step (.step (.step (.step (.pair h12) h23 c1) h34 c2) h45 c3) h56 c4

end HorizReflect

end ES8H3
