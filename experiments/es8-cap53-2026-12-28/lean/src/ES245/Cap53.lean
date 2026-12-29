import Split.A244Check

/-!
# The certificate of 246 with the capacity 53 of the N66 families

Everything is that of `Split.A244*` (rows, multipliers, slacks, trees); nothing is copied. New: `FT53`, the table of the families with 54
replaced by 53, and the proof that these capacities are valid if `N66Bound 53` holds. The term `54 * A.yI` of the count (166 of 2 * 10 ^ 9) stays.
-/

open ErdosSzekeres ErdosSzekeres.Omission ES301Rows ES8H3 TwoCase TwoCase.Typed TwoCase.Split

set_option maxRecDepth 100000

noncomputable section

namespace ES245

/-- 54 becomes 53, every other capacity stays. -/
def low (m : ℕ) : ℕ := bif Nat.beq m 54 then 53 else m

theorem low_eq {m : ℕ} (h : m ≠ 54) : low m = m := by
  have : Nat.beq m 54 = false := by rw [← Bool.not_eq_true, Nat.beq_eq]; exact h
  simp only [low, this, cond_false]

/-- The only family of a leaf with capacity 54 is the box `4 × 4`, which is `N66Bound`. -/
theorem leafCap_valid53 {kmax A B m : ℕ} (H : Inputs kmax) (h53 : N66Bound 53) {leaf : Leaf} (h : leafCap kmax A B leaf = some m) :
    Valid A B (leafMem A B leaf) (low m) := by
  by_cases hm : m = 54
  · subst hm
    cases leaf with
    | box =>
      simp only [leafCap, boxCap] at h
      split at h
      · exact fun n c _ _ oct S _ => h53 n c S.no_cap S.no_cup oct
      all_goals simp at h
    | win D a k =>
      simp only [leafCap] at h
      split at h
      · simp only [Option.some.injEq] at h; unfold winCap at h; split at h <;> omega
      · simp at h
    | word x => simp [leafCap] at h
  · rw [low_eq hm]; exact leafCap_valid H h

/-- `capOf_valid` with 53. -/
theorem capOf_valid53 {kmax : ℕ} (H : Inputs kmax) (h53 : N66Bound 53) {leaf : Leaf} {st : List Step} {A B m : ℕ}
    (h : capOf kmax leaf st A B = some m) : Valid A B (TwoCase.mem leaf st A B) (low m) := by
  induction st generalizing A B with
  | nil => exact leafCap_valid53 H h53 h
  | cons s st ih =>
    cases s with
    | T => exact (ih (A := B) (B := A) h).transpose
    | D e =>
      simp only [capOf] at h
      split at h
      · next he =>
        refine (ih h).curve fun i j ij hj => ?_
        rcases eq_or_lt_of_le ij with rfl | ij
        · exact le_rfl
        · exact he j hj i ij
      · exact absurd h (by simp)

def cap53 (r : Tree.Fam) : Option ℕ := (Tree.cap r).map low

theorem cap53_valid (H : Inputs 6) (h53 : N66Bound 53) (H5 : B5Cap) (r : Tree.Fam) (m : ℕ) (h : cap53 r = some m) :
    Valid 5 6 (Tree.mem r) m := by
  obtain ⟨m, h0, rfl⟩ := Option.map_eq_some_iff.mp h
  cases r with
  | win st l => exact capOf_valid53 H h53 h0
  | b5 D | b5r D =>
    have hm : m ≠ 54 := by rintro rfl; simp only [Tree.cap] at h0; split at h0 <;> simp at h0
    rw [low_eq hm]; exact Tree.cap_valid H H5 _ m h0

/-! ### The table of the families -/

def lowD (d : FamD) : FamD := ⟨d.fam, d.F, low d.cap⟩

def mapBT {α : Type} (f : α → α) (T : BT α) : BT α := BT.rec (motive := fun _ => BT α) (fun a => .leaf (f a)) (fun _ _ l r => .node l r) T

