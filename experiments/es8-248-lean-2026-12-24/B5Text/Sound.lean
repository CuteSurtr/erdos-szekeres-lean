import B5Text.Sem

/-!
# Every clause that `raw` accepts is true in a model

The list of instances, the numbering and the reachability table are arbitrary; what is needed of them is checked by `raw` and `GenOut.var`.
-/

open TwoCase

namespace B5Text

section
variable {R : Rows} {K : List (Rows × ℕ)} {h5 n : ℕ}

/-- The normal form: a Low name of index ≥ 1 has a predecessor, a HighB name a successor of type 0 with the next index. -/
structure Mod.NF (M : Mod R K h5 n) : Prop where
  low : ∀ v, (M.nm v).kind = 0 → 1 ≤ (M.nm v).idx → ∃ u, u < v ∧ M.lab u v = 0 ∧ prevLow (M.nm u) (M.nm v) = true
  high : ∀ v, (M.nm v).kind = 2 → ∃ w, v < w ∧ M.lab v w = 0 ∧ nextHB (M.nm v) (M.nm w) = true

variable {M : Mod R K h5 n} {Bs : Array Block} {O : Opt} {r : Reach} {cl : Bool}

open Classical in
/-- the bounds of the counting blocks hold -/
def Bounds (M : Mod R K h5 n) (Bs : Array Block) : Prop :=
  ∀ (b : ℕ) (B : Block), Bs[b]? = some B → (B.lits.countP fun x => decide (OVal M x)) ≤ B.bound

theorem mem_L {a b : ℕ} {u v : Fin n} (ha : M.At a u) (hb : M.At b v) (uv : u < v) {f : ℕ → Bool} (hf : f (M.lab u v) = true) :
    ∃ l ∈ (((mkCtx R).L a b).filter f).map fun t => (mkCtx R).litZ a b t, Val M Bs l :=
  ⟨_, List.mem_map.mpr ⟨_, List.mem_filter.mpr ⟨lab_mem ha hb uv, hf⟩, rfl⟩, (val_litZ ha hb uv _).mpr rfl⟩

theorem countP_take_succ {α : Type*} (p : α → Bool) (l : List α) {i : ℕ} {x : α} (h : l[i]? = some x) :
    (l.take (i + 1)).countP p = (l.take i).countP p + if p x then 1 else 0 := by
  rw [List.take_add_one, h, List.countP_append]; simp [List.countP_cons]

