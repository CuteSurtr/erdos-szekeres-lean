import LockPts.Sound
import ES8H3.LockDisjoint

/-!
# At most four lock points

`lockSet c`: the points `q(s)` for `s ∈ lockOwners c`. Five lock points `q_0 < … < q_4` with owners `s_i` give 44 points: the 6-cup that ends in
`s_0`, the 7-cups from `s_i` to `q_i`, the 6-cap that starts with `s_4 q_4`. The blocks `[s_i, q_i]` follow each other because `q_i` starts no
6-cap, but every point of `[s_{i+1}, q_{i+1})` does.
-/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks ES8H3

namespace LockPts

variable {n : ℕ} {c : Configuration n}

/-! ### Lists to chains -/

theorem chain5 {q : Bool} {a0 a1 a2 a3 a4 a5 : ℕ} (h : (colorConfig c.cup q).Cup [a0, a1, a2, a3, a4, a5]) (h5 : a5 < n) :
    ∃ g : ℕ → Fin n, Ch c q g 5 ∧ (g 0).val = a0 ∧ (g 1).val = a1 ∧ (g 5).val = a5 := by
  simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at h
  obtain ⟨h1, c1, h2, c2, h3, c3, h4, c4, h5'⟩ := h
  refine ⟨fun k => if k = 0 then ⟨a0, by omega⟩ else if k = 1 then ⟨a1, by omega⟩ else if k = 2 then ⟨a2, by omega⟩ else
    if k = 3 then ⟨a3, by omega⟩ else if k = 4 then ⟨a4, by omega⟩ else ⟨a5, h5⟩, ⟨fun k hk => ?_, fun k hk => ?_⟩, rfl, rfl, rfl⟩
  · interval_cases k <;> simpa
  · obtain rfl | rfl | rfl | rfl : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 := by omega
    exacts [c1, c2, c3, c4]

theorem chain6 {q : Bool} {a0 a1 a2 a3 a4 a5 a6 : ℕ} (h : (colorConfig c.cup q).Cup [a0, a1, a2, a3, a4, a5, a6]) (h6 : a6 < n) :
    ∃ g : ℕ → Fin n, Ch c q g 6 ∧ (g 0).val = a0 ∧ (g 6).val = a6 := by
  simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig] at h
  obtain ⟨h1, c1, h2, c2, h3, c3, h4, c4, h5, c5, h6'⟩ := h
  refine ⟨fun k => if k = 0 then ⟨a0, by omega⟩ else if k = 1 then ⟨a1, by omega⟩ else if k = 2 then ⟨a2, by omega⟩ else
    if k = 3 then ⟨a3, by omega⟩ else if k = 4 then ⟨a4, by omega⟩ else if k = 5 then ⟨a5, by omega⟩ else ⟨a6, h6⟩,
    ⟨fun k hk => ?_, fun k hk => ?_⟩, rfl, rfl⟩
  · interval_cases k <;> simpa
  · obtain rfl | rfl | rfl | rfl | rfl : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 := by omega
    exacts [c1, c2, c3, c4, c5]

variable (nc : ¬ c.HasCap 7) (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))

/-- The owner of the later lock point comes after the earlier lock point. -/
theorem owner_after {q s : Fin n} (hq : q ∈ lockSet c nc oct) (hs : s ∈ lockOwners c) (h : q < lockOf c nc oct s) : q < s := by
  by_contra hn
  exact Finset.disjoint_left.mp (lockSet_disjoint_B c nc oct) hq (lock_interval_subset_B c nc oct hs (not_lt.mp hn) h)

