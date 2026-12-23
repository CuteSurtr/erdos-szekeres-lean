import LockPts.Main
import SixPts.Sound

/-!
# At most six lock points in a configuration and its mirror image

A block is an owner `s` with its lock point `q`. A block of `horizReflect c` is read in `c` through `Fin.rev`: it goes from `q'.rev` to `s'.rev`.
Text `ll`: `q ≠ q'.rev`. Text `ml`: no reflected block in front of a block. So every block lies in front of every reflected block (`sep`).
Text `l4m3`: not four blocks and three reflected blocks. Text `LockPts.lockText`: not five blocks.
-/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks ES8H3 LockPts

namespace SixPts

variable {n : ℕ} {c : Configuration n}

/-! ### Chains -/

theorem Ch.sub {q : Bool} {g : ℕ → Fin n} {i j : ℕ} (G : Ch c q g i) (h : j ≤ i) : Ch c q g j :=
  ⟨fun k hk => G.1 k (by omega), fun k hk => G.2 k (by omega)⟩

theorem Ch.shift {q : Bool} {g : ℕ → Fin n} {i : ℕ} (a : ℕ) (G : Ch c q g (i + a)) : Ch c q (fun k => g (k + a)) i :=
  ⟨fun k hk => by have := G.1 (k + a) (by omega); rwa [show k + a + 1 = k + 1 + a by omega] at this,
    fun k hk => by have := G.2 (k + a) (by omega); rwa [show k + a + 1 = k + 1 + a by omega, show k + a + 2 = k + 2 + a by omega] at this⟩

/-- Two chains with a common point and the right turn there. -/
theorem Ch.join {q : Bool} {g h : ℕ → Fin n} {i j : ℕ} (G : Ch c q g (i + 1)) (H : Ch c q h (j + 1)) (e : g (i + 1) = h 0)
    (t : c.cup (g i) (h 0) (h 1) = q) : ∃ k, Ch c q k (i + j + 2) := by
  have r (x) : (if i + 1 + x ≤ i + 1 then g (i + 1 + x) else h (i + 1 + x - (i + 1))) = h x := by
    rcases Nat.eq_zero_or_pos x with rfl | hx
    · simpa using e
    · rw [if_neg (by omega), Nat.add_sub_cancel_left]
  refine ⟨fun x => if x ≤ i + 1 then g x else h (x - (i + 1)), fun x hx => ?_, fun x hx => ?_⟩ <;> dsimp only
  · rcases Nat.lt_or_ge x (i + 1) with h1 | h1
    · rw [if_pos (by omega), if_pos (by omega)]; exact G.1 x h1
    · obtain ⟨y, rfl⟩ := Nat.exists_eq_add_of_le h1
      rw [r y, Nat.add_assoc _ y 1, r (y + 1)]; exact H.1 y (by omega)
  · rcases Nat.lt_trichotomy x i with h1 | rfl | h1
    · rw [if_pos (by omega), if_pos (by omega), if_pos (by omega)]; exact G.2 x (by omega)
    · rw [if_pos (by omega)]
      have r0 := r 0
      rw [Nat.add_zero] at r0
      rw [r0, show x + 2 = x + 1 + 1 by omega, r 1]; exact t
    · obtain ⟨y, rfl⟩ := Nat.exists_eq_add_of_le (show i + 1 ≤ x by omega)
      rw [r y, Nat.add_assoc _ y 1, r (y + 1), Nat.add_assoc _ y 2, r (y + 2)]; exact H.2 y (by omega)

theorem Ch.rev {q : Bool} {g : ℕ → Fin n} {j : ℕ} (G : Ch c q g j) : Ch (horizReflect c) q (fun k => (g (j - k)).rev) j := by
  refine ⟨fun k hk => Fin.rev_lt_rev.mpr ?_, fun k hk => ?_⟩
  · have := G.1 (j - (k + 1)) (by omega)
    rwa [show j - (k + 1) + 1 = j - k by omega] at this
  · have := G.2 (j - (k + 2)) (by omega)
    rw [show j - (k + 2) + 1 = j - (k + 1) by omega, show j - (k + 2) + 2 = j - k by omega] at this
    simpa only [horizReflect_cup, Fin.rev_rev] using this

