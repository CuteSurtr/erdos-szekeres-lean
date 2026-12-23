import Typed.Kinds
import Tree.Fam

/-!
# Counting with typed deletion

A certificate has a list of systems. A system is a list of rules and a weight `p` on the 462 words (`dig T`, the digits of one
number). `WValid p C`: in every labelled system of the root box the weights of the words sum to at most `C`. The rows of the
certificate give `C`. Rows (B3), (B4), `|L| ≤ |K|`, `|L| ≤ |V|` enter with the multipliers `yI`, `yY`, `yS`, `yV`.

Everything is used for `X` and for its mirror image. `bound_of_types` is the count: if for every pair of words that one point
can have, the weights on both sides and the slack of the outgoing word reach `D2` (twice the common denominator), then
`n · D2 ≤ 2 (C + 54 yI + 94 yY) + ∑ slack`. Points have different outgoing words, so every slack is paid at most once.
-/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.Subsets L13.WordDeletion ES301Rows ES8H3

namespace TwoCase.Typed

variable {n : ℕ}

/-! ### Weighted inequalities -/

def WValid (p : List ℕ → ℕ) (C : ℕ) : Prop :=
  ∀ (n : ℕ) (c : Configuration n) (T : Finset (Fin n)) (g : Fin n → List ℕ) (f : Fin T.card → Fin T.card → ℕ × ℕ),
    ¬ HasConvexNGon 8 (Finset.univ.image c.point) →
    LSys (restrict c T) 5 6 (fun v => g (T.orderEmbOfFin rfl v)) f → ∑ v ∈ T, p (g v) ≤ C

theorem sum_fin_card (T : Finset (Fin n)) (h : Fin n → ℕ) : ∑ v ∈ T, h v = ∑ i : Fin T.card, h (T.orderEmbOfFin rfl i) := by
  classical
  conv_lhs => rw [← Finset.image_orderEmbOfFin_univ T rfl]
  exact Finset.sum_image fun _ _ _ _ e => (T.orderEmbOfFin rfl).injective e

/-- Rows with their capacities, and what the weight exceeds the rows by, summed over all words. -/
theorem wvalid_of {F : Type} {mem : F → List ℕ → Bool} {cap : F → Option ℕ}
    (hv : ∀ r m, cap r = some m → Valid 5 6 (mem r) m) {X : List (F × ℕ)} {s e : ℕ} (hs : Tree.capSum cap X = some s)
    {p : List ℕ → ℕ} (he : ((words 5 6).map fun w => p w - Tree.cov mem w X).sum ≤ e) : WValid p (s + e) := by
  intro n c T g f oct S
  have h1 := Tree.sum_cov mem hv oct T g S hs
  have h2 := sum_words S fun w => p w - Tree.cov mem w X
  rw [← sum_fin_card T fun v => p (g v) - Tree.cov mem (g v) X] at h2
  calc ∑ v ∈ T, p (g v) ≤ ∑ v ∈ T, (Tree.cov mem (g v) X + (p (g v) - Tree.cov mem (g v) X)) :=
        Finset.sum_le_sum fun v _ => by omega
    _ ≤ s + e := by rw [Finset.sum_add_distrib]; omega

/-! ### Certificates -/

/-- Number of a word, `0, …, 461`. (Only the kernel computation uses that these numbers are different.) -/
def idx : List ℕ → ℕ
  | [a, b, c, d, e] => [0, 1, 6, 21, 56, 126, 252].getD a 0 + ([0, 1, 5, 15, 35, 70, 126].getD b 0 +
      ([0, 1, 4, 10, 20, 35, 56].getD c 0 + ([0, 1, 3, 6, 10, 15, 21].getD d 0 + e)))
  | _ => 0

/-- Digit `j` of `T` in base `2 ^ 40`. -/
def dg (T j : ℕ) : ℕ := T >>> (40 * j) % 1099511627776

/-- The weight function that the number `T` stores. -/
def dig (T : ℕ) (w : List ℕ) : ℕ := dg T (idx w)

structure Side where
  /-- systems: rules and weights -/
  sys : List (List Rule × ℕ)
  yI : ℕ
  yY : ℕ
  yS : ℕ
  yV : ℕ

namespace Side

/-- A constant that makes all terms nonnegative. -/
def M (A : Side) : ℕ := A.yI + A.yY + A.yS + A.yV

