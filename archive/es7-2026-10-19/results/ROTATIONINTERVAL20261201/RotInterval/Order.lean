import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Max
import Mathlib.Data.Int.Order.Basic
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Algebra.Order.Group.Abs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Tauto

/-!
# Two linear orders from a choice function with at most two values

A finite convex geometry is determined by the function `ex` that assigns to every subset its set of
extreme elements.  This file proves, from scratch and without any geometry, the implication used in
the written proof (Adaricheva and Gjonbalaj, Lemma 40): if every subset has at most two extreme
elements and the Square Property holds, then two linear orders describe `ex`: the extreme elements of
a set are its maximum in the first order and its maximum in the second order.

Plan of the proof.  Induction on the ground set `E`.  Take an extreme element `a` of `E` and two
orders `l, r` for `E \ {a}`.  Put `a` on top of `l`.  For the second order one needs an upper segment
`U` of `r` such that the second extreme element of every set containing `a` is its `r`-largest element
in `U` (if there is one), and such that `a` is the only extreme element of `E \ U`.  Such a segment is
built one element at a time (`matched_step`); if the next element is the maximum of the wrong order,
the Square Property shows that the two orders may be exchanged below `U`.
-/

namespace ErdosSzekeres.RotationInterval

variable {α : Type*} [DecidableEq α]

/-- The properties of `ex` on the subsets of `E` that are used: `ex S` is the set of extreme elements
of `S`.  `heritage` and `outcast` are the two standard properties of extreme elements, `card_le` says
that there are at most two of them, `square` is the Square Property. -/
structure IsTwoChoice (E : Finset α) (ex : Finset α → Finset α) : Prop where
  subset : ∀ S, S ⊆ E → ex S ⊆ S
  nonempty : ∀ S, S ⊆ E → S.Nonempty → (ex S).Nonempty
  heritage : ∀ S T, S ⊆ E → T ⊆ S → ∀ x ∈ ex S, x ∈ T → x ∈ ex T
  outcast : ∀ S T, S ⊆ E → T ⊆ S → ex S ⊆ T → ex T = ex S
  card_le : ∀ S, S ⊆ E → (ex S).card ≤ 2
  square : ∀ S a b c d, S ⊆ E → a ≠ b → a ≠ c → b ≠ c → ex S = {a, b} →
    ex (S.erase a) = {c, b} → ex ((S.erase a).erase b) = {c, d} →
    ex (S.erase b) = {a, d} ∨ ex (S.erase b) = {a}

/-- The two orders (given by rankings) `l`, `r` describe `ex` on the subsets of `E`. -/
def Rep (E : Finset α) (ex : Finset α → Finset α) (l r : α → ℤ) : Prop :=
  Set.InjOn l E ∧ Set.InjOn r E ∧
    ∀ S, S ⊆ E → ∀ x ∈ S, (x ∈ ex S ↔ (∀ y ∈ S, l y ≤ l x) ∨ (∀ y ∈ S, r y ≤ r x))

theorem IsTwoChoice.mono {E F : Finset α} {ex : Finset α → Finset α} (h : IsTwoChoice E ex)
    (hF : F ⊆ E) : IsTwoChoice F ex where
  subset S hS := h.subset S (hS.trans hF)
  nonempty S hS := h.nonempty S (hS.trans hF)
  heritage S T hS := h.heritage S T (hS.trans hF)
  outcast S T hS := h.outcast S T (hS.trans hF)
  card_le S hS := h.card_le S (hS.trans hF)
  square S a b c d hS := h.square S a b c d (hS.trans hF)

/-- If `p` is the `l`-maximum and `q` the `r`-maximum of `S`, then `ex S = {p, q}`. -/
theorem Rep.ex_eq {E : Finset α} {ex : Finset α → Finset α} {l r : α → ℤ} (h : Rep E ex l r)
    {S : Finset α} (hS : S ⊆ E) (hsub : ex S ⊆ S) {p q : α} (hp : p ∈ S) (hq : q ∈ S)
    (hpm : ∀ y ∈ S, l y ≤ l p) (hqm : ∀ y ∈ S, r y ≤ r q) : ex S = {p, q} := by
  ext x
  simp only [Finset.mem_insert, Finset.mem_singleton]
  constructor
  · intro hx
    have hxS := hsub hx
    rcases (h.2.2 S hS x hxS).1 hx with hm | hm
    · exact Or.inl (h.1 (hS hxS) (hS hp) (le_antisymm (hpm x hxS) (hm p hp)))
    · exact Or.inr (h.2.1 (hS hxS) (hS hq) (le_antisymm (hqm x hxS) (hm q hq)))
  · rintro (rfl | rfl)
    · exact (h.2.2 S hS x hp).2 (Or.inl hpm)
    · exact (h.2.2 S hS x hq).2 (Or.inr hqm)