theorem Ch.rev' {q : Bool} {g : ℕ → Fin n} {j : ℕ} (G : Ch (horizReflect c) q g j) : Ch c q (fun k => (g (j - k)).rev) j := by
  have := Ch.rev G
  rwa [horizReflect_horizReflect] at this

/-! ### Blocks -/

/-- An owner `s` and its lock point `q`. -/
structure Blk (c : Configuration n) (s q : Fin n) : Prop where
  lt : s < q
  cup7 : ∃ g, Ch c true g 6 ∧ g 0 = s ∧ g 6 = q
  cap6 : ∃ g, Ch c false g 5 ∧ g 0 = s ∧ g 1 = q
  cup6 : ∃ g, Ch c true g 5 ∧ g 5 = s
  before : ∀ w < s, c.cup w s q = true
  lock : ∀ x y : Fin n, s ≤ x → x < q → q < y → c.cup x q y = false
  S : s ∈ srcCup7 c
  B : ∀ x, s ≤ x → x < q → x ∈ srcCap6 c

variable (nc : ¬ c.HasCap 7) (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))

theorem blk {s : Fin n} (hs : s ∈ lockOwners c) : Blk c s (lockOf c nc oct s) := by
  classical
  obtain ⟨-, -, ⟨a, b, d, v, u, h⟩, r3, r4, r5, r6, k, k6⟩ := lockOf_spec c nc oct hs
  obtain ⟨g, G, g0, g6⟩ := chain6 h (Fin.isLt _)
  obtain ⟨r, R, r0, r1, -⟩ := chain5 k k6
  obtain ⟨w, p⟩ := (Finset.mem_filter.mp hs).2
  obtain ⟨xs, len, chain, -⟩ := list_witness p
  have hl : xs.length = 4 := by simp at len; omega
  obtain ⟨x1, x2, x3, x4, rfl⟩ := List.length_eq_four.mp hl
  obtain ⟨x, X, -, -, x5⟩ := chain5 (q := true) (by simpa using chain) s.isLt
  have lt : s < lockOf c nc oct s := by
    have := R.1 0 (by omega)
    rwa [Fin.ext r0, Fin.ext r1] at this
  refine ⟨lt, ⟨g, G, Fin.ext g0, Fin.ext g6⟩, ⟨r, R, Fin.ext r0, Fin.ext r1⟩, ⟨x, X, Fin.ext x5⟩, fun w hw => lock_fact_F1 c nc oct hs hw,
    fun x y hx hq hy => ?_, (Finset.mem_inter.mp (Finset.mem_filter.mp hs).1).1, fun x => lock_interval_subset_B c nc oct hs⟩
  rcases eq_or_lt_of_le hx with rfl | hx
  · exact lock_fact_F2 c nc oct hs hy y.isLt
  · exact lock_fact_F4 c nc oct hs hx hq hy y.isLt

variable {nc oct} {s q : Fin n}

include nc in
/-- A 5-cap that ends in `q` has its last but one point before `s`. -/
theorem Blk.cap_in (B : Blk c s q) {g : ℕ → Fin n} (G : Ch c false g 4) (g4 : g 4 = q) : g 3 < s := by
  by_contra h
  obtain ⟨r, R, -, r1⟩ := B.cap6
  have h3 := G.1 3 (by omega)
  have h1 := R.1 1 (by omega)
  rw [g4] at h3
  rw [r1] at h1
  obtain ⟨k, K⟩ := Ch.join (i := 3) (j := 3) G (Ch.shift 1 R) (g4.trans r1.symm)
    (by rw [Nat.zero_add, r1]; exact B.lock _ _ (not_lt.mp h) h3 h1)
  exact no_cap nc (Ch.sub K (by omega))

