import Tree.Frame

/-! # The families of the certificate, and the hinted evaluation of a leaf -/

open ErdosSzekeres ErdosSzekeres.Omission ES301Rows ES8H3

namespace TwoCase.Tree

inductive Fam where
  /-- a family of `TwoCase/Frame.lean`: transposes, curves, then a box, a one-letter window or one word -/
  | win (steps : List Step) (leaf : Leaf)
  /-- the five rows B5 for `D` -/
  | b5 (D : List ℕ)
  /-- the mirror image of `b5 D` -/
  | b5r (D : List ℕ)

def mem : Fam → List ℕ → Bool
  | .win st l => TwoCase.mem l st 5 6
  | .b5 D => inB5 D
  | .b5r D => fun w => inB5 D (rev 6 w)

def cap : Fam → Option ℕ
  | .win st l => capOf 6 l st 5 6
  | .b5 D | .b5r D => if D.Nodup ∧ D.length = 2 ∧ ∀ d ∈ D, 2 ≤ d ∧ d ≤ 6 then some 23 else none

theorem cap_valid (H : Inputs 6) (H5 : B5Cap) (r : Fam) (m : ℕ) (h : cap r = some m) : Valid 5 6 (mem r) m := by
  cases r with
  | win st l => exact capOf_valid H h
  | b5 D =>
    simp only [cap] at h
    split at h
    · next hc => simp only [Option.some.injEq] at h; subst h; exact H5.valid hc.1 hc.2.1 hc.2.2
    · exact absurd h (by simp)
  | b5r D =>
    simp only [cap] at h
    split at h
    · next hc => simp only [Option.some.injEq] at h; subst h; exact (H5.valid hc.1 hc.2.1 hc.2.2).reverse
    · exact absurd h (by simp)

/-- Coverage with an untrusted hint: bit `i` of `R` says whether row `i` is evaluated at all. -/
def covH (w : List ℕ) : ℕ → List (Fam × ℕ) → ℕ
  | _, [] => 0
  | R, (r, y) :: rs => bif Nat.beq (R % 2) 1 then (bif mem r w then y else 0) + covH w (R / 2) rs
      else covH w (R / 2) rs

theorem covH_le (w : List ℕ) (R : ℕ) (X : List (Fam × ℕ)) : covH w R X ≤ cov mem w X := by
  induction X generalizing R with
  | nil => exact le_rfl
  | cons r rs ih =>
    obtain ⟨r, y⟩ := r
    have := ih (R / 2)
    simp only [covH, cov]
    cases Nat.beq (R % 2) 1 <;> simp only [cond_true, cond_false] <;> omega

def ordH (C : Cert Fam) (w : List ℕ) (Ra Rb : ℕ) : ℕ :=
  covH w Ra C.X + covH w Rb C.X1 + (bif isB w then C.yI else 0) + (bif isP w then C.yY else 0)

theorem ordH_le (C : Cert Fam) (w : List ℕ) (Ra Rb : ℕ) : ordH C w Ra Rb ≤ ord mem C w := by
  have := covH_le w Ra C.X; have := covH_le w Rb C.X1
  unfold ordH ord; omega

/-- `slack` with hints for the rows of `X` at `w`, of `X1` at `w`, and of `X1` at the raised word. -/
def slackH (C : Cert Fam) (sp : Bool) (w : List ℕ) (Ra Rb Rc : ℕ) : ℕ :=
  let s := bif C.free.contains w then 0 else C.D - ordH C w Ra Rb
  bif sp then
    bif Nat.beq (hgt w 0) 5 then
      max s ((C.D + (bif Nat.beq (hgt w 4) 0 then C.yK else C.yV)) -
        (covH w Ra C.X + covH (raise 1 6 w) Rc C.X1 + C.yY + (bif Nat.beq (hgt w 4) 0 then 0 else C.yW)))
    else bif Nat.beq (hgt w 0) 6 && !Nat.beq (hgt w 1) 6 then
      max s ((C.D + C.yL + C.yW) - (covH w Ra C.X + C.yK + C.yV)) else s
  else s