/-- (B3), (B4), `|L| ≤ |K|`, `|L| ≤ |V|` at one point, plus `M`. -/
def ext (A : Side) (k : Kind) (o : List ℕ) : ℕ :=
  (bif isB o then A.yI else 0) + (bif isP o then A.yY else 0) +
    match k with
    | .o => A.M
    | .K => 2 * A.yY + A.yV
    | .V => A.yI + 2 * A.yY + A.yS
    | .L => A.yI + 2 * A.yS + 2 * A.yV + (bif isP o then 0 else A.yY)

/-- Weight of a type in the systems. -/
def wt (k : Kind) (i o : List ℕ) : List (List Rule × ℕ) → ℕ
  | [] => 0
  | (P, T) :: l => (bif lam P k i o then 0 else dig T (red P k i o)) + wt k i o l

/-- Total weight of a type, plus `M`. -/
def G (A : Side) (k : Kind) (i o : List ℕ) : ℕ := wt k i o A.sys + A.ext k o

end Side

/-- `C` bounds the weights of all systems of the list. -/
inductive SysOK : List (List Rule × ℕ) → ℕ → Prop
  | nil : SysOK [] 0
  | cons {P T l C C'} : (∀ q ∈ P, q.ok = true) → WValid (dig T) C → SysOK l C' → SysOK ((P, T) :: l) (C + C')

section Sum

variable {c : Configuration n} {kd : Fin n → Kind}

theorem sum_wt (nc : ¬ c.HasCap 7) (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) (Z : Lock c kd)
    {l : List (List Rule × ℕ)} {C : ℕ} (h : SysOK l C) : ∑ v, Side.wt (kd v) (inWord c v) (rootWord c v) l ≤ C := by
  classical
  induction h with
  | nil => simp [Side.wt]
  | @cons P T l C C' hP hW _ ih =>
    simp only [Side.wt, Finset.sum_add_distrib]
    refine Nat.add_le_add ?_ ih
    have hT (v : Fin n) (hv : v ∈ Finset.univ.filter fun v => lam P (kd v) (inWord c v) (rootWord c v) = false) :
        lam P (kd v) (inWord c v) (rootWord c v) = false := (Finset.mem_filter.mp hv).2
    have h := hW n c _ (fun x => red P (kd x) (inWord c x) (rootWord c x)) _ oct (deletion c nc oct Z hP _ hT)
    rw [Finset.sum_filter] at h
    refine le_trans (le_of_eq (Finset.sum_congr rfl fun v _ => ?_)) h
    cases lam P (kd v) (inWord c v) (rootWord c v) <;> simp

theorem sum_ext (A : Side) (t : Typing c kd) :
    ∑ v, A.ext (kd v) (rootWord c v) ≤ 54 * A.yI + 94 * A.yY + n * A.M := by
  let ind : (Fin n → Bool) → Fin n → ℕ := fun q v => bif q v then 1 else 0
  have sind (q : Fin n → Bool) : ∑ v, ind q v = (Finset.univ.filter fun v => q v = true).card := by
    simp only [ind, Bool.cond_eq_ite, Finset.card_filter]
  let qB := fun v => isB (rootWord c v)
  let qP := fun v => isP (rootWord c v)
  let qK := fun v => decide (kd v = .K)
  let qV := fun v => decide (kd v = .V)
  let qL := fun v => decide (kd v = .L)
  let qLP := fun v => decide (kd v = .L) && isP (rootWord c v)
  have pt (v : Fin n) : A.ext (kd v) (rootWord c v) + (A.yI + A.yS) * ind qK v + A.yV * ind qV v + A.yY * ind qLP v =
      A.M + A.yI * ind qB v + A.yY * ind qP v + A.yY * ind qK v + A.yY * ind qV v + (A.yS + A.yV) * ind qL v := by
    simp only [Side.ext, Side.M, ind, qB, qP, qK, qV, qL, qLP]
    cases kd v <;> cases isB (rootWord c v) <;> cases isP (rootWord c v) <;> simp <;> omega
  have total := Finset.sum_congr rfl fun v (_ : v ∈ Finset.univ) => pt v
  simp only [Finset.sum_add_distrib, ← Finset.mul_sum, sind, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    smul_eq_mul] at total
  have b3 := t.b3
  have b4 := t.b4
  have lk := t.lk
  have lv := t.lv
  simp only [qB, qP, qK, qV, qL, qLP, Bool.and_eq_true, decide_eq_true_eq] at total
  simp only [cnt] at b3 b4 lk lv
  have m1 := Nat.mul_le_mul_left A.yI b3
  have m2 := Nat.mul_le_mul_left A.yY b4
  have m3 := Nat.mul_le_mul_left A.yS lk
  have m4 := Nat.mul_le_mul_left A.yV lv
  simp only [Nat.mul_add, Nat.add_mul] at m1 m2 total
  omega

theorem sum_G (nc : ¬ c.HasCap 7) (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) (A : Side) (t : Typing c kd)
    {C : ℕ} (h : SysOK A.sys C) :
    ∑ v, A.G (kd v) (inWord c v) (rootWord c v) ≤ C + (54 * A.yI + 94 * A.yY + n * A.M) := by
  simp only [Side.G, Finset.sum_add_distrib]
  exact Nat.add_le_add (sum_wt nc oct t.lock h) (sum_ext A t)

end Sum

/-- **The count.** `ent` lists the words with their slacks. -/
theorem bound_of_types {A : Side} {C D2 S N : ℕ} (hC : SysOK A.sys C) {ent : List (List ℕ × ℕ)}
    (hw : ent.map Prod.fst = words 5 6) (hS : (ent.map Prod.snd).sum ≤ S)
    (pt : ∀ i o s, (o, s) ∈ ent → IsWord 5 6 i → compat i o = true → ∀ k k', kindOK k i o = true → kindOK k' o i = true →
      D2 + 2 * A.M ≤ A.G k i o + A.G k' o i + s)
    (num : 2 * (C + 54 * A.yI + 94 * A.yY) + S < (N + 1) * D2)
    (h66 : N66Bound 54) (h67 : N67Bound 94) : AsymmetricBound N := by
  classical
  intro n c nc oct
  have nc' : ¬ (horizReflect c).HasCap 7 := fun h => nc ((horizReflect_hasCap_iff c).mp h)
  have oct' := horizReflect_no_gon c oct
  obtain ⟨kd, t⟩ := typing_exists c nc oct h66 h67
  obtain ⟨kd', t'⟩ := typing_exists (horizReflect c) nc' oct' h66 h67
  have s1 := sum_G nc oct A t hC
  have s2 := sum_G nc' oct' A t' hC
  rw [← Equiv.sum_comp Fin.revPerm] at s2
  simp only [Fin.revPerm_apply, inWord_mirror, rootWord_mirror] at s2
  -- the entry of the outgoing word
  have ex (v : Fin n) : ∃ j : Fin ent.length, (ent.get j).1 = rootWord c v := by
    have h := mem_words (isWord_rootWord c v)
    rw [← hw, List.mem_map] at h
    obtain ⟨e, he, e1⟩ := h
    obtain ⟨j, rfl⟩ := List.get_of_mem he
    exact ⟨j, e1⟩
  choose j hj using ex
  have inj : Function.Injective j := fun u v e => (root_system c nc oct).injective (by rw [← hj u, ← hj v, e])
  have s3 : ∑ v, (ent.get (j v)).2 ≤ S := by
    refine le_trans ?_ hS
    calc ∑ v, (ent.get (j v)).2 = ∑ x ∈ Finset.univ.image j, (ent.get x).2 := 
        (Finset.sum_image (f := fun x => (ent.get x).2) fun _ _ _ _ e => inj e).symm
      _ ≤ ∑ x, (ent.get x).2 := Finset.sum_le_sum_of_subset (Finset.subset_univ _)
      _ = (ent.map Prod.snd).sum := by
        rw [← List.sum_ofFn]; congr 1
        exact List.ext_getElem (by simp) fun _ _ _ => by simp
  have point (v : Fin n) : D2 + 2 * A.M ≤ A.G (kd v) (inWord c v) (rootWord c v) +
      A.G (kd' v.rev) (rootWord c v) (inWord c v) + (ent.get (j v)).2 := by
    refine pt _ _ _ ?_ (isWord_rootWord _ _) (compat_ok c nc oct v) _ _ (t.ok v) ?_
    · rw [← hj v]; exact List.get_mem _ _
    · have := t'.ok v.rev; rwa [inWord_mirror, rootWord_mirror] at this
  have total := Finset.sum_le_sum fun v (_ : v ∈ Finset.univ) => point v
  simp only [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin, smul_eq_mul] at total
  have fin : n * D2 < (N + 1) * D2 := by
    have e : n * (2 * A.M) = n * A.M + n * A.M := by ring
    omega
  have := Nat.lt_of_mul_lt_mul_right fin
  omega

end TwoCase.Typed

#print axioms TwoCase.Typed.bound_of_types
