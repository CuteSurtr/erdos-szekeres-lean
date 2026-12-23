import TwoCase.Window
import TwoCase.Lock

/-!
# The counting frame

A certificate is a list of rows (a chain of deletions and a leaf family, with a natural multiplier) and five multipliers
for (B3)-(B6). The test is a computation in natural numbers. `bound_of_cert` is weak duality: if the test succeeds,
the number of points is at most `N`. All denominators are cleared: the multiplier `y` of a row means `y / D`.
-/

open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.Subsets ES301Rows ES8H3

namespace TwoCase

/-! ### Families -/

inductive Step where
  /-- transpose -/
  | T
  /-- delete the column that meets the curve -/
  | D (e : List ℕ)

inductive Leaf where
  /-- all words of the box -/
  | box
  /-- one-letter window: letters `D`, block `a, …, a+k-1`; a row is the case `k = 1` -/
  | win (D : List ℕ) (a k : ℕ)
  /-- a single word -/
  | word (x : List ℕ)

structure Row where
  steps : List Step
  leaf : Leaf
  y : ℕ

def leafMem (A B : ℕ) : Leaf → List ℕ → Bool
  | .box => fun _ => true
  | .win D a k => inWin (A + B) D a k
  | .word x => fun w => decide (w = x)

/-- Membership of a word of the box `A × B` in the family of a row. -/
def mem (leaf : Leaf) : List Step → ℕ → ℕ → List ℕ → Bool
  | [], A, B => leafMem A B leaf
  | .T :: st, A, B => fun w => mem leaf st B A (tr B w)
  | .D e :: st, A, B => fun w => match del e w with
    | some w' => mem leaf st (A - 1) B w'
    | none => false

def winCap : ℕ → ℕ
  | 1 => 7 | 2 => 12 | 3 => 16 | 4 => 19 | 5 => 21 | 6 => 22 | _ => 0

def boxCap : ℕ → ℕ → Option ℕ
  | 4, 4 => some 54 | 3, 5 => some 42 | 5, 3 => some 42 | 4, 5 => some 94 | 5, 4 => some 94 | _, _ => none

/-- Capacity of a leaf, or `none` if the leaf is not one of the allowed shapes. -/
def leafCap (kmax A B : ℕ) : Leaf → Option ℕ
  | .box => boxCap A B
  | .win D a k =>
    if (1 ≤ k ∧ k ≤ kmax ∧ A + B ≤ 11 ∧ D.length + 2 = A ∧ 2 ≤ a ∧ a + k ≤ A + B) ∧ D.Nodup ∧
        ∀ d ∈ D, 2 ≤ d ∧ d + 1 ≤ A + B ∧ (d < a ∨ a + k ≤ d) then some (winCap k) else none
  | .word _ => some 1

def capOf (kmax : ℕ) (leaf : Leaf) : List Step → ℕ → ℕ → Option ℕ
  | [], A, B => leafCap kmax A B leaf
  | .T :: st, A, B => capOf kmax leaf st B A
  | .D e :: st, A, B =>
    if ∀ j < A, ∀ i < j, hgt e i ≤ hgt e j then capOf kmax leaf st (A - 1) B else none

/-- The inputs: window caps for `2 ≤ k ≤ kmax` and the two capacities. -/
structure Inputs (kmax : ℕ) : Prop where
  windows : ∀ k, 2 ≤ k → k ≤ kmax → WindowCap k (winCap k)
  n66 : N66Bound 54
  n857 : N857Bound 42

theorem leafCap_valid {kmax A B m : ℕ} (H : Inputs kmax) {leaf : Leaf} (h : leafCap kmax A B leaf = some m) :
    Valid A B (leafMem A B leaf) m := by
  cases leaf with
  | box =>
    obtain ⟨h1, h2, h3, h4, h5⟩ := box_valid H.n66 H.n857
    simp only [leafCap, boxCap] at h
    split at h <;> first
      | (simp only [Option.some.injEq] at h; subst h; assumption)
      | exact absurd h (by simp)
  | win D a k =>
    simp only [leafCap] at h
    split at h
    · next hc =>
      obtain ⟨⟨h1, h2, h3, h4, h5, h6⟩, nd, hd⟩ := hc
      simp only [Option.some.injEq] at h
      have cap : WindowCap k (winCap k) := by
        by_cases hk : k = 1
        · subst hk; exact windowCap_one
        · exact H.windows k (by omega) h2
      rw [h] at cap
      refine cap.valid h3 (by omega) nd h4 ?_ ?_ ?_
      · intro l hl
        have := hd l (List.mem_toFinset.mp hl)
        exact Finset.mem_Icc.mpr ⟨this.1, by omega⟩
      · intro l hl
        have := Finset.mem_Ico.mp hl
        exact Finset.mem_Icc.mpr ⟨by omega, by omega⟩
      · refine Finset.disjoint_left.mpr fun l hl hl' => ?_
        have := hd l (List.mem_toFinset.mp hl)
        have := Finset.mem_Ico.mp hl'
        omega
    · exact absurd h (by simp)
  | word x =>
    simp only [leafCap, Option.some.injEq] at h
    subst h; exact word_valid A B x

