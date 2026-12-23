import TwoCase.Frame
import Tree.B5

/-!
# The counting frame with branching

Same weak duality as `TwoCase.bound_of_cert`, with three additions.
* The families are an abstract type `F` with a membership test and a capacity; validity is a hypothesis.
* `|V| = |L|` may be used: `split_exists` cuts `V` down to `|L|` points.
* A leaf of a search tree may use that some words are occupied (`occ`) or not occupied (`free`) by an *ordinary* point,
  that is a point outside `K ∪ V ∪ L`.
-/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.Subsets ES301Rows ES8H3

namespace TwoCase.Tree

variable {n : ℕ} {c : Configuration n}

/-! ### The two cases, with `|V| = |L|` -/

/-- Words of the hybrid system. -/
noncomputable def hyb (c : Configuration n) (K V : Finset (Fin n)) (x : Fin n) : List ℕ :=
  open Classical in if x ∈ K ∪ V then raise 1 6 (rootWord c x) else rootWord c x

/-- Theorem B as a structure: the sets `K`, `V`, `L`, their words, (B3)-(B6) and the hybrid system. -/
structure Split (c : Configuration n) (K V L : Finset (Fin n)) : Prop where
  wK : ∀ v ∈ K, hgt (rootWord c v) 0 = 5 ∧ hgt (rootWord c v) 4 = 0
  wV : ∀ v ∈ V, hgt (rootWord c v) 0 = 5 ∧ hgt (rootWord c v) 4 ≠ 0
  wL : ∀ v ∈ L, hgt (rootWord c v) 0 = 6 ∧ hgt (rootWord c v) 1 ≠ 6
  b3 : (Finset.univ.filter fun v => isB (rootWord c v) = true).card ≤ 54 + K.card
  b4 : (Finset.univ.filter fun v => isP (rootWord c v) = true).card + K.card + V.card ≤
    94 + (L.filter fun v => isP (rootWord c v) = true).card
  lk : L.card ≤ K.card
  vl : V.card = L.card
  ne : K.Nonempty → L.Nonempty
  em : K = ∅ → V = ∅ ∧ L = ∅
  sys : ∃ f, LSys (restrict c Lᶜ) 5 6 (fun v => hyb c K V (Lᶜ.orderEmbOfFin rfl v)) f

/-- Two systems with the same labels: every choice between the two words of each point is a system. -/
theorem between {A B : ℕ} {w w1 w2 : Fin n → List ℕ} {f : Fin n → Fin n → ℕ × ℕ} (R : LSys c A B w f)
    (H : LSys c A B w1 f) (h2 : ∀ v, w2 v = w v ∨ w2 v = w1 v) : LSys c A B w2 f := by
  refine ⟨fun v => ?_, fun {u v} uv => ?_, fun {u v} uv => ?_, R.cap, R.cup⟩
  · rcases h2 v with h | h <;> rw [h]
    exacts [R.word v, H.word v]
  · rcases h2 u with h | h <;> rw [h]
    exacts [R.source uv, H.source uv]
  · rcases h2 v with h | h <;> rw [h]
    exacts [R.target uv, H.target uv]