include nc oct in
/-- No 6-cap ends in a lock point. -/
theorem Blk.no_end (B : Blk c s q) {g : ℕ → Fin n} (G : Ch c false g 5) (g5 : g 5 = q) : False := by
  have h4 : g 4 < s := B.cap_in (nc := nc) (Ch.shift 1 G) g5
  have h3 := G.1 3 (by omega)
  have sg := (OneLetter.orientation c).sig h3 h4 B.lt
  have e : c.cup (g 3) (g 4) s = false := by
    have e1 : c.cup (g 3) (g 4) q = false := g5 ▸ G.2 3 (by omega)
    have e2 := B.before _ h4
    have e3 := B.before _ (h3.trans h4)
    rw [e1, e2, e3] at sg
    cases h : c.cup (g 3) (g 4) s
    · rfl
    · rw [h] at sg; exact absurd sg (by decide)
  refine not_srcCup7_of_endCap6 c nc oct (a := g 0) (b := g 1) (d := g 2) (e := g 3) (u := g 4) s.isLt ?_ B.S
  simp only [Config.Cup.cons3, Config.Cup.pair, colorConfig]
  exact ⟨G.1 0 (by omega), G.2 0 (by omega), G.1 1 (by omega), G.2 1 (by omega), G.1 2 (by omega), G.2 2 (by omega), h3, e, h4⟩

/-! ### Rows of points -/

def Inc (f : ℕ → Fin n) (m : ℕ) : Prop := ∀ k, k + 1 < m → f k < f (k + 1)

/-- `a` points of `f`, then the points of `g`. -/
def glue (a : ℕ) (f g : ℕ → Fin n) (k : ℕ) : Fin n := if k < a then f k else g (k - a)

theorem Inc.glue {f g : ℕ → Fin n} {a b : ℕ} (F : Inc f (a + 1)) (G : Inc g b) (h : f a < g 0) : Inc (glue (a + 1) f g) (a + 1 + b) := by
  intro k hk
  unfold SixPts.glue
  rcases Nat.lt_trichotomy k a with h1 | rfl | h1
  · rw [if_pos (by omega), if_pos (by omega)]; exact F k (by omega)
  · rw [if_pos (by omega), if_neg (by omega), Nat.sub_self]; exact h
  · rw [if_neg (by omega), if_neg (by omega), show k + 1 - (a + 1) = k - (a + 1) + 1 by omega]; exact G _ (by omega)

theorem Inc.mono {f : ℕ → Fin n} {m : ℕ} (F : Inc f m) (a b : ℕ) (ab : a < b) (hb : b < m) : f a < f b := by
  induction b with
  | zero => omega
  | succ b ih =>
    rcases Nat.lt_succ_iff_lt_or_eq.mp ab with h | rfl
    · exact (ih h (by omega)).trans (F b (by omega))
    · exact F a (by omega)

theorem inc {q : Bool} {g : ℕ → Fin n} {j : ℕ} (G : Ch c q g j) {m : ℕ} (h : m ≤ j + 1) : Inc g m := fun k hk => G.1 k (by omega)

/-! ### A block and a reflected block -/

variable {s' q' : Fin n}

