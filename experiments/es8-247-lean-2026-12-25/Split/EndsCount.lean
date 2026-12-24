import Split.Sound

/-!
# The count with the last two points

The last point starts no edge and the last but one starts one edge, with the label (1,1): their words are `[6,6,6,6,6]` and `[6,6,6,6,5]`.
So both words occur (if there are two points), also among the incoming words. A certificate may therefore ask for more at these words:
`dl b₁ b₂ w` is what a type must have in addition, and the bound becomes smaller by `2 (b₁ + b₂) / D2`.
-/

open ErdosSzekeres ErdosSzekeres.Omission ES301Rows ES8H3 TwoCase.Typed

noncomputable section

namespace TwoCase.Split

variable {n : ℕ} {ε : Type}

/-! ### The words of the last two points -/

theorem outLabel_last {c : Configuration n} {v w : ℕ} (vw : v < w) (wn : w < n) (h : v + 2 = n) : outLabel c v w = (5, 6) := by
  have a := ResidualRanks.path_bounds (ResidualRanks.rank_attained n c.cup false v w vw wn)
  have b := ResidualRanks.path_bounds (ResidualRanks.rank_attained n c.cup true v w vw wn)
  simp only [outLabel, Prod.mk.injEq]
  omega

theorem rootWord_last (c : Configuration n) (v : Fin n) (h : v.val + 1 = n) : rootWord c v = [6, 6, 6, 6, 6] := by
  have e (i : ℕ) : outCol c v i = 6 :=
    le_antisymm (outCol_le_six c v i) ((outCol_iff c v i 6 (by omega) le_rfl).mp fun w vw wn => by omega)
  simp only [rootWord, e]

theorem rootWord_second (c : Configuration n) (v : Fin n) (h : v.val + 2 = n) : rootWord c v = [6, 6, 6, 6, 5] := by
  have e (i : ℕ) (hi : i < 4) : outCol c v i = 6 :=
    le_antisymm (outCol_le_six c v i) ((outCol_iff c v i 6 (by omega) le_rfl).mp fun w vw wn => by
      rw [outLabel_last vw wn h]; dsimp only; omega)
  have a : 5 ≤ outCol c v 4 := (outCol_iff c v 4 5 (by omega) (by omega)).mp fun w vw wn => by
    rw [outLabel_last vw wn h]; dsimp only; omega
  have b : ¬ 6 ≤ outCol c v 4 := fun g => (outCol_iff c v 4 6 (by omega) le_rfl).mpr g (v.val + 1) (by omega) (by omega) (by
    rw [outLabel_last (by omega) (by omega) h]; exact ⟨le_rfl, le_rfl⟩)
  have := outCol_le_six c v 4
  simp only [rootWord, e 0 (by omega), e 1 (by omega), e 2 (by omega), e 3 (by omega), show outCol c v 4 = 5 by omega]

/-- What the certificate asks for in addition at the two words. -/
def dl (b₁ b₂ : ℕ) (w : List ℕ) : ℕ := bif w == [6, 6, 6, 6, 6] then b₁ else bif w == [6, 6, 6, 6, 5] then b₂ else 0

theorem sum_dl (c : Configuration n) (hn : 2 ≤ n) (b₁ b₂ : ℕ) : b₁ + b₂ ≤ ∑ v, dl b₁ b₂ (rootWord c v) := by
  classical
  let u : Fin n := ⟨n - 1, by omega⟩
  let v : Fin n := ⟨n - 2, by omega⟩
  have hne : u ≠ v := fun h => by have := congrArg Fin.val h; simp only [u, v] at this; omega
  have hu : dl b₁ b₂ (rootWord c u) = b₁ := by rw [rootWord_last c u (by simp only [u]; omega)]; rfl
  have hv : dl b₁ b₂ (rootWord c v) = b₂ := by rw [rootWord_second c v (by simp only [v]; omega)]; rfl
  calc b₁ + b₂ = ∑ x ∈ {u, v}, dl b₁ b₂ (rootWord c x) := by rw [Finset.sum_pair hne, hu, hv]
    _ ≤ _ := Finset.sum_le_sum_of_subset (Finset.subset_univ _)

/-! ### The count -/