/-- A common bound for finitely many rankings. -/
theorem exists_bound (E : Finset α) (l r : α → ℤ) :
    ∃ M : ℤ, 0 ≤ M ∧ ∀ x ∈ E, -M ≤ l x ∧ l x ≤ M ∧ -M ≤ r x ∧ r x ≤ M := by
  induction E using Finset.induction_on with
  | empty => exact ⟨0, le_refl _, by simp⟩
  | insert a s _ ih =>
    obtain ⟨M, hM0, hM⟩ := ih
    refine ⟨max M (max |l a| |r a|), le_trans hM0 (le_max_left _ _), ?_⟩
    intro x hx
    have h1 : M ≤ max M (max |l a| |r a|) := le_max_left _ _
    have h2 : |l a| ≤ max M (max |l a| |r a|) := le_trans (le_max_left _ _) (le_max_right _ _)
    have h3 : |r a| ≤ max M (max |l a| |r a|) := le_trans (le_max_right _ _) (le_max_right _ _)
    rcases Finset.mem_insert.1 hx with rfl | hx
    · have a1 := le_abs_self (l x)
      have a2 := neg_abs_le (l x)
      have a3 := le_abs_self (r x)
      have a4 := neg_abs_le (r x)
      refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith
    · obtain ⟨b1, b2, b3, b4⟩ := hM x hx
      refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

