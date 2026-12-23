import LockPts.Text
import N857Enc.Bridge
import Tree.Model

/-! # 44 points of a configuration satisfy the formula: every clause family is true -/

open ErdosSzekeres ErdosSzekeres.Omission EncB TwoCase TwoCase.B5M

namespace LockPts

variable {n : ℕ} (c : Configuration n) (φ : ℕ → Fin n)

/-- What the formula says about its 44 points. -/
structure Pts : Prop where
  mono : ∀ a b, a < b → b < 44 → φ a < φ b
  cup6 : ∀ k < 4, c.cup (φ k) (φ (k + 1)) (φ (k + 2)) = true
  cup7 : ∀ i < 5, ∀ j < 5, c.cup (φ (5 + 7 * i + j)) (φ (5 + 7 * i + j + 1)) (φ (5 + 7 * i + j + 2)) = true
  lock : ∀ i < 5, ∀ y, 11 + 7 * i < y → y < 44 → c.cup (φ (5 + 7 * i)) (φ (11 + 7 * i)) (φ y) = false
  cap6 : ∀ k, 39 ≤ k → k < 42 → c.cup (φ k) (φ (k + 1)) (φ (k + 2)) = false

/-! ### Chains -/

abbrev Ch (q : Bool) (g : ℕ → Fin n) (j : ℕ) : Prop := Chain (fun u v z => c.cup u v z) q g j

def F (q : Bool) (j x r y : ℕ) : Prop := ∃ g, Ch c q g j ∧ g 0 = φ x ∧ g (j - 1) = φ r ∧ g j = φ y
def E (q : Bool) (j x y : ℕ) : Prop := ∃ g, Ch c q g j ∧ g 0 = φ x ∧ g j = φ y

variable {c φ}

theorem F.first {q : Bool} {x r y : ℕ} (h1 : φ x < φ r) (h2 : φ r < φ y) (h : c.cup (φ x) (φ r) (φ y) = q) : F c φ q 2 x r y := by
  refine ⟨fun k => if k = 0 then φ x else if k = 1 then φ r else φ y, ⟨fun k hk => ?_, fun k hk => ?_⟩, rfl, rfl, rfl⟩
  · obtain rfl | rfl : k = 0 ∨ k = 1 := by omega
    exacts [h1, h2]
  · obtain rfl : k = 0 := by omega
    exact h

theorem F.next {q : Bool} {j x r y z : ℕ} (hj : 2 ≤ j) (H : F c φ q j x r y) (yz : φ y < φ z) (h : c.cup (φ r) (φ y) (φ z) = q) :
    ∃ g, Ch c q g (j + 1) ∧ g 0 = φ x ∧ g j = φ y ∧ g (j + 1) = φ z := by
  obtain ⟨g, G, g0, g1, g2⟩ := H
  refine ⟨fun k => if k ≤ j then g k else φ z, ⟨fun k hk => ?_, fun k hk => ?_⟩, by simp [g0], by simp [g2], by simp⟩
  · dsimp only
    by_cases e : k = j
    · subst e; simpa [g2] using yz
    · rw [if_pos (by omega), if_pos (by omega)]; exact G.1 k (by omega)
  · dsimp only
    by_cases e : k + 1 = j
    · subst e
      rw [if_pos (by omega), if_pos (by omega), if_neg (by omega), g2]
      rw [Nat.add_sub_cancel] at g1
      rw [g1]; exact h
    · rw [if_pos (by omega), if_pos (by omega), if_pos (by omega)]; exact G.2 k (by omega)

theorem no_cap (nc : ¬ c.HasCap 7) {g : ℕ → Fin n} (G : Ch c false g 6) : False :=
  nc ⟨fun i => g i, fun a b ab => G.mono (show a.val < b.val from ab) (by omega), fun i j l ij jl =>
    (c.cup_false_iff _ _ _ (G.mono (show i.val < j.val from ij) (by omega)) (G.mono (show j.val < l.val from jl) (by omega))).mp
      (G.all c (by omega) i j ij jl)⟩