/-- `bound_of_cover` with the additional demand `dl b₁ b₂` at the outgoing and at the incoming word. -/
theorem bound_of_cover_ends {G : Sys ε} (hG : G.Real) {A : Side} {X : Rows G} (hX : X.Ok) {z q : ℕ} (hL : z = 0 ∨ LockSum q) {C D2 S N : ℕ}
    (hC : ∑ p ∈ Finset.range X.R, X.y p * X.cap p ≤ C) {sl : List ℕ → ℕ} (hS : ((words 5 6).map sl).sum ≤ S) {b₁ b₂ : ℕ}
    (pt : ∀ t : PType, IsWord 5 6 t.i → IsWord 5 6 t.o → compat t.i t.o = true → kindOK t.k t.i t.o = true →
      kindOK t.ks t.o t.i = true → ∃ g g', X.Cover t g ∧ X.Cover t.mir g' ∧
        D2 + 2 * A.M + dl b₁ b₂ t.o + dl b₁ b₂ t.i ≤ (g + (A.ext t.k t.o + z * t.k.lk)) + (g' + (A.ext t.ks t.i + z * t.ks.lk)) + sl t.o)
    (num : 2 * (C + 54 * A.yI + 94 * A.yY) + z * q + S < (N + 1) * D2 + 2 * (b₁ + b₂)) (hN : 1 ≤ N)
    (h66 : N66Bound 54) (h67 : N67Bound 94) : AsymmetricBound N := by
  classical
  intro n c nc oct
  rcases Nat.lt_or_ge n 2 with hn | hn
  · omega
  have nc' : ¬ (horizReflect c).HasCap 7 := fun h => nc ((horizReflect_hasCap_iff c).mp h)
  have oct' := horizReflect_no_gon c oct
  obtain ⟨kd, T⟩ := Wide.sets_exists c nc oct h66 h67
  obtain ⟨kd', T'⟩ := Wide.sets_exists (horizReflect c) nc' oct' h66 h67
  have t := T.ty
  have t' := T'.ty
  have hcc : horizReflect (horizReflect c) = c := horizReflect_horizReflect c
  have l3 : z * ∑ v, (kd v).lk + z * ∑ v, (kd' v).lk ≤ z * q := by
    rw [sum_lk T.L, sum_lk T'.L, ← Nat.mul_add]
    rcases hL with rfl | hL
    · simp
    · exact Nat.mul_le_mul_left _ (hL n c nc oct nc' oct')
  rw [← Equiv.sum_comp Fin.revPerm fun v => (kd' v).lk] at l3
  simp only [Fin.revPerm_apply] at l3
  have r1 := (X.sum_tot hG hX nc oct T T').trans hC
  have r2 := (X.sum_tot hG hX nc' oct' T' (T.cast hcc (by rwa [hcc]) (by rwa [hcc]))).trans hC
  rw [← Equiv.sum_comp Fin.revPerm] at r2
  simp only [Fin.revPerm_apply, ptype_mir] at r2
  have e1 := sum_ext A t
  have e2 := sum_ext A t'
  rw [← Equiv.sum_comp Fin.revPerm] at e2
  simp only [Fin.revPerm_apply, rootWord_mirror] at e2
  have s3 : ∑ v, sl (rootWord c v) ≤ S := (sum_words (root_system c nc oct) sl).trans hS
  have d1 := sum_dl c hn b₁ b₂
  have d2 := sum_dl (horizReflect c) hn b₁ b₂
  rw [← Equiv.sum_comp Fin.revPerm] at d2
  simp only [Fin.revPerm_apply, rootWord_mirror] at d2
  have point (v : Fin n) : D2 + 2 * A.M + dl b₁ b₂ (rootWord c v) + dl b₁ b₂ (inWord c v) ≤
      (X.tot (ptype c kd kd' v) + (A.ext (kd v) (rootWord c v) + z * (kd v).lk)) +
      (X.tot (ptype c kd kd' v).mir + (A.ext (kd' v.rev) (inWord c v) + z * (kd' v.rev).lk)) + sl (rootWord c v) := by
    obtain ⟨g, g', hg, hg', h⟩ := pt (ptype c kd kd' v) (isWord_rootWord _ _) (isWord_rootWord _ _) (compat_ok c nc oct v)
      (t.ok v) (by have := t'.ok v.rev; rwa [inWord_mirror, rootWord_mirror] at this)
    have a := hg.le
    have b := hg'.le
    simp only [ptype] at a b h ⊢
    omega
  have total := Finset.sum_le_sum fun v (_ : v ∈ Finset.univ) => point v
  simp only [Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    smul_eq_mul] at total
  have fin : n * D2 < (N + 1) * D2 := by
    have e : n * (2 * A.M) = n * A.M + n * A.M := by ring
    omega
  have := Nat.lt_of_mul_lt_mul_right fin
  omega

variable {E : Stat}

/-- The weights of the rows on types, shifted by `b` so that they stay natural numbers. -/
def tyE (A : Side) (z b b₁ b₂ : ℕ) (k : Kind) (w : List ℕ) : ℕ := tyw A z k w + (b - dl b₁ b₂ w)

/-- **The checker with the last two points.** The walk is that of `bound_of_walk`, with the weights `tyE` and the demand `D2 + 2 A.M + 2 b`. -/
theorem bound_of_walk_ends (hE : E.Ok) (hG : ∀ F ∈ E.Fs, F.Holds) {A : Side} {z q : ℕ} (hL : z = 0 ∨ LockSum q) {RT : BT RowD} {FT : BT FamD}
    {ST : BT SideD} {R NF k C D2 S T N : ℕ} {cp : Tree.Fam → Option ℕ} (hv : ∀ r m, cp r = some m → Valid 5 6 (Tree.mem r) m)
    (hR : ∀ p < R, chkR E.N FT NF (RT.get p) = true) (hF : ∀ f < NF, chkF cp (FT.get f) = true)
    (hk : R ≤ 2 ^ k) (hC : dsum (cost RT FT R) k 0 = C) (hT : ((words 5 6).map (dig T)).sum = S)
    (hw : ((List.range 714).map fun j => ((ST.get j).w, (ST.get j).k)) = SL) {b b₁ b₂ : ℕ} (hb₁ : b₁ ≤ b) (hb₂ : b₂ ≤ b)
    (hS : ∀ j < 714, chkS E (tyE A z b b₁ b₂) (dig T) (ST.get j) = true) (hD : ∀ r < 714, Done E RT ST R (D2 + 2 * A.M + 2 * b) r)
    (num : 2 * (C + 54 * A.yI + 94 * A.yY) + z * q + S < (N + 1) * D2 + 2 * (b₁ + b₂)) (hN : 1 ≤ N)
    (h66 : N66Bound 54) (h67 : N67Bound 94) : AsymmetricBound N := by
  have hdl (w : List ℕ) : dl b₁ b₂ w ≤ b := by
    unfold dl
    cases w == [6, 6, 6, 6, 6]
    · cases w == [6, 6, 6, 6, 5]
      · exact Nat.zero_le _
      · exact hb₂
    · exact hb₁
  have hR' (p) (hp : p < R) : chkL E.N (RT.get p) = true := by
    have := hR p hp; simp only [chkR, Bool.and_eq_true] at this; exact this.1
  have hget {j : ℕ} {x : List ℕ × Kind} (h : SL[j]? = some x) (hj : j < 714) : ((ST.get j).w, (ST.get j).k) = x := by
    rw [← hw, List.getElem?_map, List.getElem?_eq_getElem (by simpa using hj), List.getElem_range, Option.map_some,
      Option.some.injEq] at h
    exact h
  refine bound_of_cover_ends (hE.real hG) (X := mkRows E RT FT R) (rows_ok hv hR hF) hL (cost_le hk hC) (sl := dig T) hT.le ?_ num hN h66 h67
  rintro ⟨i, o, kd, ks⟩ hi ho hc hk1 hk2
  dsimp only at hi ho hc hk1 hk2
  obtain ⟨r, hr, r1⟩ := mem_SL ho hk1
  obtain ⟨j, hj, j1⟩ := mem_SL hi hk2
  have a1 := allowed_spec SL_ok ho j1 hc hk1 hk2
  have a2 := allowed_spec SL_ok hi r1 (by rwa [compat_comm]) hk2 hk1
  have r2 := hget r1 hr
  have j2 := hget j1 hj
  simp only [Prod.mk.injEq] at r2 j2
  rw [← r2.1, ← r2.2] at a1
  rw [← j2.1, ← j2.2] at a2
  obtain ⟨g, c1, _, c3⟩ := (hD r hr).reach hE (FT := FT) hR' hS hr a1
  obtain ⟨g', d1, d2, _⟩ := (hD j hj).reach hE (FT := FT) hR' hS hj a2
  have e1 : tyOf ST r j = ⟨i, o, kd, ks⟩ := by simp only [tyOf, r2, j2]
  have e2 : tyOf ST j r = PType.mir ⟨i, o, kd, ks⟩ := by simp only [tyOf, PType.mir, r2, j2]
  rw [e1] at c1
  rw [e2] at d1
  have s1 := hS r hr
  have s2 := hS j hj
  simp only [chkS, Bool.and_eq_true, Nat.ble_eq, r2, j2, tyE, tyw] at s1 s2
  refine ⟨g, g', c1, d1, ?_⟩
  have x1 := s1.2.2.2.1
  have x2 := s1.2.2.2.2
  have x3 := s2.2.2.2.1
  have y1 := hdl o
  have y2 := hdl i
  dsimp only at x1 x2 x3 ⊢
  omega

end TwoCase.Split

#print axioms TwoCase.Split.rootWord_second
#print axioms TwoCase.Split.bound_of_walk_ends
