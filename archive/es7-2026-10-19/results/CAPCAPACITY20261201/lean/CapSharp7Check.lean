import CapSharp7Data

/-!
# Sharpness: integer checks

All checks on the twenty-four integer points, evaluated by the kernel (`decide +kernel`). No Mathlib import.
-/

set_option maxRecDepth 100000

namespace ErdosSzekeres.CapOrbit.Sharp7

def P2 (i : Nat) : Int × Int := pts.getD i (0, 0)

/-- twice the signed area -/
def ori (p q r : Int × Int) : Int := (q.1 - p.1) * (r.2 - p.2) - (q.2 - p.2) * (r.1 - p.1)

/-- the rotation in the oblique basis -/
def rotI (p : Int × Int) : Int × Int := (-p.2, p.1 - p.2)

def every (n : Nat) (p : Nat → Bool) : Bool := (List.range n).all p

theorem every_of_lt {n i : Nat} {p : Nat → Bool} (h : every n p = true) (hi : i < n) : p i = true :=
  List.all_eq_true.mp h i (List.mem_range.mpr hi)

def signAt (i j k : Nat) : Bool := Nat.testBit signBits (k * (k - 1) * (k - 2) / 6 + j * (j - 1) / 2 + i)

def entry (d i : Nat) : Nat := (d >>> (4 * i)) % 16

def height (v : Bool) (h i j : Nat) : Nat :=
  entry heightBits (2 * ((j - 1) * j * (j + 1) / 6 + i * (i + 1) / 2 + h) + v.toNat)

def endpoint (v : Bool) (h j : Nat) : Nat := entry endBits (2 * (24 * h + j) + v.toNat)

def matching (i j k : Nat) : Bool :=
  if signAt i j k then decide (0 < ori (P2 i) (P2 j) (P2 k)) else decide (ori (P2 i) (P2 j) (P2 k) < 0)

theorem signs_checked : every 24 (fun k => every k fun j => every j fun i => matching i j k) = true := by
  decide +kernel

theorem xs_checked : every 24 (fun j => every j fun i => decide ((P2 i).1 < (P2 j).1)) = true := by
  decide +kernel

theorem rot_checked : every 24 (fun i => decide (rotI (P2 i) = P2 (rotIdx.getD i 0) ∧ rotIdx.getD i 0 < 24)) = true := by
  decide +kernel

def pairsOK : Bool := every 24 fun j => every j fun h => decide (2 ≤ height false h h j ∧ 2 ≤ height true h h j)

theorem pairs_checked : pairsOK = true := by decide +kernel

def steps (k : Nat) : Bool := every k fun j => every j fun i =>
  let v := signAt i j k
  every (i + 1) fun h => decide (height v h i j = 0 ∨ height v h i j + 1 ≤ height v h j k)

theorem steps_checked : every 24 steps = true := by decide +kernel

def ends (j : Nat) : Bool := every j fun i => every (i + 1) fun h =>
  decide (height false h i j ≤ endpoint false h j ∧ height true h i j ≤ endpoint true h j)

theorem ends_checked : every 24 ends = true := by decide +kernel

theorem totals_checked : every 24 (fun e => every e fun h =>
    decide (endpoint true h e + endpoint false h e ≤ 8)) = true := by decide +kernel

/-- indices of the generators: seven incomparable orbits and the orbit containing them -/
def idxS : List Nat := [22, 19, 21, 20, 18, 16, 17]
def idxY : Nat := 23

def tri3 (p x : Int × Int) : Bool :=
  decide (0 < ori p (rotI p) x ∧ 0 < ori p (rotI p) (rotI x) ∧ 0 < ori p (rotI p) (rotI (rotI x)))

def out3 (p x : Int × Int) : Bool :=
  decide (0 < ori p x (rotI p) ∨ 0 < ori p (rotI x) (rotI p) ∨ 0 < ori p (rotI (rotI x)) (rotI p))

def insideOK : Bool := every 7 fun m => tri3 (P2 idxY) (P2 (idxS.getD m 0)) && decide (idxS.getD m 0 < 24)

theorem inside_checked : insideOK = true := by decide +kernel

def outOK : Bool := every 7 fun m => every 7 fun k => m == k || out3 (P2 (idxS.getD m 0)) (P2 (idxS.getD k 0))

theorem out_checked : outOK = true := by decide +kernel

def ncOK : Bool := decide (0 < ori (0, 0) (P2 idxY) (rotI (P2 idxY))) && every 7 fun m =>
  decide (0 < ori (0, 0) (P2 (idxS.getD m 0)) (rotI (P2 (idxS.getD m 0))))

theorem nc_checked : ncOK = true := by decide +kernel

theorem idx_distinct : ∀ m n : Fin 7, m ≠ n → P2 (idxS.getD m 0) ≠ P2 (idxS.getD n 0) := by decide +kernel

end ErdosSzekeres.CapOrbit.Sharp7
