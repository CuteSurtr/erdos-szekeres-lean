import ES8H3.OutgoingDiagram
import ErdosSzekeres.Omission.ThreeChain
import ErdosSzekeres.Omission.ProjectiveTransfer
import ErdosSzekeres.LowerBound.Number

/-!
# Ambient Sector-Deficit Identity and the H3 Theorem (`ES(8) ≤ 288`)

For any ordered planar configuration `c : Configuration n` avoiding 7-caps and convex 8-gons:
- Formalizes the ambient source sectors `S = srcCup7 c`, `B = srcCap6 c`, `O = (S ∪ B)ᶜ`.
- Formalizes the mixed owner set `K = {s ∈ S ∩ B | s ends a 6-cup}`, unique three-chain locks
  `L = {lock s | s ∈ K}` via `ErdosSzekeres.Omission.ThreeChain.three_chain`, latest owners `s_q`,
  and full penultimate augmentation sets `V_q ⊆ B \ S`.
- Proves the ordinary domains `I = (S ∩ B) \ K` (`|I| ≤ u`) and `Y = (O ∪ K ∪ V) \ L` (`|Y| ≤ T`),
  and the exact non-negative deficit identity:
    `u + T = b + p + (u - |I|) + (T - |Y|) + ∑ q ∈ L, (|V_q| - 1) + |L \ O|`.
- Combines with `OutgoingDiagram.shifted_rows_bound` (`ρ = 882 - n - 5a - 4z ≥ 0`) and
  `OutgoingDiagram.card_B_sdiff_S_le` (`ε = T - z ≥ 0`) to prove the exact budget equation:
    `6 * n + ρ + ε + 5 * δ = 882 + 5 * u + 6 * T`.
- Derives `esNumber_eight_le_288_of_bounds : N66Bound 54 → N857Bound 42 → ForcesConvexNGon 288 8`
  and `esNumber_eight_le_288 : N66Bound 54 → N857Bound 42 → esNumber 8 ≤ 288` with ZERO `E302ZZ`
  dependency.
-/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks
  ErdosSzekeres.Omission.Subsets ErdosSzekeres.Omission.ThreeChain ES301Rows

namespace ES8H3

section SectorDeficit

variable {n : ℕ}

/-! ### List extraction helpers for `StartingPath` and `EndingPath` -/

private theorem no_cap7_list (c : Configuration n) (nc : ¬ c.HasCap 7) :
    ¬ (colorConfig c.cup true).HasNCap 7 (Finset.range n) :=
  fun h => nc (ListGeometry.hasCap_of_list c h)

private theorem start_cup7_list (c : Configuration n) {s a : ℕ}
    (p : ResidualRanks.StartingPath n c.cup true s a 7) :
    ∃ b d v u t : ℕ, (colorConfig c.cup true).Cup [s, a, b, d, v, u, t] ∧ t < n := by
  obtain ⟨xs, len, chain, inside⟩ := ResidualRanks.list_witness p
  have hlen : xs.length = 5 := by simp at len; omega
  obtain ⟨b, d, v, u, t, rfl⟩ := ES301Rows.five_list hlen
  exact ⟨b, d, v, u, t, chain, Finset.mem_range.mp (inside t (by simp))⟩

private theorem start_cap6_list (c : Configuration n) {s q : ℕ}
    (p : ResidualRanks.StartingPath n c.cup false s q 6) :
    ∃ r3 r4 r5 r6 : ℕ, (colorConfig c.cup false).Cup [s, q, r3, r4, r5, r6] ∧ r6 < n := by
  obtain ⟨xs, len, chain, inside⟩ := ResidualRanks.list_witness p
  have hlen : xs.length = 4 := by simp at len; omega
  obtain ⟨r3, r4, r5, r6, rfl⟩ := List.length_eq_four.mp hlen
  exact ⟨r3, r4, r5, r6, chain, Finset.mem_range.mp (inside r6 (by simp))⟩

private theorem end_cup6_list (c : Configuration n) {x5 s : ℕ}
    (p : ActualRanks.EndingPath c.cup true x5 s 6) :
    ∃ x1 x2 x3 x4 : ℕ, (colorConfig c.cup true).Cup [x1, x2, x3, x4, x5, s] := by
  obtain ⟨xs, len, chain, _⟩ := ActualRanks.list_witness p
  have hlen : xs.length = 4 := by simp at len; omega
  obtain ⟨x1, x2, x3, x4, rfl⟩ := List.length_eq_four.mp hlen
  exact ⟨x1, x2, x3, x4, by simpa using chain⟩

private theorem startingPath_of_cup7 (c : Configuration n) {s a b d v u t : ℕ}
    (h : (colorConfig c.cup true).Cup [s, a, b, d, v, u, t]) (ht : t < n) :
    ResidualRanks.StartingPath n c.cup true s a 7 := by
  simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at h
  obtain ⟨sa, c1, ab, c2, bd, c3, dv, c4, vu, c5, ut⟩ := h
  exact .step (.step (.step (.step (.step (.pair ut ht) vu c5) dv c4) bd c3) ab c2) sa c1