/-- The reflected block, read in `c`. -/
theorem Blk.mir (B : Blk (horizReflect c) s' q') :
    (∃ g, Ch c true g 6 ∧ g 0 = q'.rev ∧ g 6 = s'.rev) ∧ (∃ g, Ch c false g 5 ∧ g 4 = q'.rev ∧ g 5 = s'.rev) ∧
    (∃ g, Ch c true g 5 ∧ g 0 = s'.rev) ∧ ∀ y < q'.rev, c.cup y q'.rev s'.rev = false := by
  obtain ⟨g, G, g0, g6⟩ := B.cup7
  obtain ⟨r, R, r0, r1⟩ := B.cap6
  obtain ⟨x, X, x5⟩ := B.cup6
  refine ⟨⟨_, Ch.rev' G, by simp [g6], by simp [g0]⟩, ⟨_, Ch.rev' R, by simp [r1], by simp [r0]⟩, ⟨_, Ch.rev' X, by simp [x5]⟩, fun y hy => ?_⟩
  have := B.lock s' y.rev le_rfl B.lt (by rw [← Fin.rev_lt_rev, Fin.rev_rev]; exact hy)
  rwa [horizReflect_cup, Fin.rev_rev] at this

variable (Vl : N857Enc.TextUnsat ll.text) (Vm : N857Enc.TextUnsat ml.text)

include Vl nc oct in
/-- No lock point is also a reflected lock point. -/
theorem ne (nc' : ¬ (horizReflect c).HasCap 7) (B : Blk c s q) (B' : Blk (horizReflect c) s' q') : q ≠ q'.rev := by
  rintro e
  obtain ⟨b, hb, b0, b6⟩ := B.cup7
  obtain ⟨r, R, r0, r1⟩ := B.cap6
  obtain ⟨⟨d, D, d0, d6⟩, ⟨x, X, x4, x5⟩, -, lk⟩ := B'.mir
  have h1 : x 3 < s := B.cap_in (nc := nc) (Ch.sub X (by omega)) (x4.trans e.symm)
  have h2 : s'.rev < r 2 := by
    have := B'.cap_in (nc := nc') (Ch.rev (Ch.shift 1 R)) (by simp [r1, e])
    rwa [← Fin.rev_lt_rev, Fin.rev_rev] at this
  have I : Inc (glue 4 x (glue 7 b (glue 6 (fun k => d (k + 1)) fun k => r (k + 2)))) 21 :=
    (inc X (by omega)).glue ((inc hb (by omega)).glue ((inc (Ch.shift 1 D) (by omega)).glue (b := 4) (inc (Ch.shift 2 R) (by omega)) (by simpa [d6] using h2))
      (by have := D.1 0 (by omega); simp only [glue]; simpa [b6, e, d0] using this)) (by simp only [glue]; simpa [b0] using h1)
  refine no_pts (S := ll) (by decide) Vl nc oct ⟨I.mono, fun q a j h => ?_, fun u h y h1 h2 => ?_, fun u h y h1 h2 => ?_, fun q a b d h => ?_⟩
  · simp only [ll, List.mem_cons, List.not_mem_nil, or_false, Prod.mk.injEq] at h
    rcases h with ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ <;> intro k hk
    · interval_cases k; exacts [X.2 0 (by omega), X.2 1 (by omega)]
    · interval_cases k; exacts [hb.2 0 (by omega), hb.2 1 (by omega), hb.2 2 (by omega), hb.2 3 (by omega), hb.2 4 (by omega)]
    · interval_cases k
      · have := D.2 0 (by omega); rw [d0, ← e, ← b6] at this; exact this
      exacts [D.2 1 (by omega), D.2 2 (by omega), D.2 3 (by omega), D.2 4 (by omega)]
    · interval_cases k; exacts [R.2 2 (by omega), R.2 3 (by omega)]
  · obtain rfl : u = 4 := by simpa [ll] using h
    have lt := I.mono 10 y h1 h2
    change c.cup (b 0) (b 6) _ = false
    change b 6 < _ at lt
    rw [b6] at lt
    rw [b0, b6]; exact B.lock _ _ le_rfl B.lt lt
  · obtain rfl : u = 10 := by simpa [ll] using h
    have lt := I.mono y 10 h1 (by omega)
    change c.cup _ (b 6) (d 6) = false
    change _ < b 6 at lt
    rw [b6, e] at lt
    rw [b6, d6, e]; exact lk _ lt
  · simp only [ll, List.mem_cons, List.not_mem_nil, or_false, Prod.mk.injEq] at h
    rcases h with ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩
    · have := X.2 2 (by omega); rw [x4, ← e, ← b6] at this; exact this
    · have := R.2 1 (by omega); rw [r1, ← b6] at this; exact this

