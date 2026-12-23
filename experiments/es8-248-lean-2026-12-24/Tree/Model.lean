import Tree.MT_label4
import Tree.MT_label5
import Tree.MT_colour4
import Tree.MT_colour5
import Tree.MT_cap4
import Tree.MT_cap5
import Tree.MT_square
import Tree.MT_letter
import Tree.MT_word

/-! # A labelled system gives a model; `B5Cap` from two verdicts -/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.Subsets L13.WordDeletion ES301Rows ES8H3

namespace TwoCase.B5M

/-! ### Chains and octagons -/

theorem sig_mid {a b c d q : Bool} (h : OneLetter.sigOk a b c d = true) (ha : a = q) (hd : d = q) : b = q ∧ c = q := by
  revert h ha hd; cases a <;> cases b <;> cases c <;> cases d <;> cases q <;> simp [OneLetter.sigOk]

section
variable {n : ℕ} (c : Configuration n) {q : Bool} {g : ℕ → Fin n} {i : ℕ}

theorem Chain.mono {cap} (h : Chain cap q g i) {a b : ℕ} (ab : a < b) (hb : b ≤ i) : g a < g b := by
  induction b with
  | zero => omega
  | succ b ih =>
    rcases Nat.lt_succ_iff_lt_or_eq.mp ab with ab | rfl
    · exact (ih ab (by omega)).trans (h.1 b (by omega))
    · exact h.1 a (by omega)

/-- All triples of a chain have the colour of the consecutive ones. -/
theorem Chain.all (h : Chain (fun u v z => c.cup u v z) q g i) {d : ℕ} (hd : d ≤ i) :
    ∀ a b, a < b → b < d → c.cup (g a) (g b) (g d) = q := by
  have sig {a b d e : ℕ} (ab : a < b) (bd : b < d) (de : d < e) (he : e ≤ i) :=
    (OneLetter.orientation c).sig (h.mono ab (by omega)) (h.mono bd (by omega)) (h.mono de he)
  induction d with
  | zero => intro a b _ hb; omega
  | succ d ih =>
    have last (a) (ad : a < d) : c.cup (g a) (g d) (g (d + 1)) = q := by
      rcases Nat.lt_or_ge (a + 1) d with ha | ha
      · obtain ⟨e, rfl⟩ : ∃ e, d = e + 1 := ⟨d - 1, by omega⟩
        exact (sig_mid (sig (show a < e by omega) (Nat.lt_succ_self e) (Nat.lt_succ_self _) hd)
          (ih (by omega) a e (by omega) (by omega)) (h.2 e (by omega))).2
      · obtain rfl : d = a + 1 := by omega
        exact h.2 a (by omega)
    intro a b ab bd
    rcases Nat.lt_succ_iff_lt_or_eq.mp bd with bd | rfl
    · exact (sig_mid (sig ab bd (Nat.lt_succ_self d) hd) (ih (by omega) a b ab bd) (last b bd)).1
    · exact last a ab

/-- A cap with `i` edges and a cup with `j` edges on the same two ends, `i + j ≥ 8`, give a convex octagon. -/
theorem octagon_of_chains {i j : ℕ} {g h : ℕ → Fin n} (hi : 2 ≤ i) (hj : 2 ≤ j) (ij : 8 ≤ i + j)
    (G : Chain (fun u v z => c.cup u v z) false g i) (H : Chain (fun u v z => c.cup u v z) true h j)
    (h0 : g 0 = h 0) (h1 : g i = h j) : HasConvexNGon 8 (Finset.univ.image c.point) := by
  obtain ⟨k, rfl⟩ : ∃ k, i = k + 1 := ⟨i - 1, by omega⟩
  obtain ⟨l, rfl⟩ : ∃ l, j = l + 1 := ⟨j - 1, by omega⟩
  let b : BoundaryGeometry.Boundary l k :=
    { lower := ⟨fun t => c.point (h t), fun s t st => c.xOrder (H.mono (show s.val < t.val from st) (by omega)),
        fun s t u st tu => (c.cup_true_iff _ _ _).mp (H.all c (by omega) s t st tu)⟩
      upperReflected := ⟨fun t => BoundaryGeometry.reflect (c.point (g t)),
        fun s t st => c.xOrder (G.mono (show s.val < t.val from st) (by omega)),
        fun s t u st tu => by
          have a := G.mono (show s.val < t.val from st) (by omega)
          have b := G.mono (show t.val < u.val from tu) (by omega)
          have e := G.all c (show u.val ≤ k + 1 by omega) s t st tu
          have := OneLetter.orient_ne_zero c a.ne b.ne (a.trans b).ne
          rw [BoundaryGeometry.orient_reflect]
          refine neg_pos.mpr (lt_of_le_of_ne (not_lt.mp fun p => ?_) this)
          rw [(c.cup_true_iff _ _ _).mpr p] at e
          exact absurd e (by decide)⟩
      first_eq := by simp [BoundaryGeometry.first, h0]
      last_eq := by simp [BoundaryGeometry.last, h1] }
  obtain ⟨t, ts, tc, tp⟩ := BoundaryGeometry.boundary_polygon b (Finset.univ.image c.point) (by
    rintro p (⟨t, rfl⟩ | ⟨t, rfl⟩) <;> simp [b])
  obtain ⟨t', h1, h2⟩ := Finset.exists_subset_card_eq (show 8 ≤ t.card by omega)
  exact ⟨t', h1.trans ts, h2, tp.mono h1⟩