theorem raw_sound (hN : (names R).Nodup) (hO : O.h5 = h5) (hnf : O.nf = true → M.NF) (hcl : cl = true → closed (mkCtx R) r = true)
    (hB : Bounds M Bs) (i : Inst) {c : List Lit} (h : raw (mkCtx R) Bs O r cl i = some c) : ∃ l ∈ c, Val M Bs l := by
  subst hO
  by_contra hn
  simp only [not_exists, not_and] at hn
  have neg {l : Lit} (hl : l.neg ∈ c) : Val M Bs l := by
    have := hn _ hl; rwa [val_neg, not_not] at this
  have nedge {a b} (hl : Lit.n (.e a b) ∈ c) : ∃ u v, M.At a u ∧ M.At b v ∧ u < v := by
    obtain ⟨u, v, hu, hv, uv, -⟩ := neg (l := .p (.e a b)) hl
    exact ⟨u, v, hu, hv, uv⟩
  have sem {x : Var} (hl : Lit.n x ∈ c) : Sem M Bs x := neg (l := .p x) hl
  have path {a b d} (h1 : Lit.n (.e a b) ∈ c) (h2 : Lit.n (.e b d) ∈ c) :
      ∃ u v w, M.At a u ∧ M.At b v ∧ M.At d w ∧ u < v ∧ v < w := by
    obtain ⟨u, v, hu, hv, uv⟩ := nedge h1
    obtain ⟨v', w, hv', hw, vw⟩ := nedge h2
    obtain rfl := hv.inj hv'
    exact ⟨u, v, w, hu, hv, hw, uv, vw⟩
  cases i with
  | noEdge a b =>
    simp only [raw] at h
    split at h
    · next e =>
      obtain rfl := Option.some.inj h
      obtain ⟨u, v, hu, hv, uv⟩ := nedge (List.mem_singleton_self _)
      rw [L_ne hu hv uv] at e; exact absurd e (by decide)
    · exact absurd h (by simp)
  | total a b =>
    simp only [raw] at h
    split at h
    · exact absurd h (by simp)
    · next ab =>
      obtain rfl := Option.some.inj h
      obtain ⟨u, hu⟩ := sem (x := .o a) (by simp)
      obtain ⟨v, hv⟩ := sem (x := .o b) (by simp)
      rcases lt_trichotomy u v with uv | rfl | uv
      · exact hn (.p (.e a b)) (by simp [show (mkCtx R).L a b ≠ [] by simpa using L_ne hu hv uv]) ⟨u, v, hu, hv, uv, trivial⟩
      · exact ab (List.getElem?_inj (lt_of_get hu) hN (hu.trans hv.symm))
      · exact hn (.p (.e b a)) (by simp [show (mkCtx R).L b a ≠ [] by simpa using L_ne hv hu uv]) ⟨v, u, hv, hu, uv, trivial⟩
  | asym a b =>
    obtain rfl := Option.some.inj h
    obtain ⟨u, v, hu, hv, uv⟩ := nedge (a := a) (b := b) (by simp)
    obtain ⟨v', u', hv', hu', vu⟩ := nedge (a := b) (b := a) (by simp)
    rw [hu'.inj hu, hv'.inj hv] at vu; exact absurd vu uv.asymm
  | occL a b =>
    obtain rfl := Option.some.inj h
    obtain ⟨u, v, hu, hv, uv⟩ := nedge (a := a) (b := b) (by simp)
    exact hn (.p (.o a)) (by simp) ⟨u, hu⟩
  | occR a b =>
    obtain rfl := Option.some.inj h
    obtain ⟨u, v, hu, hv, uv⟩ := nedge (a := a) (b := b) (by simp)
    exact hn (.p (.o b)) (by simp) ⟨v, hv⟩
  | lab a b =>
    simp only [raw] at h
    split at h
    · exact absurd h (by simp)
    · next e =>
      obtain rfl := Option.some.inj h
      by_cases E : Edge M a b fun _ _ => True
      · obtain ⟨u, v, hu, hv, uv, -⟩ := E
        exact hn _ (List.mem_map.mpr ⟨_, lab_mem hu hv uv, rfl⟩) ((val_litZ hu hv uv _).mpr rfl)
      · cases hl : (mkCtx R).L a b with
        | nil => exact e (by rw [hl]; rfl)
        | cons t l =>
          refine hn _ (List.mem_map.mpr ⟨t, by rw [hl]; exact List.mem_cons_self, rfl⟩) ?_
          unfold Ctx.litZ
          split
          · trivial
          · exact Or.inr ⟨E, by rw [hl]; rfl⟩
  | labX a b t t' =>
    simp only [raw] at h
    split at h
    · exact absurd h (by simp)
    · next e =>
      obtain rfl := Option.some.inj h
      have h1 := sem (x := .z a b t) (by simp)
      have h2 := sem (x := .z a b t') (by simp)
      rcases h1 with ⟨u, v, hu, hv, uv, h1⟩ | ⟨h1, h1'⟩ <;> rcases h2 with ⟨u', v', hu', hv', uv', h2⟩ | ⟨h2, h2'⟩
      · rw [hu'.inj hu, hv'.inj hv] at h2; exact e (h1.symm.trans h2)
      · exact h2 ⟨u, v, hu, hv, uv, trivial⟩
      · exact h1 ⟨u', v', hu', hv', uv', trivial⟩
      · exact e (Option.some.inj (h1'.symm.trans h2'))
  | trans a b d =>
    obtain rfl := Option.some.inj h
    obtain ⟨u, v, w, hu, hv, hw, uv, vw⟩ := path (a := a) (b := b) (d := d) (by simp) (by simp)
    have uw := uv.trans vw
    exact hn (.p (.e a d)) (by simp [show (mkCtx R).L a d ≠ [] by simpa using L_ne hu hw uw]) ⟨u, w, hu, hw, uw, trivial⟩
  | rule q a b d s =>
    obtain rfl := Option.some.inj h
    obtain ⟨u, v, w, hu, hv, hw, uv, vw⟩ := path (a := a) (b := b) (d := d) (by simp) (by simp)
    have h1 := (val_litZ hu hv uv s).mp (neg (by simp))
    have h2 := (val_litC q hu hv hw uv vw).mp (neg (by simp))
    have e := M.col u v w uv vw
    rw [h1, h2] at e
    obtain ⟨l, hl, hv⟩ := mem_L (Bs := Bs) (f := ok q s (((mkCtx R).V[b]?).getD default)) hv hw vw (by rw [V_eq, hv]; exact e)
    exact hn l (List.mem_append_right _ hl) hv
  | slope q a b d s =>
    simp only [raw] at h
    split at h
    · exact absurd h (by simp)
    · next e0 =>
      obtain rfl := Option.some.inj h
      obtain ⟨u, v, w, hu, hv, hw, uv, vw⟩ := path (a := a) (b := b) (d := d) (by simp) (by simp)
      have h1 := (val_litZ hu hw (uv.trans vw) s).mp (neg (by simp))
      have h2 := (val_litC q hu hv hw uv vw).mp (neg (by simp))
      have e := M.slope e0 u v w uv vw
      rw [h1, h2] at e
      by_cases h5 : O.h5 = 1
      · simp only [h5, if_true] at e hn
        obtain ⟨l, hl, hv⟩ := mem_L (Bs := Bs) (f := slopeOK 1 q s) hv hw vw e
        exact hn l (List.mem_append_right _ hl) hv
      · simp only [h5, if_false] at e hn
        obtain ⟨l, hl, hv⟩ := mem_L (Bs := Bs) (f := slopeOK O.h5 q s) hu hv uv e
        exact hn l (List.mem_append_right _ hl) hv
  | four a b d e i s =>
    obtain rfl := Option.some.inj h
    obtain ⟨u, v, w, hu, hv, hw, uv, vw⟩ := path (a := a) (b := b) (d := d) (by simp) (by simp)
    obtain ⟨w', z, hw', hz, wz⟩ := nedge (a := d) (b := e) (by simp)
    obtain rfl := hw.inj hw'
    have V1 := val_litK (Bs := Bs) hu hv hw uv vw
    have V2 := val_litK (Bs := Bs) hu hv hz uv (vw.trans wz)
    have V3 := val_litK (Bs := Bs) hu hw hz (uv.trans vw) wz
    have V4 := val_litK (Bs := Bs) hv hw hz vw wz
    have F := M.four u v w z uv vw wz
    have hn := fun l hl => hn l (List.mem_cons_of_mem _ (List.mem_cons_of_mem _ (List.mem_cons_of_mem _ hl)))
    revert F hn
    generalize M.cap u v w = x1 at V1
    generalize M.cap u v z = x2 at V2
    generalize M.cap u w z = x3 at V3
    generalize M.cap v w z = x4 at V4
    rcases i with _ | _ | _ | i <;> cases s <;>
      simp only [List.eraseIdx, List.getD_cons_zero, List.getD_cons_succ, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp,
        forall_eq, if_true, if_false, val_neg, V1, V2, V3, V4, reduceCtorEq] <;>
      cases x1 <;> cases x2 <;> cases x3 <;> cases x4 <;> decide
  | gon2 q a b d =>
    obtain rfl := Option.some.inj h
    obtain ⟨u, v, w, hu, hv, hw, uv, vw⟩ := path (a := a) (b := b) (d := d) (by simp) (by simp)
    have h2 := (val_litC q hu hv hw uv vw).mp (neg (by simp))
    exact hn (.p (.g q a b d 2)) (by simp) ⟨_, by omega, chain_two uv vw h2, hu, hv, hw⟩
  | ext q a b d e j =>
    obtain rfl := Option.some.inj h
    obtain ⟨f, j1, hc, h0, hp, hy⟩ := sem (x := .g q a b d j) (by simp)
    obtain ⟨v, w, hv, hw, vw⟩ := nedge (a := d) (b := e) (by simp)
    obtain rfl := hy.inj hv
    have h2 := (val_litC q hp hy hw (hc.lt (by omega)) vw).mp (neg (by simp))
    exact hn (.p (.g q a d e (j + 1))) (by simp)
      ⟨_, by omega, chain_extend hc j1 vw h2, by simpa using h0, by simpa using hy, by simpa using hw⟩
  | extEnd q a b d e j =>
    simp only [raw] at h
    split at h
    · next hh =>
      obtain rfl := Option.some.inj h
      rw [Bool.and_eq_true, Bool.and_eq_true] at hh
      obtain ⟨⟨h1, h6⟩, h3⟩ := hh
      obtain ⟨f, j1, hc, h0, hp, hy⟩ := sem (x := .g q a b d j) (by simp)
      obtain ⟨v, w, hv, hw, vw⟩ := nedge (a := d) (b := e) (by simp)
      obtain rfl := hy.inj hv
      have h2 := (val_litC q hp hy hw (hc.lt (by omega)) vw).mp (neg (by simp))
      have := Nat.le_of_ble_eq_true h6
      have R1 := reach_chain (hcl h1) (f := fun i => if i ≤ j then f i else w) (x := a) (p := d) (y := e) (by simpa using h0)
        (j := j + 1) (by omega) (by omega) (chain_extend hc j1 vw h2) (by simpa using hy) (by simpa using hw) hN
      simp only [Nat.add_sub_cancel, le_refl, if_true, show ¬ j + 1 ≤ j by omega, if_false] at R1
      have := List.all_eq_true.mp h3 _ (lab_mem hy hw vw)
      rw [R1] at this; exact absurd this (by decide)
    · exact absurd h (by simp)
  | typ q x a b j t =>
    simp only [raw] at h
    split at h
    · next hh =>
      obtain rfl := Option.some.inj h
      rw [Bool.and_eq_true, Bool.and_eq_true] at hh
      obtain ⟨⟨h1, h7⟩, h3⟩ := hh
      obtain ⟨f, j1, hc, h0, hp, hy⟩ := sem (x := .g q x a b j) (by simp)
      have lt := hc.lt (show j - 1 < j by omega)
      have R1 := reach_chain (hcl h1) h0 j1 (Nat.le_of_ble_eq_true h7) hc hp hy hN
      have z := sem (x := .z a b t) (by simp)
      rcases z with z | z
      · rw [((edge_iff hp hy _).mp z).2] at R1
        rw [R1] at h3; exact absurd h3 (by decide)
      · exact z.1 ⟨_, _, hp, hy, lt, trivial⟩
    · exact absurd h (by simp)
  | gh q x a b j =>
    obtain rfl := Option.some.inj h
    obtain ⟨f, -, hc, h0, -, h1⟩ := sem (x := .g q x a b j) (by simp)
    exact hn (.p (.h q x b j)) (by simp) ⟨f, hc, h0, h1⟩
  | oct x y i j =>
    simp only [raw] at h
    split at h
    · next e =>
      obtain rfl := Option.some.inj h
      obtain ⟨f, hc, h0, h1⟩ := sem (x := .h true x y i) (by simp)
      obtain ⟨g, gc, g0, g1⟩ := sem (x := .h false x y j) (by simp)
      exact M.octagon i j f g e.1 e.2.1 e.2.2 hc gc (h0.inj g0) (h1.inj g1)
    · exact absurd h (by simp)
  | arrE f a b =>
    obtain rfl := Option.some.inj h
    obtain ⟨u, v, hu, hv, uv, -⟩ := sem (x := .w f a b) (by simp)
    exact hn (.p (.e a b)) (by simp) ⟨u, v, hu, hv, uv, trivial⟩
  | arrZ f a b =>
    obtain rfl := Option.some.inj h
    obtain ⟨u, v, hu, hv, uv, h0⟩ := sem (x := .w f a b) (by simp)
    exact hn _ (List.mem_cons_of_mem _ (List.mem_singleton_self _)) ((val_litZ hu hv uv 0).mpr h0)
  | predLow y =>
    simp only [raw, V_eq] at h
    split at h
    · next v hv =>
      split at h
      · next hh =>
        obtain rfl := Option.some.inj h
        rw [Bool.and_eq_true, Bool.and_eq_true] at hh
        obtain ⟨v', hv'⟩ := sem (x := .o y) (by simp)
        obtain rfl := Option.some.inj (hv.symm.trans hv')
        obtain ⟨u, uv, h0, hp⟩ := (hnf hh.1.1).low v' (by simpa using hh.1.2) (Nat.le_of_ble_eq_true hh.2)
        obtain ⟨x, hx⟩ := M.at_exists u
        refine hn (.p (.w false x y)) (List.mem_cons_of_mem _ (List.mem_map.mpr ⟨x, List.mem_filter.mpr ⟨?_, ?_⟩, rfl⟩))
          ⟨u, v', hx, hv', uv, h0⟩
        · rw [List.mem_range, size_eq]; exact lt_of_get hx
        · rw [show (names R)[x]? = some (M.nm u) from hx]; exact hp
      · exact absurd h (by simp)
    · exact absurd h (by simp)
  | predHB y =>
    simp only [raw, V_eq] at h
    split at h
    · next v hv =>
      split at h
      · next hh =>
        obtain rfl := Option.some.inj h
        rw [Bool.and_eq_true] at hh
        obtain ⟨v', hv'⟩ := sem (x := .o y) (by simp)
        obtain rfl := Option.some.inj (hv.symm.trans hv')
        obtain ⟨u, uv, h0, hp⟩ := (hnf hh.1).high v' (by simpa using hh.2)
        obtain ⟨x, hx⟩ := M.at_exists u
        refine hn (.p (.w true y x)) (List.mem_cons_of_mem _ (List.mem_map.mpr ⟨x, List.mem_filter.mpr ⟨?_, ?_⟩, rfl⟩))
          ⟨v', u, hv', hx, uv, h0⟩
        · rw [List.mem_range, size_eq]; exact lt_of_get hx
        · rw [show (names R)[x]? = some (M.nm u) from hx]; exact hp
      · exact absurd h (by simp)
    · exact absurd h (by simp)
  | cnt0 b i =>
    simp only [raw, Option.map_eq_some_iff] at h
    obtain ⟨x, hx, rfl⟩ := h
    have h1 := (val_oLit x).mp (neg (by simp))
    refine hn (.p (.c b i 0)) (by simp) ?_
    simp only [Val, Sem]
    rw [countP_take_succ _ _ hx]; simp [h1]
  | cntM b i j =>
    obtain rfl := Option.some.inj h
    have h1 := sem (x := .c b i j) (by simp)
    exact hn (.p (.c b (i + 1) j)) (by simp)
      (le_trans h1 (List.Sublist.countP_le (List.take_sublist_take_left (by omega))))
  | cntS b i j =>
    simp only [raw, Option.map_eq_some_iff] at h
    obtain ⟨x, hx, rfl⟩ := h
    have h1 := (val_oLit x).mp (neg (by simp))
    have h2 := sem (x := .c b i j) (by simp)
    refine hn (.p (.c b (i + 1) (j + 1))) (by simp) ?_
    simp only [Val, Sem] at h2 ⊢
    rw [countP_take_succ _ _ hx]; simpa [h1] using h2
  | cntE b i =>
    simp only [raw, Option.map_eq_some_iff] at h
    obtain ⟨B, hx, rfl⟩ := h
    have h2 := sem (x := .c b i B.bound) (by simp)
    simp only [Sem, hx, Option.getD_some] at h2
    have := h2.trans ((List.Sublist.countP_le (List.take_sublist _ _)).trans (hB b B hx))
    omega

end

end B5Text