theorem get_map {α : Type} (f : α → α) (T : BT α) (i : ℕ) : (mapBT f T).get i = f (T.get i) := by
  induction T generalizing i with
  | leaf a => rfl
  | node l r hl hr =>
    change Bool.rec ((mapBT f r).get (Nat.div i 2)) ((mapBT f l).get (Nat.div i 2)) (Nat.beq (Nat.mod i 2) 0) =
      f (Bool.rec (r.get (Nat.div i 2)) (l.get (Nat.div i 2)) (Nat.beq (Nat.mod i 2) 0))
    cases Nat.beq (Nat.mod i 2) 0
    · exact hr _
    · exact hl _

/-- **The table with 53.** -/
def FT53 : BT FamD := mapBT lowD A244.FT

theorem get53 (q : ℕ) : FT53.get q = lowD (A244.FT.get q) := get_map _ _ _

theorem chk_low {d : FamD} (h : (chkF Tree.cap d || chkX high212 d) = true) : (chkF cap53 (lowD d) || chkX high212 (lowD d)) = true := by
  rw [Bool.or_eq_true] at h ⊢
  refine h.imp (fun h => ?_) fun h => ?_
  · simp only [chkF, Bool.and_eq_true] at h ⊢
    refine ⟨?_, h.2⟩
    have h1 := h.1
    cases hc : Tree.cap d.fam with
    | none => rw [hc] at h1; simp at h1
    | some c =>
      rw [hc] at h1
      simp only [cap53, lowD, hc, Option.map_some, Nat.beq_eq] at h1 ⊢
      rw [h1]
  · simp only [chkX, List.any_eq_true, Bool.and_eq_true, Nat.beq_eq] at h ⊢
    obtain ⟨x, hx, hc, h⟩ := h
    refine ⟨x, hx, ?_, h⟩
    obtain ⟨D, -, rfl⟩ := List.mem_map.mp hx
    simp only [lowD, hc]; rfl

theorem rows53 (p : ℕ) (hp : p < 3510) : chkR A244.E.N FT53 366 (A244.RT.get p) = true := by
  have h := A244.rows_ok p (Nat.zero_le _) hp
  simp only [Split.chkR, get53, lowD] at h ⊢
  exact h

theorem cost53 : dsum (cost A244.RT FT53 3510) 12 0 = 241743467721 := by decide +kernel

theorem N66Bound.mono {a b : ℕ} (h : N66Bound a) (ab : a ≤ b) : N66Bound b := fun n c h1 h2 h3 => (h n c h1 h2 h3).trans ab

/-- exact value 243.834892634 = 121917446317 / 500000000 -/
theorem asymmetric53 (H : Inputs 6) (h53 : N66Bound 53) (H5 : B5Cap) (HL : LockSum 5) (HM : High212) (hG : ∀ F ∈ A244.E.Fs, F.Holds) :
    AsymmetricBound 243 :=
  bound_of_walk_ends_ext A244.E_ok hG (A := A244.A) (z := 908022980) (q := 5) (.inr HL) (RT := A244.RT) (FT := FT53) (ST := A244.ST)
    (R := 3510) (NF := 366) (k := 12) (C := 241743467721) (D2 := 2000000000) (S := 41061282) (T := A244.SK) (cap53_valid H h53 H5) HM.valid
    rows53 (fun q hq => by rw [get53]; exact chk_low (A244.fams_ok q (Nat.zero_le _) hq)) (by decide)
    cost53 A244.slack_eq A244.sides_eq (b := 99586071) (b₁ := 99586071) (b₂ := 99586071) (by decide) (by decide)
    (fun j => A244.sides_ok j (Nat.zero_le _)) (fun r h => by rw [A244.need_eq]; exact A244.trees_ok r (Nat.zero_le _) h)
    (by decide +kernel) (by decide) H.n66 (n67_94 H.n857)

/-- The number that `num` compares, as a fraction: `2 (C + 54 yI + 94 yY) + z q + S - 2 (b₁ + b₂)` over `D2`; it is below 244. -/
theorem value53 : (2 * (241743467721 + 54 * (A244.A.yI : ℚ) + 94 * A244.A.yY) + 908022980 * 5 + 41061282 - 2 * (99586071 + 99586071)) / 2000000000 =
    121917446317 / 500000000 ∧ (121917446317 / 500000000 : ℚ) < 244 := by
  norm_num [A244.A]

end ES245

#print axioms ES245.asymmetric53
