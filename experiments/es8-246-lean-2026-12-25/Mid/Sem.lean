import Mid.Core
import B5Text.Normal
import Tree.Model

/-!
# Models on names, and the meaning of the variables (`B5Text.Sem` for every class)

`Mod κ R K n`: `n` names of words of the class `κ` in order, with label types and colours. New against `B5Text.Sem`: the types Σ1, the kinds HighA
and LB, and the field `len` (at most 5 edges in a cap, 6 in a cup), which for `κ.a = 1` does not follow from the label types.
-/

open TwoCase

namespace Mid

open B5Text (Nm Rows Var Lit sort3 Block oLit chain_extend chain_two exists_rank countP_take_succ mem_sort3)

theorem adm_lt {κ : Cls} {l : ℕ} {x y : Nm} (h : adm κ l x y = true) : l < 11 := by
  unfold adm at h
  split at h
  · omega
  · split at h
    · omega
    · have := (of_decide_eq_true h).1; omega

structure Mod (κ : Cls) (R : Rows) (K : List (Rows × ℕ)) (n : ℕ) where
  nm : Fin n → Nm
  lab : Fin n → Fin n → ℕ
  cap : Fin n → Fin n → Fin n → Bool
  mem : ∀ v, nm v ∈ names κ R
  inj : Function.Injective nm
  label : ∀ u v, u < v → adm κ (lab u v) (nm u) (nm v) = true
  col : ∀ u v z, u < v → v < z → ok (cap u v z) (lab u v) (nm v) (lab v z) = true
  four : ∀ a b c d, a < b → b < c → c < d → B5M.oneChange (cap a b c) (cap a b d) (cap a c d) (cap b c d) = true
  len : ∀ q g i, B5M.Chain cap q g i → i ≤ mx q
  octagon : ∀ i j g h, 2 ≤ i → 2 ≤ j → 8 ≤ i + j → B5M.Chain cap true g i → B5M.Chain cap false h j → g 0 = h 0 → g i = h j → False
  count : ∀ q ∈ K, (Finset.univ.filter fun v => (nm v).inRows q.1 = true).card ≤ q.2

/-! ### The tables of the context -/

section ctx
variable {κ : Cls} {R : Rows} {a b c : ℕ} {x y z : Nm}

theorem V_eq : (mkCtx κ R).V[a]? = (names κ R)[a]? := by simp [mkCtx]
theorem size_eq : (mkCtx κ R).V.size = (names κ R).length := by simp [mkCtx]

theorem L_eq (ha : (names κ R)[a]? = some x) (hb : (names κ R)[b]? = some y) : (mkCtx κ R).L a b = types κ x y := by
  simp [Ctx.L, mkCtx, ha, hb]

theorem K_eq (ha : (names κ R)[a]? = some x) (hb : (names κ R)[b]? = some y) (hc : (names κ R)[c]? = some z) :
    (mkCtx κ R).K a b c = cols κ x y z := by
  simp [Ctx.K, mkCtx, ha, hb, hc]

theorem mem_types {t : ℕ} : t ∈ types κ x y ↔ adm κ t x y = true := by
  simp only [types, List.mem_filter, List.mem_range]
  exact ⟨fun h => h.2, fun h => ⟨adm_lt h, h⟩⟩

theorem lt_of_get (h : (names κ R)[a]? = some x) : a < (names κ R).length := (List.getElem?_eq_some_iff.mp h).1

end ctx

/-! ### The meaning of the variables -/

section
variable {κ : Cls} {R : Rows} {K : List (Rows × ℕ)} {n : ℕ} (M : Mod κ R K n)

/-- the name number `a` is the name of the point `v` -/
def Mod.At (a : ℕ) (v : Fin n) : Prop := (names κ R)[a]? = some (M.nm v)

def OVal (x : ℕ × Bool) : Prop := (∃ v, M.At x.1 v) ↔ x.2 = true

def Edge (a b : ℕ) (P : Fin n → Fin n → Prop) : Prop := ∃ u v, M.At a u ∧ M.At b v ∧ u < v ∧ P u v