theorem no_cup (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) {g : ℕ → Fin n} (G : Ch c true g 7) : False :=
  oct (ListGeometry.hasNCup_octagon c (ListGeometry.listCup_of_hasCup c
    ⟨fun i => g i, fun a b ab => G.mono (show a.val < b.val from ab) (by omega), fun i j l ij jl =>
      (c.cup_true_iff _ _ _).mp (G.all c (by omega) i j ij jl)⟩))

/-! ### The meaning of a variable -/

variable (c φ)

def val (tag a b d : ℕ) : Prop :=
  if tag = 0 then c.cup (φ a) (φ b) (φ d) = true
  else if b = 0 then E c φ (tag % 2 == 0) ((tag + 3) / 2) a d else F c φ (tag % 2 == 0) ((tag + 3) / 2) a b d

noncomputable def ν (k : ℕ) : Bool :=
  open Classical in decide (val c φ ((k - 1) / 44 / 44 / 44) ((k - 1) % 44) ((k - 1) / 44 % 44) ((k - 1) / 44 / 44 % 44))

variable {c φ}

theorem ν_code {tag a b d : ℕ} (ha : a < 44) (hb : b < 44) (hd : d < 44) : ν c φ (code tag a b d) = true ↔ val c φ tag a b d := by
  have e1 : (code tag a b d - 1) % 44 = a := by unfold code; omega
  have e2 : (code tag a b d - 1) / 44 = b + 44 * (d + 44 * tag) := by unfold code; omega
  have e3 : (b + 44 * (d + 44 * tag)) / 44 = d + 44 * tag := by omega
  simp only [ν, decide_eq_true_eq]
  rw [e1, e2, e3, show (b + 44 * (d + 44 * tag)) % 44 = b by omega, show (d + 44 * tag) % 44 = d by omega,
    show (d + 44 * tag) / 44 = tag by omega]

theorem lit_sat {ν : ℕ → Bool} {s : Bool} {v : ℕ} (hv : 0 < v) : LitSat ν (lit s v) ↔ ν v = s := by
  have h : ¬ (v : ℤ) < 0 := by omega
  cases s <;> simp [LitSat, lit, h, hv]

theorem code_pos (tag a b d : ℕ) : 0 < code tag a b d := by unfold code; omega

theorem t_sat {q : Bool} {a b d : ℕ} (ha : a < 44) (hb : b < 44) (hd : d < 44) :
    LitSat (ν c φ) (t q a b d) ↔ c.cup (φ a) (φ b) (φ d) = q := by
  have h : ν c φ (code 0 a b d) = true ↔ c.cup (φ a) (φ b) (φ d) = true := ν_code ha hb hd
  rw [t, lit_sat (code_pos _ _ _ _)]
  cases q
  · rw [← Bool.not_eq_true, h, Bool.not_eq_true]
  · exact h

theorem tag_spec (q : Bool) {j : ℕ} (hj : 2 ≤ j) :
    2 * j + q.toNat - 3 ≠ 0 ∧ ((2 * j + q.toNat - 3) % 2 == 0) = q ∧ (2 * j + q.toNat - 3 + 3) / 2 = j := by
  cases q <;> simp <;> omega

theorem f_sat {s q : Bool} {j x r y : ℕ} (hj : 2 ≤ j) (hx : x < 44) (hr : r < 44) (hy : y < 44) (r0 : r ≠ 0) :
    LitSat (ν c φ) (f s q j x r y) ↔ (F c φ q j x r y ↔ s = true) := by
  obtain ⟨h1, h2, h3⟩ := tag_spec q hj
  have h := ν_code (c := c) (φ := φ) (tag := 2 * j + q.toNat - 3) hx hr hy
  rw [val, if_neg h1, if_neg r0, h2, h3] at h
  rw [f, lit_sat (code_pos _ _ _ _), ← h]
  cases s <;> simp

