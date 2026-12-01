import Es7NearMiss.Check

/-!
# Kernel-evaluable checks for order types

* `memberOK`: two lists of points, the second one read in the order of a given permutation, have the
  same orientations for all ordered triples of positions (equality of the packed columns).
* `key`: an integer that does not depend on the order of the list and does not change when all
  orientations are reversed. With `N(b, c)` the number of points to the left of `b c` and
  `g(b, c) = 64 ^ N(b, c)`, it is the product of the two numbers
  `Σ_c S(c) Σ_b g(b, c) S(b)²`, `S(c) = Σ_b g(b, c)`, for `g` and for the transposed `g`, modulo
  `2 ^ 61 - 1`. Different keys certify different order types.

Core library only. The soundness proofs are in `OrderSound.lean` and `OrderTypes.lean`.
-/

namespace NearMiss

noncomputable section

/-- All columns of a list of points. -/
def colsOf (m : Nat) (L : List NP) : List Nat :=
  L.map (col (2 ^ (m + 1)) (pkMap (2 ^ (m + 1)) (fun _ => 1) L)
    (pkMap (2 ^ (m + 1)) (fun _ => 2 ^ m) L) (2 ^ m - 1)
    (pkMap (2 ^ (m + 1)) (fun _ => 2 ^ m - 1) L) (pkMap (2 ^ (m + 1)) Prod.fst L)
    (pkMap (2 ^ (m + 1)) Prod.snd L) L)

/-- Equality of lists of numbers. -/
def eqNat : List Nat → List Nat → Bool
  | [], [] => true
  | a :: l, b :: k => Nat.beq a b && eqNat l k
  | _, _ => false

/-- Pairwise distinct numbers. -/
def nodupN : List Nat → Bool
  | [] => true
  | a :: l => l.all (fun b => !(Nat.beq a b)) && nodupN l

/-- Pairwise distinct numbers, none of them in the bit mask: for small numbers. -/
def nodupB : Nat → List Nat → Bool
  | _, [] => true
  | mask, a :: l => !(Nat.testBit mask a) && nodupB (Nat.lor mask (Nat.pow 2 a)) l

/-- The points at the given positions. -/
def pick (L : List NP) (perm : List Nat) : List NP := perm.map fun i => L.getD i (0, 0)

/-- The list of `a` and the list of `b`, read in the order `perm`, have the same orientations. -/
def memberOK (m : Nat) (a b : Aux) (perm : List Nat) : Bool :=
  (Nat.blt (12 * (a.s * a.s)) (2 ^ m) && Nat.blt (12 * (b.s * b.s)) (2 ^ m)) &&
  ((Nat.blt (Nat.succ a.L.length) m && Nat.beq perm.length a.L.length) &&
  ((Nat.beq b.L.length a.L.length && nodupN perm) &&
  (perm.all (fun i => Nat.blt i b.L.length) &&
  eqNat (colsOf m a.L) (colsOf m (pick b.L perm)))))

/-- `Σ f` over a list. -/
def sumMap {α : Type} (f : α → Nat) (l : List α) : Nat :=
  @List.rec α (fun _ => Nat) 0 (fun a _ ih => Nat.add (f a) ih) l

/-- The number of points `x` of the list with a counterclockwise triple `b, c, x`. -/
def leftCount (w one hi cc px py : Nat) (b c : NP) : Nat :=
  Nat.mod (Nat.mul 2 (Nat.land
    (Nat.sub
      (Nat.add (Nat.add (Nat.mul py c.1) (Nat.mul px b.2)) (Nat.add (Nat.mul (Nat.mul b.1 c.2) one) cc))
      (Nat.add (Nat.add (Nat.mul px c.2) (Nat.mul py b.1)) (Nat.mul (Nat.mul b.2 c.1) one))) hi))
    (Nat.sub w 1)

/-- `Σ_c S(c) Σ_b g(b, c) S(b)²`, `S(c) = Σ_b g(b, c)`. -/
def digest (g : NP → NP → Nat) (L : List NP) : Nat :=
  sumMap (fun c => Nat.mul (sumMap (fun b => g b c) L) (sumMap (fun b => Nat.mul (g b c)
    (Nat.mul (sumMap (fun a => g a b) L) (sumMap (fun a => g a b) L))) L)) L

/-- The key for a given weight function. -/
def keyOf (g : NP → NP → Nat) (L : List NP) : Nat :=
  Nat.mod (Nat.mul (digest g L) (digest (fun b c => g c b) L)) 2305843009213693951

/-- The key, evaluated with packed numbers. -/
def key (m : Nat) (L : List NP) : Nat :=
  keyOf (fun b c => Nat.pow 64 (leftCount (2 ^ (m + 1)) (pkMap (2 ^ (m + 1)) (fun _ => 1) L)
    (pkMap (2 ^ (m + 1)) (fun _ => 2 ^ m) L) (pkMap (2 ^ (m + 1)) (fun _ => 2 ^ m - 1) L)
    (pkMap (2 ^ (m + 1)) Prod.fst L) (pkMap (2 ^ (m + 1)) Prod.snd L) b c)) L

end

/-! ## Lists -/

/-- A member of a class: its record, the record of the representative, a field width and the
permutation of positions. -/
structure Member where
  r : Record
  a : Aux
  s : Record
  b : Aux
  m : Nat
  perm : List Nat

theorem members_nil : ∀ q ∈ ([] : List Member), memberOK q.m q.a q.b q.perm = true := by simp

theorem members_cons {r s : Record} {a b : Aux} {m : Nat} {perm : List Nat} {l : List Member}
    (h : memberOK m a b perm = true) (t : ∀ q ∈ l, memberOK q.m q.a q.b q.perm = true) :
    ∀ q ∈ (⟨r, a, s, b, m, perm⟩ : Member) :: l, memberOK q.m q.a q.b q.perm = true := by
  intro q hq
  rcases List.mem_cons.mp hq with rfl | hq
  · exact h
  · exact t q hq

theorem members_append {k l : List Member} (h : ∀ q ∈ k, memberOK q.m q.a q.b q.perm = true)
    (t : ∀ q ∈ l, memberOK q.m q.a q.b q.perm = true) :
    ∀ q ∈ k ++ l, memberOK q.m q.a q.b q.perm = true := by
  intro q hq
  rcases List.mem_append.mp hq with hq | hq
  · exact h q hq
  · exact t q hq

theorem keys_nil : ∀ q ∈ ([] : List ((Record × Aux) × Nat)),
    Nat.beq (key q.1.2.m q.1.2.L) q.2 = true := by simp

theorem keys_cons {r : Record} {a : Aux} {k : Nat} {l : List ((Record × Aux) × Nat)}
    (h : Nat.beq (key a.m a.L) k = true) (t : ∀ q ∈ l, Nat.beq (key q.1.2.m q.1.2.L) q.2 = true) :
    ∀ q ∈ ((r, a), k) :: l, Nat.beq (key q.1.2.m q.1.2.L) q.2 = true := by
  intro q hq
  rcases List.mem_cons.mp hq with rfl | hq
  · exact h
  · exact t q hq

theorem keys_append {k l : List ((Record × Aux) × Nat)}
    (h : ∀ q ∈ k, Nat.beq (key q.1.2.m q.1.2.L) q.2 = true)
    (t : ∀ q ∈ l, Nat.beq (key q.1.2.m q.1.2.L) q.2 = true) :
    ∀ q ∈ k ++ l, Nat.beq (key q.1.2.m q.1.2.L) q.2 = true := by
  intro q hq
  rcases List.mem_append.mp hq with hq | hq
  · exact h q hq
  · exact t q hq

end NearMiss