/-- If `W` is a common lower segment of both orders on `F`, the two orders may be exchanged on `W`. -/
theorem Rep.swap {F W : Finset α} {ex : Finset α → Finset α} {l r : α → ℤ} (h : Rep F ex l r)
    (hl : ∀ u ∈ F, u ∉ W → ∀ w ∈ F, w ∈ W → l w < l u)
    (hr : ∀ u ∈ F, u ∉ W → ∀ w ∈ F, w ∈ W → r w < r u) :
    ∃ l' r' : α → ℤ, Rep F ex l' r' ∧ (∀ u, u ∉ W → r' u = r u) ∧
      (∀ u ∈ F, u ∉ W → ∀ w ∈ F, w ∈ W → r' w < r' u) ∧
      (∀ x ∈ W, ∀ y ∈ W, l x ≤ l y → r' x ≤ r' y) := by
  obtain ⟨M, hM0, hM⟩ := exists_bound F l r
  set l' : α → ℤ := fun x => if x ∈ W then r x - (2 * M + 1) else l x with hl'
  set r' : α → ℤ := fun x => if x ∈ W then l x - (2 * M + 1) else r x with hr'
  have l'in : ∀ x, x ∈ W → l' x = r x - (2 * M + 1) := fun x hx => by simp [hl', hx]
  have l'out : ∀ x, x ∉ W → l' x = l x := fun x hx => by simp [hl', hx]
  have r'in : ∀ x, x ∈ W → r' x = l x - (2 * M + 1) := fun x hx => by simp [hr', hx]
  have r'out : ∀ x, x ∉ W → r' x = r x := fun x hx => by simp [hr', hx]
  have l'lt : ∀ u ∈ F, u ∉ W → ∀ w ∈ F, w ∈ W → l' w < l' u := by
    intro u hu huW w hw hwW
    rw [l'in w hwW, l'out u huW]
    have h1 := hM u hu
    have h2 := hM w hw
    linarith [h1.1, h2.2.2.2]
  have r'lt : ∀ u ∈ F, u ∉ W → ∀ w ∈ F, w ∈ W → r' w < r' u := by
    intro u hu huW w hw hwW
    rw [r'in w hwW, r'out u huW]
    have h1 := hM u hu
    have h2 := hM w hw
    linarith [h1.2.2.1, h2.2.1]
  refine ⟨l', r', ⟨?_, ?_, ?_⟩, r'out, r'lt, ?_⟩
  · intro x hx y hy hxy
    by_cases hxW : x ∈ W <;> by_cases hyW : y ∈ W
    · rw [l'in x hxW, l'in y hyW] at hxy
      exact h.2.1 hx hy (by linarith)
    · exact absurd hxy (ne_of_lt (l'lt y hy hyW x hx hxW))
    · exact absurd hxy.symm (ne_of_lt (l'lt x hx hxW y hy hyW))
    · rw [l'out x hxW, l'out y hyW] at hxy
      exact h.1 hx hy hxy
  · intro x hx y hy hxy
    by_cases hxW : x ∈ W <;> by_cases hyW : y ∈ W
    · rw [r'in x hxW, r'in y hyW] at hxy
      exact h.1 hx hy (by linarith)
    · exact absurd hxy (ne_of_lt (r'lt y hy hyW x hx hxW))
    · exact absurd hxy.symm (ne_of_lt (r'lt x hx hxW y hy hyW))
    · rw [r'out x hxW, r'out y hyW] at hxy
      exact h.2.1 hx hy hxy
  · intro S hS x hx
    rw [h.2.2 S hS x hx]
    by_cases hSU : ∃ u ∈ S, u ∉ W
    · obtain ⟨u, huS, huW⟩ := hSU
      have keyl : (∀ y ∈ S, l y ≤ l x) ↔ (∀ y ∈ S, l' y ≤ l' x) := by
        constructor
        · intro hm y hy
          have hxW : x ∉ W := fun hxW =>
            absurd (hm u huS) (not_le.2 (hl u (hS huS) huW x (hS hx) hxW))
          by_cases hyW : y ∈ W
          · exact (l'lt x (hS hx) hxW y (hS hy) hyW).le
          · rw [l'out y hyW, l'out x hxW]
            exact hm y hy
        · intro hm y hy
          have hxW : x ∉ W := fun hxW =>
            absurd (hm u huS) (not_le.2 (l'lt u (hS huS) huW x (hS hx) hxW))
          by_cases hyW : y ∈ W
          · exact (hl x (hS hx) hxW y (hS hy) hyW).le
          · have := hm y hy
            rwa [l'out y hyW, l'out x hxW] at this
      have keyr : (∀ y ∈ S, r y ≤ r x) ↔ (∀ y ∈ S, r' y ≤ r' x) := by
        constructor
        · intro hm y hy
          have hxW : x ∉ W := fun hxW =>
            absurd (hm u huS) (not_le.2 (hr u (hS huS) huW x (hS hx) hxW))
          by_cases hyW : y ∈ W
          · exact (r'lt x (hS hx) hxW y (hS hy) hyW).le
          · rw [r'out y hyW, r'out x hxW]
            exact hm y hy
        · intro hm y hy
          have hxW : x ∉ W := fun hxW =>
            absurd (hm u huS) (not_le.2 (r'lt u (hS huS) huW x (hS hx) hxW))
          by_cases hyW : y ∈ W
          · exact (hr x (hS hx) hxW y (hS hy) hyW).le
          · have := hm y hy
            rwa [r'out y hyW, r'out x hxW] at this
      rw [keyl, keyr]
    · have hSW : ∀ y ∈ S, y ∈ W := by
        intro y hy
        by_contra hyW
        exact hSU ⟨y, hy, hyW⟩
      have keyl : (∀ y ∈ S, l y ≤ l x) ↔ (∀ y ∈ S, r' y ≤ r' x) := by
        refine forall₂_congr fun y hy => ?_
        rw [r'in y (hSW y hy), r'in x (hSW x hx)]
        constructor <;> intro h' <;> linarith
      have keyr : (∀ y ∈ S, r y ≤ r x) ↔ (∀ y ∈ S, l' y ≤ l' x) := by
        refine forall₂_congr fun y hy => ?_
        rw [l'in y (hSW y hy), l'in x (hSW x hx)]
        constructor <;> intro h' <;> linarith
      rw [keyl, keyr, or_comm]
  · intro x hx y hy hxy
    rw [r'in x hx, r'in y hy]
    linarith

/-- `U` is an upper segment of `r` on `E \ {a}`, and the second extreme element of a set that contains
`a` and meets `U` is the `r`-largest element of `U` in it. -/
structure Matched (E : Finset α) (ex : Finset α → Finset α) (a : α) (r : α → ℤ) (U : Finset α) :
    Prop where
  subset : U ⊆ E.erase a
  top : ∀ u ∈ U, ∀ w ∈ E.erase a, w ∉ U → r w < r u
  peel : ∀ S, S ⊆ E → a ∈ S → ∀ u ∈ S, u ∈ U → (∀ y ∈ S, y ∈ U → r y ≤ r u) → ex S = {a, u}

theorem Matched.insert {E U : Finset α} {ex : Finset α → Finset α} {a e : α} {l r : α → ℤ}
    (h : IsTwoChoice E ex) (hrep : Rep (E.erase a) ex l r) (hm : Matched E ex a r U)
    (he : e ∈ E.erase a) (hex : ex (E \ U) = {a, e})
    (hr : ∀ y ∈ E.erase a, y ∉ U → r y ≤ r e) : Matched E ex a r (insert e U) where
  subset := Finset.insert_subset he hm.subset
  top := by
    intro u hu w hw hwU
    simp only [Finset.mem_insert, not_or] at hwU
    rcases Finset.mem_insert.1 hu with rfl | hu
    · exact lt_of_le_of_ne (hr w hw hwU.2) fun heq => hwU.1 (hrep.2.1 hw he heq)
    · exact hm.top u hu w hw hwU.2
  peel := by
    intro S hS haS u huS hu hmax
    by_cases huU : u ∈ U
    · exact hm.peel S hS haS u huS huU fun y hy hyU => hmax y hy (Finset.mem_insert_of_mem hyU)
    · have hue : u = e := (Finset.mem_insert.1 hu).resolve_right huU
      subst hue
      have hSU : S ⊆ E \ U := by
        intro y hy
        refine Finset.mem_sdiff.2 ⟨hS hy, fun hyU => ?_⟩
        exact absurd (hmax y hy (Finset.mem_insert_of_mem hyU)) (not_le.2 (hm.top y hyU u he huU))
      rw [h.outcast (E \ U) S Finset.sdiff_subset hSU ?_, hex]
      rw [hex]
      intro y hy
      rcases Finset.mem_insert.1 hy with rfl | hy
      · exact haS
      · rw [Finset.mem_singleton.1 hy]
        exact huS

/-- One more element can be added to a matched segment as long as `a` is not the only extreme element
of what remains. -/
theorem matched_step {E U : Finset α} {ex : Finset α → Finset α} {a : α} {l r : α → ℤ}
    (h : IsTwoChoice E ex) (ha : a ∈ ex E) (hrep : Rep (E.erase a) ex l r)
    (hm : Matched E ex a r U) (hU : ex (E \ U) ≠ {a}) :
    ∃ (l' r' : α → ℤ) (e : α), e ∈ E.erase a ∧ e ∉ U ∧ Rep (E.erase a) ex l' r' ∧
      Matched E ex a r' (insert e U) := by
  have haE : a ∈ E := h.subset E subset_rfl ha
  have haU : a ∉ U := fun hh => absurd (hm.subset hh) (by simp)
  have hEU : E \ U ⊆ E := Finset.sdiff_subset
  have haEU : a ∈ E \ U := Finset.mem_sdiff.2 ⟨haE, haU⟩
  have haex : a ∈ ex (E \ U) := h.heritage E _ subset_rfl hEU a ha haEU
  -- the second extreme element `e` of `E \ U`
  obtain ⟨e, heex, hea⟩ : ∃ e ∈ ex (E \ U), e ≠ a := by
    by_contra hcon
    push_neg at hcon
    apply hU
    ext x
    rw [Finset.mem_singleton]
    exact ⟨fun hx => hcon x hx, fun hx => hx ▸ haex⟩
  have hexEU : ex (E \ U) = {a, e} := by
    symm
    apply Finset.eq_of_subset_of_card_le
    · intro x hx
      rcases Finset.mem_insert.1 hx with rfl | hx
      · exact haex
      · rw [Finset.mem_singleton.1 hx]
        exact heex
    · rw [Finset.card_pair (Ne.symm hea)]
      exact h.card_le _ hEU
  have heEU : e ∈ E \ U := h.subset _ hEU heex
  have heE : e ∈ E := (Finset.mem_sdiff.1 heEU).1
  have heU : e ∉ U := (Finset.mem_sdiff.1 heEU).2
  have heEa : e ∈ E.erase a := Finset.mem_erase.2 ⟨hea, heE⟩
  -- the rest `W`
  set W : Finset α := E.erase a \ U with hW
  have hWsub : W ⊆ E.erase a := Finset.sdiff_subset
  have hWE : W ⊆ E := hWsub.trans (Finset.erase_subset _ _)
  have hWEU : W ⊆ E \ U := by
    intro x hx
    have := Finset.mem_sdiff.1 hx
    exact Finset.mem_sdiff.2 ⟨Finset.mem_of_mem_erase this.1, this.2⟩
  have hmemW : ∀ x, x ∈ W ↔ x ∈ E.erase a ∧ x ∉ U := fun x => Finset.mem_sdiff
  have heW : e ∈ W := (hmemW e).2 ⟨heEa, heU⟩
  have hexW : e ∈ ex W := h.heritage _ _ hEU hWEU e heex heW
  by_cases hr : ∀ y ∈ W, r y ≤ r e
  · exact ⟨l, r, e, heEa, heU, hrep,
      hm.insert h hrep heEa hexEU fun y hy hyU => hr y ((hmemW y).2 ⟨hy, hyU⟩)⟩
  · have hle : ∀ y ∈ W, l y ≤ l e := ((hrep.2.2 W hWsub e heW).1 hexW).resolve_right hr
    obtain ⟨d, hdW, hd⟩ := Finset.exists_max_image W r ⟨e, heW⟩
    have hde : d ≠ e := fun hde => hr (hde ▸ hd)
    have hexWeq : ex W = {e, d} := hrep.ex_eq hWsub (h.subset W hWE) heW hdW hle hd
    by_cases hbot : ∀ u ∈ U, ∀ w ∈ W, l w < l u
    · -- exchange the two orders on `W`
      obtain ⟨l', r', hrep', hr'out, hr'lt, hr'mono⟩ := hrep.swap (W := W)
        (fun u hu huW w _ hwW => hbot u (by
          by_contra hcon
          exact huW ((hmemW u).2 ⟨hu, hcon⟩)) w hwW)
        (fun u hu huW w hw hwW => hm.top u (by
          by_contra hcon
          exact huW ((hmemW u).2 ⟨hu, hcon⟩)) w hw ((hmemW w).1 hwW).2)
      have hUW : ∀ u ∈ U, u ∉ W := fun u hu huW => ((hmemW u).1 huW).2 hu
      have hm' : Matched E ex a r' U :=
        { subset := hm.subset
          top := fun u hu w hw hwU =>
            hr'lt u (hm.subset hu) (hUW u hu) w hw ((hmemW w).2 ⟨hw, hwU⟩)
          peel := by
            intro S hS haS u huS huU hmax
            refine hm.peel S hS haS u huS huU fun y hy hyU => ?_
            have := hmax y hy hyU
            rwa [hr'out y (hUW y hyU), hr'out u (hUW u huU)] at this }
      exact ⟨l', r', e, heEa, heU, hrep', hm'.insert h hrep' heEa hexEU fun y hy hyU =>
        hr'mono y ((hmemW y).2 ⟨hy, hyU⟩) e heW (hle y ((hmemW y).2 ⟨hy, hyU⟩))⟩
    · -- the Square Property is violated
      exfalso
      push_neg at hbot
      obtain ⟨u, huU, w, hwW, huw⟩ := hbot
      have huEa : u ∈ E.erase a := hm.subset huU
      have huE : u ∈ E := Finset.mem_of_mem_erase huEa
      have hua : u ≠ a := Finset.ne_of_mem_erase huEa
      have huW : u ∉ W := fun hh => ((hmemW u).1 hh).2 huU
      have haW : a ∉ W := fun hh => absurd (hWsub hh) (by simp)
      have hue : u ≠ e := fun hh => heU (hh ▸ huU)
      have haI : a ∉ insert u W := by
        rw [Finset.mem_insert, not_or]
        exact ⟨Ne.symm hua, haW⟩
      set S : Finset α := insert a (insert u W) with hSdef
      have hSE : S ⊆ E := by
        refine Finset.insert_subset haE (Finset.insert_subset huE hWE)
      have hIE : insert u W ⊆ E.erase a := Finset.insert_subset huEa hWsub
      have e1 : ex S = {a, u} := by
        refine hm.peel S hSE (Finset.mem_insert_self _ _) u
          (Finset.mem_insert_of_mem (Finset.mem_insert_self _ _)) huU ?_
        intro y hy hyU
        rcases Finset.mem_insert.1 hy with rfl | hy
        · exact absurd hyU haU
        rcases Finset.mem_insert.1 hy with rfl | hy
        · exact le_refl _
        · exact absurd hyU ((hmemW y).1 hy).2
      have e2 : ex (S.erase a) = {e, u} := by
        rw [hSdef, Finset.erase_insert haI]
        refine hrep.ex_eq hIE (h.subset _ (hIE.trans (Finset.erase_subset _ _)))
          (Finset.mem_insert_of_mem heW) (Finset.mem_insert_self _ _) ?_ ?_
        · intro y hy
          rcases Finset.mem_insert.1 hy with rfl | hy
          · exact huw.trans (hle w hwW)
          · exact hle y hy
        · intro y hy
          rcases Finset.mem_insert.1 hy with rfl | hy
          · exact le_refl _
          · exact (hm.top u huU y (hWsub hy) ((hmemW y).1 hy).2).le
      have e3 : ex ((S.erase a).erase u) = {e, d} := by
        rw [hSdef, Finset.erase_insert haI, Finset.erase_insert huW, hexWeq]
      have e4 : ex (S.erase u) = {a, e} := by
        have hSu : S.erase u = E \ U := by
          ext x
          simp only [hSdef, Finset.mem_erase, Finset.mem_insert, Finset.mem_sdiff, hmemW]
          constructor
          · rintro ⟨hxu, rfl | hxu' | hx⟩
            · exact ⟨haE, haU⟩
            · exact absurd hxu' hxu
            · exact ⟨hx.1.2, hx.2⟩
          · rintro ⟨hxE, hxU⟩
            refine ⟨fun hh => hxU (hh ▸ huU), ?_⟩
            by_cases hxa : x = a
            · exact Or.inl hxa
            · exact Or.inr (Or.inr ⟨⟨hxa, hxE⟩, hxU⟩)
        rw [hSu, hexEU]
      have hemem : e ∈ ex (S.erase u) := by rw [e4]; simp
      rcases h.square S a u e d hSE (Ne.symm hua) (Ne.symm hea) hue e1 e2 e3 with hsq | hsq
      · rw [hsq] at hemem
        rcases Finset.mem_insert.1 hemem with hh | hh
        · exact hea hh
        · exact hde (Finset.mem_singleton.1 hh).symm
      · rw [hsq] at hemem
        exact hea (Finset.mem_singleton.1 hemem)

/-- Iterating `matched_step`. -/
theorem exists_matched {E : Finset α} {ex : Finset α → Finset α} {a : α}
    (h : IsTwoChoice E ex) (ha : a ∈ ex E) :
    ∀ (n : ℕ) (l r : α → ℤ) (U : Finset α), (E.erase a \ U).card = n → Rep (E.erase a) ex l r →
      Matched E ex a r U → ∃ (l' r' : α → ℤ) (U' : Finset α), Rep (E.erase a) ex l' r' ∧
        Matched E ex a r' U' ∧ ex (E \ U') = {a} := by
  intro n
  induction n with
  | zero =>
    intro l r U hn hrep hm
    by_cases hU : ex (E \ U) = {a}
    · exact ⟨l, r, U, hrep, hm, hU⟩
    · obtain ⟨_, _, e, heE, heU, _⟩ := matched_step h ha hrep hm hU
      have : e ∈ E.erase a \ U := Finset.mem_sdiff.2 ⟨heE, heU⟩
      rw [Finset.card_eq_zero.1 hn] at this
      simp at this
  | succ n ih =>
    intro l r U hn hrep hm
    by_cases hU : ex (E \ U) = {a}
    · exact ⟨l, r, U, hrep, hm, hU⟩
    · obtain ⟨l', r', e, heE, heU, hrep', hm'⟩ := matched_step h ha hrep hm hU
      refine ih l' r' (insert e U) ?_ hrep' hm'
      have hs : E.erase a \ insert e U = (E.erase a \ U).erase e := by
        ext x
        simp only [Finset.mem_sdiff, Finset.mem_insert, Finset.mem_erase, not_or]
        tauto
      rw [hs, Finset.card_erase_of_mem (Finset.mem_sdiff.2 ⟨heE, heU⟩), hn]
      rfl

/-- Two orders for `E \ {a}` and a matched segment give two orders for `E`. -/
theorem extend_rep {E U : Finset α} {ex : Finset α → Finset α} {a : α} {l r : α → ℤ}
    (h : IsTwoChoice E ex) (ha : a ∈ ex E) (hrep : Rep (E.erase a) ex l r)
    (hm : Matched E ex a r U) (hU : ex (E \ U) = {a}) : ∃ l' r' : α → ℤ, Rep E ex l' r' := by
  have haE : a ∈ E := h.subset E subset_rfl ha
  have haU : a ∉ U := fun hh => absurd (hm.subset hh) (by simp)
  obtain ⟨M, hM0, hM⟩ := exists_bound (E.erase a) l r
  set l' : α → ℤ := fun x => if x = a then M + 1 else l x with hl'
  set r' : α → ℤ := fun x => if x = a then 0 else if x ∈ U then r x + (M + 1) else r x - (M + 1)
    with hr'
  have l'a : l' a = M + 1 := by simp [hl']
  have l'ne : ∀ x, x ≠ a → l' x = l x := fun x hx => by simp [hl', hx]
  have r'a : r' a = 0 := by simp [hr']
  have r'U : ∀ x, x ∈ U → r' x = r x + (M + 1) := fun x hx => by
    have hxa : x ≠ a := fun hh => haU (hh ▸ hx)
    simp [hr', hxa, hx]
  have r'W : ∀ x, x ≠ a → x ∉ U → r' x = r x - (M + 1) := fun x hxa hx => by simp [hr', hxa, hx]
  have memEa : ∀ x, x ∈ E → x ≠ a → x ∈ E.erase a := fun x hx hxa => Finset.mem_erase.2 ⟨hxa, hx⟩
  have l'lt : ∀ x ∈ E, x ≠ a → l' x < l' a := by
    intro x hx hxa
    rw [l'a, l'ne x hxa]
    linarith [(hM x (memEa x hx hxa)).2.1]
  have r'Upos : ∀ x ∈ U, r' a < r' x := by
    intro x hx
    rw [r'a, r'U x hx]
    linarith [(hM x (hm.subset hx)).2.2.1]
  have r'Wneg : ∀ x ∈ E, x ≠ a → x ∉ U → r' x < r' a := by
    intro x hx hxa hxU
    rw [r'a, r'W x hxa hxU]
    linarith [(hM x (memEa x hx hxa)).2.2.2]
  -- `r'` and `r` order `E \ {a}` in the same way
  have r'le : ∀ x ∈ E, x ≠ a → ∀ y ∈ E, y ≠ a → (r' y ≤ r' x ↔ r y ≤ r x) := by
    intro x hx hxa y hy hya
    by_cases hxU : x ∈ U <;> by_cases hyU : y ∈ U
    · rw [r'U x hxU, r'U y hyU]
      constructor <;> intro hh <;> linarith
    · have h1 := hm.top x hxU y (memEa y hy hya) hyU
      have h2 := (r'Wneg y hy hya hyU).trans (r'Upos x hxU)
      exact ⟨fun _ => h1.le, fun _ => h2.le⟩
    · have h1 := hm.top y hyU x (memEa x hx hxa) hxU
      have h2 := (r'Wneg x hx hxa hxU).trans (r'Upos y hyU)
      exact ⟨fun hh => absurd hh (not_le.2 h2), fun hh => absurd hh (not_le.2 h1)⟩
    · rw [r'W x hxa hxU, r'W y hya hyU]
      constructor <;> intro hh <;> linarith
  refine ⟨l', r', ?_, ?_, ?_⟩
  · intro x hx y hy hxy
    by_cases hxa : x = a <;> by_cases hya : y = a
    · rw [hxa, hya]
    · rw [hxa] at hxy
      exact absurd hxy.symm (ne_of_lt (l'lt y hy hya))
    · rw [hya] at hxy
      exact absurd hxy (ne_of_lt (l'lt x hx hxa))
    · rw [l'ne x hxa, l'ne y hya] at hxy
      exact hrep.1 (memEa x hx hxa) (memEa y hy hya) hxy
  · intro x hx y hy hxy
    have ne_a : ∀ z ∈ E, z ≠ a → r' z ≠ r' a := by
      intro z hz hza
      by_cases hzU : z ∈ U
      · exact ne_of_gt (r'Upos z hzU)
      · exact ne_of_lt (r'Wneg z hz hza hzU)
    by_cases hxa : x = a <;> by_cases hya : y = a
    · rw [hxa, hya]
    · rw [hxa] at hxy
      exact absurd hxy.symm (ne_a y hy hya)
    · rw [hya] at hxy
      exact absurd hxy (ne_a x hx hxa)
    · refine hrep.2.1 (memEa x hx hxa) (memEa y hy hya) (le_antisymm ?_ ?_)
      · exact (r'le y hy hya x hx hxa).1 hxy.le
      · exact (r'le x hx hxa y hy hya).1 hxy.ge
  · intro S hS x hx
    by_cases haS : a ∈ S
    · by_cases hxa : x = a
      · subst hxa
        refine ⟨fun _ => Or.inl fun y hy => ?_, fun _ => h.heritage E S subset_rfl hS x ha hx⟩
        by_cases hyx : y = x
        · rw [hyx]
        · exact (l'lt y (hS hy) hyx).le
      · have hnotl : ¬ ∀ y ∈ S, l' y ≤ l' x := fun hh =>
          absurd (hh a haS) (not_le.2 (l'lt x (hS hx) hxa))
        by_cases hSU : ∃ u ∈ S, u ∈ U
        · obtain ⟨u₀, hu₀S, hu₀U⟩ := hSU
          obtain ⟨u, hu, humax⟩ := Finset.exists_max_image (S ∩ U) r
            ⟨u₀, Finset.mem_inter.2 ⟨hu₀S, hu₀U⟩⟩
          obtain ⟨huS, huU⟩ := Finset.mem_inter.1 hu
          have hua : u ≠ a := fun hh => haU (hh ▸ huU)
          have hexS : ex S = {a, u} := hm.peel S hS haS u huS huU fun y hy hyU =>
            humax y (Finset.mem_inter.2 ⟨hy, hyU⟩)
          have hutop : ∀ y ∈ S, r' y ≤ r' u := by
            intro y hy
            by_cases hya : y = a
            · rw [hya]
              exact (r'Upos u huU).le
            · refine (r'le u (hS huS) hua y (hS hy) hya).2 ?_
              by_cases hyU : y ∈ U
              · exact humax y (Finset.mem_inter.2 ⟨hy, hyU⟩)
              · exact (hm.top u huU y (memEa y (hS hy) hya) hyU).le
          rw [hexS]
          simp only [Finset.mem_insert, Finset.mem_singleton, hxa, false_or]
          constructor
          · rintro rfl
            exact Or.inr hutop
          · rintro (hh | hh)
            · exact absurd hh hnotl
            · refine hrep.2.1 (memEa x (hS hx) hxa) (memEa u (hS huS) hua) (le_antisymm ?_ ?_)
              · exact (r'le u (hS huS) hua x (hS hx) hxa).1 (hutop x hx)
              · exact (r'le x (hS hx) hxa u (hS huS) hua).1 (hh u huS)
        · have hSU' : S ⊆ E \ U := by
            intro y hy
            exact Finset.mem_sdiff.2 ⟨hS hy, fun hyU => hSU ⟨y, hy, hyU⟩⟩
          have hexS : ex S = {a} := by
            rw [h.outcast (E \ U) S Finset.sdiff_subset hSU' ?_, hU]
            rw [hU]
            exact Finset.singleton_subset_iff.2 haS
          have hxU : x ∉ U := fun hxU => hSU ⟨x, hx, hxU⟩
          rw [hexS, Finset.mem_singleton]
          constructor
          · exact fun hh => absurd hh hxa
          · rintro (hh | hh)
            · exact absurd hh hnotl
            · exact absurd (hh a haS) (not_le.2 (r'Wneg x (hS hx) hxa hxU))
    · have hSa : S ⊆ E.erase a := by
        intro y hy
        exact memEa y (hS hy) fun hh => haS (hh ▸ hy)
      have hne : ∀ y ∈ S, y ≠ a := fun y hy => Finset.ne_of_mem_erase (hSa hy)
      rw [hrep.2.2 S hSa x hx]
      have keyl : (∀ y ∈ S, l y ≤ l x) ↔ (∀ y ∈ S, l' y ≤ l' x) := by
        refine forall₂_congr fun y hy => ?_
        rw [l'ne y (hne y hy), l'ne x (hne x hx)]
      have keyr : (∀ y ∈ S, r y ≤ r x) ↔ (∀ y ∈ S, r' y ≤ r' x) := by
        refine forall₂_congr fun y hy => ?_
        rw [r'le x (hS hx) (hne x hx) y (hS hy) (hne y hy)]
      rw [keyl, keyr]

/-- **Representation theorem.** If every subset has at most two extreme elements and the Square
Property holds, two linear orders describe the extreme elements of all subsets. -/
theorem IsTwoChoice.exists_rep {ex : Finset α → Finset α} (E : Finset α) (h : IsTwoChoice E ex) :
    ∃ l r : α → ℤ, Rep E ex l r := by
  induction E using Finset.strongInduction with
  | H E ih =>
    rcases E.eq_empty_or_nonempty with rfl | hne
    · refine ⟨fun _ => 0, fun _ => 0, by simp, by simp, ?_⟩
      intro S hS x hx
      exact absurd (hS hx) (by simp)
    · obtain ⟨a, ha⟩ := h.nonempty E subset_rfl hne
      have haE : a ∈ E := h.subset E subset_rfl ha
      have hss : E.erase a ⊂ E := Finset.erase_ssubset haE
      obtain ⟨l₀, r₀, h₀⟩ := ih (E.erase a) hss (h.mono hss.subset)
      have hm₀ : Matched E ex a r₀ ∅ :=
        { subset := Finset.empty_subset _
          top := by intro u hu; simp at hu
          peel := by intro S _ _ u _ hu; simp at hu }
      obtain ⟨l, r, U, hrep, hm, hU⟩ := exists_matched h ha _ l₀ r₀ ∅ rfl h₀ hm₀
      exact extend_rep h ha hrep hm hU

omit [DecidableEq α] in
/-- Injective rankings can be normalized to bijections onto `{1, …, |E|}`. -/
theorem exists_rank (E : Finset α) (f : α → ℤ) (hf : Set.InjOn f E) :
    ∃ g : α → ℕ, Set.BijOn g E (Finset.Icc 1 E.card : Finset ℕ) ∧
      ∀ x ∈ E, ∀ y ∈ E, (g x ≤ g y ↔ f x ≤ f y) := by
  set g : α → ℕ := fun x => (E.filter fun y => f y ≤ f x).card with hg
  have hmono : ∀ x ∈ E, ∀ y ∈ E, f x < f y → g x < g y := by
    intro x _ y hy hxy
    apply Finset.card_lt_card
    rw [Finset.ssubset_iff_of_subset]
    · refine ⟨y, Finset.mem_filter.2 ⟨hy, le_refl _⟩, ?_⟩
      rw [Finset.mem_filter]
      exact fun hh => absurd hh.2 (not_le.2 hxy)
    · intro z hz
      rw [Finset.mem_filter] at hz ⊢
      exact ⟨hz.1, hz.2.trans hxy.le⟩
  have hle : ∀ x ∈ E, ∀ y ∈ E, (g x ≤ g y ↔ f x ≤ f y) := by
    intro x hx y hy
    constructor
    · intro hh
      by_contra hcon
      exact absurd hh (not_le.2 (hmono y hy x hx (not_le.1 hcon)))
    · intro hh
      rcases eq_or_lt_of_le hh with heq | hlt
      · rw [hf hx hy heq]
      · exact (hmono x hx y hy hlt).le
  have hinj : Set.InjOn g E := by
    intro x hx y hy hxy
    exact hf hx hy (le_antisymm ((hle x hx y hy).1 hxy.le) ((hle y hy x hx).1 hxy.ge))
  have hmaps : ∀ x ∈ E, g x ∈ Finset.Icc 1 E.card := by
    intro x hx
    rw [Finset.mem_Icc]
    refine ⟨?_, Finset.card_le_card (Finset.filter_subset _ _)⟩
    exact Finset.card_pos.2 ⟨x, Finset.mem_filter.2 ⟨hx, le_refl _⟩⟩
  refine ⟨g, ⟨fun x hx => hmaps x hx, hinj, ?_⟩, hle⟩
  have himg : E.image g = Finset.Icc 1 E.card := by
    apply Finset.eq_of_subset_of_card_le
    · intro n hn
      obtain ⟨x, hx, rfl⟩ := Finset.mem_image.1 hn
      exact hmaps x hx
    · rw [Finset.card_image_of_injOn hinj]
      simp
  intro n hn
  have : n ∈ E.image g := by rw [himg]; exact hn
  obtain ⟨x, hx, rfl⟩ := Finset.mem_image.1 this
  exact ⟨x, hx, rfl⟩

end ErdosSzekeres.RotationInterval