include Vm nc oct in
/-- No reflected block lies in front of a block. -/
theorem not_before (B : Blk c s q) (B' : Blk (horizReflect c) s' q') : ¬ s'.rev < s := by
  intro h
  obtain ⟨b, hb, b0, b6⟩ := B.cup7
  obtain ⟨r, R, r0, r1⟩ := B.cap6
  obtain ⟨⟨d, D, d0, d6⟩, ⟨x, X, x4, x5⟩, -, lk⟩ := B'.mir
  have I : Inc (glue 4 x (glue 7 d (glue 7 b fun k => r (k + 2)))) 22 :=
    (inc X (by omega)).glue ((inc D (by omega)).glue ((inc hb (by omega)).glue (b := 4) (inc (Ch.shift 2 R) (by omega))
      (by have := R.1 1 (by omega); simpa [b6, r1] using this)) (by simp only [glue]; simpa [b0, d6] using h))
      (by have := X.1 3 (by omega); simp only [glue]; simpa [x4, d0] using this)
  refine no_pts (S := ml) (by decide) Vm nc oct ⟨I.mono, fun q a j h => ?_, fun u h y h1 h2 => ?_, fun u h y h1 h2 => ?_, fun q a b d h => ?_⟩
  · simp only [ml, List.mem_cons, List.not_mem_nil, or_false, Prod.mk.injEq] at h
    rcases h with ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ <;> intro k hk
    · interval_cases k
      exacts [X.2 0 (by omega), X.2 1 (by omega), by have := X.2 2 (by omega); rw [x4, ← d0] at this; exact this]
    · interval_cases k; exacts [D.2 0 (by omega), D.2 1 (by omega), D.2 2 (by omega), D.2 3 (by omega), D.2 4 (by omega)]
    · interval_cases k; exacts [hb.2 0 (by omega), hb.2 1 (by omega), hb.2 2 (by omega), hb.2 3 (by omega), hb.2 4 (by omega)]
    · interval_cases k
      exacts [by have := R.2 1 (by omega); rw [r1, ← b6] at this; exact this, R.2 2 (by omega), R.2 3 (by omega)]
  · obtain rfl : u = 11 := by simpa [ml] using h
    have lt := I.mono 17 y h1 h2
    change c.cup (b 0) (b 6) _ = false
    change b 6 < _ at lt
    rw [b6] at lt
    rw [b0, b6]; exact B.lock _ _ le_rfl B.lt lt
  · obtain rfl : u = 4 := by simpa [ml] using h
    have lt := I.mono y 4 h1 (by omega)
    change c.cup _ (d 0) (d 6) = false
    change _ < d 0 at lt
    rw [d0] at lt
    rw [d0, d6]; exact lk _ lt
  · simp [ml] at h

include Vl Vm nc oct in
/-- Every block lies in front of every reflected block. -/
theorem sep (nc' : ¬ (horizReflect c).HasCap 7) (oct' : ¬ HasConvexNGon 8 (Finset.univ.image (horizReflect c).point))
    (B : Blk c s q) (B' : Blk (horizReflect c) s' q') : q < q'.rev := by
  have h1 : s ≤ s'.rev := not_lt.mp (not_before (nc := nc) (oct := oct) Vm B B')
  have h2 : s ≤ q'.rev := by
    by_contra h
    have m := B'.B s.rev (by rw [← Fin.rev_le_rev, Fin.rev_rev]; exact h1) (by rw [← Fin.rev_lt_rev, Fin.rev_rev]; exact not_le.mp h)
    obtain ⟨a1, a2, a3, a4, a5, k⟩ := (mem_srcCap6_horizReflect_iff c _).mp m
    rw [Fin.rev_rev] at k
    exact not_srcCup7_of_endCap6 c nc oct s.isLt k B.S
  refine lt_of_le_of_ne (not_lt.mp fun h => ?_) (ne (nc := nc) (oct := oct) Vl nc' B B')
  have m := B.B _ h2 h
  rw [← horizReflect_horizReflect c, mem_srcCap6_horizReflect_iff, Fin.rev_rev] at m
  obtain ⟨a1, a2, a3, a4, a5, k⟩ := m
  obtain ⟨g, G, -, -, g5⟩ := chain5 k q'.isLt
  exact B'.no_end (nc := nc') (oct := oct') G (Fin.ext g5)

/-! ### Four blocks and three reflected blocks -/

variable (Vf : N857Enc.TextUnsat l4m3.text)

/-- The first `k` lock points in a row with their owners. -/
theorem row {k : ℕ} (h : k ≤ (lockSet c nc oct).card) :
    ∃ s e : Fin k → Fin n, (∀ i, Blk c (s i) (e i)) ∧ ∀ i j, i < j → e i < s j := by
  classical
  obtain ⟨T, sub, card⟩ := Finset.exists_subset_card_eq h
  have he (i) := sub (T.orderEmbOfFin_mem card i)
  have ow (i) : ∃ s ∈ lockOwners c, lockOf c nc oct s = T.orderEmbOfFin card i := by simpa [lockSet] using he i
  choose s hs hq using ow
  exact ⟨s, T.orderEmbOfFin card, fun i => hq i ▸ blk nc oct (hs i),
    fun i j ij => owner_after nc oct (he i) (hs j) (by rw [hq]; exact (T.orderEmbOfFin card).strictMono ij)⟩

include Vl Vm Vf in
theorem not_four_three (nc' : ¬ (horizReflect c).HasCap 7) (oct' : ¬ HasConvexNGon 8 (Finset.univ.image (horizReflect c).point))
    (h4 : 4 ≤ (lockSet c nc oct).card) (h3 : 3 ≤ (lockSet (horizReflect c) nc' oct').card) : False := by
  obtain ⟨s, e, B, next⟩ := row h4
  obtain ⟨s', e', B', next'⟩ := row h3
  choose b hb b0 b6 using fun i => (B i).cup7
  choose d D d0 d6 using fun i => (B' i).mir.1
  obtain ⟨x, X, x5⟩ := (B 0).cup6
  obtain ⟨y, Y, y0⟩ := (B' 0).mir.2.2.1
  have bb (i j) (ij : i < j) : b i 6 < b j 0 := by rw [b6, b0]; exact next i j ij
  have dd (i j) (ij : i < j) : d j 6 < d i 0 := by rw [d6, d0]; exact Fin.rev_lt_rev.mpr (next' i j ij)
  have bd (i j) : b i 6 < d j 0 := by rw [b6, d0]; exact sep (nc := nc) (oct := oct) Vl Vm nc' oct' (B i) (B' j)
  have xb : x 4 < b 0 0 := by rw [b0, ← x5]; exact X.1 4 (by omega)
  have dy : d 0 6 < y 1 := by rw [d6, ← y0]; exact Y.1 0 (by omega)
  have ib (i) : Inc (b i) 7 := inc (hb i) le_rfl
  have id (i) : Inc (d i) 7 := inc (D i) le_rfl
  let φ := glue 5 x (glue 7 (b 0) (glue 7 (b 1) (glue 7 (b 2) (glue 7 (b 3) (glue 7 (d 2) (glue 7 (d 1) (glue 7 (d 0) fun k => y (k + 1))))))))
  have I : Inc φ 59 :=
    (inc X (by omega)).glue (b := 54) ((ib 0).glue (b := 47) ((ib 1).glue (b := 40) ((ib 2).glue (b := 33) ((ib 3).glue (b := 26)
      ((id 2).glue (b := 19) ((id 1).glue (b := 12) ((id 0).glue (b := 5) (inc (Ch.shift 1 Y) le_rfl) dy) (dd 0 1 (by decide))) (dd 1 2 (by decide)))
      (bd 3 2)) (bb 2 3 (by decide))) (bb 1 2 (by decide))) (bb 0 1 (by decide))) xb
  refine no_pts (S := l4m3) (by decide) Vf nc oct (φ := φ) ⟨I.mono, fun q a j h => ?_, fun u h z h1 h2 => ?_, fun u h z h1 h2 => ?_, fun q a b d h => ?_⟩
  · simp only [l4m3, List.mem_cons, List.not_mem_nil, or_false, Prod.mk.injEq] at h
    rcases h with ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ |
      ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ <;> intro k hk
    · interval_cases k
      exacts [X.2 0 (by omega), X.2 1 (by omega), X.2 2 (by omega), by have := X.2 3 (by omega); rw [x5, ← b0] at this; exact this]
    · interval_cases k <;> [exact (hb 0).2 0 (by omega); exact (hb 0).2 1 (by omega); exact (hb 0).2 2 (by omega); exact (hb 0).2 3 (by omega); exact (hb 0).2 4 (by omega)]
    · interval_cases k <;> [exact (hb 1).2 0 (by omega); exact (hb 1).2 1 (by omega); exact (hb 1).2 2 (by omega); exact (hb 1).2 3 (by omega); exact (hb 1).2 4 (by omega)]
    · interval_cases k <;> [exact (hb 2).2 0 (by omega); exact (hb 2).2 1 (by omega); exact (hb 2).2 2 (by omega); exact (hb 2).2 3 (by omega); exact (hb 2).2 4 (by omega)]
    · interval_cases k <;> [exact (hb 3).2 0 (by omega); exact (hb 3).2 1 (by omega); exact (hb 3).2 2 (by omega); exact (hb 3).2 3 (by omega); exact (hb 3).2 4 (by omega)]
    · interval_cases k <;> [exact (D 2).2 0 (by omega); exact (D 2).2 1 (by omega); exact (D 2).2 2 (by omega); exact (D 2).2 3 (by omega); exact (D 2).2 4 (by omega)]
    · interval_cases k <;> [exact (D 1).2 0 (by omega); exact (D 1).2 1 (by omega); exact (D 1).2 2 (by omega); exact (D 1).2 3 (by omega); exact (D 1).2 4 (by omega)]
    · interval_cases k <;> [exact (D 0).2 0 (by omega); exact (D 0).2 1 (by omega); exact (D 0).2 2 (by omega); exact (D 0).2 3 (by omega); exact (D 0).2 4 (by omega)]
    · interval_cases k
      exacts [by have := Y.2 0 (by omega); rw [y0, ← d6] at this; exact this, Y.2 1 (by omega), Y.2 2 (by omega), Y.2 3 (by omega)]
  · have key (i : Fin 4) (z) (lt : b i 6 < z) : c.cup (b i 0) (b i 6) z = false := by
      rw [b6] at lt; rw [b0, b6]; exact (B i).lock _ _ le_rfl (B i).lt lt
    have lt := I.mono _ z h1 h2
    simp only [l4m3, List.mem_cons, List.not_mem_nil, or_false] at h
    rcases h with rfl | rfl | rfl | rfl
    exacts [key 0 _ lt, key 1 _ lt, key 2 _ lt, key 3 _ lt]
  · have key (i : Fin 3) (z) (lt : z < d i 0) : c.cup z (d i 0) (d i 6) = false := by
      rw [d0] at lt; rw [d0, d6]; exact (B' i).mir.2.2.2 _ lt
    have lt := I.mono z _ h1 (lt_of_le_of_lt (Nat.le_add_right _ 6) h2)
    simp only [l4m3, List.mem_cons, List.not_mem_nil, or_false] at h
    rcases h with rfl | rfl | rfl
    exacts [key 2 _ lt, key 1 _ lt, key 0 _ lt]
  · simp [l4m3] at h

/-- **At most six lock points in a configuration and its mirror image together**, from the solver verdicts on four texts. -/
theorem lock_sum_le_six (V5 : N857Enc.TextUnsat lockText) (Vl : N857Enc.TextUnsat ll.text) (Vm : N857Enc.TextUnsat ml.text)
    (Vf : N857Enc.TextUnsat l4m3.text) (nc : ¬ c.HasCap 7) (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    (nc' : ¬ (horizReflect c).HasCap 7) (oct' : ¬ HasConvexNGon 8 (Finset.univ.image (horizReflect c).point)) :
    (lockSet c nc oct).card + (lockSet (horizReflect c) nc' oct').card ≤ 6 := by
  have h1 := lock_card_le_four nc oct V5
  have h2 := lock_card_le_four nc' oct' V5
  have h3 : ¬ (4 ≤ (lockSet c nc oct).card ∧ 3 ≤ (lockSet (horizReflect c) nc' oct').card) :=
    fun h => not_four_three Vl Vm Vf nc' oct' h.1 h.2
  have h4 : ¬ (4 ≤ (lockSet (horizReflect c) nc' oct').card ∧ 3 ≤ (lockSet c nc oct).card) := fun h => by
    have back (d : Configuration n) (hd : d = c) (a : ¬ d.HasCap 7) (b : ¬ HasConvexNGon 8 (Finset.univ.image d.point)) :
        3 ≤ (lockSet d a b).card := by subst hd; exact h.2
    exact not_four_three (c := horizReflect c) Vl Vm Vf (by rwa [horizReflect_horizReflect]) (by rwa [horizReflect_horizReflect]) h.1
      (back _ (horizReflect_horizReflect c) _ _)
  omega

end SixPts

#print axioms SixPts.lock_sum_le_six
