import LockPts.Sound
import SixPts.Text

/-! # Points of a configuration satisfy the formulas: every clause family is true

Chains (`Ch`, `F`, `E`) and their lemmas come from `LockPts/Sound.lean`; the proofs for the clause families are those of that file with 64 for 44. -/

open ErdosSzekeres ErdosSzekeres.Omission EncB TwoCase TwoCase.B5M LockPts

namespace SixPts

variable {n : ℕ} (c : Configuration n) (φ : ℕ → Fin n)

/-- What the formula `S` says about its points. -/
structure Pts (S : Spec) : Prop where
  mono : ∀ a b, a < b → b < S.m → φ a < φ b
  run : ∀ q a j, (q, a, j) ∈ S.runs → ∀ k < j, c.cup (φ (a + k)) (φ (a + k + 1)) (φ (a + k + 2)) = q
  lock : ∀ s ∈ S.Ls, ∀ y, s + 6 < y → y < S.m → c.cup (φ s) (φ (s + 6)) (φ y) = false
  lock' : ∀ s ∈ S.Ms, ∀ y < s, s + 6 < S.m → c.cup (φ y) (φ s) (φ (s + 6)) = false
  extra : ∀ q a b d, (q, a, b, d) ∈ S.extra → c.cup (φ a) (φ b) (φ d) = q

variable {c φ} {m : ℕ}

/-! ### The meaning of a variable -/

variable (c φ)

def val (tag a b d : ℕ) : Prop :=
  if tag = 0 then c.cup (φ a) (φ b) (φ d) = true
  else if b = 0 then E c φ (tag % 2 == 0) ((tag + 3) / 2) a d else F c φ (tag % 2 == 0) ((tag + 3) / 2) a b d

noncomputable def ν (k : ℕ) : Bool :=
  open Classical in decide (val c φ ((k - 1) / 64 / 64 / 64) ((k - 1) % 64) ((k - 1) / 64 % 64) ((k - 1) / 64 / 64 % 64))

variable {c φ}

theorem ν_code {tag a b d : ℕ} (ha : a < 64) (hb : b < 64) (hd : d < 64) : ν c φ (code tag a b d) = true ↔ val c φ tag a b d := by
  have e1 : (code tag a b d - 1) % 64 = a := by unfold code; omega
  have e2 : (code tag a b d - 1) / 64 = b + 64 * (d + 64 * tag) := by unfold code; omega
  have e3 : (b + 64 * (d + 64 * tag)) / 64 = d + 64 * tag := by omega
  simp only [ν, decide_eq_true_eq]
  rw [e1, e2, e3, show (b + 64 * (d + 64 * tag)) % 64 = b by omega, show (d + 64 * tag) % 64 = d by omega,
    show (d + 64 * tag) / 64 = tag by omega]

theorem code_pos (tag a b d : ℕ) : 0 < code tag a b d := by unfold code; omega

theorem t_sat {q : Bool} {a b d : ℕ} (ha : a < 64) (hb : b < 64) (hd : d < 64) :
    LitSat (ν c φ) (t q a b d) ↔ c.cup (φ a) (φ b) (φ d) = q := by
  have h : ν c φ (code 0 a b d) = true ↔ c.cup (φ a) (φ b) (φ d) = true := ν_code ha hb hd
  rw [t, lit_sat (code_pos _ _ _ _)]
  cases q
  · rw [← Bool.not_eq_true, h, Bool.not_eq_true]
  · exact h

theorem f_sat {s q : Bool} {j x r y : ℕ} (hj : 2 ≤ j) (hx : x < 64) (hr : r < 64) (hy : y < 64) (r0 : r ≠ 0) :
    LitSat (ν c φ) (f s q j x r y) ↔ (F c φ q j x r y ↔ s = true) := by
  obtain ⟨h1, h2, h3⟩ := tag_spec q hj
  have h := ν_code (c := c) (φ := φ) (tag := 2 * j + q.toNat - 3) hx hr hy
  rw [val, if_neg h1, if_neg r0, h2, h3] at h
  rw [f, lit_sat (code_pos _ _ _ _), ← h]
  cases s <;> simp