/-- Every row with a capacity is a valid inequality for every labelled system of the box. -/
theorem capOf_valid {kmax : ℕ} (H : Inputs kmax) {leaf : Leaf} {st : List Step} {A B m : ℕ}
    (h : capOf kmax leaf st A B = some m) : Valid A B (mem leaf st A B) m := by
  induction st generalizing A B with
  | nil => exact leafCap_valid H h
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

/-! ### Coverage and capacity sums -/

/-- Total multiplier of the rows whose family contains `w`. -/
def cov (w : List ℕ) : List Row → ℕ
  | [] => 0
  | r :: rs => (bif mem r.leaf r.steps 5 6 w then r.y else 0) + cov w rs

/-- Sum of multiplier times capacity. -/
def capSum (kmax : ℕ) : List Row → Option ℕ
  | [] => some 0
  | r :: rs => match capOf kmax r.leaf r.steps 5 6, capSum kmax rs with
    | some m, some s => some (r.y * m + s)
    | _, _ => none

theorem sum_cov {kmax : ℕ} (H : Inputs kmax) {n : ℕ} {c : Configuration n}
    (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point)) (T : Finset (Fin n)) (g : Fin n → List ℕ)
    {f' : Fin T.card → Fin T.card → ℕ × ℕ}
    (S : LSys (restrict c T) 5 6 (fun v => g (T.orderEmbOfFin rfl v)) f') {X : List Row} {s : ℕ}
    (h : capSum kmax X = some s) : ∑ v ∈ T, cov (g v) X ≤ s := by
  classical
  induction X generalizing s with
  | nil => simp [cov]
  | cons r rs ih =>
    simp only [capSum] at h
    split at h
    · next m s' hm hs =>
      simp only [Option.some.injEq] at h
      subst h
      have h1 := (capOf_valid H hm).countOn oct T S
      have h2 := ih hs
      have h3 : ∑ v ∈ T, cov (g v) (r :: rs) =
          r.y * (T.filter fun v => mem r.leaf r.steps 5 6 (g v) = true).card + ∑ v ∈ T, cov (g v) rs := by
        simp only [cov, Finset.sum_add_distrib, Finset.card_filter, Finset.mul_sum]
        congr 1
        refine Finset.sum_congr rfl fun v _ => ?_
        cases mem r.leaf r.steps 5 6 (g v) <;> simp
      rw [h3]
      exact Nat.add_le_add (Nat.mul_le_mul_left _ h1) h2
    · exact absurd h (by simp)

/-! ### All words of a box -/

def words : ℕ → ℕ → List (List ℕ)
  | 0, _ => [[]]
  | A + 1, B => (List.range (B + 1)).flatMap fun x => (words A x).map (x :: ·)

theorem mem_words {A B : ℕ} {w : List ℕ} (h : IsWord A B w) : w ∈ words A B := by
  induction A generalizing B w with
  | zero => simp [words, List.length_eq_zero_iff.mp h.len]
  | succ A ih =>
    cases w with
    | nil => exact absurd h.len (by simp)
    | cons x xs =>
      have e (i) : hgt (x :: xs) (i + 1) = hgt xs i := by simp [hgt]
      have e0 : hgt (x :: xs) 0 = x := by simp [hgt]
      simp only [words, List.mem_flatMap, List.mem_range, List.mem_map]
      refine ⟨x, by have := h.le 0; omega, xs, ih ⟨?_, ?_, ?_⟩, rfl⟩
      · simpa using h.len
      · intro i j ij; rw [← e, ← e]; exact h.anti _ _ (by omega)
      · intro i; have := h.anti 0 (i + 1) (by omega); rw [e, e0] at this; exact this

/-- Points have distinct words, so a sum over points is at most the sum over all words. -/
theorem sum_words {n : ℕ} {c : Configuration n} {A B : ℕ} {w : Fin n → List ℕ} {f}
    (S : LSys c A B w f) (g : List ℕ → ℕ) : ∑ v, g (w v) ≤ ((words A B).map g).sum := by
  have nd : (Finset.univ.val.map w).Nodup := Finset.univ.nodup.map S.injective
  have sub : Finset.univ.val.map w ≤ (words A B : Multiset (List ℕ)) := by
    rw [Multiset.le_iff_subset nd]
    intro x hx
    obtain ⟨v, _, rfl⟩ := Multiset.mem_map.mp hx
    exact mem_words (S.word v)
  obtain ⟨u, hu⟩ := Multiset.le_iff_exists_add.mp (Multiset.map_le_map (f := g) sub)
  have h := congrArg Multiset.sum hu
  rw [Multiset.sum_add, Multiset.map_coe, Multiset.sum_coe, Multiset.map_map] at h
  have e : ∑ v, g (w v) = (Multiset.map (g ∘ w) Finset.univ.val).sum := rfl
  omega

/-! ### Certificates -/

structure Cert where
  /-- common denominator -/
  D : ℕ
  /-- rows used for the words of `X` -/
  X : List Row
  /-- rows used for the hybrid system -/
  X1 : List Row
  /-- multiplier of (B3) -/
  yI : ℕ
  /-- multiplier of (B4) -/
  yY : ℕ
  /-- multiplier of `|L| ≥ 1` -/
  yL : ℕ
  /-- multiplier of `|L| ≤ |K|` -/
  yK : ℕ
  /-- multiplier of `|L| ≤ |V|` -/
  yV : ℕ

/-- What is missing at a word: the largest deficit over the kinds of points that can carry the word.
`sp = false` is the case `K = ∅`, where all points are ordinary. -/
def slack (C : Cert) (sp : Bool) (w : List ℕ) : ℕ :=
  let a := cov w C.X
  let s := C.D - (a + cov w C.X1 + (bif isB w then C.yI else 0) + (bif isP w then C.yY else 0))
  bif sp then
    bif Nat.beq (hgt w 0) 5 then
      max s (C.D + (bif Nat.beq (hgt w 4) 0 then C.yK else C.yV) - (a + cov (raise 1 6 w) C.X1 + C.yY))
    else bif Nat.beq (hgt w 0) 6 && !Nat.beq (hgt w 1) 6 then max s (C.D + C.yL - (a + C.yK + C.yV)) else s
  else s

/-- Coverage with an untrusted hint: bit `i` of `R` says whether row `i` is evaluated at all. -/
def covH (w : List ℕ) : ℕ → List Row → ℕ
  | _, [] => 0
  | R, r :: rs => bif Nat.beq (R % 2) 1 then (bif mem r.leaf r.steps 5 6 w then r.y else 0) + covH w (R / 2) rs
      else covH w (R / 2) rs

theorem covH_le (w : List ℕ) (R : ℕ) (X : List Row) : covH w R X ≤ cov w X := by
  induction X generalizing R with
  | nil => exact le_rfl
  | cons r rs ih =>
    have := ih (R / 2)
    simp only [covH, cov]
    cases Nat.beq (R % 2) 1 <;> simp only [cond_true, cond_false] <;> omega

/-- `slack` with hints for the rows of `X` at `w`, of `X1` at `w`, and of `X1` at the raised word. -/
def slackH (C : Cert) (sp : Bool) (w : List ℕ) (Ra Rb Rc : ℕ) : ℕ :=
  let a := covH w Ra C.X
  let s := C.D - (a + covH w Rb C.X1 + (bif isB w then C.yI else 0) + (bif isP w then C.yY else 0))
  bif sp then
    bif Nat.beq (hgt w 0) 5 then
      max s (C.D + (bif Nat.beq (hgt w 4) 0 then C.yK else C.yV) - (a + covH (raise 1 6 w) Rc C.X1 + C.yY))
    else bif Nat.beq (hgt w 0) 6 && !Nat.beq (hgt w 1) 6 then max s (C.D + C.yL - (a + C.yK + C.yV)) else s
  else s

theorem slack_le (C : Cert) (sp : Bool) (w : List ℕ) (Ra Rb Rc : ℕ) : slack C sp w ≤ slackH C sp w Ra Rb Rc := by
  have h1 := covH_le w Ra C.X
  have h2 := covH_le w Rb C.X1
  have h3 := covH_le (raise 1 6 w) Rc C.X1
  unfold slack slackH
  dsimp only
  cases sp
  · simp only [cond_false]; omega
  · simp only [cond_true]
    cases Nat.beq (hgt w 0) 5
    · cases Nat.beq (hgt w 0) 6 && !Nat.beq (hgt w 1) 6
      · simp only [cond_false]; omega
      · simp only [cond_true, cond_false]; exact max_le_max (by omega) (by omega)
    · simp only [cond_true]; exact max_le_max (by omega) (by omega)

/-- Sum of the slacks over a list of words with hints. -/
def hsum (C : Cert) (sp : Bool) : List (List ℕ × ℕ × ℕ × ℕ) → ℕ
  | [] => 0
  | (w, Ra, Rb, Rc) :: l => slackH C sp w Ra Rb Rc + hsum C sp l

theorem hsum_ge (C : Cert) (sp : Bool) (l : List (List ℕ × ℕ × ℕ × ℕ)) :
    ((l.map Prod.fst).map (slack C sp)).sum ≤ hsum C sp l := by
  induction l with
  | nil => exact le_rfl
  | cons x l ih =>
    obtain ⟨w, Ra, Rb, Rc⟩ := x
    simp only [List.map_cons, List.sum_cons, hsum]
    exact Nat.add_le_add (slack_le C sp w Ra Rb Rc) ih

theorem hsum_append (C : Cert) (sp : Bool) (l l' : List (List ℕ × ℕ × ℕ × ℕ)) :
    hsum C sp (l ++ l') = hsum C sp l + hsum C sp l' := by
  induction l with
  | nil => simp [hsum]
  | cons x l ih => obtain ⟨w, Ra, Rb, Rc⟩ := x; simp only [List.cons_append, hsum, ih]; omega

/-- **Weak duality.** `sp = false` is allowed only if there is no lock owner, and a multiplier of `|L| ≥ 1` only if
there is one. -/
theorem bound_of_cert {kmax N s s1 t : ℕ} {C : Cert} {sp : Bool} (hs : capSum kmax C.X = some s)
    (hs1 : capSum kmax C.X1 = some s1) (ht : ((words 5 6).map (slack C sp)).sum ≤ t)
    (hc : s + s1 + 54 * C.yI + 94 * C.yY + t < (N + 1) * C.D + C.yL) (H : Inputs kmax)
    {n : ℕ} (c : Configuration n) (nc : ¬ c.HasCap 7) (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    (h0 : sp = false → lockOwners c = ∅) (hL : C.yL = 0 ∨ (lockOwners c).Nonempty) : n ≤ N := by
  classical
  obtain ⟨K, V, L, hK, wK, wV, wL, b3, b4, b6, b6', b5, b0, hyb⟩ := theoremB c nc oct H.n66 (n67_94 H.n857)
  have R := root_system c nc oct
  set w := rootWord c with hw
  let g : Fin n → List ℕ := fun x => if x ∈ K ∪ V then raise 1 6 (w x) else w x
  -- the two capacity sums and the sum of the slacks
  have S0 : ∑ v, cov (w v) C.X ≤ s := sum_cov H oct Finset.univ w (R.restrict Finset.univ) hs
  have S1 : ∑ v ∈ Lᶜ, cov (g v) C.X1 ≤ s1 := sum_cov H oct Lᶜ g hyb hs1
  have S2 := sum_words R (slack C sp)
  -- indicator functions
  let ind : Finset (Fin n) → Fin n → ℕ := fun T v => if v ∈ T then 1 else 0
  have sind (T : Finset (Fin n)) : ∑ v, ind T v = T.card := by simp [ind]
  let PB := Finset.univ.filter fun v => isB (w v) = true
  let PP := Finset.univ.filter fun v => isP (w v) = true
  let LP := L.filter fun v => isP (w v) = true
  -- the inequality at one point
  have point (v : Fin n) : C.D + C.yI * ind K v + C.yK * ind K v + C.yV * ind V v + C.yL * ind L v + C.yY * ind LP v ≤
      cov (w v) C.X + (if v ∈ Lᶜ then cov (g v) C.X1 else 0) + C.yI * ind PB v + C.yY * ind PP v + C.yY * ind K v +
        C.yY * ind V v + (C.yK + C.yV) * ind L v + slack C sp (w v) := by
    have eB : ind PB v = if isB (w v) = true then 1 else 0 := by simp [ind, PB]
    have eP : ind PP v = if isP (w v) = true then 1 else 0 := by simp [ind, PP]
    have eLP : ind LP v = if v ∈ L ∧ isP (w v) = true then 1 else 0 := by simp [ind, LP]
    have sp' : v ∈ K ∨ v ∈ V ∨ v ∈ L → sp = true := fun h => by
      by_contra hsp
      have e := h0 (by simpa using hsp)
      rw [← hK] at e
      have := b0 e
      rw [e, this.1, this.2] at h
      simp at h
    by_cases h1 : v ∈ K
    · have a := wK v h1
      have h2 : v ∉ V := fun h => (wV v h).2 a.2
      have h3 : v ∉ L := fun h => by have := (wL v h).1; omega
      have iB : isB (w v) = true := by simp only [isB, a.1, a.2]; rfl
      have iP : isP (w v) = false := by simp only [isP, a.1]; rfl
      have gv : g v = raise 1 6 (w v) := by simp [g, h1]
      simp only [eB, eP, eLP, ind, h1, h2, h3, iB, iP, gv, Finset.mem_compl, slack, sp' (Or.inl h1), a.1, a.2]
      simp
      omega
    · by_cases h2 : v ∈ V
      · have a := wV v h2
        have h3 : v ∉ L := fun h => by have := (wL v h).1; omega
        have n0 : Nat.beq (hgt (w v) 4) 0 = false := by rw [← Bool.not_eq_true, Nat.beq_eq]; exact a.2
        have iB : isB (w v) = false := by simp only [isB, n0]; rfl
        have iP : isP (w v) = false := by simp only [isP, a.1]; rfl
        have gv : g v = raise 1 6 (w v) := by simp [g, h2]
        simp only [eB, eP, eLP, ind, h1, h2, h3, iB, iP, gv, Finset.mem_compl, slack, sp' (Or.inr (Or.inl h2)), a.1, n0]
        simp
        omega
      · by_cases h3 : v ∈ L
        · have a := wL v h3
          have n1 : Nat.beq (hgt (w v) 1) 6 = false := by rw [← Bool.not_eq_true, Nat.beq_eq]; exact a.2
          have iB : isB (w v) = false := by simp only [isB, a.1]; simp
          have gv : g v = w v := by simp [g, h1, h2]
          simp only [eB, eP, eLP, ind, h1, h2, h3, iB, gv, Finset.mem_compl, slack, sp' (Or.inr (Or.inr h3)), a.1, n1,
            show Nat.beq 6 5 = false from rfl, show Nat.beq 6 6 = true from rfl]
          cases isP (w v) <;> simp <;> omega
        · have gv : g v = w v := by simp [g, h1, h2]
          have sl : C.D - (cov (w v) C.X + cov (w v) C.X1 + (bif isB (w v) then C.yI else 0) +
              (bif isP (w v) then C.yY else 0)) ≤ slack C sp (w v) := by
            unfold slack
            dsimp only
            cases sp
            · exact le_rfl
            · simp only [cond_true]
              cases Nat.beq (hgt (w v) 0) 5
              · cases Nat.beq (hgt (w v) 0) 6 && !Nat.beq (hgt (w v) 1) 6
                · exact le_rfl
                · exact le_max_left _ _
              · exact le_max_left _ _
          simp only [eB, eP, eLP, ind, h1, h2, h3, gv, Finset.mem_compl]
          revert sl
          cases isP (w v) <;> cases isB (w v) <;> simp <;> omega
  -- sum over all points
  have total := Finset.sum_le_sum fun v (_ : v ∈ Finset.univ) => point v
  simp only [Finset.sum_add_distrib, ← Finset.mul_sum, sind, Finset.sum_ite_mem, Finset.univ_inter,
    Finset.sum_const, Finset.card_univ, Fintype.card_fin, smul_eq_mul] at total
  have b3' : PB.card ≤ 54 + K.card := b3
  have b4' : PP.card + K.card + V.card ≤ 94 + LP.card := b4
  have m1 := Nat.mul_le_mul_left C.yI b3'
  have m2 := Nat.mul_le_mul_left C.yY b4'
  have m3 := Nat.mul_le_mul_left C.yK b6
  have m4 := Nat.mul_le_mul_left C.yV b6'
  have m5 : C.yL ≤ C.yL * L.card := by
    rcases hL with h | h
    · rw [h]; exact Nat.zero_le _
    · exact Nat.le_mul_of_pos_right _ (Finset.card_pos.mpr (b5 (hK ▸ h)))
  simp only [Nat.mul_add, Nat.add_mul] at m1 m2 total hc
  have fin : n * C.D < (N + 1) * C.D := by
    rw [Nat.add_mul]
    omega
  have := Nat.lt_of_mul_lt_mul_right fin
  omega

end TwoCase
