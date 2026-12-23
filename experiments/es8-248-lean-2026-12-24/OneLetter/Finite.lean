/-!
# Finite part of the one-letter window theorem

Points of a window carry two flags: `e` ("the set Z of the word is empty") and `g` ("the set T is empty").
A pair `x < y` (old order) has a direction `r` (`false`: the arrow is `x => y`; `true`: it is reversed, `y => x`)
and a type `t` (`false`: type 1, `true`: type 2).  A triple `x < y < z` has a colour (`true`: cup).
`pairOk`, `colOk` are the only facts about window words that are used; `sigOk` is the four-point rule of plane sets.
-/

namespace OneLetter

/-- Admissible data of a pair `x < y`: direction `r`, type `t`, flags of `x`, flags of `y`. -/
def pairOk (r t ex gx ey gy : Bool) : Bool :=
  !(gx && ey) &&
    (match r, t with
      | false, false => !ey
      | false, true => !gx
      | true, false => ey && !gy && !gx
      | true, true => gx && !ex && !ey)

/-- Admissible colour `c` of `x < y < z` when `(r,t)` belongs to `xy` and `(r',t')` to `yz`. -/
def colOk (r t r' t' c : Bool) : Bool :=
  if r && !t then !c
  else if r' && t' then !c
  else if !r && t && !r' && !t' then true
  else c

/-- At most one change of sign in the lexicographic list of the four triples of a 4-set. -/
def sigOk (a b c d : Bool) : Bool :=
  !((a == d) && !((b == a) && (c == a))) && !((a != d) && (b == d) && (c == a))

def tab (x01 x02 x03 x12 x13 x23 : Bool) (i j : Fin 4) : Bool :=
  match i.val, j.val with
  | 0, 1 => x01 | 0, 2 => x02 | 0, 3 => x03 | 1, 2 => x12 | 1, 3 => x13 | 2, 3 => x23
  | _, _ => false

/-- `i => j`. -/
def arr (r : Fin 4 → Fin 4 → Bool) (i j : Fin 4) : Bool :=
  if i.val < j.val then !(r i j) else r j i

def typ (t : Fin 4 → Fin 4 → Bool) (i j : Fin 4) : Bool :=
  if i.val < j.val then t i j else t j i

def ctab (c012 c013 c023 c123 : Bool) (i j k : Fin 4) : Bool :=
  match i.val, j.val, k.val with
  | 0, 1, 2 => c012 | 0, 1, 3 => c013 | 0, 2, 3 => c023 | 1, 2, 3 => c123
  | _, _, _ => false

/-- Orientation of an arbitrary ordered triple. -/
def chi (c : Fin 4 → Fin 4 → Fin 4 → Bool) (i j k : Fin 4) : Bool :=
  if i.val < j.val then
    (if j.val < k.val then c i j k else if i.val < k.val then !(c i k j) else c k i j)
  else
    (if i.val < k.val then !(c j i k) else if j.val < k.val then c j k i else !(c k j i))

def all2 (p : Bool → Bool) : Bool := p false && p true

theorem all2_spec {p : Bool → Bool} (h : all2 p = true) (b : Bool) : p b = true := by
  unfold all2 at h
  cases b <;> simp_all

def imp (a b : Bool) : Bool := !a || b

theorem imp_spec {a b : Bool} (h : imp a b = true) (ha : a = true) : b = true := by
  subst ha; simpa [imp] using h

def all4 (p : Fin 4 → Bool) : Bool := p 0 && p 1 && p 2 && p 3

theorem all4_spec {p : Fin 4 → Bool} (h : all4 p = true) (i : Fin 4) : p i = true := by
  unfold all4 at h
  simp only [Bool.and_eq_true] at h
  obtain ⟨⟨⟨h0, h1⟩, h2⟩, h3⟩ := h
  match i with
  | 0 => exact h0
  | 1 => exact h1
  | 2 => exact h2
  | 3 => exact h3

/-- In a transitive 4-set the arrow order obeys the four-point rule, and no two consecutive triples are caps. -/
def concl1 (r : Fin 4 → Fin 4 → Bool) (c : Fin 4 → Fin 4 → Fin 4 → Bool) : Bool :=
  all4 fun i => all4 fun j => imp (arr r i j) <| all4 fun k => imp (arr r j k) <| imp (arr r i k) <|
    all4 fun l => imp (arr r k l) <| imp (arr r j l) <| imp (arr r i l) <|
      sigOk (chi c i j k) (chi c i j l) (chi c i k l) (chi c j k l) && (chi c i j k || chi c j k l)

/-- The base `o` of a closed walk `o => a => b => o` receives only type 2 and sends only type 1. -/
def concl2 (r t : Fin 4 → Fin 4 → Bool) : Bool :=
  all4 fun o => all4 fun a => imp (arr r o a) <| imp (!typ t o a) <| all4 fun b => imp (arr r a b) <|
    imp (arr r b o) <| imp (typ t b o) <| all4 fun p => imp (p != o) <| imp (p != a) <| imp (p != b) <|
      imp (arr r p o) (typ t p o) && imp (arr r o p) (!typ t o p)

