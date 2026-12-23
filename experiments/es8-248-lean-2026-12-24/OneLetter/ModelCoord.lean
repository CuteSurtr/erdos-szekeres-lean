import OneLetter.Model

/-! The clauses about coordinates and the counter hold; the label formula bounds a linear form. -/

namespace OneLetter

open Std.Sat Enc

variable {V : Type*} [LinearOrder V] [Fintype V] {chi : V → V → V → Bool} {k : ℕ} {t : V → V → Bool} {a b : V → ℕ}

theorem holds_coordPart (h : Lin (· < ·) chi k t a b) (noOct : ¬ Sys.HasOct chi) :
    ∀ c ∈ coordPart k, Holds t a b c := by
  have dv := lab_div h noOct
  have md := lab_mod h noOct
  have inj {x y : V} (e : lab t x = lab t y) : x = y := lab_inj h noOct e
  intro c hc
  simp only [coordPart, List.mem_append, List.mem_flatMap, List.mem_map, List.mem_filter, List.mem_range,
    decide_eq_true_eq] at hc
  rcases hc with (((((((⟨x, -, v, -, rfl⟩ | ⟨x, -, v, -, rfl⟩) | ⟨x, -, v, -, rfl⟩) | ⟨x, -, rfl⟩) | ⟨x, -, rfl⟩) |
    ⟨x, ⟨-, hx⟩, rfl⟩) | ⟨q, -, v, -, rfl⟩) | ⟨q, -, v, hv, rfl⟩) | ⟨q, -, v, -, rfl⟩
  · refine holds_imp fun hp => ⟨_, List.mem_singleton_self _, ?_⟩
    obtain ⟨u, hu, hv⟩ := hp (GA x (v + 1)) (by simp)
    exact ⟨u, hu, by omega⟩
  · refine holds_imp fun hp => ⟨_, List.mem_singleton_self _, ?_⟩
    obtain ⟨u, hu, hv⟩ := hp (GB x (v + 1)) (by simp)
    exact ⟨u, hu, by omega⟩
  · refine holds_imp fun hp => ⟨_, List.mem_singleton_self _, ?_⟩
    obtain ⟨u, hu, hv⟩ := hp (GA x (v + 1)) (by simp)
    have := h.ab u
    exact ⟨u, hu, by omega⟩
  · refine holds_imp fun hp => ?_
    obtain ⟨u, hu, hv⟩ := hp (GA x (k + 1)) (by simp)
    have := h.a_le u
    omega
  · refine holds_imp fun hp => ⟨_, List.mem_singleton_self _, ?_⟩
    obtain ⟨u, hu⟩ := hp (P x) (by simp)
    exact ⟨u, hu, Nat.zero_le _⟩
  · -- only the label (0, 0) can have the position (0, k)
    refine holds_imp fun hp => ⟨_, List.mem_singleton_self _, ?_⟩
    obtain ⟨u, rfl, hv⟩ := hp (GB x k) (by simp)
    refine ⟨u, rfl, ?_⟩
    by_contra ha
    have r := h.rho (o := u) (by omega) (le_antisymm (h.b_le u) hv)
    have h1 : al t u = 0 := by
      by_contra hn
      obtain ⟨y, yu, ty, -⟩ := al_pred hn
      rw [(r y).1 yu] at ty; exact Bool.noConfusion ty
    have h2 : be t u = 0 := by
      by_contra hn
      obtain ⟨y, yu, ty, -⟩ := be_succ hn
      rw [(r y).2 yu] at ty; exact Bool.noConfusion ty
    exact hx (by simp [lab, h1, h2])
  · refine holds_imp fun hp => ⟨_, List.mem_singleton_self _, ?_⟩
    obtain ⟨u, w, hu, hw, uw, ty⟩ := hp (X q.1 q.2) (by simp)
    obtain ⟨u', hu', hv⟩ := hp (GA q.1 (v + 1)) (by simp)
    obtain rfl := inj (hu'.trans hu.symm)
    have := h.inc1 uw ty
    exact ⟨w, hw, by omega⟩
  · refine holds_imp fun hp => ⟨_, List.mem_singleton_self _, ?_⟩
    obtain ⟨u, w, hu, hw, uw, ty⟩ := hp (Y q.1 q.2) (by simp)
    obtain ⟨u', hu', hv⟩ := hp (GB q.1 v) (by simp)
    obtain rfl := inj (hu'.trans hu.symm)
    have := h.inc2 uw ty
    exact ⟨w, hw, by omega⟩
  · refine holds_imp fun hp => ⟨_, List.mem_singleton_self _, ?_⟩
    obtain ⟨f, g, w, h0, h1, pg, gr, t1, t2⟩ := hp (G q.1 q.2) (by simp)
    obtain ⟨u, hu, hv⟩ := hp (GB q.1 v) (by simp)
    obtain rfl := inj (hu.trans h0.symm)
    have := h.up' noOct w pg gr t1 t2
    exact ⟨f 6, h1, by omega⟩

theorem absent_card (h : Lin (· < ·) chi k t a b) (noOct : ¬ Sys.HasOct chi) :
    (absent t 49).card + Fintype.card V = 28 := by
  classical
  have inj : Function.Injective (lab t : V → ℕ) := fun x y e => lab_inj h noOct e
  have e : absent t 49 = L.toFinset \ Finset.univ.image (lab t) := by
    ext x
    have := mem_L (c := x)
    simp only [absent, Finset.mem_filter, Finset.mem_range, Finset.mem_sdiff, List.mem_toFinset, Finset.mem_image,
      Finset.mem_univ, true_and, this]
    constructor
    · exact fun h => h.2
    · exact fun h => ⟨by omega, h⟩
  have sub : Finset.univ.image (lab t) ⊆ L.toFinset := by
    intro x hx
    obtain ⟨u, -, rfl⟩ := Finset.mem_image.mp hx
    exact List.mem_toFinset.mpr (lab_mem h noOct u)
  have c1 := Finset.card_sdiff_add_card_eq_card sub
  rw [← e, Finset.card_image_of_injective _ inj, Finset.card_univ] at c1
  rw [c1]; decide

omit [Fintype V] in
theorem absent_succ [Fintype V] (c : ℕ) : (absent t c).card ≤ (absent t (c + 1)).card :=
  Finset.card_le_card fun x hx => by
    simp only [absent, Finset.mem_filter, Finset.mem_range] at hx ⊢; exact ⟨by omega, hx.2⟩

theorem holds_countPart (h : Lin (· < ·) chi k t a b) (noOct : ¬ Sys.HasOct chi) {m : ℕ} (hm : m ≤ Fintype.card V) :
    ∀ c ∈ countPart (28 - m), Holds t a b c := by
  classical
  intro c hc
  simp only [countPart, List.mem_append, List.mem_flatMap, List.mem_map, List.mem_range, List.mem_cons,
    List.not_mem_nil, or_false] at hc
  rcases hc with ((rfl | rfl) | ⟨x, hx, j, -, rfl⟩) | ⟨x, -, j, -, rfl⟩
  · exact holds_imp fun _ => ⟨_, List.mem_singleton_self _, Nat.zero_le _⟩
  · refine holds_imp fun hp => ?_
    have h1 : 28 - m + 1 ≤ (absent t 49).card := hp (C 49 (28 - m + 1)) (by simp)
    have := absent_card h noOct
    omega
  · refine holds_imp fun hp => ?_
    have h1 : j ≤ (absent t x).card := hp (C x j) (by simp)
    by_cases hu : ∃ u, lab t u = x
    · exact ⟨P x, by simp, hu⟩
    · refine ⟨C (x + 1) (j + 1), by simp, ?_⟩
      have e : absent t (x + 1) = insert x (absent t x) := by
        unfold absent
        rw [Finset.range_add_one, Finset.filter_insert, if_pos ⟨mem_L.mp hx, hu⟩]
      have : (absent t (x + 1)).card = (absent t x).card + 1 := by
        rw [e, Finset.card_insert_of_notMem (by simp [absent])]
      change j + 1 ≤ (absent t (x + 1)).card
      omega
  · refine holds_imp fun hp => ⟨_, List.mem_singleton_self _, ?_⟩
    have h1 : j ≤ (absent t x).card := hp (C x j) (by simp)
    exact h1.trans (absent_succ x)

end OneLetter