/-- **Five lock points give 44 points of the formula.** -/
theorem pts_of_five {e : Fin 5 → Fin n} (mono : StrictMono e) (he : ∀ i, e i ∈ lockSet c nc oct) : ∃ φ, Pts c φ := by
  classical
  have ow (i) : ∃ s ∈ lockOwners c, lockOf c nc oct s = e i := by simpa [lockSet] using he i
  choose s hs hq using ow
  have bl (i) : ∃ g : ℕ → Fin n, Ch c true g 6 ∧ g 0 = s i ∧ g 6 = e i := by
    obtain ⟨-, -, ⟨a, b, d, v, u, h⟩, -⟩ := lockOf_spec c nc oct (hs i)
    obtain ⟨g, G, g0, g6⟩ := chain6 h (Fin.isLt _)
    exact ⟨g, G, Fin.ext g0, (Fin.ext g6).trans (hq i)⟩
  choose b B b0 b6 using bl
  obtain ⟨x, X, x5⟩ : ∃ x : ℕ → Fin n, Ch c true x 5 ∧ x 5 = s 0 := by
    obtain ⟨u, p⟩ := (Finset.mem_filter.mp (hs 0)).2
    obtain ⟨xs, len, chain, -⟩ := list_witness p
    have hl : xs.length = 4 := by simp at len; omega
    obtain ⟨x1, x2, x3, x4, rfl⟩ := List.length_eq_four.mp hl
    obtain ⟨g, G, -, -, g5⟩ := chain5 (q := true) (by simpa using chain) (s 0).isLt
    exact ⟨g, G, Fin.ext g5⟩
  obtain ⟨r, R, r1⟩ : ∃ r : ℕ → Fin n, Ch c false r 5 ∧ r 1 = e 4 := by
    obtain ⟨-, -, -, r3, r4, r5, r6, h, h6⟩ := lockOf_spec c nc oct (hs 4)
    obtain ⟨g, G, -, g1, -⟩ := chain5 h h6
    exact ⟨g, G, (Fin.ext g1).trans (hq 4)⟩
  have next (i j : Fin 5) (ij : i < j) : e i < s j := owner_after nc oct (he i) (hs j) (by rw [hq]; exact mono ij)
  let φ : ℕ → Fin n := fun k => if k < 5 then x k else if h : k < 40 then b ⟨(k - 5) / 7, by omega⟩ ((k - 5) % 7) else r (k - 38)
  have φb (i : ℕ) (hi : i < 5) (j : ℕ) (hj : j < 7) : φ (5 + 7 * i + j) = b ⟨i, hi⟩ j := by
    have e1 : (5 + 7 * i + j - 5) / 7 = i := by omega
    have e2 : (5 + 7 * i + j - 5) % 7 = j := by omega
    simp only [φ]
    rw [if_neg (by omega), dif_pos (by omega)]
    simp only [e1, e2]
  have φx (k : ℕ) (hk : k ≤ 5) : φ k = x k := by
    rcases Nat.lt_or_eq_of_le hk with h | rfl
    · simp only [φ, if_pos h]
    · exact (φb 0 (by omega) 0 (by omega)).trans ((b0 _).trans x5.symm)
  have φr (k : ℕ) (hk : 39 ≤ k) : φ k = r (k - 38) := by
    rcases Nat.eq_or_lt_of_le hk with rfl | h
    · exact (φb 4 (by omega) 6 (by omega)).trans ((b6 _).trans r1.symm)
    · simp only [φ]; rw [if_neg (by omega), dif_neg (by omega)]
  have succ (k : ℕ) (hk : k < 43) : φ k < φ (k + 1) := by
    rcases Nat.lt_or_ge k 5 with h | h
    · rw [φx k (by omega), φx (k + 1) (by omega)]; exact X.1 k h
    · rcases Nat.lt_or_ge k 39 with h' | h'
      · obtain ⟨i, j, hj, rfl⟩ : ∃ i j, j < 7 ∧ k = 5 + 7 * i + j := ⟨(k - 5) / 7, (k - 5) % 7, by omega, by omega⟩
        rcases Nat.lt_or_ge j 6 with j6 | j6
        · rw [φb i (by omega) j hj, Nat.add_assoc _ j 1, φb i (by omega) (j + 1) (by omega)]; exact (B _).1 j j6
        · obtain rfl : j = 6 := by omega
          rw [φb i (by omega) 6 hj, show 5 + 7 * i + 6 + 1 = 5 + 7 * (i + 1) + 0 by omega, φb (i + 1) (by omega) 0 (by omega), b6, b0]
          exact next _ _ (Nat.lt_succ_self i)
      · rw [φr k h', φr (k + 1) (by omega), show k + 1 - 38 = k - 38 + 1 by omega]; exact R.1 _ (by omega)
  have mono' (a d : ℕ) (ad : a < d) (hd : d < 44) : φ a < φ d := by
    induction d with
    | zero => omega
    | succ d ih =>
      rcases Nat.lt_succ_iff_lt_or_eq.mp ad with h | rfl
      · exact (ih h (by omega)).trans (succ d (by omega))
      · exact succ a (by omega)
  refine ⟨φ, mono', fun k hk => ?_, fun i hi j hj => ?_, fun i hi y h1 h2 => ?_, fun k h1 h2 => ?_⟩
  · rw [φx k (by omega), φx (k + 1) (by omega), φx (k + 2) (by omega)]; exact X.2 k (by omega)
  · rw [Nat.add_assoc _ j 1, Nat.add_assoc _ j 2, φb i hi j (by omega), φb i hi (j + 1) (by omega), φb i hi (j + 2) (by omega)]
    exact (B _).2 j (by omega)
  · have lt := mono' _ _ h1 h2
    have e0 := φb i hi 0 (by omega)
    have e6 := φb i hi 6 (by omega)
    rw [show 5 + 7 * i + 6 = 11 + 7 * i by omega, b6] at e6
    rw [Nat.add_zero, b0] at e0
    rw [e6] at lt
    rw [e0, e6, ← hq]
    exact lock_fact_F2 c nc oct (hs _) (by rw [hq]; exact lt) (Fin.isLt _)
  · rw [φr k h1, φr (k + 1) (by omega), φr (k + 2) (by omega), show k + 1 - 38 = k - 38 + 1 by omega, show k + 2 - 38 = k - 38 + 2 by omega]
    exact R.2 _ (by omega)

/-- **At most four lock points**, from one solver verdict on one text. `c` is any configuration without 7-cap and without convex octagon. -/
theorem lock_card_le_four (V : N857Enc.TextUnsat lockText) : (lockSet c nc oct).card ≤ 4 := by
  by_contra h
  obtain ⟨T, sub, card⟩ := Finset.exists_subset_card_eq (show 5 ≤ (lockSet c nc oct).card by omega)
  obtain ⟨φ, P⟩ := pts_of_five nc oct (T.orderEmbOfFin card).strictMono fun i => sub (T.orderEmbOfFin_mem card i)
  exact no_pts V nc oct P

end LockPts

#print axioms LockPts.lock_card_le_four