theorem split_exists (c : Configuration n) (nc : ¬ c.HasCap 7) (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    (h66 : N66Bound 54) (h857 : N857Bound 42) : ∃ K V L, K = lockOwners c ∧ Split c K V L := by
  classical
  obtain ⟨K, V, L, hK, wK, wV, wL, b3, b4, b6, b6', b5, b0, H⟩ := theoremB c nc oct h66 (n67_94 h857)
  obtain ⟨V', sub, card⟩ := Finset.exists_subset_card_eq b6'
  refine ⟨K, V', L, hK, wK, fun v hv => wV v (sub hv), wL, b3, by omega, b6, card, b5, fun h => ⟨?_, (b0 h).2⟩, ?_⟩
  · have := (b0 h).1; rw [this] at sub; exact Finset.subset_empty.mp sub
  · refine ⟨_, between ((root_system c nc oct).restrict Lᶜ) H fun v => ?_⟩
    simp only [hyb]
    by_cases h : Lᶜ.orderEmbOfFin rfl v ∈ K ∪ V'
    · right
      have : Lᶜ.orderEmbOfFin rfl v ∈ K ∪ V := Finset.union_subset_union_right sub h
      rw [if_pos h, if_pos this]
    · left; rw [if_neg h]

/-- The word `w` is the word of an ordinary point. -/
def Occ (c : Configuration n) (K V L : Finset (Fin n)) (w : List ℕ) : Prop :=
  ∃ v, v ∉ K ∧ v ∉ V ∧ v ∉ L ∧ rootWord c v = w

/-! ### Certificates over a type of families -/

structure Cert (F : Type) where
  /-- common denominator -/
  D : ℕ
  /-- families used for the words of the points -/
  X : List (F × ℕ)
  /-- families used for the hybrid system -/
  X1 : List (F × ℕ)
  /-- multipliers of (B3), (B4), `|L| ≥ 1`, `|L| ≤ |K|`, `|L| ≤ |V|`, `|V| ≤ |L|` -/
  yI : ℕ
  yY : ℕ
  yL : ℕ
  yK : ℕ
  yV : ℕ
  yW : ℕ
  /-- words occupied by an ordinary point -/
  occ : List (List ℕ)
  /-- words not occupied by an ordinary point -/
  free : List (List ℕ)

section

variable {F : Type} (mem : F → List ℕ → Bool) (cap : F → Option ℕ)

/-- Total multiplier of the families that contain `w`. -/
def cov (w : List ℕ) : List (F × ℕ) → ℕ
  | [] => 0
  | (r, y) :: rs => (bif mem r w then y else 0) + cov w rs

/-- Sum of multiplier times capacity. -/
def capSum : List (F × ℕ) → Option ℕ
  | [] => some 0
  | (r, y) :: rs => match cap r, capSum rs with
    | some m, some s => some (y * m + s)
    | _, _ => none

theorem sum_cov {cap : F → Option ℕ} (hv : ∀ r m, cap r = some m → Valid 5 6 (mem r) m)
    (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) (T : Finset (Fin n)) (g : Fin n → List ℕ)
    {f' : Fin T.card → Fin T.card → ℕ × ℕ}
    (S : LSys (restrict c T) 5 6 (fun v => g (T.orderEmbOfFin rfl v)) f') {X : List (F × ℕ)} {s : ℕ}
    (h : capSum cap X = some s) : ∑ v ∈ T, cov mem (g v) X ≤ s := by
  classical
  induction X generalizing s with
  | nil => simp [cov]
  | cons r rs ih =>
    obtain ⟨r, y⟩ := r
    simp only [capSum] at h
    split at h
    · next m s' hm hs =>
      simp only [Option.some.injEq] at h
      subst h
      have h1 := (hv r m hm).countOn oct T S
      have h2 := ih hs
      have h3 : ∑ v ∈ T, cov mem (g v) ((r, y) :: rs) =
          y * (T.filter fun v => mem r (g v) = true).card + ∑ v ∈ T, cov mem (g v) rs := by
        simp only [cov, Finset.sum_add_distrib, Finset.card_filter, Finset.mul_sum]
        congr 1
        refine Finset.sum_congr rfl fun v _ => ?_
        cases mem r (g v) <;> simp
      rw [h3]
      exact Nat.add_le_add (Nat.mul_le_mul_left _ h1) h2
    · exact absurd h (by simp)

/-- Coverage of an ordinary point with word `w`. -/
def ord (C : Cert F) (w : List ℕ) : ℕ :=
  cov mem w C.X + cov mem w C.X1 + (bif isB w then C.yI else 0) + (bif isP w then C.yY else 0)

/-- Largest deficit over the kinds of points that can carry the word. `sp = false` is the case `K = ∅`. -/
def slack (C : Cert F) (sp : Bool) (w : List ℕ) : ℕ :=
  let s := bif C.free.contains w then 0 else C.D - ord mem C w
  bif sp then
    bif Nat.beq (hgt w 0) 5 then
      max s ((C.D + (bif Nat.beq (hgt w 4) 0 then C.yK else C.yV)) -
        (cov mem w C.X + cov mem (raise 1 6 w) C.X1 + C.yY + (bif Nat.beq (hgt w 4) 0 then 0 else C.yW)))
    else bif Nat.beq (hgt w 0) 6 && !Nat.beq (hgt w 1) 6 then
      max s ((C.D + C.yL + C.yW) - (cov mem w C.X + C.yK + C.yV)) else s
  else s

/-- What an occupied word gives back: its coverage above `D`. -/
def gain (C : Cert F) (w : List ℕ) : ℕ := ord mem C w - C.D

end

/-! ### Weak duality at a leaf -/

theorem bound_of_cert {F : Type} {mem : F → List ℕ → Bool} {cap : F → Option ℕ} {N s s1 t g : ℕ} {C : Cert F} {sp : Bool}
    (hv : ∀ r m, cap r = some m → Valid 5 6 (mem r) m)
    (hs : capSum cap C.X = some s) (hs1 : capSum cap C.X1 = some s1)
    (ht : ((words 5 6).map (slack mem C sp)).sum ≤ t) (hg : g ≤ (C.occ.map (gain mem C)).sum) (nd : C.occ.Nodup)
    (hc : s + s1 + 54 * C.yI + 94 * C.yY + t < (N + 1) * C.D + C.yL + g)
    (nc : ¬ c.HasCap 7) (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    {K V L : Finset (Fin n)} (P : Split c K V L) (h0 : sp = false → K = ∅) (hL : C.yL = 0 ∨ K.Nonempty)
    (hocc : ∀ w ∈ C.occ, Occ c K V L w) (hfree : ∀ w ∈ C.free, ¬ Occ c K V L w) : n ≤ N := by
  classical
  rcases Nat.eq_zero_or_pos n with n0 | n0
  · omega
  haveI : Nonempty (Fin n) := ⟨⟨0, n0⟩⟩
  obtain ⟨wK, wV, wL, b3, b4, b6, b6', b5, b0, f1, H⟩ := P
  have R := root_system c nc oct
  set w := rootWord c with hw
  have inj : Function.Injective w := R.injective
  have S0 : ∑ v, cov mem (w v) C.X ≤ s := sum_cov mem hv oct Finset.univ w (R.restrict Finset.univ) hs
  have S1 : ∑ v ∈ Lᶜ, cov mem (hyb c K V v) C.X1 ≤ s1 := sum_cov mem hv oct Lᶜ (hyb c K V) H hs1
  have S2 := sum_words R (slack mem C sp)
  let gn : Fin n → ℕ := fun v => if w v ∈ C.occ then gain mem C (w v) else 0
  -- the gains of the occupied words are gains of points
  have S3 : (C.occ.map (gain mem C)).sum ≤ ∑ v, gn v := by
    choose! p hp using hocc
    have e : (C.occ.map (gain mem C)).sum = ∑ x ∈ C.occ.toFinset, gain mem C x := by
      rw [List.sum_toFinset _ nd]
    rw [e]
    have e2 : ∑ x ∈ C.occ.toFinset, gain mem C x = ∑ v ∈ C.occ.toFinset.image p, gn v := by
      rw [Finset.sum_image]
      · refine Finset.sum_congr rfl fun x hx => ?_
        have hx := List.mem_toFinset.mp hx
        have := (hp x hx).2.2.2
        simp only [gn, hw, this, hx, if_true]
      · intro x hx y hy exy
        rw [← (hp x (List.mem_toFinset.mp hx)).2.2.2, exy, (hp y (List.mem_toFinset.mp hy)).2.2.2]
    rw [e2]
    exact Finset.sum_le_sum_of_subset (Finset.subset_univ _)
  let ind : Finset (Fin n) → Fin n → ℕ := fun T v => if v ∈ T then 1 else 0
  have sind (T : Finset (Fin n)) : ∑ v, ind T v = T.card := by simp [ind]
  let PB := Finset.univ.filter fun v => isB (w v) = true
  let PP := Finset.univ.filter fun v => isP (w v) = true
  let LP := L.filter fun v => isP (w v) = true
  have point (v : Fin n) : C.D + gn v + C.yI * ind K v + C.yK * ind K v + C.yV * ind V v + (C.yL + C.yW) * ind L v +
      C.yY * ind LP v ≤
      cov mem (w v) C.X + (if v ∈ Lᶜ then cov mem (hyb c K V v) C.X1 else 0) + C.yI * ind PB v + C.yY * ind PP v +
        C.yY * ind K v + (C.yY + C.yW) * ind V v + (C.yK + C.yV) * ind L v + slack mem C sp (w v) := by
    have eB : ind PB v = if isB (w v) = true then 1 else 0 := by simp [ind, PB]
    have eP : ind PP v = if isP (w v) = true then 1 else 0 := by simp [ind, PP]
    have eLP : ind LP v = if v ∈ L ∧ isP (w v) = true then 1 else 0 := by simp [ind, LP]
    have sp' : v ∈ K ∨ v ∈ V ∨ v ∈ L → sp = true := fun h => by
      by_contra hsp
      have e := h0 (by simpa using hsp)
      have := b0 e
      rw [e, this.1, this.2] at h
      simp at h
    -- a special point has no word of an ordinary point
    have special : v ∈ K ∨ v ∈ V ∨ v ∈ L → gn v = 0 := fun h => by
      simp only [gn]
      rw [if_neg]
      intro ho
      obtain ⟨u, h1, h2, h3, e⟩ := hocc _ ho
      have := inj e
      subst this
      rcases h with h | h | h
      exacts [h1 h, h2 h, h3 h]
    by_cases h1 : v ∈ K
    · have a := wK v h1
      have h2 : v ∉ V := fun h => (wV v h).2 a.2
      have h3 : v ∉ L := fun h => by have := (wL v h).1; omega
      have iB : isB (w v) = true := by simp only [isB, a.1, a.2]; rfl
      have iP : isP (w v) = false := by simp only [isP, a.1]; rfl
      have gv : hyb c K V v = raise 1 6 (w v) := by simp [hyb, h1, hw]
      have sl : (C.D + C.yK) - (cov mem (w v) C.X + cov mem (raise 1 6 (w v)) C.X1 + C.yY + 0) ≤ slack mem C sp (w v) := by
        simp only [slack, sp' (Or.inl h1), a.1, a.2, cond_true, show Nat.beq 5 5 = true from rfl,
          show Nat.beq 0 0 = true from rfl]
        exact le_max_right _ _
      simp only [special (Or.inl h1), eB, eP, eLP, ind, h1, h2, h3, iB, iP, gv, Finset.mem_compl]
      simp
      omega
    · by_cases h2 : v ∈ V
      · have a := wV v h2
        have h3 : v ∉ L := fun h => by have := (wL v h).1; omega
        have n0 : Nat.beq (hgt (w v) 4) 0 = false := by rw [← Bool.not_eq_true, Nat.beq_eq]; exact a.2
        have iB : isB (w v) = false := by simp only [isB, n0]; rfl
        have iP : isP (w v) = false := by simp only [isP, a.1]; rfl
        have gv : hyb c K V v = raise 1 6 (w v) := by simp [hyb, h2, hw]
        have sl : (C.D + C.yV) - (cov mem (w v) C.X + cov mem (raise 1 6 (w v)) C.X1 + C.yY + C.yW) ≤
            slack mem C sp (w v) := by
          simp only [slack, sp' (Or.inr (Or.inl h2)), a.1, n0, cond_true, cond_false, show Nat.beq 5 5 = true from rfl]
          exact le_max_right _ _
        simp only [special (Or.inr (Or.inl h2)), eB, eP, eLP, ind, h1, h2, h3, iB, iP, gv, Finset.mem_compl]
        simp
        omega
      · by_cases h3 : v ∈ L
        · have a := wL v h3
          have n1 : Nat.beq (hgt (w v) 1) 6 = false := by rw [← Bool.not_eq_true, Nat.beq_eq]; exact a.2
          have iB : isB (w v) = false := by simp only [isB, a.1]; simp
          have sl : (C.D + C.yL + C.yW) - (cov mem (w v) C.X + C.yK + C.yV) ≤ slack mem C sp (w v) := by
            simp only [slack, sp' (Or.inr (Or.inr h3)), a.1, n1, cond_true, cond_false, Bool.not_false, Bool.and_true,
              show Nat.beq 6 5 = false from rfl, show Nat.beq 6 6 = true from rfl]
            exact le_max_right _ _
          simp only [special (Or.inr (Or.inr h3)), eB, eP, eLP, ind, h1, h2, h3, iB, Finset.mem_compl]
          cases isP (w v) <;> simp <;> omega
        · have gv : hyb c K V v = w v := by simp [hyb, h1, h2, hw]
          have nf : C.free.contains (w v) = false := by
            rw [← Bool.not_eq_true, List.contains_iff_mem]
            exact fun h => hfree _ h ⟨v, h1, h2, h3, rfl⟩
          have sl : C.D - ord mem C (w v) ≤ slack mem C sp (w v) := by
            unfold slack
            dsimp only
            rw [nf]
            cases sp
            · exact le_rfl
            · simp only [cond_true, cond_false]
              cases Nat.beq (hgt (w v) 0) 5
              · cases Nat.beq (hgt (w v) 0) 6 && !Nat.beq (hgt (w v) 1) 6
                · exact le_rfl
                · exact le_max_left _ _
              · exact le_max_left _ _
          have gl : C.D + gn v ≤ ord mem C (w v) + slack mem C sp (w v) := by
            simp only [gn, gain]; split <;> omega
          simp only [eB, eP, eLP, ind, h1, h2, h3, gv, Finset.mem_compl]
          revert gl
          unfold ord
          cases isP (w v) <;> cases isB (w v) <;> simp <;> omega
  have total := Finset.sum_le_sum fun v (_ : v ∈ Finset.univ) => point v
  simp only [Finset.sum_add_distrib, ← Finset.mul_sum, sind, Finset.sum_ite_mem, Finset.univ_inter,
    Finset.sum_const, Finset.card_univ, Fintype.card_fin, smul_eq_mul] at total
  have b3' : PB.card ≤ 54 + K.card := b3
  have b4' : PP.card + K.card + V.card ≤ 94 + LP.card := b4
  have m1 := Nat.mul_le_mul_left C.yI b3'
  have m2 := Nat.mul_le_mul_left C.yY b4'
  have m3 := Nat.mul_le_mul_left C.yK b6
  have m4 := Nat.mul_le_mul_left C.yV b6'.ge
  have m4' := Nat.mul_le_mul_left C.yW b6'.le
  have m5 : C.yL ≤ C.yL * L.card := by
    rcases hL with h | h
    · rw [h]; exact Nat.zero_le _
    · exact Nat.le_mul_of_pos_right _ (Finset.card_pos.mpr (b5 h))
  simp only [Nat.mul_add, Nat.add_mul] at m1 m2 total hc
  have fin : n * C.D < (N + 1) * C.D := by
    rw [Nat.add_mul]
    omega
  have := Nat.lt_of_mul_lt_mul_right fin
  omega

end TwoCase.Tree