theorem g_sat {s q : Bool} {j x y : ℕ} (hj : 2 ≤ j) (hx : x < 64) (hy : y < 64) :
    LitSat (ν c φ) (f s q j x 0 y) ↔ (E c φ q j x y ↔ s = true) := by
  obtain ⟨h1, h2, h3⟩ := tag_spec q hj
  have h := ν_code (c := c) (φ := φ) (tag := 2 * j + q.toNat - 3) (b := 0) hx (by omega) hy
  rw [val, if_neg h1, if_pos rfl, h2, h3] at h
  rw [f, lit_sat (code_pos _ _ _ _), ← h]
  cases s <;> simp

/-! ### The clauses -/

theorem sig_true (M : ∀ a b, a < b → b < m → φ a < φ b) (hm : m ≤ 64) : ∀ cl ∈ sigCl m, ∃ l ∈ cl, LitSat (ν c φ) l := by
  intro cl h
  simp only [sigCl, List.mem_flatMap, mem_rng] at h
  obtain ⟨a, ha, b, hb, d, hd, e, he, q, -, h⟩ := h
  have s := (OneLetter.orientation c).sig (M a b (by omega) (by omega)) (M b d (by omega) (by omega)) (M d e (by omega) he.2)
  have a4 : a < 64 := by omega
  have b4 : b < 64 := by omega
  have d4 : d < 64 := by omega
  have e4 : e < 64 := by omega
  simp only [List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl <;>
    simp only [List.mem_cons, List.not_mem_nil, or_false, exists_eq_or_imp, exists_eq_left, t_sat, a4, b4, d4, e4] <;>
    revert s <;> generalize c.cup (φ a) (φ b) (φ d) = x1 <;> generalize c.cup (φ a) (φ b) (φ e) = x2 <;>
    generalize c.cup (φ a) (φ d) (φ e) = x3 <;> generalize c.cup (φ b) (φ d) (φ e) = x4 <;>
    cases x1 <;> cases x2 <;> cases x3 <;> cases x4 <;> cases q <;> simp [OneLetter.sigOk]

theorem chain_true (M : ∀ a b, a < b → b < m → φ a < φ b) (hm : m ≤ 64) (nc : ¬ c.HasCap 7) (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) :
    ∀ cl ∈ chainCl m, ∃ l ∈ cl, LitSat (ν c φ) l := by
  intro cl h
  simp only [chainCl, List.mem_flatMap, List.mem_cons, List.mem_map, mem_rng] at h
  obtain ⟨q, -, x, hx, r, hr, y, hy, h⟩ := h
  have x4 : x < 64 := by omega
  have r4 : r < 64 := by omega
  have y4 : y < 64 := by omega
  have r0 : r ≠ 0 := by omega
  rcases h with rfl | ⟨j, hj, rfl | ⟨z, hz, rfl⟩⟩
  · by_cases h : c.cup (φ x) (φ r) (φ y) = q
    · exact ⟨_, List.mem_cons_of_mem _ (List.mem_singleton_self _), (f_sat le_rfl x4 r4 y4 r0).mpr
        (iff_of_true (F.first (M _ _ (by omega) (by omega)) (M _ _ (by omega) (by omega)) h) rfl)⟩
    · exact ⟨_, List.mem_cons_self, (t_sat x4 r4 y4).mpr (by cases q <;> simpa using h)⟩
  · by_cases h : F c φ q j x r y
    · obtain ⟨g, G, g0, -, g2⟩ := h
      exact ⟨_, List.mem_cons_of_mem _ (List.mem_singleton_self _), (g_sat hj.1 x4 y4).mpr (iff_of_true ⟨g, G, g0, g2⟩ rfl)⟩
    · exact ⟨_, List.mem_cons_self, (f_sat hj.1 x4 r4 y4 r0).mpr (iff_of_false h (by simp))⟩
  · have z4 : z < 64 := by omega
    by_cases h : F c φ q j x r y
    · by_cases h' : c.cup (φ r) (φ y) (φ z) = q
      · obtain ⟨g, G, g0, g1, g2⟩ := h.next hj.1 (M _ _ (by omega) (by omega)) h'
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

theorem oct_true (hm : m ≤ 64) (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) : ∀ cl ∈ octCl m, ∃ l ∈ cl, LitSat (ν c φ) l := by
  intro cl h
  simp only [octCl, List.mem_flatMap, List.mem_map, mem_rng] at h
  obtain ⟨x, hx, y, hy, i, hi, rfl⟩ := h
  by_cases h1 : E c φ false i x y
  · refine ⟨_, List.mem_cons_of_mem _ (List.mem_singleton_self _), (g_sat (by omega) (by omega) (by omega)).mpr (iff_of_false (fun h2 => ?_) (by simp))⟩
    obtain ⟨g, G, g0, g1⟩ := h1
    obtain ⟨h, H, h0, h1⟩ := h2
    exact oct (octagon_of_chains c hi.1 (by omega) (by omega) G H (g0.trans h0.symm) (g1.trans h1.symm))
  · exact ⟨_, List.mem_cons_self, (g_sat hi.1 (by omega) (by omega)).mpr (iff_of_false h1 (by simp))⟩

theorem unit_true {S : Spec} (P : Pts c φ S) (hm : S.m ≤ 64) : ∀ cl ∈ unitCl S, ∃ l ∈ cl, LitSat (ν c φ) l := by
  intro cl h
  simp only [unitCl, List.mem_map, List.mem_filter, decide_eq_true_eq] at h
  obtain ⟨⟨q, a, b, d⟩, ⟨h, ha, hb, hd⟩, rfl⟩ := h
  refine ⟨_, List.mem_singleton_self _, (t_sat (by omega) (by omega) (by omega)).mpr ?_⟩
  simp only [Spec.units, List.mem_append, List.mem_flatMap, List.mem_map, mem_rng, Prod.mk.injEq] at h
  rcases h with ((⟨⟨q', a', j⟩, hu, k, hk, rfl, rfl, rfl, rfl⟩ | ⟨s, hs, y, hy, rfl, rfl, rfl, rfl⟩) | ⟨s, hs, y, hy, rfl, rfl, rfl, rfl⟩) | h
  exacts [P.run _ _ _ hu k hk.2, P.lock _ hs _ hy.1 hy.2, P.lock' _ hs _ hy.2 hd, P.extra _ _ _ _ h]

/-- The text parses to the clauses. -/
theorem parse_text (S : Spec) : parseDimacs S.text = some (nv, S.clauses) :=
  parseDimacs_render nv S.clauses fun cl h l hl => by
    have := (Bool.and_eq_true_iff.mp (List.mem_filter.mp h).2).1
    simpa using List.all_eq_true.mp this l hl

/-- **If the text of `S` is unsatisfiable, no configuration without 7-cap and convex octagon has such points.** -/
theorem no_pts {S : Spec} (hm : S.m ≤ 64) (V : N857Enc.TextUnsat S.text) (nc : ¬ c.HasCap 7)
    (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) : ¬ Pts c φ S := fun P => by
  refine V nv S.clauses (parse_text S) ⟨ν c φ, fun cl h => ?_⟩
  have h := (List.mem_filter.mp h).1
  simp only [List.mem_append] at h
  rcases h with ((h | h) | h) | h
  exacts [sig_true P.mono hm cl h, chain_true P.mono hm nc oct cl h, oct_true hm oct cl h, unit_true P hm cl h]

end SixPts

#print axioms SixPts.no_pts