private theorem startingPath_of_cap6 (c : Configuration n) {s q r3 r4 r5 r6 : ℕ}
    (h : (colorConfig c.cup false).Cup [s, q, r3, r4, r5, r6]) (hr : r6 < n) :
    ResidualRanks.StartingPath n c.cup false s q 6 := by
  simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at h
  obtain ⟨sq, c1, qr3, c2, r34, c3, r45, c4, r56⟩ := h
  exact .step (.step (.step (.step (.pair r56 hr) r45 c4) r34 c3) qr3 c2) sq c1

private theorem endingPath_of_cup6 (c : Configuration n) {x1 x2 x3 x4 x5 s : ℕ}
    (h : (colorConfig c.cup true).Cup [x1, x2, x3, x4, x5, s]) :
    ActualRanks.EndingPath c.cup true x5 s 6 := by
  simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at h
  obtain ⟨h12, c1, h23, c2, h34, c3, h45, c4, h5s⟩ := h
  exact .step (.step (.step (.step (.pair h12) h23 c1) h34 c2) h45 c3) h5s c4

/-! ### Seam exclusion lemmas -/

theorem not_srcCap6_of_endCup7 (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    {a b d e f u t : ℕ} (ht : t < n)
    (hcup : (colorConfig c.cup true).Cup [a, b, d, e, f, u, t]) :
    (⟨t, ht⟩ : Fin n) ∉ srcCap6 c := by
  classical
  intro hmem
  obtain ⟨q, hp⟩ := (Finset.mem_filter.mp hmem).2
  obtain ⟨r3, r4, r5, r6, hcap, hr6⟩ := start_cap6_list c hp
  simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at hcup hcap
  obtain ⟨ab, c1, bd, c2, de, c3, ef, c4, fu, c5, ut⟩ := hcup
  obtain ⟨tq, k1, qr3, k2, r34, k3, r45, k4, r56⟩ := hcap
  cases h : c.cup u t q with
  | true =>
    apply no_cup8_of_no_oct c noOct
    refine ⟨[a, b, d, e, f, u, t, q], ⟨?_, rfl⟩, ?_⟩
    · simpa only [Config.Cup.cons3, Config.Cup.pair, colorConfig] using
        And.intro ab (And.intro c1 ⟨bd, c2, de, c3, ef, c4, fu, c5, ut, h, tq⟩)
    · intro z hz; simp at hz; apply Finset.mem_range.mpr; omega
  | false =>
    apply no_cap7_list c nc
    refine ⟨[u, t, q, r3, r4, r5, r6], ⟨(false_cup_iff_cap _ _).mp ?_, rfl⟩, ?_⟩
    · simpa only [Config.Cup.cons3, Config.Cup.pair, colorConfig] using
        And.intro ut (And.intro h ⟨tq, k1, qr3, k2, r34, k3, r45, k4, r56⟩)
    · intro z hz; simp at hz; apply Finset.mem_range.mpr; omega

theorem not_srcCup7_of_endCap6 (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    {a b d e u t : ℕ} (ht : t < n)
    (hcap : (colorConfig c.cup false).Cup [a, b, d, e, u, t]) :
    (⟨t, ht⟩ : Fin n) ∉ srcCup7 c := by
  classical
  intro hmem
  obtain ⟨w, hp⟩ := (Finset.mem_filter.mp hmem).2
  obtain ⟨p3, p4, p5, p6, p7, hcup, hp7⟩ := start_cup7_list c hp
  simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at hcap hcup
  obtain ⟨ab, k1, bd, k2, de, k3, eu, k4, ut⟩ := hcap
  obtain ⟨tw, c1, wp3, c2, p34, c3, p45, c4, p56, c5, p67⟩ := hcup
  cases h : c.cup u t w with
  | false =>
    apply no_cap7_list c nc
    refine ⟨[a, b, d, e, u, t, w], ⟨(false_cup_iff_cap _ _).mp ?_, rfl⟩, ?_⟩
    · simpa only [Config.Cup.cons3, Config.Cup.pair, colorConfig] using
        And.intro ab (And.intro k1 ⟨bd, k2, de, k3, eu, k4, ut, h, tw⟩)
    · intro z hz; simp at hz; apply Finset.mem_range.mpr; omega
  | true =>
    apply no_cup8_of_no_oct c noOct
    refine ⟨[u, t, w, p3, p4, p5, p6, p7], ⟨?_, rfl⟩, ?_⟩
    · simpa only [Config.Cup.cons3, Config.Cup.pair, colorConfig] using
        And.intro ut (And.intro h ⟨tw, c1, wp3, c2, p34, c3, p45, c4, p56, c5, p67⟩)
    · intro z hz; simp at hz; apply Finset.mem_range.mpr; omega

/-! ### Mixed owners `K` and unique three-chain locks `L` -/

/-- Ambient mixed owners: vertices in `S ∩ B` that also end an ambient 6-cup. -/
noncomputable def lockOwners (c : Configuration n) : Finset (Fin n) := by
  classical exact (srcCup7 c ∩ srcCap6 c).filter fun s => ∃ u, ActualRanks.EndingPath c.cup true u s.val 6

/-- Three-chain lock existence and uniqueness for every `s ∈ K`. -/
theorem exists_unique_lock (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    {s : Fin n} (hs : s ∈ lockOwners c) :
    ∃ q : Fin n,
      (∀ a b d v u t, (colorConfig c.cup true).Cup [s.val, a, b, d, v, u, t] → t < n → t = q.val) ∧
      (∀ y r3 r4 r5 r6, (colorConfig c.cup false).Cup [s.val, y, r3, r4, r5, r6] → r6 < n → y = q.val) ∧
      (∃ a b d v u, (colorConfig c.cup true).Cup [s.val, a, b, d, v, u, q.val]) ∧
      (∃ r3 r4 r5 r6, (colorConfig c.cup false).Cup [s.val, q.val, r3, r4, r5, r6] ∧ r6 < n) := by
  classical
  have ⟨hSB, u0, hend⟩ := Finset.mem_filter.mp hs
  have ⟨hS, hB⟩ := Finset.mem_inter.mp hSB
  obtain ⟨x1, x2, x3, x4, hinc⟩ := end_cup6_list c hend
  obtain ⟨a0, hcupP⟩ := (Finset.mem_filter.mp hS).2
  obtain ⟨b0, d0, v0, u1, t0, hcup0, ht0⟩ := start_cup7_list c hcupP
  obtain ⟨q0, hcapP⟩ := (Finset.mem_filter.mp hB).2
  obtain ⟨r30, r40, r50, r60, hcap0, hr60⟩ := start_cap6_list c hcapP
  have hqt0 : q0 = t0 := by
    by_contra hne
    exact three_chain c x1 x2 x3 x4 u0 s.val q0 r30 r40 r50 r60 a0 b0 d0 v0 u1 t0
      hinc hcap0 hcup0 s.isLt hr60 ht0 hne (no_cap7_list c nc) noOct
  subst hqt0
  refine ⟨⟨q0, ht0⟩, ?_, ?_, ⟨a0, b0, d0, v0, u1, hcup0⟩, ⟨r30, r40, r50, r60, hcap0, hr60⟩⟩
  · intro a b d v u t hcup ht
    by_contra hne
    exact three_chain c x1 x2 x3 x4 u0 s.val q0 r30 r40 r50 r60 a b d v u t
      hinc hcap0 hcup s.isLt hr60 ht (Ne.symm hne) (no_cap7_list c nc) noOct
  · intro y r3 r4 r5 r6 hcap hr6
    by_contra hne
    exact three_chain c x1 x2 x3 x4 u0 s.val y r3 r4 r5 r6 a0 b0 d0 v0 u1 q0
      hinc hcap hcup0 s.isLt hr6 ht0 hne (no_cap7_list c nc) noOct

/-- The unique lock vertex `q_s` of `s ∈ K` (and `s` for `s ∉ K`). -/
noncomputable def lockOf (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) (s : Fin n) : Fin n := by
  classical
  exact if hs : s ∈ lockOwners c then Classical.choose (exists_unique_lock c nc noOct hs) else s

theorem lockOf_spec (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    {s : Fin n} (hs : s ∈ lockOwners c) :
    let q := lockOf c nc noOct s
    (∀ a b d v u t, (colorConfig c.cup true).Cup [s.val, a, b, d, v, u, t] → t < n → t = q.val) ∧
    (∀ y r3 r4 r5 r6, (colorConfig c.cup false).Cup [s.val, y, r3, r4, r5, r6] → r6 < n → y = q.val) ∧
    (∃ a b d v u, (colorConfig c.cup true).Cup [s.val, a, b, d, v, u, q.val]) ∧
    (∃ r3 r4 r5 r6, (colorConfig c.cup false).Cup [s.val, q.val, r3, r4, r5, r6] ∧ r6 < n) := by
  classical
  simp only [lockOf, dif_pos hs]
  exact Classical.choose_spec (exists_unique_lock c nc noOct hs)

/-- Set of distinct ambient lock vertices `L = {q_s : s ∈ K}`. -/
noncomputable def lockSet (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) : Finset (Fin n) := by
  classical exact (lockOwners c).image (lockOf c nc noOct)

theorem lockSet_disjoint_B (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    Disjoint (lockSet c nc noOct) (srcCap6 c) := by
  classical
  refine Finset.disjoint_left.mpr fun q hq => ?_
  obtain ⟨s, hs, rfl⟩ := Finset.mem_image.mp hq
  obtain ⟨_, _, ⟨a, b, d, v, u, hcup⟩, _⟩ := lockOf_spec c nc noOct hs
  exact not_srcCap6_of_endCup7 c nc noOct (lockOf c nc noOct s).isLt hcup

/-! ### Latest owner `s_q` and full penultimate augmentation sets `V_q` -/

noncomputable def ownersOf (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) (q : Fin n) : Finset (Fin n) := by
  classical exact (lockOwners c).filter fun s => lockOf c nc noOct s = q

theorem ownersOf_nonempty (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    {q : Fin n} (hq : q ∈ lockSet c nc noOct) : (ownersOf c nc noOct q).Nonempty := by
  classical
  obtain ⟨s, hs, hsq⟩ := Finset.mem_image.mp hq
  exact ⟨s, Finset.mem_filter.mpr ⟨hs, hsq⟩⟩

noncomputable def latestOwner (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    (q : Fin n) (hq : q ∈ lockSet c nc noOct) : Fin n :=
  (ownersOf c nc noOct q).max' (ownersOf_nonempty c nc noOct hq)

theorem latestOwner_mem (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    {q : Fin n} (hq : q ∈ lockSet c nc noOct) :
    latestOwner c nc noOct q hq ∈ lockOwners c ∧
    lockOf c nc noOct (latestOwner c nc noOct q hq) = q := by
  classical
  exact Finset.mem_filter.mp (Finset.max'_mem (ownersOf c nc noOct q) (ownersOf_nonempty c nc noOct hq))

theorem le_latestOwner (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    {q s : Fin n} (hq : q ∈ lockSet c nc noOct)
    (hs : s ∈ lockOwners c) (hsq : lockOf c nc noOct s = q) :
    s ≤ latestOwner c nc noOct q hq := by
  classical
  exact Finset.le_max' (ownersOf c nc noOct q) s (Finset.mem_filter.mpr ⟨hs, hsq⟩)

/-- Full penultimate vertex set `V_q`: all penultimate vertices of all 7-cups from `s_q` to `q`. -/
noncomputable def penultSet (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) (q : Fin n) : Finset (Fin n) := by
  classical
  exact if hq : q ∈ lockSet c nc noOct then
    Finset.univ.filter fun v =>
      ∃ a b d u : ℕ, (colorConfig c.cup true).Cup [(latestOwner c nc noOct q hq).val, a, b, d, u, v.val, q.val]
  else ∅

theorem penultSet_nonempty (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    {q : Fin n} (hq : q ∈ lockSet c nc noOct) : (penultSet c nc noOct q).Nonempty := by
  classical
  have ⟨hsK, hsq⟩ := latestOwner_mem c nc noOct hq
  obtain ⟨_, _, ⟨a, b, d, u, v, hcup⟩, _⟩ := lockOf_spec c nc noOct hsK
  rw [hsq] at hcup
  have hord := hcup.1
  simp only [List.isChain_cons_cons] at hord
  have hvn : v < n := lt_trans hord.2.2.2.2.2.1 q.isLt
  refine ⟨⟨v, hvn⟩, ?_⟩
  simp only [penultSet, dif_pos hq, Finset.mem_filter, Finset.mem_univ, true_and]
  exact ⟨a, b, d, u, hcup⟩

/-- Core penultimate augmentation properties for every `v ∈ V_q`:
1. `v ∈ B \ S` (`v ∈ srcCap6 c ∧ v ∉ srcCup7 c`),
2. Every 6-cap starting at `v` has second vertex `q`, and one exists starting with `(v, q)`. -/
theorem penult_props (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    {q v : Fin n} (hq : q ∈ lockSet c nc noOct) (hv : v ∈ penultSet c nc noOct q) :
    v ∈ srcCap6 c ∧ v ∉ srcCup7 c ∧
    (∃ r3 r4 r5 r6, (colorConfig c.cup false).Cup [v.val, q.val, r3, r4, r5, r6] ∧ r6 < n) ∧
    (∀ y r3 r4 r5 r6, (colorConfig c.cup false).Cup [v.val, y, r3, r4, r5, r6] → r6 < n → y = q.val) := by
  classical
  simp only [penultSet, dif_pos hq, Finset.mem_filter, Finset.mem_univ, true_and] at hv
  set sq := latestOwner c nc noOct q hq
  have ⟨hsK, hsq⟩ := latestOwner_mem c nc noOct hq
  obtain ⟨huniqCup, _, _, ⟨r3, r4, r5, r6, hcap0, hr6⟩⟩ := lockOf_spec c nc noOct hsK
  rw [hsq] at huniqCup hcap0
  obtain ⟨a, b, d, u, hcup⟩ := hv
  have hcup' := hcup; have hcap0' := hcap0
  simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at hcup' hcap0'
  obtain ⟨sa, c1, ab, c2, bd, c3, du, c4, uv, c5, vq⟩ := hcup'
  obtain ⟨sq_q, k1, qr3, k2, r34, k3, r45, k4, r56⟩ := hcap0'
  -- 1. Build actual 6-cap [v, q, r3, r4, r5, r6]
  have hvqr3 : c.cup v.val q.val r3 = false := by
    cases h : c.cup v.val q.val r3 with
    | false => rfl
    | true =>
      exfalso
      apply no_cup8_of_no_oct c noOct
      refine ⟨[sq.val, a, b, d, u, v.val, q.val, r3], ⟨?_, rfl⟩, ?_⟩
      · simpa only [Config.Cup.cons3, Config.Cup.pair, colorConfig] using
          And.intro sa (And.intro c1 ⟨ab, c2, bd, c3, du, c4, uv, c5, vq, h, qr3⟩)
      · intro z hz; simp at hz; apply Finset.mem_range.mpr; omega
  have hvcap : (colorConfig c.cup false).Cup [v.val, q.val, r3, r4, r5, r6] := by
    simpa only [Config.Cup.cons3, Config.Cup.pair, colorConfig] using
      And.intro vq (And.intro hvqr3 ⟨qr3, k2, r34, k3, r45, k4, r56⟩)
  have hvB : v ∈ srcCap6 c :=
    Finset.mem_filter.mpr ⟨Finset.mem_univ v, ⟨q.val, startingPath_of_cap6 c hvcap hr6⟩⟩
  -- 2. Every 6-cap from v has second vertex q
  have hvUniq : ∀ y y3 y4 y5 y6, (colorConfig c.cup false).Cup [v.val, y, y3, y4, y5, y6] →
      y6 < n → y = q.val := by
    intro y y3 y4 y5 y6 hycap hy6
    have hycap' := hycap
    simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at hycap'
    obtain ⟨vy, j1, yy3, j2, y34, j3, y45, j4, y56⟩ := hycap'
    have huvy : c.cup u v.val y = true := by
      cases h : c.cup u v.val y with
      | true => rfl
      | false =>
        exfalso
        apply no_cap7_list c nc
        refine ⟨[u, v.val, y, y3, y4, y5, y6], ⟨(false_cup_iff_cap _ _).mp ?_, rfl⟩, ?_⟩
        · simpa only [Config.Cup.cons3, Config.Cup.pair, colorConfig] using
            And.intro uv (And.intro h ⟨vy, j1, yy3, j2, y34, j3, y45, j4, y56⟩)
        · intro z hz; simp at hz; apply Finset.mem_range.mpr; omega
    have hcup_y : (colorConfig c.cup true).Cup [sq.val, a, b, d, u, v.val, y] := by
      simpa only [Config.Cup.cons3, Config.Cup.pair, colorConfig] using
        And.intro sa (And.intro c1 ⟨ab, c2, bd, c3, du, c4, uv, huvy, vy⟩)
    exact huniqCup a b d u v.val y hcup_y (by omega)
  -- 3. v ∉ S (otherwise v ∈ K with lock v = q and v > sq, contradicting maximality of sq!)
  have hvNotS : v ∉ srcCup7 c := by
    intro hvS
    have hvEnd6 : ActualRanks.EndingPath c.cup true u v.val 6 := by
      apply endingPath_of_cup6 c
      simpa only [Config.Cup.cons3, Config.Cup.pair, colorConfig] using
        And.intro sa (And.intro c1 ⟨ab, c2, bd, c3, du, c4, uv⟩)
    have hvK : v ∈ lockOwners c :=
      Finset.mem_filter.mpr ⟨Finset.mem_inter.mpr ⟨hvS, hvB⟩, ⟨u, hvEnd6⟩⟩
    have hvLock : lockOf c nc noOct v = q := by
      have hspec := (lockOf_spec c nc noOct hvK).2.1 q.val r3 r4 r5 r6 hvcap hr6
      exact Fin.ext hspec.symm
    have hle := le_latestOwner c nc noOct hq hvK hvLock
    have hlt : sq.val < v.val := by omega
    exact not_lt_of_ge hle hlt
  exact ⟨hvB, hvNotS, ⟨r3, r4, r5, r6, hvcap, hr6⟩, hvUniq⟩

theorem penultSet_pairwiseDisjoint (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    (lockSet c nc noOct : Set (Fin n)).PairwiseDisjoint (penultSet c nc noOct) := by
  intro q1 hq1 q2 hq2 hne
  refine Finset.disjoint_left.mpr fun v hv1 hv2 => hne ?_
  have ⟨_, _, ⟨r3, r4, r5, r6, hcap1, hr6⟩, _⟩ := penult_props c nc noOct hq1 hv1
  have ⟨_, _, _, huniq2⟩ := penult_props c nc noOct hq2 hv2
  exact Fin.ext (huniq2 q1.val r3 r4 r5 r6 hcap1 hr6)

/-! ### Ordinary domains `I` and `Y`, and the Exact Non-Negative Deficit Identity -/

noncomputable def domainI (c : Configuration n) : Finset (Fin n) :=
  (srcCup7 c ∩ srcCap6 c) \ lockOwners c

noncomputable def penultUnion (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) : Finset (Fin n) := by
  classical exact (lockSet c nc noOct).biUnion (penultSet c nc noOct)

noncomputable def domainY (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) : Finset (Fin n) :=
  (sectorO c ∪ lockOwners c ∪ penultUnion c nc noOct) \ lockSet c nc noOct

private theorem mem_natSet_iff {S : Finset (Fin n)} {x : ℕ} :
    x ∈ natSet S ↔ ∃ h : x < n, (⟨x, h⟩ : Fin n) ∈ S := by
  simp only [natSet, Finset.mem_image]
  constructor
  · rintro ⟨i, hi, rfl⟩; exact ⟨i.isLt, hi⟩
  · rintro ⟨h, hi⟩; exact ⟨⟨x, h⟩, hi, rfl⟩

theorem domainI_card_le {u : ℕ} (hu : N66Bound u) (c : Configuration n)
    (nc : ¬ c.HasCap 7) (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    (domainI c).card ≤ u := by
  classical
  apply hu _ (restrict c (domainI c)) _ _ (restrict_no_octagon c _ noOct)
  · apply restrict_no_cap
    rintro ⟨xs, ⟨hcap, hlen⟩, hinside⟩
    obtain ⟨a, b, d, e, w, t, rfl⟩ := ES301Rows.six_list hlen
    obtain ⟨htn, htMem⟩ := mem_natSet_iff.mp (hinside t (by simp))
    have htS : (⟨t, htn⟩ : Fin n) ∈ srcCup7 c := (Finset.mem_inter.mp (Finset.mem_sdiff.mp htMem).1).1
    exact not_srcCup7_of_endCap6 c nc noOct htn ((false_cup_iff_cap _ _).mpr hcap) htS
  · apply restrict_no_cup
    rintro ⟨xs, ⟨hcup, hlen⟩, hinside⟩
    obtain ⟨a, b, d, e, w, t, rfl⟩ := ES301Rows.six_list hlen
    obtain ⟨htn, htMem⟩ := mem_natSet_iff.mp (hinside t (by simp))
    have htSB := (Finset.mem_sdiff.mp htMem).1
    have htNotK := (Finset.mem_sdiff.mp htMem).2
    exact htNotK (Finset.mem_filter.mpr ⟨htSB, ⟨w, endingPath_of_cup6 c hcup⟩⟩)

theorem domainY_card_le {T : ℕ} (hT : N67Bound T) (c : Configuration n)
    (nc : ¬ c.HasCap 7) (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    (domainY c nc noOct).card ≤ T := by
  classical
  apply hT _ (restrict c (domainY c nc noOct)) _ _ (restrict_no_octagon c _ noOct)
  · apply restrict_no_cap
    rintro ⟨xs, ⟨hcap, hlen⟩, hinside⟩
    obtain ⟨v, y, r3, r4, r5, r6, rfl⟩ := ES301Rows.six_list hlen
    obtain ⟨hvn, hvMem⟩ := mem_natSet_iff.mp (hinside v (by simp))
    obtain ⟨hyn, hyMem⟩ := mem_natSet_iff.mp (hinside y (by simp))
    obtain ⟨hr6n, _⟩ := mem_natSet_iff.mp (hinside r6 (by simp))
    have hyNotL : (⟨y, hyn⟩ : Fin n) ∉ lockSet c nc noOct := (Finset.mem_sdiff.mp hyMem).2
    have hcapF := (false_cup_iff_cap _ _).mpr hcap
    have hvB : (⟨v, hvn⟩ : Fin n) ∈ srcCap6 c :=
      Finset.mem_filter.mpr ⟨Finset.mem_univ _, ⟨y, startingPath_of_cap6 c hcapF hr6n⟩⟩
    rcases Finset.mem_union.mp (Finset.mem_sdiff.mp hvMem).1 with hOK | hV
    · rcases Finset.mem_union.mp hOK with hO | hK
      · simp [sectorO] at hO; exact hO.2 hvB
      · have heq := (lockOf_spec c nc noOct hK).2.1 y r3 r4 r5 r6 hcapF hr6n
        have hyLock : (⟨y, hyn⟩ : Fin n) = lockOf c nc noOct ⟨v, hvn⟩ := Fin.ext heq
        exact hyNotL (hyLock ▸ Finset.mem_image_of_mem _ hK)
    · obtain ⟨q, hqL, hvq⟩ := Finset.mem_biUnion.mp hV
      have heq := (penult_props c nc noOct hqL hvq).2.2.2 y r3 r4 r5 r6 hcapF hr6n
      have hyEq : (⟨y, hyn⟩ : Fin n) = q := Fin.ext heq
      exact hyNotL (hyEq ▸ hqL)
  · apply restrict_no_cup
    rintro ⟨xs, ⟨hcup, hlen⟩, hinside⟩
    obtain ⟨v, a, b, d, w, u, t, rfl⟩ := ES301Rows.seven_list hlen
    obtain ⟨hvn, hvMem⟩ := mem_natSet_iff.mp (hinside v (by simp))
    obtain ⟨htn, htMem⟩ := mem_natSet_iff.mp (hinside t (by simp))
    have htNotL : (⟨t, htn⟩ : Fin n) ∉ lockSet c nc noOct := (Finset.mem_sdiff.mp htMem).2
    have hvS : (⟨v, hvn⟩ : Fin n) ∈ srcCup7 c :=
      Finset.mem_filter.mpr ⟨Finset.mem_univ _, ⟨a, startingPath_of_cup7 c hcup htn⟩⟩
    rcases Finset.mem_union.mp (Finset.mem_sdiff.mp hvMem).1 with hOK | hV
    · rcases Finset.mem_union.mp hOK with hO | hK
      · simp [sectorO] at hO; exact hO.1 hvS
      · have heq := (lockOf_spec c nc noOct hK).1 a b d w u t hcup htn
        have htLock : (⟨t, htn⟩ : Fin n) = lockOf c nc noOct ⟨v, hvn⟩ := Fin.ext heq
        exact htNotL (htLock ▸ Finset.mem_image_of_mem _ hK)
    · obtain ⟨q, hqL, hvq⟩ := Finset.mem_biUnion.mp hV
      exact (penult_props c nc noOct hqL hvq).2.1 hvS

/-- Exact non-negative sector-deficit decomposition:
`u + T = b + p + (u - |I|) + (T - |Y|) + ∑ q ∈ L, (|V_q| - 1) + |L \ O|`. -/
theorem exact_sector_deficit_identity {u T : ℕ} (hu : N66Bound u) (hT : N67Bound T)
    (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    let b := (srcCup7 c ∩ srcCap6 c).card
    let p := (sectorO c).card
    let L := lockSet c nc noOct
    u + T = b + p + (u - (domainI c).card) + (T - (domainY c nc noOct).card) +
      (∑ q ∈ L, ((penultSet c nc noOct q).card - 1)) + (L \ sectorO c).card := by
  classical
  set S := srcCup7 c
  set B := srcCap6 c
  set O := sectorO c
  set K := lockOwners c
  set L := lockSet c nc noOct
  set V := penultUnion c nc noOct
  set I := domainI c
  set Y := domainY c nc noOct
  have hI_le : I.card ≤ u := domainI_card_le hu c nc noOct
  have hY_le : Y.card ≤ T := domainY_card_le hT c nc noOct
  have hK_sub_SB : K ⊆ S ∩ B := Finset.filter_subset _ _
  have hK_sub_B : K ⊆ B := hK_sub_SB.trans Finset.inter_subset_right
  have hV_sub_BS : V ⊆ B \ S := by
    intro v hv
    obtain ⟨q, hqL, hvq⟩ := Finset.mem_biUnion.mp hv
    have hp := penult_props c nc noOct hqL hvq
    exact Finset.mem_sdiff.mpr ⟨hp.1, hp.2.1⟩
  have hV_sub_B : V ⊆ B := hV_sub_BS.trans Finset.sdiff_subset
  have hDisj_OK : Disjoint O K := Finset.disjoint_left.mpr fun x hO hK => by
    simp [O, sectorO] at hO; exact hO.2 (hK_sub_B hK)
  have hDisj_OV : Disjoint O V := Finset.disjoint_left.mpr fun x hO hV => by
    simp [O, sectorO] at hO; exact hO.2 (hV_sub_B hV)
  have hDisj_KV : Disjoint K V := Finset.disjoint_left.mpr fun x hK hV =>
    (Finset.mem_sdiff.mp (hV_sub_BS hV)).2 (Finset.mem_inter.mp (hK_sub_SB hK)).1
  have hDisj_LB : Disjoint L B := lockSet_disjoint_B c nc noOct
  -- Exact cardinality of V
  have hV_card : V.card = ∑ q ∈ L, (penultSet c nc noOct q).card :=
    Finset.card_biUnion (penultSet_pairwiseDisjoint c nc noOct)
  -- Each V_q has card ≥ 1, so ∑ (|V_q| - 1) + |L| = |V|
  have hV_split : (∑ q ∈ L, ((penultSet c nc noOct q).card - 1)) + L.card = V.card := by
    rw [hV_card, Finset.card_eq_sum_ones, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro q hq
    have hpos : 1 ≤ (penultSet c nc noOct q).card :=
      Finset.Nonempty.card_pos (penultSet_nonempty c nc noOct hq)
    omega
  -- Exact cardinality of Y = (O ∪ K ∪ V) \ L:
  -- since L ∩ (K ∪ V) = ∅, (O ∪ K ∪ V) ∩ L = O ∩ L!
  have hInter_L : (O ∪ K ∪ V) ∩ L = L ∩ O := by
    ext x
    simp only [Finset.mem_inter, Finset.mem_union]
    constructor
    · rintro ⟨(hO | hK) | hV, hxL⟩
      · exact ⟨hxL, hO⟩
      · exact False.elim (Finset.disjoint_left.mp hDisj_LB hxL (hK_sub_B hK))
      · exact False.elim (Finset.disjoint_left.mp hDisj_LB hxL (hV_sub_B hV))
    · rintro ⟨hxL, hxO⟩
      exact ⟨Or.inl (Or.inl hxO), hxL⟩
  have hY_card : Y.card + (L ∩ O).card = O.card + K.card + V.card := by
    have h1 := Finset.card_sdiff_add_card_inter (O ∪ K ∪ V) L
    rw [hInter_L] at h1
    have h2 : (O ∪ K ∪ V).card = O.card + K.card + V.card := by
      rw [Finset.card_union_of_disjoint (Finset.disjoint_union_left.mpr ⟨hDisj_OV, hDisj_KV⟩),
        Finset.card_union_of_disjoint hDisj_OK]
    change Y.card + (L ∩ O).card = (O ∪ K ∪ V).card at h1
    omega
  have hL_split : (L \ O).card + (L ∩ O).card = L.card := Finset.card_sdiff_add_card_inter L O
  have hI_split : I.card + K.card = (S ∩ B).card := by
    have := Finset.card_sdiff_add_card_eq_card hK_sub_SB
    exact this
  omega

/-- Exact sector partition cardinality: `a + z + b + p = n`. -/
theorem sector_partition_card (c : Configuration n) :
    (srcCup7 c \ srcCap6 c).card + (srcCap6 c \ srcCup7 c).card +
    (srcCup7 c ∩ srcCap6 c).card + (sectorO c).card = n := by
  classical
  have h1 := Finset.card_sdiff_add_card_inter (srcCup7 c) (srcCap6 c)
  have h2 := Finset.card_sdiff_add_card_inter (srcCap6 c) (srcCup7 c)
  have h3 := Finset.card_union_add_card_inter (srcCup7 c) (srcCap6 c)
  have h4 := Finset.card_add_card_compl (srcCup7 c ∪ srcCap6 c)
  simp only [Fintype.card_fin] at h4
  have hcomm : (srcCap6 c ∩ srcCup7 c).card = (srcCup7 c ∩ srcCap6 c).card := by
    rw [Finset.inter_comm]
  change _ + _ + _ + (srcCup7 c ∪ srcCap6 c)ᶜ.card = n
  omega

/-- Exact global sector-deficit budget identity:
`6 * n + ρ + ε + 5 * δ = 882 + 5 * u + 6 * T`. -/
theorem exact_budget_identity {u T : ℕ} (hu : N66Bound u) (hT : N67Bound T)
    (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    let a := (srcCup7 c \ srcCap6 c).card
    let z := (srcCap6 c \ srcCup7 c).card
    let L := lockSet c nc noOct
    let ρ := 882 - (n + 5 * a + 4 * z)
    let ε := T - z
    let δ := (u - (domainI c).card) + (T - (domainY c nc noOct).card) +
      (∑ q ∈ L, ((penultSet c nc noOct q).card - 1)) + (L \ sectorO c).card
    6 * n + ρ + ε + 5 * δ = 882 + 5 * u + 6 * T := by
  have hpart := sector_partition_card c
  have hrows := shifted_rows_bound c nc noOct
  have hslice := card_B_sdiff_S_le hT c nc noOct
  have hdef := exact_sector_deficit_identity hu hT c nc noOct
  dsimp only at hdef ⊢
  omega

/-- General parameterized asymmetric bound from `N66Bound u` and `N67Bound T`. -/
theorem asymmetric_of_n66_n67 {u T : ℕ} (hu : N66Bound u) (hT : N67Bound T) :
    AsymmetricBound ((882 + 5 * u + 6 * T) / 6) := by
  intro n c nc noOct
  have hbud := exact_budget_identity hu hT c nc noOct
  dsimp only at hbud
  omega

/-- General parameterized asymmetric bound from `N66Bound u` and `N857Bound C`. -/
theorem asymmetric_of_n66_n857 {u C : ℕ} (hu : N66Bound u) (hC : N857Bound C) :
    AsymmetricBound ((882 + 5 * u + 6 * (9 * C / 4)) / 6) :=
  asymmetric_of_n66_n67 hu (n67_of_n857 hC)

/-- General parameterized Erdős–Szekeres forcing theorem from `N66Bound u` and `N857Bound C`. -/
theorem forces_of_n66_n857 {u C : ℕ} (hu : N66Bound u) (hC : N857Bound C) :
    ForcesConvexNGon ((882 + 5 * u + 6 * (9 * C / 4)) / 6 + 2) 8 :=
  forces_of_asymmetric_bound (asymmetric_of_n66_n857 hu hC)

/-- **H3 Sector-Deficit Theorem (`Q_8 ≤ 286`):**
`N(8,6,6) ≤ 54` and `N(8,5,7) ≤ 42` imply `AsymmetricBound 286`. -/
theorem asymmetric_286_of_bounds (h66 : N66Bound 54) (h857 : N857Bound 42) :
    AsymmetricBound 286 :=
  asymmetric_of_n66_n857 h66 h857

/-- **H3 Main Forcing Theorem (`ES(8) ≤ 288`):**
`N(8,6,6) ≤ 54` and `N(8,5,7) ≤ 42` imply `ForcesConvexNGon 288 8`,
with ZERO dependency on the 44M-leaf `E302ZZ` balanced tree. -/
theorem esNumber_eight_le_288_of_bounds (h66 : N66Bound 54) (h857 : N857Bound 42) :
    ForcesConvexNGon 288 8 :=
  forces_of_asymmetric_bound (asymmetric_286_of_bounds h66 h857)

/-- Numeric form: `N(8,6,6) ≤ 54` and `N(8,5,7) ≤ 42` imply `esNumber 8 ≤ 288`. -/
theorem esNumber_eight_le_288 (h66 : N66Bound 54) (h857 : N857Bound 42) :
    esNumber 8 ≤ 288 :=
  esNumber_le_of_forces (esNumber_eight_le_288_of_bounds h66 h857)

end SectorDeficit

end ES8H3