end

/-! ### A labelled system gives a model -/

theorem lt_of_noModel {R : List (ℕ × ℕ)} {K : List (List (ℕ × ℕ) × ℕ)} {m : ℕ} {D : List ℕ} (hL : LabelT R D) (hC : ColourT R D)
    (N : NoModel R K m)
    (hK : ∀ q ∈ K, ∃ F, Valid 5 6 F q.2 ∧ ∀ x ∈ names R, x.inRows q.1 = true → F (wordOf D x) = true)
    {n : ℕ} {c : Configuration n} {w : Fin n → List ℕ} {f : Fin n → Fin n → ℕ × ℕ}
    (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) (S : LSys c 5 6 w f)
    (hw : ∀ v, ∃ x ∈ names R, wordOf D x = w v) : n < m := by
  by_contra hn
  choose nm hm he using hw
  have hl {u v} (uv : u < v) :
      f u v ∈ live D R ∧ inI (wordOf D (nm u)) (f u v) = false ∧ inI (wordOf D (nm v)) (f u v) = true := by
    have s := S.source uv
    have t := S.target uv
    have hA := hgt_pos_lt (w := w v) (i := (f u v).1) (by omega)
    rw [(S.word v).len] at hA
    have hB := t.trans ((S.word v).le _)
    have i1 : inI (wordOf D (nm u)) (f u v) = false := by
      rw [he, inI, ← Bool.not_eq_true, Nat.ble_eq]; omega
    have i2 : inI (wordOf D (nm v)) (f u v) = true := by rw [he, inI, Nat.ble_eq]; exact t
    refine ⟨List.mem_filter.mpr ⟨?_, ?_⟩, i1, i2⟩
    · simp only [cells, List.mem_flatMap, List.mem_range, List.mem_map, List.mem_range'_1]
      exact ⟨_, hA, _, ⟨by omega, by omega⟩, rfl⟩
    · rw [Bool.and_eq_true, List.any_eq_true, List.any_eq_true]
      exact ⟨⟨_, hm v, i2⟩, _, hm u, by rw [i1]; rfl⟩
  have col {u v z} (uv : u < v) (vz : v < z) :=
    hC (nm v) (hm v) _ (hl uv).1 (hl uv).2.2 _ (hl vz).1 (hl vz).2.1
  refine (N n (not_lt.mp hn)).false
    { nm, lab := fun u v => ty (f u v), cap := fun u v z => !c.cup u v z, mem := hm, inj := ?_, label := ?_, caps := ?_,
      cups := ?_, four := ?_, octagon := ?_, count := ?_ }
  · intro u v e; exact S.injective (by rw [← he, ← he, e])
  · intro u v uv; exact hL _ (hl uv).1 _ (hm u) (hl uv).2.1 _ (hm v) (hl uv).2.2
  · intro u v z uv vz h; exact (col uv vz).1 (S.cap uv vz (by simpa using h))
  · intro u v z uv vz h; exact (col uv vz).2 (S.cup uv vz (by simpa using h))
  · intro a b d e ab bd de
    have := (OneLetter.orientation c).sig ab bd de
    revert this
    generalize c.cup a b d = x1; generalize c.cup a b e = x2; generalize c.cup a d e = x3; generalize c.cup b d e = x4
    cases x1 <;> cases x2 <;> cases x3 <;> cases x4 <;> simp [OneLetter.sigOk, oneChange]
  · intro i j g h hi hj ij G H h0 h1
    exact oct (octagon_of_chains c hi hj ij ⟨G.1, fun k hk => by simpa using G.2 k hk⟩
      ⟨H.1, fun k hk => by simpa using H.2 k hk⟩ h0 h1)
  · intro q hq
    obtain ⟨F, V, hF⟩ := hK q hq
    refine (Finset.card_le_card fun v hv => ?_).trans (V.count oct S)
    have := (Finset.mem_filter.mp hv).2
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, by rw [← he]; exact hF _ (hm v) this⟩

/-! ### The caps of the smaller row sets -/

theorem win_valid (h2 : WindowCap 2 12) (h3 : WindowCap 3 16) {A B a k m : ℕ} {D : List ℕ}
    (h : leafCap 3 A B (.win D a k) = some m) : Valid A B (inWin (A + B) D a k) m := by
  simp only [leafCap] at h
  split at h
  · next hc =>
    obtain ⟨⟨k1, k3, hS, hl, a2, ak⟩, nd, hd⟩ := hc
    simp only [Option.some.injEq] at h
    have cap : WindowCap k (winCap k) := by
      obtain rfl | rfl | rfl : k = 1 ∨ k = 2 ∨ k = 3 := by omega
      exacts [windowCap_one, h2, h3]
    rw [h] at cap
    refine cap.valid hS (by omega) nd hl (fun l hl => ?_) (fun l hl => ?_) (Finset.disjoint_left.mpr fun l hl hl' => ?_)
    · have := hd l (List.mem_toFinset.mp hl); exact Finset.mem_Icc.mpr ⟨this.1, by omega⟩
    · have := Finset.mem_Ico.mp hl; exact Finset.mem_Icc.mpr ⟨by omega, by omega⟩
    · have := hd l (List.mem_toFinset.mp hl); have := Finset.mem_Ico.mp hl'; omega
  · exact absurd h (by simp)

theorem spec_valid (h2 : WindowCap 2 12) (h3 : WindowCap 3 16) {s : Bool × List ℕ × ℕ × ℕ} {m : ℕ}
    (h : specCap s = some m) : Valid 5 6 (specMem s) m := by
  obtain ⟨t, D, a, k⟩ := s
  cases t
  · exact win_valid h2 h3 h
  · exact (win_valid h2 h3 (A := 6) (B := 5) h).transpose

theorem inR_iff {D : List ℕ} {R : List (ℕ × ℕ)} {w : List ℕ} : inR D R w = true ↔ ∃ x ∈ names R, wordOf D x = w := by
  simp [inR]

/-- **The square, from its verdict**: the square rows hold at most 20 points. -/
theorem square_valid (h2 : WindowCap 2 12) (h3 : WindowCap 3 16) (N4 : NoModel R4 K4 21) {D : List ℕ} (hD : D ∈ Ds) :
    Valid 5 6 (inR D R4) 20 := by
  intro n c w f oct S hw
  refine Nat.le_of_lt_succ (lt_of_noModel (label_table4 D hD) (colour_table4 D hD) N4 (fun q hq => ?_) oct S fun v => inR_iff.mp (hw v))
  obtain ⟨s, -, hs, hx⟩ := cap_table4 D hD q ((show K4 ⊆ K5.take 12 by decide) hq)
  exact ⟨_, spec_valid h2 h3 hs, hx⟩

theorem b5_lt (h2 : WindowCap 2 12) (h3 : WindowCap 3 16) (N4 : NoModel R4 K4 21) (N5 : NoModel R5 K5 24)
    {D : List ℕ} (hD : D ∈ Ds) {n : ℕ} {c : Configuration n} {w : Fin n → List ℕ} {f : Fin n → Fin n → ℕ × ℕ}
    (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) (S : LSys c 5 6 w f)
    (hw : ∀ v, ∃ x ∈ names R5, wordOf D x = w v) : n < 24 := by
  refine lt_of_noModel (label_table5 D hD) (colour_table5 D hD) N5 (fun q hq => ?_) oct S hw
  rcases (show ∀ q ∈ K5, q ∈ K5.take 12 ∨ q = (R4, 20) by decide) q hq with hq | rfl
  · obtain ⟨s, -, hs, hx⟩ := cap_table5 D hD q hq
    exact ⟨_, spec_valid h2 h3 hs, hx⟩
  · exact ⟨_, square_valid h2 h3 N4 hD, square_table D hD⟩

/-! ### The statement `B5Cap` itself -/

theorem isWord_of {w : List ℕ} (hl : w.length = 5) (h0 : hgt w 0 ≤ 6) (h : ∀ i < 4, hgt w (i + 1) ≤ hgt w i) :
    IsWord 5 6 w := by
  have anti : Antitone (hgt w) := antitone_nat_of_succ_le fun i => by
    rcases Nat.lt_or_ge i 4 with hi | hi
    · exact h i hi
    · rw [hgt, List.getD_eq_default _ _ (by omega)]; exact Nat.zero_le _
  exact ⟨hl, fun i j ij => anti ij, fun i => (anti (Nat.zero_le i)).trans h0⟩

/-- **`B5Cap` from two named verdicts on finite problems** (square and five rows) and the window caps 12 and 16. -/
theorem b5Cap_of_noModel (h2 : WindowCap 2 12) (h3 : WindowCap 3 16) (N4 : NoModel R4 K4 21) (N5 : NoModel R5 K5 24) :
    B5Cap := by
  classical
  intro D hc hD n c s f oct S hrow
  obtain ⟨E, hE, rfl⟩ := pairs_table D (Finset.mem_powersetCard.mpr ⟨hD, hc⟩)
  have len (v) : (s v).length = 11 := length_eq S v
  have hx (v) : ∃ x ∈ names R5, (lettersOf E x).toFinset = letters (s v) := by
    obtain ⟨C, hC, r⟩ := hrow v
    obtain ⟨C', hC', rfl⟩ := Finset.mem_image.mp hC
    obtain ⟨C, hC2, rfl⟩ := rows_table C' hC'
    rcases r with ⟨l, hl, e⟩ | ⟨l, hl, e⟩
    · have : l ∈ letters (s v) := e ▸ Finset.mem_insert_self _ _
      have := (Finset.mem_filter.mp this).1
      rw [len] at this
      rw [e]; exact (letter_table E hE C hC2).1 l this hl
    · rw [e]; exact (letter_table E hE C hC2).2 l hl
  choose x hx hl using hx
  have T (v) := word_table E hE (x v) (hx v)
  have cell (v) {a b : ℕ} (ha : 1 ≤ a ∧ a ≤ 5) (hb : 1 ≤ b ∧ b ≤ 6) :
      a ≤ L13.WordDeletion.x (s v) (a + 6 - b) ↔ b ≤ hgt (wordOf E (x v)) (a - 1) := by
    have := (T v).2.2.2 (a - 1) (by omega) (b - 1) (by omega)
    rw [x_eq_card _ _ (by rw [len]; omega), len, ← hl]
    rw [show a - 1 + 1 = a by omega, show b - 1 + 1 = b by omega] at this
    rw [← this, above]
    refine Iff.of_eq (congrArg (a ≤ ·) (congrArg Finset.card (Finset.filter_congr fun l _ => ?_)))
    omega
  refine Nat.le_of_lt_succ (b5_lt h2 h3 N4 N5 hE (w := fun v => wordOf E (x v))
    (f := fun u v => ((f u v).1 - 1, (f u v).2)) oct ⟨fun v => isWord_of (T v).1 (T v).2.1 (T v).2.2.1, ?_, ?_, ?_, ?_⟩
    fun v => ⟨_, hx v, rfl⟩)
  · intro u v uv
    obtain ⟨a1, a5, b1, b6, h, -⟩ := S.edge uv
    exact Nat.lt_of_not_ge fun h' => absurd ((cell u ⟨a1, a5⟩ ⟨b1, b6⟩).mpr h') (by omega)
  · intro u v uv
    obtain ⟨a1, a5, b1, b6, -, h⟩ := S.edge uv
    exact (cell v ⟨a1, a5⟩ ⟨b1, b6⟩).mp h
  · intro u v z uv vz h
    have := S.cap_growth uv vz h
    obtain ⟨a1, -⟩ := S.edge uv
    dsimp only; omega
  · intro u v z uv vz h; exact S.cup_growth uv vz h

end TwoCase.B5M

#print axioms TwoCase.B5M.b5Cap_of_noModel
