import OneLetter.Walk
import OneLetter.Formula

/-!
# A window with many points satisfies the label formula

`Sem` gives the variables their meaning in a linear form with labels `(al, be)`; every clause of `formula k m` holds if
there are at least `m` points and no eight of them are in convex position.
-/

namespace OneLetter

open Std.Sat

section

variable {V : Type*} [LinearOrder V] [Fintype V] {chi : V → V → V → Bool} {k : ℕ} {t : V → V → Bool} {a b : V → ℕ}

/-- the code of the label of a point -/
noncomputable def lab (t : V → V → Bool) (x : V) : ℕ := 7 * al t x + be t x

/-- the labels that do not occur, with a code less than `c` -/
noncomputable def absent (t : V → V → Bool) (c : ℕ) : Finset ℕ := by
  classical exact (Finset.range c).filter fun x => x / 7 + x % 7 ≤ 6 ∧ ¬ ∃ u, lab t u = x

/-- the meaning of the variables -/
def Sem (t : V → V → Bool) (a b : V → ℕ) : Var → Prop
  | (0, x, _) => ∃ u, lab t u = x
  | (1, x, y) => ∃ u v, lab t u = x ∧ lab t v = y ∧ u < v ∧ t u v = false
  | (2, x, y) => ∃ u v, lab t u = x ∧ lab t v = y ∧ u < v ∧ t u v = true
  | (3, x, n) => ∃ u, lab t u = x ∧ n ≤ a u
  | (4, x, n) => ∃ u, lab t u = x ∧ n ≤ b u
  | (5, x, l) => ∃ f, 1 ≤ l ∧ Walk t f l ∧ lab t (f (l - 1)) = x
  | (6, x, l) => ∃ f, 1 ≤ l ∧ Walk t f l ∧ lab t (f 0) = x
  | (7, q, x) => ∃ f, Mono t false f (x / 7 + 1) ∧ lab t (f 0) = q ∧ lab t (f (x / 7)) = x
  | (8, x, r) => ∃ f, Mono t true f (x % 7 + 1) ∧ lab t (f 0) = x ∧ lab t (f (x % 7)) = r
  | (9, q, r) => ∃ f, Walk t f 7 ∧ lab t (f 0) = q ∧ lab t (f 6) = r
  | (10, q, r) => ∃ f g, Walk t f 7 ∧ lab t (f 0) = q ∧ lab t (f 6) = r ∧ f 0 < g ∧ g < f 6 ∧ t (f 0) g = true ∧
      t g (f 6) = false
  | (11, c, j) => j ≤ (absent t c).card

open Enc

/-- A clause holds. -/
def Holds (t : V → V → Bool) (a b : V → ℕ) (c : CNF.Clause Var) : Prop :=
  ∃ l ∈ c, (l.2 = true ↔ Sem t a b l.1)

theorem holds_imp {pre post : List Var} (h : (∀ v ∈ pre, Sem t a b v) → ∃ v ∈ post, Sem t a b v) :
    Holds t a b (clause pre post) := by
  by_cases hp : ∀ v ∈ pre, Sem t a b v
  · obtain ⟨v, hv, hs⟩ := h hp
    exact ⟨(v, true), by simp [clause, hv], by simp [hs]⟩
  · push_neg at hp
    obtain ⟨v, hv, hs⟩ := hp
    exact ⟨(v, false), by simp [clause, hv], by simp [hs]⟩

theorem not_verdict {m : ℕ} (hv : Verdict k m) (h : ∀ c ∈ formula k m, Holds t a b c) : False := by
  classical
  have := hv.not_sat fun v => decide (Sem t a b v)
  rw [CNF.eval, List.all_eq_false] at this
  obtain ⟨c, hc, h1⟩ := this
  obtain ⟨l, hl, h2⟩ := h c hc
  refine h1 (List.any_eq_true.mpr ⟨l, hl, ?_⟩)
  rcases l with ⟨v, s⟩
  by_cases hs : Sem t a b v <;> cases s <;> simp_all

variable (h : Lin (· < ·) chi k t a b) (noOct : ¬ Sys.HasOct chi)
include h noOct

theorem lab_div (x : V) : lab t x / 7 = al t x := by have := al_add_be h noOct x; unfold lab; omega
theorem lab_mod (x : V) : lab t x % 7 = be t x := by have := al_add_be h noOct x; unfold lab; omega