theorem g_sat {s q : Bool} {j x y : ℕ} (hj : 2 ≤ j) (hx : x < 44) (hy : y < 44) :
    LitSat (ν c φ) (f s q j x 0 y) ↔ (E c φ q j x y ↔ s = true) := by
  obtain ⟨h1, h2, h3⟩ := tag_spec q hj
  have h := ν_code (c := c) (φ := φ) (tag := 2 * j + q.toNat - 3) (b := 0) hx (by omega) hy
  rw [val, if_neg h1, if_pos rfl, h2, h3] at h
  rw [f, lit_sat (code_pos _ _ _ _), ← h]
  cases s <;> simp

/-! ### The clauses -/

theorem mem_rng {a b x : ℕ} : x ∈ rng a b ↔ a ≤ x ∧ x < b := by
  rw [rng, List.mem_range'_1]; omega

theorem sig_true (P : Pts c φ) : ∀ cl ∈ sigCl, ∃ l ∈ cl, LitSat (ν c φ) l := by
  intro cl h
  simp only [sigCl, List.mem_flatMap, mem_rng] at h
  obtain ⟨a, ha, b, hb, d, hd, e, he, q, -, h⟩ := h
  have s := (OneLetter.orientation c).sig (P.mono a b (by omega) (by omega)) (P.mono b d (by omega) (by omega)) (P.mono d e (by omega) he.2)
  have a4 : a < 44 := by omega
  have b4 : b < 44 := by omega
  have d4 : d < 44 := by omega
  have e4 := he.2
  simp only [List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl <;>
    simp only [List.mem_cons, List.not_mem_nil, or_false, exists_eq_or_imp, exists_eq_left, t_sat, a4, b4, d4, e4] <;>
    revert s <;> generalize c.cup (φ a) (φ b) (φ d) = x1 <;> generalize c.cup (φ a) (φ b) (φ e) = x2 <;>
    generalize c.cup (φ a) (φ d) (φ e) = x3 <;> generalize c.cup (φ b) (φ d) (φ e) = x4 <;>
    cases x1 <;> cases x2 <;> cases x3 <;> cases x4 <;> cases q <;> simp [OneLetter.sigOk]

theorem chain_true (P : Pts c φ) (nc : ¬ c.HasCap 7) (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    ∀ cl ∈ chainCl, ∃ l ∈ cl, LitSat (ν c φ) l := by
  intro cl h
  simp only [chainCl, List.mem_flatMap, List.mem_cons, List.mem_map, mem_rng] at h
  obtain ⟨q, -, x, hx, r, hr, y, hy, h⟩ := h
  have x4 : x < 44 := hx.2
  have r4 : r < 44 := hr.2
  have y4 : y < 44 := hy.2
  have r0 : r ≠ 0 := by omega
  rcases h with rfl | ⟨j, hj, rfl | ⟨z, hz, rfl⟩⟩
  · by_cases h : c.cup (φ x) (φ r) (φ y) = q
    · exact ⟨_, List.mem_cons_of_mem _ (List.mem_singleton_self _), (f_sat le_rfl x4 r4 y4 r0).mpr
        (iff_of_true (F.first (P.mono _ _ (by omega) r4) (P.mono _ _ (by omega) y4) h) rfl)⟩
    · exact ⟨_, List.mem_cons_self, (t_sat x4 r4 y4).mpr (by cases q <;> simpa using h)⟩
  · by_cases h : F c φ q j x r y
    · obtain ⟨g, G, g0, -, g2⟩ := h
      exact ⟨_, List.mem_cons_of_mem _ (List.mem_singleton_self _), (g_sat hj.1 x4 y4).mpr (iff_of_true ⟨g, G, g0, g2⟩ rfl)⟩
    · exact ⟨_, List.mem_cons_self, (f_sat hj.1 x4 r4 y4 r0).mpr (iff_of_false h (by simp))⟩
  · have z4 : z < 44 := hz.2
    by_cases h : F c φ q j x r y
    · by_cases h' : c.cup (φ r) (φ y) (φ z) = q
      · obtain ⟨g, G, g0, g1, g2⟩ := h.next hj.1 (P.mono _ _ (by omega) z4) h'
        by_cases hm : j < mx q
        · refine ⟨f true q (j + 1) x y z, by simp [hm], (f_sat (by omega) x4 y4 z4 (by omega)).mpr (iff_of_true ⟨g, G, g0, g1, g2⟩ rfl)⟩
        · exfalso
          cases q
          · obtain rfl : j = 5 := by simp only [mx] at hm hj; simp at hm hj; omega
            exact no_cap nc G
          · obtain rfl : j = 6 := by simp only [mx] at hm hj; simp at hm hj; omega
            exact no_cup oct G
      · exact ⟨t (!q) r y z, by simp, (t_sat r4 y4 z4).mpr (by cases q <;> simpa using h')⟩
    · exact ⟨f false q j x r y, by simp, (f_sat hj.1 x4 r4 y4 r0).mpr (iff_of_false h (by simp))⟩

theorem oct_true (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) : ∀ cl ∈ octCl, ∃ l ∈ cl, LitSat (ν c φ) l := by
  intro cl h
  simp only [octCl, List.mem_flatMap, List.mem_map, mem_rng] at h
  obtain ⟨x, hx, y, hy, i, hi, rfl⟩ := h
  by_cases h1 : E c φ false i x y
  · refine ⟨_, List.mem_cons_of_mem _ (List.mem_singleton_self _), (g_sat (by omega) hx.2 hy.2).mpr (iff_of_false (fun h2 => ?_) (by simp))⟩
    obtain ⟨g, G, g0, g1⟩ := h1
    obtain ⟨h, H, h0, h1⟩ := h2
    exact oct (octagon_of_chains c hi.1 (by omega) (by omega) G H (g0.trans h0.symm) (g1.trans h1.symm))
  · exact ⟨_, List.mem_cons_self, (g_sat hi.1 hx.2 hy.2).mpr (iff_of_false h1 (by simp))⟩

theorem unit_true (P : Pts c φ) : ∀ cl ∈ unitCl, ∃ l ∈ cl, LitSat (ν c φ) l := by
  intro cl h
  simp only [unitCl, List.mem_append, List.mem_flatMap, List.mem_map, mem_rng] at h
  rcases h with ((⟨k, hk, rfl⟩ | ⟨i, hi, j, hj, rfl⟩) | ⟨i, hi, y, hy, rfl⟩) | ⟨k, hk, rfl⟩
  · exact ⟨_, List.mem_singleton_self _, (t_sat (by omega) (by omega) (by omega)).mpr (P.cup6 k hk.2)⟩
  · exact ⟨_, List.mem_singleton_self _, (t_sat (by omega) (by omega) (by omega)).mpr (P.cup7 i hi.2 j hj.2)⟩
  · exact ⟨_, List.mem_singleton_self _, (t_sat (by omega) (by omega) (by omega)).mpr (P.lock i hi.2 y (by omega) hy.2)⟩
  · exact ⟨_, List.mem_singleton_self _, (t_sat (by omega) (by omega) (by omega)).mpr (P.cap6 k hk.1 hk.2)⟩

/-- The text parses to the clauses. -/
theorem parse_text : parseDimacs lockText = some (nv, clauses) :=
  parseDimacs_render nv clauses fun cl h l hl => by
    have := (List.mem_filter.mp h).2
    simpa using List.all_eq_true.mp this l hl

/-- **If the text is unsatisfiable, no configuration without 7-cap and convex octagon has 44 such points.** -/
theorem no_pts (V : N857Enc.TextUnsat lockText) (nc : ¬ c.HasCap 7) (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    ¬ Pts c φ := fun P => by
  refine V nv clauses parse_text ⟨ν c φ, fun cl h => ?_⟩
  have h := (List.mem_filter.mp h).1
  simp only [List.mem_append] at h
  rcases h with ((h | h) | h) | h
  exacts [sig_true P cl h, chain_true P nc oct cl h, oct_true oct cl h, unit_true P cl h]

end LockPts

#print axioms LockPts.no_pts