theorem slack_le (C : Cert Fam) (sp : Bool) (w : List ℕ) (Ra Rb Rc : ℕ) : slack mem C sp w ≤ slackH C sp w Ra Rb Rc := by
  have h1 := covH_le w Ra C.X
  have h2 := ordH_le C w Ra Rb
  have h3 := covH_le (raise 1 6 w) Rc C.X1
  have h4 : (bif C.free.contains w then 0 else C.D - ord mem C w) ≤
      (bif C.free.contains w then 0 else C.D - ordH C w Ra Rb) := by
    cases C.free.contains w
    · simp only [cond_false]; omega
    · exact le_rfl
  unfold slack slackH
  dsimp only
  cases sp
  · exact h4
  · simp only [cond_true]
    cases Nat.beq (hgt w 0) 5
    · cases Nat.beq (hgt w 0) 6 && !Nat.beq (hgt w 1) 6
      · exact h4
      · simp only [cond_true, cond_false]; exact max_le_max h4 (by omega)
    · simp only [cond_true]; exact max_le_max h4 (by omega)

/-- Sum of the slacks over a list of words with hints. -/
def hsum (C : Cert Fam) (sp : Bool) : List (List ℕ × ℕ × ℕ × ℕ) → ℕ
  | [] => 0
  | (w, Ra, Rb, Rc) :: l => slackH C sp w Ra Rb Rc + hsum C sp l

theorem hsum_ge (C : Cert Fam) (sp : Bool) (l : List (List ℕ × ℕ × ℕ × ℕ)) :
    ((l.map Prod.fst).map (slack mem C sp)).sum ≤ hsum C sp l := by
  induction l with
  | nil => exact le_rfl
  | cons x l ih =>
    obtain ⟨w, Ra, Rb, Rc⟩ := x
    simp only [List.map_cons, List.sum_cons, hsum]
    exact Nat.add_le_add (slack_le C sp w Ra Rb Rc) ih

theorem hsum_append (C : Cert Fam) (sp : Bool) (l l' : List (List ℕ × ℕ × ℕ × ℕ)) :
    hsum C sp (l ++ l') = hsum C sp l + hsum C sp l' := by
  induction l with
  | nil => simp [hsum]
  | cons x l ih => obtain ⟨w, Ra, Rb, Rc⟩ := x; simp only [List.cons_append, hsum, ih]; omega

/-- Sum of the gains of the occupied words, with hints. -/
def gsum (C : Cert Fam) : List (List ℕ × ℕ × ℕ) → ℕ
  | [] => 0
  | (w, Ra, Rb) :: l => (ordH C w Ra Rb - C.D) + gsum C l

theorem gsum_le (C : Cert Fam) (l : List (List ℕ × ℕ × ℕ)) :
    gsum C l ≤ ((l.map Prod.fst).map (gain mem C)).sum := by
  induction l with
  | nil => exact le_rfl
  | cons x l ih =>
    obtain ⟨w, Ra, Rb⟩ := x
    have := ordH_le C w Ra Rb
    simp only [List.map_cons, List.sum_cons, gsum]
    refine Nat.add_le_add ?_ ih
    unfold gain; omega

/-- A certificate whose kernel checks succeeded: what remains of a leaf after the computation. -/
structure Checked (N : ℕ) (C : Cert Fam) (sp : Bool) : Prop where
  ex : ∃ s s1 t g, capSum cap C.X = some s ∧ capSum cap C.X1 = some s1 ∧ ((words 5 6).map (slack mem C sp)).sum ≤ t ∧
    g ≤ (C.occ.map (gain mem C)).sum ∧ s + s1 + 54 * C.yI + 94 * C.yY + t < (N + 1) * C.D + C.yL + g
  nd : C.occ.Nodup

theorem Checked.bound {N : ℕ} {C : Cert Fam} {sp : Bool} (h : Checked N C sp) (H : Inputs 6) (H5 : B5Cap) {n : ℕ}
    {c : Configuration n} (nc : ¬ c.HasCap 7) (oct : ¬ HasConvexNGon 8 (Finset.univ.image c.point))
    {K V L : Finset (Fin n)} (P : Split c K V L) (h0 : sp = false → K = ∅) (hL : C.yL = 0 ∨ K.Nonempty)
    (hocc : ∀ w ∈ C.occ, Occ c K V L w) (hfree : ∀ w ∈ C.free, ¬ Occ c K V L w) : n ≤ N := by
  obtain ⟨s, s1, t, g, hs, hs1, ht, hg, hc⟩ := h.ex
  exact bound_of_cert (cap_valid H H5) hs hs1 ht hg h.nd hc nc oct P h0 hL hocc hfree

end TwoCase.Tree