open Classical in
def Sem (Bs : Array Block) : Var → Prop
  | .o a => ∃ v, M.At a v
  | .e a b => Edge M a b fun _ _ => True
  | .z a b t => Edge M a b (fun u v => M.lab u v = t) ∨ (¬ Edge M a b fun _ _ => True) ∧ ((mkCtx κ R).L a b).head? = some t
  | .k a b c => ∃ u v w ia ib ic, u < v ∧ v < w ∧ M.At ia u ∧ M.At ib v ∧ M.At ic w ∧ sort3 ia ib ic = (a, b, c) ∧
      M.cap u v w = true
  | .g q x p y j => ∃ f, 1 ≤ j ∧ B5M.Chain M.cap q f j ∧ M.At x (f 0) ∧ M.At p (f (j - 1)) ∧ M.At y (f j)
  | .h q x y j => ∃ f, B5M.Chain M.cap q f j ∧ M.At x (f 0) ∧ M.At y (f j)
  | .w f a b => Edge M a b fun u v => M.lab u v = (mkCtx κ R).arr f b
  | .c b i j => j + 1 ≤ ((Bs[b]?.getD default).lits.take (i + 1)).countP fun x => decide (OVal M x)

def Val (Bs : Array Block) : Lit → Prop
  | .T => True
  | .F => False
  | .p v => Sem M Bs v
  | .n v => ¬ Sem M Bs v

variable {M} {Bs : Array Block} {a b c : ℕ} {u v w : Fin n}

theorem val_neg (l : Lit) : Val M Bs l.neg ↔ ¬ Val M Bs l := by
  cases l <;> simp [Lit.neg, Val]

theorem val_oLit (x : ℕ × Bool) : Val M Bs (oLit x) ↔ OVal M x := by
  obtain ⟨a, s⟩ := x; cases s <;> simp [oLit, Val, Sem, OVal]