theorem lab_inj {x y : V} (e : lab t x = lab t y) : x = y :=
  label_inj (by rw [← lab_div h noOct, ← lab_div h noOct, e]) (by rw [← lab_mod h noOct, ← lab_mod h noOct, e])

theorem lab_sum (x : V) : lab t x / 7 + lab t x % 7 ≤ 6 := by
  rw [lab_div h noOct, lab_mod h noOct]; exact al_add_be h noOct x

omit h noOct in
theorem mem_L {c : ℕ} : c ∈ L ↔ c / 7 + c % 7 ≤ 6 := by
  simp only [L, List.mem_filter, List.mem_range, decide_eq_true_eq]; omega

theorem lab_mem (x : V) : lab t x ∈ L := mem_L.mpr (lab_sum h noOct x)

theorem holds_arrowPart : ∀ c ∈ arrowPart, Holds t a b c := by
  have dv := lab_div h noOct
  have md := lab_mod h noOct
  have mem := lab_mem h noOct
  intro c hc
  simp only [arrowPart, List.mem_append, List.mem_flatMap, List.mem_map, List.mem_filter, List.mem_cons,
    List.not_mem_nil, or_false, decide_eq_true_eq] at hc
  rcases hc with (((⟨q, -, rfl | rfl⟩ | ⟨q, -, rfl | rfl⟩) | ⟨q, ⟨-, hq⟩, rfl⟩) | ⟨x, ⟨-, hx⟩, rfl⟩) | ⟨x, ⟨-, hx⟩, rfl⟩
  · refine holds_imp fun hp => ?_
    obtain ⟨u, v, hu, hv, -⟩ := hp (X q.1 q.2) (by simp)
    exact ⟨_, List.mem_singleton_self _, u, hu⟩
  · refine holds_imp fun hp => ?_
    obtain ⟨u, v, hu, hv, -⟩ := hp (X q.1 q.2) (by simp)
    exact ⟨_, List.mem_singleton_self _, v, hv⟩
  · refine holds_imp fun hp => ?_
    obtain ⟨u, v, hu, hv, -⟩ := hp (Y q.1 q.2) (by simp)
    exact ⟨_, List.mem_singleton_self _, u, hu⟩
  · refine holds_imp fun hp => ?_
    obtain ⟨u, v, hu, hv, -⟩ := hp (Y q.1 q.2) (by simp)
    exact ⟨_, List.mem_singleton_self _, v, hv⟩
  · refine holds_imp fun hp => ?_
    obtain ⟨u, hu⟩ := hp (P q.1) (by simp)
    obtain ⟨v, hv⟩ := hp (P q.2) (by simp)
    have key {u v : V} (uv : u < v) : ∃ z ∈ arrows (lab t u) (lab t v), Sem t a b z := by
      cases e : t u v
      · exact ⟨X (lab t u) (lab t v), by simp [arrows, dv, al_lt uv e], u, v, rfl, rfl, uv, e⟩
      · exact ⟨Y (lab t u) (lab t v), by simp [arrows, md, be_lt uv e], u, v, rfl, rfl, uv, e⟩
    rw [← hu, ← hv] at hq ⊢
    rcases lt_trichotomy u v with uv | rfl | uv
    · obtain ⟨z, hz, hs⟩ := key uv; exact ⟨z, by simp [hz], hs⟩
    · exact absurd hq (lt_irrefl _)
    · obtain ⟨z, hz, hs⟩ := key uv; exact ⟨z, by simp [hz], hs⟩
  · refine holds_imp fun hp => ?_
    obtain ⟨u, rfl⟩ := hp (P x) (by simp)
    obtain ⟨y, yu, ty, e⟩ := al_pred (t := t) (x := u) (by rwa [dv] at hx)
    exact ⟨X (lab t y) (lab t u), List.mem_map.mpr ⟨_, List.mem_filter.mpr ⟨mem y, by simp [dv, e]⟩, rfl⟩,
      y, u, rfl, rfl, yu, ty⟩
  · refine holds_imp fun hp => ?_
    obtain ⟨u, rfl⟩ := hp (P x) (by simp)
    obtain ⟨y, yu, ty, e⟩ := be_succ (t := t) (x := u) (by rwa [md] at hx)
    exact ⟨Y (lab t u) (lab t y), List.mem_map.mpr ⟨_, List.mem_filter.mpr ⟨mem y, by simp [md, e]⟩, rfl⟩,
      u, y, rfl, rfl, yu, ty⟩

end

end OneLetter
