import ES8H3.HorizReflect

/-!
# Lock-Interval Disjointness and the Reversal-Lock Packing Bound

Proves Facts F1–F4 for ambient forward locks `(s, q)` (`s ∈ K`, `q = lockOf s`),
the pairwise disjointness of lock intervals `[s_q, q]` and the 5-point-per-lock bound
`5 * |L| ≤ |U ∩ (B \ S)|`, Universal Seams 1 & 2, the 4-case **Lock-Interval Disjointness Lemma**
`U ∩ U' = ∅`, and the combined reversal-lock packing inequality:
  `12 * (|L| + |L'|) + ε + ε' + 2 * u ≤ 4 * T + δ + δ'`.
-/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks
  ErdosSzekeres.Omission.Subsets ErdosSzekeres.Omission.ThreeChain
  ErdosSzekeres.Omission.CupExtension ES301Rows

namespace ES8H3

section LockDisjoint

variable {n : ℕ}

private theorem no_cap7_list' (c : Configuration n) (nc : ¬ c.HasCap 7) :
    ¬ (colorConfig c.cup true).HasNCap 7 (Finset.range n) :=
  fun h => nc (ListGeometry.hasCap_of_list c h)

private theorem end_cup6_list' (c : Configuration n) {x5 s : ℕ}
    (p : ActualRanks.EndingPath c.cup true x5 s 6) :
    ∃ x1 x2 x3 x4 : ℕ, (colorConfig c.cup true).Cup [x1, x2, x3, x4, x5, s] := by
  obtain ⟨xs, len, chain, _⟩ := ActualRanks.list_witness p
  have hlen : xs.length = 4 := by simp at len; omega
  obtain ⟨x1, x2, x3, x4, rfl⟩ := List.length_eq_four.mp hlen
  exact ⟨x1, x2, x3, x4, by simpa using chain⟩

private theorem start_cup7_list' (c : Configuration n) {s a : ℕ}
    (p : ResidualRanks.StartingPath n c.cup true s a 7) :
    ∃ b d v u t : ℕ, (colorConfig c.cup true).Cup [s, a, b, d, v, u, t] ∧ t < n := by
  obtain ⟨xs, len, chain, inside⟩ := ResidualRanks.list_witness p
  have hlen : xs.length = 5 := by simp at len; omega
  obtain ⟨b, d, v, u, t, rfl⟩ := ES301Rows.five_list hlen
  exact ⟨b, d, v, u, t, chain, Finset.mem_range.mp (inside t (by simp))⟩

private theorem startingPath_of_cap6' (c : Configuration n) {s q r3 r4 r5 r6 : ℕ}
    (h : (colorConfig c.cup false).Cup [s, q, r3, r4, r5, r6]) (hr : r6 < n) :
    ResidualRanks.StartingPath n c.cup false s q 6 := by
  simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at h
  obtain ⟨sq, c1, qr3, c2, r34, c3, r45, c4, r56⟩ := h
  exact .step (.step (.step (.step (.pair r56 hr) r45 c4) r34 c3) qr3 c2) sq c1

/-! ### Facts F1–F4 for every forward owner-lock pair `(s, q)` -/

