import OneLetter.Model

/-! The clauses about walks hold. -/

namespace OneLetter

open Std.Sat Enc

section

variable {V : Type*} {R : V → V → Prop} {T : V → V → V → Prop} {f : ℕ → V} {l : ℕ}

theorem Ch.take (c : Ch R T f l) {m : ℕ} (h : m ≤ l) : Ch R T f m :=
  ⟨fun i hi => c.1 i (by omega), fun i hi => c.2 i (by omega)⟩

theorem Ch.drop (c : Ch R T f l) (s : ℕ) : Ch R T (fun i => f (i + s)) (l - s) :=
  ⟨fun i hi => by have := c.1 (i + s) (by omega); rwa [Nat.add_right_comm] at this,
   fun i hi => by
    have := c.2 (i + s) (by omega)
    rwa [Nat.add_right_comm i s 1, Nat.add_right_comm i s 2] at this⟩

end

variable {V : Type*} [LinearOrder V] [Fintype V] {chi : V → V → V → Bool} {k : ℕ} {t : V → V → Bool} {a b : V → ℕ}

theorem holds_walkPart (h : Lin (· < ·) chi k t a b) (noOct : ¬ Sys.HasOct chi) : ∀ c ∈ walkPart, Holds t a b c := by
  have dv := lab_div h noOct
  have md := lab_mod h noOct
  have inj {x y : V} (e : lab t x = lab t y) : x = y := lab_inj h noOct e
  intro c hc
  simp only [walkPart, List.mem_append, List.mem_flatMap, List.mem_map, List.mem_filter, List.mem_range,
    decide_eq_true_eq] at hc
  rcases hc with (((((((((⟨x, -, l, hl, rfl⟩ | ⟨x, -, l, hl, rfl⟩) | ⟨q, -, l, -, rfl⟩) | ⟨q, -, l, -, rfl⟩) |
    ⟨q, ⟨-, hq⟩, rfl⟩) | ⟨q, ⟨-, hq⟩, rfl⟩) | ⟨q, -, e, ⟨-, he⟩, rfl⟩) | ⟨q, -, e, ⟨-, he⟩, rfl⟩) |
    ⟨q, -, z, ⟨-, hz⟩, rfl⟩) | ⟨q, -, g, -, rfl⟩) | ⟨q, -, i, hi, rfl⟩
  · -- P x → F x (l + 1)
    refine holds_imp fun hp => ⟨_, List.mem_singleton_self _, ?_⟩
    obtain ⟨u, rfl⟩ := hp (P x) (by simp)
    rw [dv] at hl
    obtain ⟨f, w, hf⟩ := al_walk (t := t) _ u rfl
    refine ⟨fun i => f (i + (al t u - l)), by omega, ?_, ?_⟩
    · have := w.walk.drop (al t u - l)
      rwa [show al t u + 1 - (al t u - l) = l + 1 by omega] at this
    · simp only [Nat.add_sub_cancel]; rw [show l + (al t u - l) = al t u by omega, hf]
  · refine holds_imp fun hp => ⟨_, List.mem_singleton_self _, ?_⟩
    obtain ⟨u, rfl⟩ := hp (P x) (by simp)
    rw [md] at hl
    obtain ⟨f, w, hf⟩ := be_walk (t := t) _ u rfl
    exact ⟨f, by omega, w.walk.take (by omega), by rw [hf]⟩
  · -- append an arrow of type 2
    refine holds_imp fun hp => ⟨_, List.mem_singleton_self _, ?_⟩
    obtain ⟨u, v, hu, hv, uv, ty⟩ := hp (Y q.1 q.2) (by simp)
    obtain ⟨f, l1, w, hf⟩ := hp (F q.1 (l + 1)) (by simp)
    refine ⟨app f (l + 1) fun _ => v, by omega, w.snoc l1 (inj (hf.trans hu.symm)) uv ty, ?_⟩
    simpa [app] using hv
  · refine holds_imp fun hp => ⟨_, List.mem_singleton_self _, ?_⟩
    obtain ⟨u, v, hu, hv, uv, ty⟩ := hp (X q.1 q.2) (by simp)
    obtain ⟨f, l1, w, hf⟩ := hp (H q.2 (l + 1)) (by simp)
    refine ⟨app (fun _ => u) 1 f, by omega, ?_, by simpa [app] using hu⟩
    have := w.cons (inj (hf.trans hv.symm)) uv ty
    rwa [show 1 + (l + 1) = l + 2 by omega] at this
  · refine holds_imp fun hp => ⟨_, List.mem_singleton_self _, ?_⟩
    obtain ⟨u, hu⟩ := hp (P q) (by simp)
    exact ⟨fun _ => u, by rw [hq]; exact Ch.one u, hu, hu⟩
  · refine holds_imp fun hp => ⟨_, List.mem_singleton_self _, ?_⟩
    obtain ⟨u, hu⟩ := hp (P q) (by simp)
    exact ⟨fun _ => u, by rw [hq]; exact Ch.one u, hu, hu⟩
  · refine holds_imp fun hp => ⟨_, List.mem_singleton_self _, ?_⟩
    obtain ⟨f, w, h0, h1⟩ := hp (A q e.1) (by simp)
    obtain ⟨u, v, hu, hv, uv, ty⟩ := hp (X e.1 e.2) (by simp)
    refine ⟨app f (e.1 / 7 + 1) fun _ => v, ?_, by rw [app_zero (by omega)]; exact h0, ?_⟩
    · rw [he]
      refine w.glue (Ch.one v) (by omega) ?_ (fun _ => trivial) (fun _ => trivial)
      rw [Nat.add_sub_cancel, inj (h1.trans hu.symm)]; exact ⟨uv, ty⟩
    · rw [he]; simpa [app] using hv
  · refine holds_imp fun hp => ⟨_, List.mem_singleton_self _, ?_⟩
    obtain ⟨f, w, h0, h1⟩ := hp (B e.2 q) (by simp)
    obtain ⟨u, v, hu, hv, uv, ty⟩ := hp (Y e.1 e.2) (by simp)
    refine ⟨app (fun _ => u) 1 f, ?_, by simpa [app] using hu, ?_⟩
    · rw [he, Nat.add_comm (e.2 % 7 + 1) 1]
      refine (Ch.one u).glue w le_rfl ?_ (fun _ => trivial) (fun _ => trivial)
      rw [inj (h0.trans hv.symm)]; exact ⟨uv, ty⟩
    · rw [he]; simpa [app] using h1
  · -- the join of two walks
    refine holds_imp fun hp => ⟨_, List.mem_singleton_self _, ?_⟩
    obtain ⟨f, w, h0, h1⟩ := hp (A q.1 z) (by simp)
    obtain ⟨g, w', g0, g1⟩ := hp (B z q.2) (by simp)
    have eq := inj (h1.trans g0.symm)
    refine ⟨app f (z / 7) g, ?_, ?_, ?_⟩
    · have := w.join w' eq
      rwa [show z / 7 + (z % 7 + 1) = 7 by omega] at this
    · rcases Nat.eq_zero_or_pos (z / 7) with e | e
      · rw [e] at eq ⊢; simpa [app, ← eq] using h0
      · rw [app_zero e]; exact h0
    · unfold app; rw [if_neg (by omega), show 6 - z / 7 = z % 7 by omega]; exact g1
  · refine holds_imp fun hp => ⟨_, List.mem_singleton_self _, ?_⟩
    obtain ⟨f, w, h0, h1⟩ := hp (W q.1 q.2) (by simp)
    obtain ⟨u, v, hu, hv, uv, ty⟩ := hp (Y q.1 g) (by simp)
    obtain ⟨u', v', hu', hv', uv', ty'⟩ := hp (X g q.2) (by simp)
    obtain rfl := inj (hu.trans h0.symm)
    obtain rfl := inj (hv'.trans h1.symm)
    obtain rfl := inj (hu'.trans hv.symm)
    exact ⟨f, u', w, h0, h1, uv, uv', ty, ty'⟩
  · refine holds_imp fun hp => ?_
    obtain ⟨f, g, w, h0, h1, pg, gr, t1, t2⟩ := hp (G q.1 q.2) (by simp)
    obtain ⟨u, l1, wu, hu⟩ := hp (F q.1 (i + 1)) (by simp)
    obtain ⟨v, l2, wv, hv⟩ := hp (H q.2 (6 - i)) (by simp)
    have := h.ends noOct w pg gr t1 t2 l1 wu wv (inj (hu.trans h0.symm)) (inj (hv.trans h1.symm))
    omega

end OneLetter