/-- All consistent data of four points, visited with early pruning. -/
def models4 (q : (Fin 4 → Fin 4 → Bool) → (Fin 4 → Fin 4 → Bool) → (Fin 4 → Fin 4 → Fin 4 → Bool) → Bool) : Bool :=
  all2 fun e0 => all2 fun g0 => all2 fun e1 => all2 fun g1 => all2 fun r01 => all2 fun t01 =>
  imp (pairOk r01 t01 e0 g0 e1 g1) <|
  all2 fun e2 => all2 fun g2 => all2 fun r02 => all2 fun t02 => imp (pairOk r02 t02 e0 g0 e2 g2) <|
  all2 fun r12 => all2 fun t12 => imp (pairOk r12 t12 e1 g1 e2 g2) <|
  all2 fun c012 => imp (colOk r01 t01 r12 t12 c012) <|
  all2 fun e3 => all2 fun g3 => all2 fun r03 => all2 fun t03 => imp (pairOk r03 t03 e0 g0 e3 g3) <|
  all2 fun r13 => all2 fun t13 => imp (pairOk r13 t13 e1 g1 e3 g3) <|
  all2 fun c013 => imp (colOk r01 t01 r13 t13 c013) <|
  all2 fun r23 => all2 fun t23 => imp (pairOk r23 t23 e2 g2 e3 g3) <|
  all2 fun c023 => imp (colOk r02 t02 r23 t23 c023) <|
  all2 fun c123 => imp (colOk r12 t12 r23 t23 c123) <| imp (sigOk c012 c013 c023 c123) <|
    q (tab r01 r02 r03 r12 r13 r23) (tab t01 t02 t03 t12 t13 t23) (ctab c012 c013 c023 c123)

/-- Data of four points, given as functions on `Fin 4`, that satisfy all local rules. -/
structure Valid4 (e g : Fin 4 → Bool) (r t : Fin 4 → Fin 4 → Bool) (c : Fin 4 → Fin 4 → Fin 4 → Bool) : Prop where
  pair : ∀ i j : Fin 4, i < j → pairOk (r i j) (t i j) (e i) (g i) (e j) (g j) = true
  col : ∀ i j k : Fin 4, i < j → j < k → colOk (r i j) (t i j) (r j k) (t j k) (c i j k) = true
  sig : sigOk (c 0 1 2) (c 0 1 3) (c 0 2 3) (c 1 2 3) = true

theorem models4_spec {q} (h : models4 q = true) {e g r t c} (v : Valid4 e g r t c) :
    q (tab (r 0 1) (r 0 2) (r 0 3) (r 1 2) (r 1 3) (r 2 3)) (tab (t 0 1) (t 0 2) (t 0 3) (t 1 2) (t 1 3) (t 2 3))
      (ctab (c 0 1 2) (c 0 1 3) (c 0 2 3) (c 1 2 3)) = true := by
  have p (i j : Fin 4) (ij : i < j) := v.pair i j ij
  have k (i j l : Fin 4) (ij : i < j) (jl : j < l) := v.col i j l ij jl
  have h1 := imp_spec (all2_spec (all2_spec (all2_spec (all2_spec (all2_spec (all2_spec h (e 0)) (g 0)) (e 1)) (g 1))
    (r 0 1)) (t 0 1)) (p 0 1 (by decide))
  have h2 := imp_spec (all2_spec (all2_spec (all2_spec (all2_spec h1 (e 2)) (g 2)) (r 0 2)) (t 0 2)) (p 0 2 (by decide))
  have h3 := imp_spec (all2_spec (all2_spec h2 (r 1 2)) (t 1 2)) (p 1 2 (by decide))
  have h4 := imp_spec (all2_spec h3 (c 0 1 2)) (k 0 1 2 (by decide) (by decide))
  have h5 := imp_spec (all2_spec (all2_spec (all2_spec (all2_spec h4 (e 3)) (g 3)) (r 0 3)) (t 0 3)) (p 0 3 (by decide))
  have h6 := imp_spec (all2_spec (all2_spec h5 (r 1 3)) (t 1 3)) (p 1 3 (by decide))
  have h7 := imp_spec (all2_spec h6 (c 0 1 3)) (k 0 1 3 (by decide) (by decide))
  have h8 := imp_spec (all2_spec (all2_spec h7 (r 2 3)) (t 2 3)) (p 2 3 (by decide))
  have h9 := imp_spec (all2_spec h8 (c 0 2 3)) (k 0 2 3 (by decide) (by decide))
  have h10 := imp_spec (all2_spec h9 (c 1 2 3)) (k 1 2 3 (by decide) (by decide))
  exact imp_spec h10 v.sig

end OneLetter