/-- **Fact F1:** For every `s ∈ K` with lock `q` and every `z < s`, `χ(z, s, q) = R`. -/
theorem lock_fact_F1 (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    {s : Fin n} (hs : s ∈ lockOwners c) {z : ℕ} (hzs : z < s.val) :
    c.cup z s.val (lockOf c nc noOct s).val = true := by
  obtain ⟨_, _, _, ⟨r3, r4, r5, r6, hcap, hr6⟩⟩ := lockOf_spec c nc noOct hs
  simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at hcap
  obtain ⟨sq, k1, qr3, k2, r34, k3, r45, k4, r56⟩ := hcap
  cases h : c.cup z s.val (lockOf c nc noOct s).val with
  | true => rfl
  | false =>
    exfalso
    apply no_cap7_list' c nc
    refine ⟨[z, s.val, (lockOf c nc noOct s).val, r3, r4, r5, r6],
      ⟨(false_cup_iff_cap _ _).mp ?_, rfl⟩, ?_⟩
    · simpa only [Config.Cup.cons3, Config.Cup.pair, colorConfig] using
        And.intro hzs (And.intro h ⟨sq, k1, qr3, k2, r34, k3, r45, k4, r56⟩)
    · intro w hw; simp at hw; apply Finset.mem_range.mpr; omega

/-- **Fact F2:** For every `s ∈ K` with lock `q` and every `t > q`, `χ(s, q, t) = B`. -/
theorem lock_fact_F2 (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    {s : Fin n} (hs : s ∈ lockOwners c) {t : ℕ}
    (hqt : (lockOf c nc noOct s).val < t) (htn : t < n) :
    c.cup s.val (lockOf c nc noOct s).val t = false := by
  classical
  have ⟨_, u, hend⟩ := Finset.mem_filter.mp hs
  obtain ⟨x1, x2, x3, x4, hinc⟩ := end_cup6_list' c hend
  obtain ⟨_, _, _, ⟨r3, r4, r5, r6, hcap, _⟩⟩ := lockOf_spec c nc noOct hs
  simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at hinc hcap
  obtain ⟨h12, c1, h23, c2, h34, c3, h45, c4, hus⟩ := hinc
  obtain ⟨hsq, _⟩ := hcap
  have husq : c.cup u s.val (lockOf c nc noOct s).val = true :=
    lock_fact_F1 c nc noOct hs hus
  cases h : c.cup s.val (lockOf c nc noOct s).val t with
  | false => rfl
  | true =>
    exfalso
    apply no_cup8_of_no_oct c noOct
    refine ⟨[x1, x2, x3, x4, u, s.val, (lockOf c nc noOct s).val, t], ⟨?_, rfl⟩, ?_⟩
    · simpa only [Config.Cup.cons3, Config.Cup.pair, colorConfig] using
        And.intro h12 (And.intro c1 ⟨h23, c2, h34, c3, h45, c4, hus, husq, hsq, h, hqt⟩)
    · intro w hw; simp at hw; apply Finset.mem_range.mpr; omega

/-- **Fact F3:** For every `s ∈ K` with lock `q` and every `x ∈ (s, q)`, `χ(s, x, q) = R`. -/
theorem lock_fact_F3 (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    {s : Fin n} (hs : s ∈ lockOwners c) {x : ℕ}
    (hsx : s.val < x) (hxq : x < (lockOf c nc noOct s).val) :
    c.cup s.val x (lockOf c nc noOct s).val = true := by
  obtain ⟨_, _, ⟨a, b, d, v, u, hcup⟩, _⟩ := lockOf_spec c nc noOct hs
  cases h : c.cup s.val x (lockOf c nc noOct s).val with
  | true => rfl
  | false =>
    exact False.elim (noOct (cup7_cap3 c s.val a b d v u (lockOf c nc noOct s).val x
      hcup hsx hxq h (lockOf c nc noOct s).isLt))

/-- **Fact F4:** For every `s ∈ K` with lock `q`, `x ∈ (s, q)`, and `t > q`, `χ(x, q, t) = B`. -/
theorem lock_fact_F4 (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    {s : Fin n} (hs : s ∈ lockOwners c) {x t : ℕ}
    (hsx : s.val < x) (hxq : x < (lockOf c nc noOct s).val)
    (hqt : (lockOf c nc noOct s).val < t) (htn : t < n) :
    c.cup x (lockOf c nc noOct s).val t = false :=
  right_replace c hsx hxq hqt htn
    (lock_fact_F3 c nc noOct hs hsx hxq)
    (lock_fact_F2 c nc noOct hs hqt htn)

/-- Every vertex in `[s, q)` starts a 6-cap through `q`, hence lies in `B = srcCap6 c`. -/
theorem lock_interval_subset_B (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    {s v : Fin n} (hs : s ∈ lockOwners c)
    (hsv : s ≤ v) (hvq : v < lockOf c nc noOct s) :
    v ∈ srcCap6 c := by
  classical
  rcases eq_or_lt_of_le hsv with rfl | hlt
  · exact (Finset.mem_inter.mp (Finset.mem_filter.mp hs).1).2
  · obtain ⟨_, _, _, ⟨r3, r4, r5, r6, hcap, hr6⟩⟩ := lockOf_spec c nc noOct hs
    simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at hcap
    obtain ⟨_, _, qr3, k2, r34, k3, r45, k4, r56⟩ := hcap
    have hvqr3 : c.cup v.val (lockOf c nc noOct s).val r3 = false :=
      lock_fact_F4 c nc noOct hs hlt hvq qr3 (by omega)
    have hvcap : (colorConfig c.cup false).Cup [v.val, (lockOf c nc noOct s).val, r3, r4, r5, r6] := by
      simpa only [Config.Cup.cons3, Config.Cup.pair, colorConfig] using
        And.intro hvq (And.intro hvqr3 ⟨qr3, k2, r34, k3, r45, k4, r56⟩)
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ v,
      ⟨(lockOf c nc noOct s).val, startingPath_of_cap6' c hvcap hr6⟩⟩

/-- Every 7-cup starting in `[s, q)` must end at `q`. -/
theorem lock_interval_cup7_end (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    {s v : Fin n} (hs : s ∈ lockOwners c)
    (hsv : s ≤ v) (hvq : v < lockOf c nc noOct s)
    {a b d u w t : ℕ} (ht : t < n)
    (hcup : (colorConfig c.cup true).Cup [v.val, a, b, d, u, w, t]) :
    t = (lockOf c nc noOct s).val := by
  set q := lockOf c nc noOct s
  have hord := hcup.1
  simp only [List.isChain_cons_cons] at hord
  have hvt : v.val < t := by omega
  by_contra hne
  rcases lt_or_gt_of_ne hne with htq | hqt
  · have htB : (⟨t, ht⟩ : Fin n) ∈ srcCap6 c :=
      lock_interval_subset_B c nc noOct hs (le_trans hsv (le_of_lt hvt)) htq
    exact not_srcCap6_of_endCup7 c nc noOct ht hcup htB
  · have hvqt : c.cup v.val q.val t = false := by
      rcases eq_or_lt_of_le hsv with rfl | hlt
      · exact lock_fact_F2 c nc noOct hs hqt ht
      · exact lock_fact_F4 c nc noOct hs hlt hvq hqt ht
    exact noOct (cup7_cap3 c v.val a b d u w t q.val hcup hvq hqt hvqt ht)

/-! ### Pairwise disjointness of lock intervals and the 5-points-per-lock bound -/

/-- Open lock interval `(s_q, q)` for `q ∈ lockSet c`, where `s_q = latestOwner q`. -/
noncomputable def lockOpenInterval (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) (q : Fin n) : Finset (Fin n) := by
  classical
  exact if hq : q ∈ lockSet c nc noOct then
    Finset.univ.filter fun v => latestOwner c nc noOct q hq < v ∧ v < q
  else ∅

/-- Union `U = ⋃_{q ∈ L} (s_q, q)` of all open forward lock intervals. -/
noncomputable def lockUnion (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) : Finset (Fin n) := by
  classical exact (lockSet c nc noOct).biUnion (lockOpenInterval c nc noOct)

theorem lockOpenInterval_pairwiseDisjoint (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    (lockSet c nc noOct : Set (Fin n)).PairwiseDisjoint (lockOpenInterval c nc noOct) := by
  classical
  intro q1 hq1 q2 hq2 hne
  refine Finset.disjoint_left.mpr fun v hv1 hv2 => hne ?_
  have hq1' : q1 ∈ lockSet c nc noOct := Finset.mem_coe.mp hq1
  have hq2' : q2 ∈ lockSet c nc noOct := Finset.mem_coe.mp hq2
  simp only [lockOpenInterval, dif_pos hq1', dif_pos hq2', Finset.mem_filter,
    Finset.mem_univ, true_and] at hv1 hv2
  set s1 := latestOwner c nc noOct q1 hq1'
  set s2 := latestOwner c nc noOct q2 hq2'
  have ⟨hs1K, hs1q⟩ := latestOwner_mem c nc noOct hq1'
  have ⟨hs2K, hs2q⟩ := latestOwner_mem c nc noOct hq2'
  rcases le_total s1 s2 with h12 | h21
  · obtain ⟨_, _, ⟨a, b, d, u, w, hcup⟩, _⟩ := lockOf_spec c nc noOct hs2K
    rw [hs2q] at hcup
    have heq := lock_interval_cup7_end c nc noOct hs1K h12
      (by rw [hs1q]; exact lt_trans hv2.1 hv1.2) q2.isLt hcup
    rw [hs1q] at heq
    exact Fin.ext heq.symm
  · obtain ⟨_, _, ⟨a, b, d, u, w, hcup⟩, _⟩ := lockOf_spec c nc noOct hs1K
    rw [hs1q] at hcup
    have heq := lock_interval_cup7_end c nc noOct hs2K h21
      (by rw [hs2q]; exact lt_trans hv1.1 hv2.2) q1.isLt hcup
    rw [hs2q] at heq
    exact Fin.ext heq

theorem five_le_card_lockOpenInterval_inter_BS (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    {q : Fin n} (hq : q ∈ lockSet c nc noOct) :
    5 ≤ (lockOpenInterval c nc noOct q ∩ (srcCap6 c \ srcCup7 c)).card := by
  classical
  set s := latestOwner c nc noOct q hq
  have ⟨hsK, hsq⟩ := latestOwner_mem c nc noOct hq
  obtain ⟨_, _, ⟨a, b, d, u, w, hcup⟩, _⟩ := lockOf_spec c nc noOct hsK
  rw [hsq] at hcup
  have hord := hcup.1
  simp only [List.isChain_cons_cons] at hord
  have hgap : s.val + 5 < q.val := by omega
  let f : Fin 5 → Fin n := fun j => ⟨q.val - 5 + j.val, by have := q.isLt; have := j.isLt; omega⟩
  have hf_inj : Function.Injective f := by
    intro j1 j2 heq
    have hv := congrArg Fin.val heq
    dsimp [f] at hv
    exact Fin.ext (by omega)
  have hf_sub : Finset.univ.image f ⊆ lockOpenInterval c nc noOct q ∩ (srcCap6 c \ srcCup7 c) := by
    intro v hv
    obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hv
    have hsv : s < f j := by change s.val < q.val - 5 + j.val; omega
    have hvq : f j < q := by change q.val - 5 + j.val < q.val; have := j.isLt; omega
    have hvInt : f j ∈ lockOpenInterval c nc noOct q := by
      simp only [lockOpenInterval, dif_pos hq, Finset.mem_filter, Finset.mem_univ, true_and]
      exact ⟨hsv, hvq⟩
    have hvB : f j ∈ srcCap6 c :=
      lock_interval_subset_B c nc noOct hsK (le_of_lt hsv) (by rwa [hsq])
    have hvNotS : f j ∉ srcCup7 c := by
      intro hvS
      obtain ⟨w0, hp⟩ := (Finset.mem_filter.mp hvS).2
      obtain ⟨b0, d0, u0, w1, t0, hcup0, ht0⟩ := start_cup7_list' c hp
      have htq := lock_interval_cup7_end c nc noOct hsK (le_of_lt hsv) (by rwa [hsq]) ht0 hcup0
      rw [hsq] at htq
      have ho := hcup0.1
      simp only [List.isChain_cons_cons] at ho
      change q.val - 5 + j.val < w0 ∧ _ at ho
      omega
    exact Finset.mem_inter.mpr ⟨hvInt, Finset.mem_sdiff.mpr ⟨hvB, hvNotS⟩⟩
  calc 5 = (Finset.univ : Finset (Fin 5)).card := by simp
    _ = (Finset.univ.image f).card := (Finset.card_image_of_injective _ hf_inj).symm
    _ ≤ (lockOpenInterval c nc noOct q ∩ (srcCap6 c \ srcCup7 c)).card := Finset.card_le_card hf_sub

/-- Every distinct forward lock supplies 5 disjoint points of `U ∩ (B \ S)`. -/
theorem five_mul_lockSet_le (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    5 * (lockSet c nc noOct).card ≤ (lockUnion c nc noOct ∩ (srcCap6 c \ srcCup7 c)).card := by
  classical
  have hbi : lockUnion c nc noOct ∩ (srcCap6 c \ srcCup7 c) =
      (lockSet c nc noOct).biUnion (fun q => lockOpenInterval c nc noOct q ∩ (srcCap6 c \ srcCup7 c)) := by
    ext v
    simp only [lockUnion, Finset.mem_inter, Finset.mem_biUnion]
    constructor
    · rintro ⟨⟨q, hq, hv⟩, hBS⟩; exact ⟨q, hq, hv, hBS⟩
    · rintro ⟨q, hq, hv, hBS⟩; exact ⟨⟨q, hq, hv⟩, hBS⟩
  have hdisj : (lockSet c nc noOct : Set (Fin n)).PairwiseDisjoint
      (fun q => lockOpenInterval c nc noOct q ∩ (srcCap6 c \ srcCup7 c)) := by
    intro q1 hq1 q2 hq2 hne
    exact ((lockOpenInterval_pairwiseDisjoint c nc noOct hq1 hq2 hne).mono_left
      Finset.inter_subset_left).mono_right Finset.inter_subset_left
  rw [hbi, Finset.card_biUnion hdisj]
  calc 5 * (lockSet c nc noOct).card
      = ∑ _q ∈ lockSet c nc noOct, 5 := by simp [mul_comm]
    _ ≤ ∑ q ∈ lockSet c nc noOct, (lockOpenInterval c nc noOct q ∩ (srcCap6 c \ srcCup7 c)).card :=
        Finset.sum_le_sum fun q hq => five_le_card_lockOpenInterval_inter_BS c nc noOct hq

/-! ### Universal Seams 1 & 2 and the Lock-Interval Disjointness Lemma -/

/-- **Seam 1:** `S' ∩ B = ∅` (`End_{R7}(X) ∩ Src_{B6}(X) = ∅`). -/
theorem seam_S'_disjoint_B (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    Disjoint ((srcCup7 (horizReflect c)).image Fin.rev) (srcCap6 c) := by
  classical
  refine Finset.disjoint_left.mpr fun v hvS' hvB => ?_
  obtain ⟨u, hu, rfl⟩ := Finset.mem_image.mp hvS'
  obtain ⟨a1, a2, a3, a4, a5, a6, hcup⟩ := (mem_srcCup7_horizReflect_iff c u).mp hu
  exact not_srcCap6_of_endCup7 c nc noOct u.rev.isLt hcup hvB

/-- **Seam 2:** `S ∩ B' = ∅` (`Src_{R7}(X) ∩ End_{B6}(X) = ∅`). -/
theorem seam_S_disjoint_B' (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    Disjoint (srcCup7 c) ((srcCap6 (horizReflect c)).image Fin.rev) := by
  classical
  refine Finset.disjoint_left.mpr fun v hvS hvB' => ?_
  obtain ⟨u, hu, rfl⟩ := Finset.mem_image.mp hvB'
  obtain ⟨a1, a2, a3, a4, a5, hcap⟩ := (mem_srcCap6_horizReflect_iff c u).mp hu
  exact not_srcCup7_of_endCap6 c nc noOct u.rev.isLt hcap hvS

/-- **Lock-Interval Disjointness Lemma (4-case proof):**
The union `U` of open forward lock intervals and the union `U'` of open reversed lock intervals
are completely disjoint. -/
theorem lockUnion_disjoint_rev (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    (nc' : ¬ (horizReflect c).HasCap 7)
    (noOct' : ¬ HasConvexNGon 8 (Finset.univ.image (horizReflect c).point)) :
    Disjoint (lockUnion c nc noOct) ((lockUnion (horizReflect c) nc' noOct').image Fin.rev) := by
  classical
  set c' := horizReflect c
  refine Finset.disjoint_left.mpr fun x hxF hxR => ?_
  obtain ⟨q, hqL, hxqInt⟩ := Finset.mem_biUnion.mp hxF
  simp only [lockOpenInterval, dif_pos hqL, Finset.mem_filter, Finset.mem_univ, true_and] at hxqInt
  obtain ⟨x', hx'U, hx'eq⟩ := Finset.mem_image.mp hxR
  obtain ⟨q', hq'L, hx'q'Int⟩ := Finset.mem_biUnion.mp hx'U
  simp only [lockOpenInterval, dif_pos hq'L, Finset.mem_filter, Finset.mem_univ, true_and] at hx'q'Int
  set s := latestOwner c nc noOct q hqL
  set s' := latestOwner c' nc' noOct' q' hq'L
  have ⟨hsK, hsq⟩ := latestOwner_mem c nc noOct hqL
  have ⟨hs'K, hs'q'⟩ := latestOwner_mem c' nc' noOct' hq'L
  set qp := q'.rev
  set sp := s'.rev
  have hx_eq : x' = x.rev := by rw [← hx'eq, Fin.rev_rev]
  have hqpx : qp < x := by
    rw [← Fin.rev_lt_rev]; simpa [qp, hx_eq] using hx'q'Int.2
  have hxsp : x < sp := by
    rw [← Fin.rev_lt_rev]; simpa [sp, hx_eq] using hx'q'Int.1
  -- Step 1: `q ≤ sp` because `sp ∈ S'` is disjoint from `[s, q) ⊆ B` (Seam 1).
  have hq_le_sp : q ≤ sp := by
    by_contra hlt
    have hsp_lt_q : sp < q := lt_of_not_ge hlt
    have hspB : sp ∈ srcCap6 c :=
      lock_interval_subset_B c nc noOct hsK (le_of_lt (lt_trans hxqInt.1 hxsp)) (by rwa [hsq])
    have hs'S' : s' ∈ srcCup7 c' := (Finset.mem_inter.mp (Finset.mem_filter.mp hs'K).1).1
    exact Finset.disjoint_left.mp (seam_S'_disjoint_B c nc noOct)
      (Finset.mem_image_of_mem Fin.rev hs'S') hspB
  -- Step 2: `s ≤ qp` because `s ∈ S` is disjoint from `(qp, sp] ⊆ B'` (Seam 2).
  have hs_le_qp : s ≤ qp := by
    by_contra hlt
    have hqp_lt_s : qp < s := lt_of_not_ge hlt
    have hsrev_lt_q' : s.rev < q' := by
      have := Fin.rev_lt_rev.mpr hqp_lt_s; simpa [qp] using this
    have hs'_le_srev : s' ≤ s.rev := by
      have : s < sp := lt_trans hxqInt.1 hxsp
      have := Fin.rev_lt_rev.mpr this; simpa [sp] using le_of_lt this
    have hsrevB' : s.rev ∈ srcCap6 c' :=
      lock_interval_subset_B c' nc' noOct' hs'K hs'_le_srev (by rwa [hs'q'])
    have hsS : s ∈ srcCup7 c := (Finset.mem_inter.mp (Finset.mem_filter.mp hsK).1).1
    exact Finset.disjoint_left.mp (seam_S_disjoint_B' c nc noOct) hsS
      (by simpa [Fin.rev_rev] using Finset.mem_image_of_mem Fin.rev hsrevB')
  -- Step 3: Four cases on `s ≤ qp < x < q ≤ sp`.
  rcases eq_or_lt_of_le hs_le_qp with hsqp | hsqp
  · rcases eq_or_lt_of_le hq_le_sp with hqsp | hqsp
    · -- Case 1: `s = qp` and `q = sp`
      obtain ⟨_, _, _, ⟨r3, r4, r5, r6, hcap, hr6⟩⟩ := lockOf_spec c nc noOct hsK
      rw [hsq] at hcap
      simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at hcap
      obtain ⟨_, _, hqr3, _, _, _, _, _, _⟩ := hcap
      have hr3n : r3 < n := by omega
      let r3f : Fin n := ⟨r3, hr3n⟩
      have hF2 : c.cup s.val q.val r3 = false := by
        have := lock_fact_F2 c nc noOct hsK (by rw [hsq]; exact hqr3) hr3n
        rwa [hsq] at this
      have hr3rev_lt_s' : r3f.rev.val < s'.val := by
        have h1 : q < r3f := hqr3
        have h2 : r3f.rev < q.rev := Fin.rev_lt_rev.mpr h1
        have h3 : q.rev = s' := by rw [hqsp]; simp [sp]
        rwa [h3] at h2
      have hR1 := lock_fact_F1 c' nc' noOct' hs'K hr3rev_lt_s'
      rw [hs'q'] at hR1
      have hconv := horizReflect_cup c r3f.rev s' q'
      change c'.cup r3f.rev.val s'.val q'.val = c.cup q'.rev.val s'.rev.val r3f.rev.rev.val at hconv
      rw [hconv, Fin.rev_rev] at hR1
      have : c.cup s.val q.val r3 = true := by
        simpa [qp, sp, hsqp, hqsp, r3f] using hR1
      rw [hF2] at this; exact Bool.noConfusion this
    · -- Case 3: `s = qp` and `q < sp`
      have ⟨_, u, hend⟩ := Finset.mem_filter.mp hsK
      obtain ⟨x1, x2, x3, x4, hinc⟩ := end_cup6_list' c hend
      simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at hinc
      obtain ⟨_, _, _, _, _, _, _, _, hus⟩ := hinc
      have hun : u < n := lt_trans hus s.isLt
      let uf : Fin n := ⟨u, hun⟩
      have hF1 : c.cup u s.val q.val = true := by
        have := lock_fact_F1 c nc noOct hsK hus
        rwa [hsq] at this
      have hs'_lt_qrev : s'.val < q.rev.val := by
        have h := Fin.rev_lt_rev.mpr hqsp; simpa [sp] using h
      have hqrev_lt_q' : q.rev.val < q'.val := by
        have h := Fin.rev_lt_rev.mpr (lt_trans hqpx hxqInt.2); simpa [qp] using h
      have hq'_lt_urev : q'.val < uf.rev.val := by
        have h1 : uf < qp := by rw [← hsqp]; exact hus
        have h2 := Fin.rev_lt_rev.mpr h1; simpa [qp] using h2
      have hR4 := lock_fact_F4 c' nc' noOct' hs'K hs'_lt_qrev
        (by rw [hs'q']; exact hqrev_lt_q') (by rw [hs'q']; exact hq'_lt_urev) uf.rev.isLt
      rw [hs'q'] at hR4
      have hconv := horizReflect_cup c q.rev q' uf.rev
      change c'.cup q.rev.val q'.val uf.rev.val = c.cup uf.rev.rev.val q'.rev.val q.rev.rev.val at hconv
      rw [hconv, Fin.rev_rev, Fin.rev_rev] at hR4
      have : c.cup u s.val q.val = false := by
        simpa [qp, hsqp, uf] using hR4
      rw [hF1] at this; exact Bool.noConfusion this
  · rcases eq_or_lt_of_le hq_le_sp with hqsp | hqsp
    · -- Case 2: `s < qp` and `q = sp`
      obtain ⟨_, _, _, ⟨r3, r4, r5, r6, hcap, hr6⟩⟩ := lockOf_spec c nc noOct hsK
      rw [hsq] at hcap
      simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at hcap
      obtain ⟨_, _, hqr3, _, _, _, _, _, _⟩ := hcap
      have hr3n : r3 < n := by omega
      let r3f : Fin n := ⟨r3, hr3n⟩
      have hF4 : c.cup qp.val q.val r3 = false := by
        have := lock_fact_F4 c nc noOct hsK hsqp (by rw [hsq]; exact lt_trans hqpx hxqInt.2)
          (by rw [hsq]; exact hqr3) hr3n
        rwa [hsq] at this
      have hr3rev_lt_s' : r3f.rev.val < s'.val := by
        have h1 : q < r3f := hqr3
        have h2 : r3f.rev < q.rev := Fin.rev_lt_rev.mpr h1
        have h3 : q.rev = s' := by rw [hqsp]; simp [sp]
        rwa [h3] at h2
      have hR1 := lock_fact_F1 c' nc' noOct' hs'K hr3rev_lt_s'
      rw [hs'q'] at hR1
      have hconv := horizReflect_cup c r3f.rev s' q'
      change c'.cup r3f.rev.val s'.val q'.val = c.cup q'.rev.val s'.rev.val r3f.rev.rev.val at hconv
      rw [hconv, Fin.rev_rev] at hR1
      have : c.cup qp.val q.val r3 = true := by
        simpa [qp, sp, hqsp, r3f] using hR1
      rw [hF4] at this; exact Bool.noConfusion this
    · -- Case 4: `s < qp` and `q < sp`
      have hF4 : c.cup qp.val q.val sp.val = false := by
        have := lock_fact_F4 c nc noOct hsK hsqp (by rw [hsq]; exact lt_trans hqpx hxqInt.2)
          (by rw [hsq]; exact hqsp) sp.isLt
        rwa [hsq] at this
      have hs'_lt_qrev : s'.val < q.rev.val := by
        have h := Fin.rev_lt_rev.mpr hqsp; simpa [sp] using h
      have hqrev_lt_q' : q.rev.val < q'.val := by
        have h := Fin.rev_lt_rev.mpr (lt_trans hqpx hxqInt.2); simpa [qp] using h
      have hR3 := lock_fact_F3 c' nc' noOct' hs'K hs'_lt_qrev (by rw [hs'q']; exact hqrev_lt_q')
      rw [hs'q'] at hR3
      have hconv := horizReflect_cup c s' q.rev q'
      change c'.cup s'.val q.rev.val q'.val = c.cup q'.rev.val q.rev.rev.val s'.rev.val at hconv
      rw [hconv, Fin.rev_rev] at hR3
      have : c.cup qp.val q.val sp.val = true := by
        simpa [qp, sp] using hR3
      rw [hF4] at this; exact Bool.noConfusion this

/-! ### Combined Reversal-Lock Packing Inequality -/

/-- Exact reversal-lock packing bound (pure `ℕ`, zero subtraction):
`12 * (|L| + |L'|) + ε + ε' + 2 * u ≤ 4 * T + δ + δ'`. -/
theorem reversal_lock_collision_bound {u T : ℕ} (hu : N66Bound u) (hT : N67Bound T)
    (c : Configuration n) (nc : ¬ c.HasCap 7)
    (noOct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    let c' := horizReflect c
    let nc' : ¬ c'.HasCap 7 := fun h => nc ((horizReflect_hasCap_iff c).mp h)
    let noOct' : ¬ HasConvexNGon 8 (Finset.univ.image c'.point) := horizReflect_no_gon c noOct
    let L := lockSet c nc noOct
    let L' := lockSet c' nc' noOct'
    let ε := T - (srcCap6 c \ srcCup7 c).card
    let ε' := T - (srcCap6 c' \ srcCup7 c').card
    let δ := (u - (domainI c).card) + (T - (domainY c nc noOct).card) +
      (∑ q ∈ L, ((penultSet c nc noOct q).card - 1)) + (L \ sectorO c).card
    let δ' := (u - (domainI c').card) + (T - (domainY c' nc' noOct').card) +
      (∑ q ∈ L', ((penultSet c' nc' noOct' q).card - 1)) + (L' \ sectorO c').card
    12 * (L.card + L'.card) + ε + ε' + 2 * u ≤ 4 * T + δ + δ' := by
  classical
  set c' := horizReflect c
  have nc' : ¬ c'.HasCap 7 := fun h => nc ((horizReflect_hasCap_iff c).mp h)
  have noOct' : ¬ HasConvexNGon 8 (Finset.univ.image c'.point) := horizReflect_no_gon c noOct
  set L := lockSet c nc noOct
  set L' := lockSet c' nc' noOct'
  set BS := srcCap6 c \ srcCup7 c
  set BS' := (srcCap6 c' \ srcCup7 c').image Fin.rev
  set U := lockUnion c nc noOct
  set U' := (lockUnion c' nc' noOct').image Fin.rev
  -- 1. 5*|L| + 5*|L'| ≤ |BS ∪ BS'| via Lock-Interval Disjointness
  have h5L : 5 * L.card ≤ (U ∩ BS).card := five_mul_lockSet_le c nc noOct
  have h5L' : 5 * L'.card ≤ (U' ∩ BS').card := by
    have h0 := five_mul_lockSet_le c' nc' noOct'
    have hImg : (lockUnion c' nc' noOct' ∩ (srcCap6 c' \ srcCup7 c')).image Fin.rev = U' ∩ BS' := by
      ext v
      simp only [U', BS', Finset.mem_image, Finset.mem_inter]
      constructor
      · rintro ⟨w, ⟨hw1, hw2⟩, rfl⟩; exact ⟨⟨w, hw1, rfl⟩, ⟨w, hw2, rfl⟩⟩
      · rintro ⟨⟨w1, hw1, rfl⟩, ⟨w2, hw2, heq⟩⟩
        have h12 : w1 = w2 := Fin.rev_injective heq.symm
        exact ⟨w1, ⟨hw1, h12 ▸ hw2⟩, rfl⟩
    have hcard : (lockUnion c' nc' noOct' ∩ (srcCap6 c' \ srcCup7 c')).card = (U' ∩ BS').card := by
      rw [← hImg, Finset.card_image_of_injective _ Fin.rev_injective]
    change 5 * L'.card ≤ _ at h0
    omega
  have hDisjUU' : Disjoint (U ∩ BS) (U' ∩ BS') :=
    ((lockUnion_disjoint_rev c nc noOct nc' noOct').mono_left Finset.inter_subset_left).mono_right
      Finset.inter_subset_left
  have hSubUnion : (U ∩ BS) ∪ (U' ∩ BS') ⊆ BS ∪ BS' :=
    Finset.union_subset (Finset.inter_subset_right.trans Finset.subset_union_left)
      (Finset.inter_subset_right.trans Finset.subset_union_right)
  have hPack : 5 * L.card + 5 * L'.card ≤ (BS ∪ BS').card := by
    calc 5 * L.card + 5 * L'.card
        ≤ (U ∩ BS).card + (U' ∩ BS').card := Nat.add_le_add h5L h5L'
      _ = ((U ∩ BS) ∪ (U' ∩ BS')).card := (Finset.card_union_of_disjoint hDisjUU').symm
      _ ≤ (BS ∪ BS').card := Finset.card_le_card hSubUnion
  -- 2. Seam bounds: |BS ∪ BS'| ≤ z' + p' - b and |BS ∪ BS'| ≤ z + p - b'
  have hSB_sub_O' : srcCup7 c ∩ srcCap6 c ⊆ (sectorO c').image Fin.rev := by
    intro v hv
    have ⟨hvS, hvB⟩ := Finset.mem_inter.mp hv
    refine Finset.mem_image.mpr ⟨v.rev, ?_, Fin.rev_rev v⟩
    simp only [sectorO, Finset.mem_compl, Finset.mem_union, not_or]
    constructor
    · intro hS'
      exact Finset.disjoint_left.mp (seam_S'_disjoint_B c nc noOct)
        (by simpa [Fin.rev_rev] using Finset.mem_image_of_mem Fin.rev hS') hvB
    · intro hB'
      exact Finset.disjoint_left.mp (seam_S_disjoint_B' c nc noOct) hvS
        (by simpa [Fin.rev_rev] using Finset.mem_image_of_mem Fin.rev hB')
  have hBS_sdiff_sub_O' : BS \ BS' ⊆ (sectorO c').image Fin.rev \ (srcCup7 c ∩ srcCap6 c) := by
    intro v hv
    have ⟨hvBS, hvNotBS'⟩ := Finset.mem_sdiff.mp hv
    have ⟨hvB, hvNotS⟩ := Finset.mem_sdiff.mp hvBS
    refine Finset.mem_sdiff.mpr ⟨Finset.mem_image.mpr ⟨v.rev, ?_, Fin.rev_rev v⟩, fun hSB =>
      hvNotS (Finset.mem_inter.mp hSB).1⟩
    simp only [sectorO, Finset.mem_compl, Finset.mem_union, not_or]
    constructor
    · intro hS'
      exact Finset.disjoint_left.mp (seam_S'_disjoint_B c nc noOct)
        (by simpa [Fin.rev_rev] using Finset.mem_image_of_mem Fin.rev hS') hvB
    · intro hB'
      apply hvNotBS'
      refine Finset.mem_image.mpr ⟨v.rev, Finset.mem_sdiff.mpr ⟨hB', ?_⟩, Fin.rev_rev v⟩
      intro hS'
      exact Finset.disjoint_left.mp (seam_S'_disjoint_B c nc noOct)
        (by simpa [Fin.rev_rev] using Finset.mem_image_of_mem Fin.rev hS') hvB
  have hUnion1 : (BS ∪ BS').card + (srcCup7 c ∩ srcCap6 c).card ≤
      (srcCap6 c' \ srcCup7 c').card + (sectorO c').card := by
    have h1 : (BS ∪ BS').card = (BS \ BS').card + BS'.card := by
      have := Finset.card_sdiff_add_card_eq_card (s := BS') (t := BS ∪ BS') Finset.subset_union_right
      have hs : (BS ∪ BS') \ BS' = BS \ BS' := by ext x; simp; tauto
      rw [hs] at this
      exact this.symm
    have hBS'_card : BS'.card = (srcCap6 c' \ srcCup7 c').card :=
      Finset.card_image_of_injective _ Fin.rev_injective
    have hO'_card : ((sectorO c').image Fin.rev).card = (sectorO c').card :=
      Finset.card_image_of_injective _ Fin.rev_injective
    have h2 : (BS \ BS').card + (srcCup7 c ∩ srcCap6 c).card ≤ (sectorO c').card := by
      have hs := Finset.card_le_card hBS_sdiff_sub_O'
      have hd := Finset.card_sdiff_add_card_eq_card hSB_sub_O'
      omega
    omega
  -- Symmetric bound by applying the same to `c'` (since `horizReflect c' = c`)!
  have hSB'_sub_O : (srcCup7 c' ∩ srcCap6 c').image Fin.rev ⊆ sectorO c := by
    intro v hv
    obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp hv
    have ⟨hwS', hwB'⟩ := Finset.mem_inter.mp hw
    simp only [sectorO, Finset.mem_compl, Finset.mem_union, not_or]
    exact ⟨fun hS => Finset.disjoint_left.mp (seam_S_disjoint_B' c nc noOct) hS
        (Finset.mem_image_of_mem Fin.rev hwB'),
      fun hB => Finset.disjoint_left.mp (seam_S'_disjoint_B c nc noOct)
        (Finset.mem_image_of_mem Fin.rev hwS') hB⟩
  have hBS'_sdiff_sub_O : BS' \ BS ⊆ sectorO c \ (srcCup7 c' ∩ srcCap6 c').image Fin.rev := by
    intro v hv
    have ⟨hvBS', hvNotBS⟩ := Finset.mem_sdiff.mp hv
    obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp hvBS'
    have ⟨hwB', hwNotS'⟩ := Finset.mem_sdiff.mp hw
    refine Finset.mem_sdiff.mpr ⟨?_, fun hSB' => ?_⟩
    · simp only [sectorO, Finset.mem_compl, Finset.mem_union, not_or]
      constructor
      · intro hS
        exact Finset.disjoint_left.mp (seam_S_disjoint_B' c nc noOct) hS
          (Finset.mem_image_of_mem Fin.rev hwB')
      · intro hB
        apply hvNotBS
        exact Finset.mem_sdiff.mpr ⟨hB, fun hS =>
          Finset.disjoint_left.mp (seam_S_disjoint_B' c nc noOct) hS
            (Finset.mem_image_of_mem Fin.rev hwB')⟩
    · obtain ⟨u, hu, heq⟩ := Finset.mem_image.mp hSB'
      have huw : u = w := Fin.rev_injective heq
      exact hwNotS' (huw ▸ (Finset.mem_inter.mp hu).1)
  have hUnion2 : (BS ∪ BS').card + (srcCup7 c' ∩ srcCap6 c').card ≤
      (srcCap6 c \ srcCup7 c).card + (sectorO c).card := by
    have h1 : (BS ∪ BS').card = (BS' \ BS).card + BS.card := by
      have := Finset.card_sdiff_add_card_eq_card (s := BS) (t := BS ∪ BS') Finset.subset_union_left
      have hs : (BS ∪ BS') \ BS = BS' \ BS := by ext x; simp; tauto
      rw [hs] at this
      exact this.symm
    have hBS_card : BS.card = (srcCap6 c \ srcCup7 c).card := rfl
    have hSB'_card : ((srcCup7 c' ∩ srcCap6 c').image Fin.rev).card = (srcCup7 c' ∩ srcCap6 c').card :=
      Finset.card_image_of_injective _ Fin.rev_injective
    have h2 : (BS' \ BS).card + (srcCup7 c' ∩ srcCap6 c').card ≤ (sectorO c).card := by
      have hs := Finset.card_le_card hBS'_sdiff_sub_O
      have hd := Finset.card_sdiff_add_card_eq_card hSB'_sub_O
      omega
    omega
  -- 3. Combine with `exact_sector_deficit_identity`, `p + |L| ≤ T`, and `z ≤ T` on both `c` and `c'`.
  have hdef := exact_sector_deficit_identity hu hT c nc noOct
  have hdef' := exact_sector_deficit_identity hu hT c' nc' noOct'
  have hz := card_B_sdiff_S_le hT c nc noOct
  have hz' := card_B_sdiff_S_le hT c' nc' noOct'
  have hI_le := domainI_card_le hu c nc noOct
  have hI'_le := domainI_card_le hu c' nc' noOct'
  have hY_le := domainY_card_le hT c nc noOct
  have hY'_le := domainY_card_le hT c' nc' noOct'
  -- Notice `|L| ≤ |K|` because `L = K.image lockOf`, and `|I| + |K| = b`!
  have hLK : L.card ≤ (lockOwners c).card := Finset.card_image_le
  have hL'K' : L'.card ≤ (lockOwners c').card := Finset.card_image_le
  have hIK : (domainI c).card + (lockOwners c).card = (srcCup7 c ∩ srcCap6 c).card :=
    Finset.card_sdiff_add_card_eq_card (Finset.filter_subset _ _)
  have hI'K' : (domainI c').card + (lockOwners c').card = (srcCup7 c' ∩ srcCap6 c').card :=
    Finset.card_sdiff_add_card_eq_card (Finset.filter_subset _ _)
  -- From `hdef`: `u + T = b + p + δ` and `|I| ≤ u`, `|I| + |K| = b` gives `p + |L| ≤ p + |K| ≤ T`?
  -- Wait: `b = |I| + |K| ≤ u + |K|`, and `b + p + δ = u + T` doesn't directly give `p + |K| ≤ T`
  -- unless we use `|Y| ≥ p + |K|`! Let's deduce `p + |L| ≤ T` directly from `hdef`:
  -- Wait: `u - |I| = u - b + |K|`, so `b + (u - |I|) = u + |K|`!
  -- Plug into `hdef`: `u + T = (u + |K|) + p + (T - |Y|) + ...`, so `p + |K| ≤ T` DIRECTLY FROM `hdef` + `hIK` + `hI_le`!!
  dsimp only at hdef hdef' ⊢
  change 12 * (L.card + L'.card) + (T - (srcCap6 c \ srcCup7 c).card) +
      (T - (srcCap6 c' \ srcCup7 c').card) + 2 * u ≤
    4 * T +
      ((u - (domainI c).card) + (T - (domainY c nc noOct).card) +
        (∑ q ∈ L, ((penultSet c nc noOct q).card - 1)) + (L \ sectorO c).card) +
      ((u - (domainI c').card) + (T - (domainY c' nc' noOct').card) +
        (∑ q ∈ L', ((penultSet c' nc' noOct' q).card - 1)) + (L' \ sectorO c').card)
  change u + T = (srcCup7 c ∩ srcCap6 c).card + (sectorO c).card +
      (u - (domainI c).card) + (T - (domainY c nc noOct).card) +
      (∑ q ∈ L, ((penultSet c nc noOct q).card - 1)) + (L \ sectorO c).card at hdef
  change u + T = (srcCup7 c' ∩ srcCap6 c').card + (sectorO c').card +
      (u - (domainI c').card) + (T - (domainY c' nc' noOct').card) +
      (∑ q ∈ L', ((penultSet c' nc' noOct' q).card - 1)) + (L' \ sectorO c').card at hdef'
  omega

end LockDisjoint

end ES8H3