theorem Mod.At.inj (h : M.At a u) (h' : M.At a v) : u = v :=
  M.inj (Option.some.inj (h.symm.trans h'))

theorem Mod.at_exists (M : Mod κ R K n) (v : Fin n) : ∃ a, M.At a v := List.mem_iff_getElem?.mp (M.mem v)

theorem edge_iff (ha : M.At a u) (hb : M.At b v) (P : Fin n → Fin n → Prop) : Edge M a b P ↔ u < v ∧ P u v := by
  constructor
  · rintro ⟨u', v', ha', hb', h⟩; rwa [ha.inj ha', hb.inj hb']
  · exact fun h => ⟨u, v, ha, hb, h⟩

theorem lab_mem (ha : M.At a u) (hb : M.At b v) (uv : u < v) : M.lab u v ∈ (mkCtx κ R).L a b := by
  rw [L_eq ha hb, mem_types]; exact M.label u v uv

theorem L_ne (ha : M.At a u) (hb : M.At b v) (uv : u < v) : ((mkCtx κ R).L a b).isEmpty = false := by
  cases h : (mkCtx κ R).L a b
  · have := lab_mem ha hb uv; rw [h] at this; exact absurd this List.not_mem_nil
  · rfl

theorem val_litZ (ha : M.At a u) (hb : M.At b v) (uv : u < v) (t : ℕ) :
    Val M Bs ((mkCtx κ R).litZ a b t) ↔ M.lab u v = t := by
  unfold Ctx.litZ
  split
  · next h => have := lab_mem ha hb uv; rw [h, List.mem_singleton] at this; simp [Val, this]
  · simp only [Val, Sem, edge_iff ha hb, uv, true_and, not_true_eq_false, false_and, or_false]

theorem val_litK (ha : M.At a u) (hb : M.At b v) (hc : M.At c w) (uv : u < v) (vw : v < w) :
    Val M Bs ((mkCtx κ R).litK a b c) ↔ M.cap u v w = true := by
  have col := M.col u v w uv vw
  have m1 : M.lab u v ∈ types κ (M.nm u) (M.nm v) := mem_types.mpr (M.label u v uv)
  have m2 : M.lab v w ∈ types κ (M.nm v) (M.nm w) := mem_types.mpr (M.label v w vw)
  unfold Ctx.litK
  simp only [K_eq ha hb hc, cols]
  split
  · next h =>
    simp only [Val, false_iff]
    intro e
    rw [e] at col
    exact absurd (List.any_eq_true.mpr ⟨_, m1, List.any_eq_true.mpr ⟨_, m2, col⟩⟩) (by rw [h]; decide)
  · split
    · next h =>
      simp only [Val, true_iff]
      by_contra e
      rw [Bool.not_eq_true] at e
      rw [e] at col
      exact absurd (List.any_eq_true.mpr ⟨_, m1, List.any_eq_true.mpr ⟨_, m2, col⟩⟩) (by rw [h]; decide)
    · simp only [Val, Sem]
      constructor
      · rintro ⟨u', v', w', ia, ib, ic, uv', vw', h1, h2, h3, hs, h⟩
        have key := mem_sort3 (a' := a) (b' := b) (c' := c) hs
        have one {i : ℕ} {t : Fin n} (ht : M.At i t) (hi : i = a ∨ i = b ∨ i = c) : t = u ∨ t = v ∨ t = w := by
          rcases hi with rfl | rfl | rfl
          exacts [Or.inl (ht.inj ha), Or.inr (Or.inl (ht.inj hb)), Or.inr (Or.inr (ht.inj hc))]
        have k1 := one h1 key.1
        have k2 := one h2 key.2.1
        have k3 := one h3 key.2.2
        obtain ⟨rfl, rfl, rfl⟩ : u' = u ∧ v' = v ∧ w' = w := by omega
        exact h
      · exact fun h => ⟨u, v, w, a, b, c, uv, vw, ha, hb, hc, rfl, h⟩

theorem val_litC (q : Bool) (ha : M.At a u) (hb : M.At b v) (hc : M.At c w) (uv : u < v) (vw : v < w) :
    Val M Bs ((mkCtx κ R).litC q a b c) ↔ M.cap u v w = q := by
  cases q
  · simp [Ctx.litC, val_neg, val_litK ha hb hc uv vw]
  · simp [Ctx.litC, val_litK ha hb hc uv vw]

/-! ### Chains -/

theorem closed_spec {C : Ctx} {r : Reach} (h : closed C r = true) (q : Bool) {x : ℕ} (hx : x < C.V.size) :
    (∀ y < C.V.size, ∀ t ∈ C.L x y, r q x 1 x y t = true) ∧
    ∀ j, 1 ≤ j → j < mx q → ∀ p P, (C.St q)[p]? = some P → ∀ y Y, P[y]? = some Y → ∀ t ∈ Y, r q x j p y t.1 = true →
      ∀ w ∈ t.2, (C.L x w.1).isEmpty = true ∨ r q x (j + 1) y w.1 w.2 = true := by
  unfold closed at h
  rw [List.all_eq_true] at h
  have h := h q (by cases q <;> simp)
  rw [List.all_eq_true] at h
  have h := h x (List.mem_range.mpr hx)
  rw [Bool.and_eq_true, List.all_eq_true, List.all_eq_true] at h
  refine ⟨fun y hy t ht => List.all_eq_true.mp (h.1 y (List.mem_range.mpr hy)) t ht, fun j h1 h6 p P hP y Y hY t ht hr w hw => ?_⟩
  have h := h.2 j (List.mem_range'_1.mpr ⟨h1, by omega⟩)
  rw [List.all_eq_true] at h
  have h := h (P, p) (List.mem_zipIdx_iff_getElem?.mpr (by simpa using hP))
  rw [List.all_eq_true] at h
  have h := h (Y, y) (List.mem_zipIdx_iff_getElem?.mpr (by simpa using hY))
  rw [List.all_eq_true] at h
  have h := h t ht
  rw [Bool.or_eq_true] at h
  rcases h with h | h
  · dsimp only at h; rw [hr] at h; exact absurd h (by decide)
  · rw [List.all_eq_true] at h
    exact Bool.or_eq_true _ _ ▸ h w hw

theorem closed_step {r : Reach} (h : closed (mkCtx κ R) r = true) {q : Bool} {x p y z t t' j : ℕ} (hx : x < (names κ R).length)
    (h1 : 1 ≤ j) (h6 : j < mx q) {np ny nz : Nm} (hp : (names κ R)[p]? = some np) (hy : (names κ R)[y]? = some ny)
    (hz : (names κ R)[z]? = some nz) (ht : t ∈ types κ np ny) (ht' : t' ∈ types κ ny nz) (hq : ok q t ny t' = true)
    (pz : (types κ np nz).isEmpty = false) (xz : ((mkCtx κ R).L x z).isEmpty = false) (hr : r q x j p y t = true) :
    r q x (j + 1) y z t' = true := by
  have hs := (closed_spec h q (x := x) (by rwa [size_eq])).2 j h1 h6 p
    ((names κ R).toArray.map fun y => (types κ np y).map fun t => (t, nexts κ (names κ R) q np y t))
    (by cases q <;> simp [mkCtx, hp]) y ((types κ np ny).map fun t => (t, nexts κ (names κ R) q np ny t)) (by simp [hy])
    (t, nexts κ (names κ R) q np ny t) (List.mem_map.mpr ⟨t, ht, rfl⟩) hr (z, t') (by
      refine List.mem_flatMap.mpr ⟨(nz, z), List.mem_zipIdx_iff_getElem?.mpr hz, ?_⟩
      simp only [pz, Bool.false_eq_true, if_false]
      exact List.mem_map.mpr ⟨t', List.mem_filter.mpr ⟨ht', hq⟩, rfl⟩)
  simpa [xz] using hs

/-- The table contains the last edge of every chain. -/
theorem reach_chain {r : Reach} (h : closed (mkCtx κ R) r = true) {q : Bool} {f : ℕ → Fin n} {x : ℕ} (hx : M.At x (f 0)) {j : ℕ}
    (h1 : 1 ≤ j) (h7 : j ≤ mx q) (hc : B5M.Chain M.cap q f j) {p y : ℕ} (hp : M.At p (f (j - 1))) (hy : M.At y (f j)) 
    (hN : (names κ R).Nodup) : r q x j p y (M.lab (f (j - 1)) (f j)) = true := by
  induction j, h1 using Nat.le_induction generalizing p y with
  | base =>
    obtain rfl : x = p := List.getElem?_inj (lt_of_get hx) hN (hx.trans hp.symm)
    exact (closed_spec h q (x := x) (by rw [size_eq]; exact lt_of_get hx)).1 y (by rw [size_eq]; exact lt_of_get hy) _
      (lab_mem hx hy (hc.1 0 (by omega)))
  | succ j h1 ih =>
    obtain ⟨p', hp'⟩ := M.at_exists (f (j - 1))
    have hc' : B5M.Chain M.cap q f j := ⟨fun k hk => hc.1 k (by omega), fun k hk => hc.2 k (by omega)⟩
    have hr := ih (by omega) hc' hp' hp
    have l1 : f (j - 1) < f j := hc'.lt (by omega)
    have l2 : f j < f (j + 1) := hc.1 j (by omega)
    have hq := hc.2 (j - 1) (by omega)
    rw [show j - 1 + 1 = j by omega, show j - 1 + 2 = j + 1 by omega] at hq
    have e := M.col _ _ _ l1 l2
    rw [hq] at e
    refine closed_step h (lt_of_get hx) h1 (by omega) hp' hp hy (mem_types.mpr (M.label _ _ l1)) (mem_types.mpr (M.label _ _ l2)) e
      ?_ (L_ne hx hy (hc.lt (by omega))) hr
    rw [← L_eq hp' hy]; exact L_ne hp' hy (l1.trans l2)

end

end Mid
