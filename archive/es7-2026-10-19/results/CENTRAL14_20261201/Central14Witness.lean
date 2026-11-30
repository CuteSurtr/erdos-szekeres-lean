import Mathlib.Data.Real.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

set_option maxRecDepth 100000
set_option maxHeartbeats 0

/- Finite uniform rank-three sign tests and central nonrealizability.
   Every finite check below uses kernel reduction via `decide`.
   No native_decide or external SAT verdict is used.
   Source SHA256: 582a8c319140f3e9ec539428e65c50947d88d895f16e5d4f43ff4e0c50f2a8e0 -/

namespace Central14Witness

def positiveMasks : Array Nat := #[
  35137658206590185488805814739339793244345056444793476415488, 36713075975235039914391834124257660109726847636623264317592, 35113136781266591675633641687492627332838340737014717890490, 36725336688261855461943612856592906046596132054362375602304, 36774475319331213833493234507627089604726270156057612533896, 34916979222027823373646891410945212154874943705066739476890, 3639992605328915148269717981996074498193379952931323838, 49427530458740902748479413930370217140584861809801517481984, 35143804276986568694979857127570792159290743409474420474010, 6672869012807731904581491913266575826435000592585517317562, 395384130151714950323278011158400465832510156296365160890, 36872560696375073558161044822076604129354117001544015937946, 9807971651541182113541906956166345351171975995889975437754, 933493258699966756997114310666534997176310778825148826
]

def chi (a b c : Nat) : Int :=
  if a == b || a == c || b == c then 0
  else if (positiveMasks[a]!).testBit (b * 14 + c) then 1 else -1
def points : List Nat := List.range 14

def choose (k : Nat) (xs : List Nat) : List (List Nat) :=
  match k, xs with
  | 0, _ => [[]]
  | _ + 1, [] => []
  | k + 1, x :: xs => (choose k xs).map (x :: ·) ++ choose (k + 1) xs
termination_by structural xs

def uniformCheck : Bool := (choose 3 points).all fun q => chi q[0]! q[1]! q[2]! != 0

def alternatingCheck : Bool := points.all fun a => points.all fun b => points.all fun c =>
  if a == b || a == c || b == c then chi a b c == 0
  else chi a b c == -chi b a c && chi a b c == chi b c a

def acyclicCheck : Bool := (choose 4 points).all fun q =>
  let a := q[0]!; let b := q[1]!; let c := q[2]!; let d := q[3]!
  let circuit := [chi b c d, -chi a c d, chi a b d, -chi a b c]
  circuit.any (· > 0) && circuit.any (· < 0)

def gpCheck : Bool := points.all fun a =>
  (choose 4 (points.filter (· != a))).all fun q =>
    let b := q[0]!; let c := q[1]!; let d := q[2]!; let e := q[3]!
    let products := [chi a b c * chi a d e, -(chi a b d * chi a c e), chi a b e * chi a c d]
    products.any (· > 0) && products.any (· < 0)

def centralCheck : Bool := (choose 3 points).all fun q =>
  chi q[0]! q[1]! q[2]! == chi (13-q[0]!) (13-q[1]!) (13-q[2]!)

def convexFour (q : List Nat) : Bool :=
  let a := q[0]!; let b := q[1]!; let c := q[2]!; let d := q[3]!
  chi a b c * chi a b d * chi a c d * chi b c d == 1

def noSevenCheck : Bool := (choose 7 points).all fun q =>
  (choose 4 q).any fun r => !(convexFour r)

theorem triples_count : (choose 3 points).length = 364 := by decide
#print axioms triples_count
theorem seven_sets_count : (choose 7 points).length = 3432 := by decide
#print axioms seven_sets_count
theorem uniform_checked : uniformCheck = true := by decide
#print axioms uniform_checked
theorem alternating_checked : alternatingCheck = true := by decide
#print axioms alternating_checked
theorem acyclic_checked : acyclicCheck = true := by decide
#print axioms acyclic_checked
theorem gp_checked : gpCheck = true := by decide
#print axioms gp_checked
theorem central_checked : centralCheck = true := by decide
#print axioms central_checked
theorem no_seven_checked : noSevenCheck = true := by decide
#print axioms no_seven_checked

def area (a b c : ℝ × ℝ) : ℝ :=
  (b.1-a.1)*(c.2-a.2) - (b.2-a.2)*(c.1-a.1)

def Realizes (p : Fin 14 → ℝ × ℝ) : Prop :=
  ∀ i j k : Fin 14, i < j → j < k →
    if chi i j k > 0 then 0 < area (p i) (p j) (p k)
    else area (p i) (p j) (p k) < 0

theorem area_identity (u0 u1 u2 u3 u4 u5 u6 : ℝ × ℝ) :
    (area u0 u5 (-u1)) +
    (area u0 (-u5) (-u2)) +
    (area u1 u2 u6) +
    (area u1 u4 (-u6)) +
    (area u2 u5 u6) +
    (area u2 (-u4) (-u3)) +
    (area u3 u5 (-u4)) +
    -(area u0 u1 u4) +
    -(area u0 u2 (-u4)) +
    -(area u1 u2 u3) +
    -(area u1 u5 (-u3)) +
    -(area u4 u5 u6) = 0 := by
  dsimp [area]
  ring

theorem no_central_realization (u0 u1 u2 u3 u4 u5 u6 : ℝ × ℝ) :
    ¬ Realizes ![u0,u1,u2,u3,u4,u5,u6,-u6,-u5,-u4,-u3,-u2,-u1,-u0] := by
  intro h
  have h0 : 0 < area u0 u5 (-u1) :=
    h 0 5 12 (by decide) (by decide)
  have h1 : 0 < area u0 (-u5) (-u2) :=
    h 0 8 11 (by decide) (by decide)
  have h2 : 0 < area u1 u2 u6 :=
    h 1 2 6 (by decide) (by decide)
  have h3 : 0 < area u1 u4 (-u6) :=
    h 1 4 7 (by decide) (by decide)
  have h4 : 0 < area u2 u5 u6 :=
    h 2 5 6 (by decide) (by decide)
  have h5 : 0 < area u2 (-u4) (-u3) :=
    h 2 9 10 (by decide) (by decide)
  have h6 : 0 < area u3 u5 (-u4) :=
    h 3 5 9 (by decide) (by decide)
  have h7 : area u0 u1 u4 < 0 :=
    h 0 1 4 (by decide) (by decide)
  have h8 : area u0 u2 (-u4) < 0 :=
    h 0 2 9 (by decide) (by decide)
  have h9 : area u1 u2 u3 < 0 :=
    h 1 2 3 (by decide) (by decide)
  have h10 : area u1 u5 (-u3) < 0 :=
    h 1 5 10 (by decide) (by decide)
  have h11 : area u4 u5 u6 < 0 :=
    h 4 5 6 (by decide) (by decide)
  have hsum := area_identity u0 u1 u2 u3 u4 u5 u6
  linarith [hsum]

theorem area_translate (z a b c : ℝ × ℝ) :
    area (z+a) (z+b) (z+c) = area a b c := by
  dsimp [area]
  ring

theorem no_translated_central_realization (z u0 u1 u2 u3 u4 u5 u6 : ℝ × ℝ) :
    ¬ Realizes (fun i => z + ![u0,u1,u2,u3,u4,u5,u6,-u6,-u5,-u4,-u3,-u2,-u1,-u0] i) := by
  intro h
  apply no_central_realization u0 u1 u2 u3 u4 u5 u6
  intro i j k hij hjk
  simpa only [area_translate] using h i j k hij hjk

theorem finite_checks : uniformCheck = true ∧ alternatingCheck = true ∧
    acyclicCheck = true ∧ gpCheck = true ∧ centralCheck = true ∧ noSevenCheck = true :=
  ⟨uniform_checked, alternating_checked, acyclic_checked, gp_checked, central_checked, no_seven_checked⟩

#print axioms no_translated_central_realization
#print axioms finite_checks

#print axioms uniform_checked
#print axioms alternating_checked
#print axioms acyclic_checked
#print axioms gp_checked
#print axioms central_checked
#print axioms no_seven_checked
#print axioms no_central_realization

/- Ordinary nonrealizability: exact 50-term biquadratic certificate.
   Every determinant identity is proved by ring; logarithms convert
   strict product inequalities into a cancelling positive sum. -/
theorem no_realization (p : Fin 14 → ℝ × ℝ) : ¬ Realizes p := by
  intro h
  let b0_1_2 : ℝ := area (p 0) (p 1) (p 2)
  have hb0_1_2 : 0 < b0_1_2 := by
    exact h 0 1 2 (by decide) (by decide)
  let b0_1_3 : ℝ := -(area (p 0) (p 1) (p 3))
  have hb0_1_3 : 0 < b0_1_3 := by
    exact neg_pos.mpr (h 0 1 3 (by decide) (by decide))
  let b0_1_4 : ℝ := -(area (p 0) (p 1) (p 4))
  have hb0_1_4 : 0 < b0_1_4 := by
    exact neg_pos.mpr (h 0 1 4 (by decide) (by decide))
  let b0_1_5 : ℝ := area (p 0) (p 1) (p 5)
  have hb0_1_5 : 0 < b0_1_5 := by
    exact h 0 1 5 (by decide) (by decide)
  let b0_1_7 : ℝ := -(area (p 0) (p 1) (p 7))
  have hb0_1_7 : 0 < b0_1_7 := by
    exact neg_pos.mpr (h 0 1 7 (by decide) (by decide))
  let b0_1_8 : ℝ := area (p 0) (p 1) (p 8)
  have hb0_1_8 : 0 < b0_1_8 := by
    exact h 0 1 8 (by decide) (by decide)
  let b0_1_9 : ℝ := area (p 0) (p 1) (p 9)
  have hb0_1_9 : 0 < b0_1_9 := by
    exact h 0 1 9 (by decide) (by decide)
  let b0_1_11 : ℝ := area (p 0) (p 1) (p 11)
  have hb0_1_11 : 0 < b0_1_11 := by
    exact h 0 1 11 (by decide) (by decide)
  let b0_2_3 : ℝ := -(area (p 0) (p 2) (p 3))
  have hb0_2_3 : 0 < b0_2_3 := by
    exact neg_pos.mpr (h 0 2 3 (by decide) (by decide))
  let b0_2_5 : ℝ := -(area (p 0) (p 2) (p 5))
  have hb0_2_5 : 0 < b0_2_5 := by
    exact neg_pos.mpr (h 0 2 5 (by decide) (by decide))
  let b0_2_6 : ℝ := area (p 0) (p 2) (p 6)
  have hb0_2_6 : 0 < b0_2_6 := by
    exact h 0 2 6 (by decide) (by decide)
  let b0_2_7 : ℝ := -(area (p 0) (p 2) (p 7))
  have hb0_2_7 : 0 < b0_2_7 := by
    exact neg_pos.mpr (h 0 2 7 (by decide) (by decide))
  let b0_2_9 : ℝ := -(area (p 0) (p 2) (p 9))
  have hb0_2_9 : 0 < b0_2_9 := by
    exact neg_pos.mpr (h 0 2 9 (by decide) (by decide))
  let b0_2_10 : ℝ := -(area (p 0) (p 2) (p 10))
  have hb0_2_10 : 0 < b0_2_10 := by
    exact neg_pos.mpr (h 0 2 10 (by decide) (by decide))
  let b0_3_5 : ℝ := area (p 0) (p 3) (p 5)
  have hb0_3_5 : 0 < b0_3_5 := by
    exact h 0 3 5 (by decide) (by decide)
  let b0_3_6 : ℝ := area (p 0) (p 3) (p 6)
  have hb0_3_6 : 0 < b0_3_6 := by
    exact h 0 3 6 (by decide) (by decide)
  let b0_3_7 : ℝ := -(area (p 0) (p 3) (p 7))
  have hb0_3_7 : 0 < b0_3_7 := by
    exact neg_pos.mpr (h 0 3 7 (by decide) (by decide))
  let b0_3_8 : ℝ := area (p 0) (p 3) (p 8)
  have hb0_3_8 : 0 < b0_3_8 := by
    exact h 0 3 8 (by decide) (by decide)
  let b0_3_9 : ℝ := area (p 0) (p 3) (p 9)
  have hb0_3_9 : 0 < b0_3_9 := by
    exact h 0 3 9 (by decide) (by decide)
  let b0_3_10 : ℝ := area (p 0) (p 3) (p 10)
  have hb0_3_10 : 0 < b0_3_10 := by
    exact h 0 3 10 (by decide) (by decide)
  let b0_3_11 : ℝ := area (p 0) (p 3) (p 11)
  have hb0_3_11 : 0 < b0_3_11 := by
    exact h 0 3 11 (by decide) (by decide)
  let b0_3_12 : ℝ := area (p 0) (p 3) (p 12)
  have hb0_3_12 : 0 < b0_3_12 := by
    exact h 0 3 12 (by decide) (by decide)
  let b0_3_13 : ℝ := area (p 0) (p 3) (p 13)
  have hb0_3_13 : 0 < b0_3_13 := by
    exact h 0 3 13 (by decide) (by decide)
  let b0_4_5 : ℝ := area (p 0) (p 4) (p 5)
  have hb0_4_5 : 0 < b0_4_5 := by
    exact h 0 4 5 (by decide) (by decide)
  let b0_5_6 : ℝ := area (p 0) (p 5) (p 6)
  have hb0_5_6 : 0 < b0_5_6 := by
    exact h 0 5 6 (by decide) (by decide)
  let b0_5_7 : ℝ := -(area (p 0) (p 5) (p 7))
  have hb0_5_7 : 0 < b0_5_7 := by
    exact neg_pos.mpr (h 0 5 7 (by decide) (by decide))
  let b0_5_12 : ℝ := area (p 0) (p 5) (p 12)
  have hb0_5_12 : 0 < b0_5_12 := by
    exact h 0 5 12 (by decide) (by decide)
  let b0_5_13 : ℝ := -(area (p 0) (p 5) (p 13))
  have hb0_5_13 : 0 < b0_5_13 := by
    exact neg_pos.mpr (h 0 5 13 (by decide) (by decide))
  let b0_6_7 : ℝ := -(area (p 0) (p 6) (p 7))
  have hb0_6_7 : 0 < b0_6_7 := by
    exact neg_pos.mpr (h 0 6 7 (by decide) (by decide))
  let b0_6_9 : ℝ := -(area (p 0) (p 6) (p 9))
  have hb0_6_9 : 0 < b0_6_9 := by
    exact neg_pos.mpr (h 0 6 9 (by decide) (by decide))
  let b0_7_8 : ℝ := area (p 0) (p 7) (p 8)
  have hb0_7_8 : 0 < b0_7_8 := by
    exact h 0 7 8 (by decide) (by decide)
  let b0_7_9 : ℝ := area (p 0) (p 7) (p 9)
  have hb0_7_9 : 0 < b0_7_9 := by
    exact h 0 7 9 (by decide) (by decide)
  let b0_7_10 : ℝ := area (p 0) (p 7) (p 10)
  have hb0_7_10 : 0 < b0_7_10 := by
    exact h 0 7 10 (by decide) (by decide)
  let b0_7_11 : ℝ := area (p 0) (p 7) (p 11)
  have hb0_7_11 : 0 < b0_7_11 := by
    exact h 0 7 11 (by decide) (by decide)
  let b0_7_12 : ℝ := area (p 0) (p 7) (p 12)
  have hb0_7_12 : 0 < b0_7_12 := by
    exact h 0 7 12 (by decide) (by decide)
  let b0_7_13 : ℝ := area (p 0) (p 7) (p 13)
  have hb0_7_13 : 0 < b0_7_13 := by
    exact h 0 7 13 (by decide) (by decide)
  let b0_8_11 : ℝ := area (p 0) (p 8) (p 11)
  have hb0_8_11 : 0 < b0_8_11 := by
    exact h 0 8 11 (by decide) (by decide)
  let b0_9_10 : ℝ := -(area (p 0) (p 9) (p 10))
  have hb0_9_10 : 0 < b0_9_10 := by
    exact neg_pos.mpr (h 0 9 10 (by decide) (by decide))
  let b0_10_12 : ℝ := -(area (p 0) (p 10) (p 12))
  have hb0_10_12 : 0 < b0_10_12 := by
    exact neg_pos.mpr (h 0 10 12 (by decide) (by decide))
  let b0_11_13 : ℝ := area (p 0) (p 11) (p 13)
  have hb0_11_13 : 0 < b0_11_13 := by
    exact h 0 11 13 (by decide) (by decide)
  let b1_2_3 : ℝ := -(area (p 1) (p 2) (p 3))
  have hb1_2_3 : 0 < b1_2_3 := by
    exact neg_pos.mpr (h 1 2 3 (by decide) (by decide))
  let b1_2_4 : ℝ := -(area (p 1) (p 2) (p 4))
  have hb1_2_4 : 0 < b1_2_4 := by
    exact neg_pos.mpr (h 1 2 4 (by decide) (by decide))
  let b1_2_5 : ℝ := -(area (p 1) (p 2) (p 5))
  have hb1_2_5 : 0 < b1_2_5 := by
    exact neg_pos.mpr (h 1 2 5 (by decide) (by decide))
  let b1_2_6 : ℝ := area (p 1) (p 2) (p 6)
  have hb1_2_6 : 0 < b1_2_6 := by
    exact h 1 2 6 (by decide) (by decide)
  let b1_2_7 : ℝ := -(area (p 1) (p 2) (p 7))
  have hb1_2_7 : 0 < b1_2_7 := by
    exact neg_pos.mpr (h 1 2 7 (by decide) (by decide))
  let b1_2_9 : ℝ := -(area (p 1) (p 2) (p 9))
  have hb1_2_9 : 0 < b1_2_9 := by
    exact neg_pos.mpr (h 1 2 9 (by decide) (by decide))
  let b1_2_10 : ℝ := -(area (p 1) (p 2) (p 10))
  have hb1_2_10 : 0 < b1_2_10 := by
    exact neg_pos.mpr (h 1 2 10 (by decide) (by decide))
  let b1_2_11 : ℝ := -(area (p 1) (p 2) (p 11))
  have hb1_2_11 : 0 < b1_2_11 := by
    exact neg_pos.mpr (h 1 2 11 (by decide) (by decide))
  let b1_2_12 : ℝ := -(area (p 1) (p 2) (p 12))
  have hb1_2_12 : 0 < b1_2_12 := by
    exact neg_pos.mpr (h 1 2 12 (by decide) (by decide))
  let b1_3_4 : ℝ := area (p 1) (p 3) (p 4)
  have hb1_3_4 : 0 < b1_3_4 := by
    exact h 1 3 4 (by decide) (by decide)
  let b1_3_5 : ℝ := area (p 1) (p 3) (p 5)
  have hb1_3_5 : 0 < b1_3_5 := by
    exact h 1 3 5 (by decide) (by decide)
  let b1_3_6 : ℝ := area (p 1) (p 3) (p 6)
  have hb1_3_6 : 0 < b1_3_6 := by
    exact h 1 3 6 (by decide) (by decide)
  let b1_3_7 : ℝ := area (p 1) (p 3) (p 7)
  have hb1_3_7 : 0 < b1_3_7 := by
    exact h 1 3 7 (by decide) (by decide)
  let b1_3_9 : ℝ := area (p 1) (p 3) (p 9)
  have hb1_3_9 : 0 < b1_3_9 := by
    exact h 1 3 9 (by decide) (by decide)
  let b1_4_5 : ℝ := area (p 1) (p 4) (p 5)
  have hb1_4_5 : 0 < b1_4_5 := by
    exact h 1 4 5 (by decide) (by decide)
  let b1_4_6 : ℝ := area (p 1) (p 4) (p 6)
  have hb1_4_6 : 0 < b1_4_6 := by
    exact h 1 4 6 (by decide) (by decide)
  let b1_4_7 : ℝ := area (p 1) (p 4) (p 7)
  have hb1_4_7 : 0 < b1_4_7 := by
    exact h 1 4 7 (by decide) (by decide)
  let b1_4_8 : ℝ := area (p 1) (p 4) (p 8)
  have hb1_4_8 : 0 < b1_4_8 := by
    exact h 1 4 8 (by decide) (by decide)
  let b1_4_9 : ℝ := area (p 1) (p 4) (p 9)
  have hb1_4_9 : 0 < b1_4_9 := by
    exact h 1 4 9 (by decide) (by decide)
  let b1_4_10 : ℝ := area (p 1) (p 4) (p 10)
  have hb1_4_10 : 0 < b1_4_10 := by
    exact h 1 4 10 (by decide) (by decide)
  let b1_4_11 : ℝ := area (p 1) (p 4) (p 11)
  have hb1_4_11 : 0 < b1_4_11 := by
    exact h 1 4 11 (by decide) (by decide)
  let b1_4_12 : ℝ := area (p 1) (p 4) (p 12)
  have hb1_4_12 : 0 < b1_4_12 := by
    exact h 1 4 12 (by decide) (by decide)
  let b1_4_13 : ℝ := area (p 1) (p 4) (p 13)
  have hb1_4_13 : 0 < b1_4_13 := by
    exact h 1 4 13 (by decide) (by decide)
  let b1_5_6 : ℝ := area (p 1) (p 5) (p 6)
  have hb1_5_6 : 0 < b1_5_6 := by
    exact h 1 5 6 (by decide) (by decide)
  let b1_5_7 : ℝ := -(area (p 1) (p 5) (p 7))
  have hb1_5_7 : 0 < b1_5_7 := by
    exact neg_pos.mpr (h 1 5 7 (by decide) (by decide))
  let b1_5_9 : ℝ := area (p 1) (p 5) (p 9)
  have hb1_5_9 : 0 < b1_5_9 := by
    exact h 1 5 9 (by decide) (by decide)
  let b1_5_10 : ℝ := -(area (p 1) (p 5) (p 10))
  have hb1_5_10 : 0 < b1_5_10 := by
    exact neg_pos.mpr (h 1 5 10 (by decide) (by decide))
  let b1_5_11 : ℝ := -(area (p 1) (p 5) (p 11))
  have hb1_5_11 : 0 < b1_5_11 := by
    exact neg_pos.mpr (h 1 5 11 (by decide) (by decide))
  let b1_5_13 : ℝ := -(area (p 1) (p 5) (p 13))
  have hb1_5_13 : 0 < b1_5_13 := by
    exact neg_pos.mpr (h 1 5 13 (by decide) (by decide))
  let b1_6_7 : ℝ := -(area (p 1) (p 6) (p 7))
  have hb1_6_7 : 0 < b1_6_7 := by
    exact neg_pos.mpr (h 1 6 7 (by decide) (by decide))
  let b1_7_8 : ℝ := area (p 1) (p 7) (p 8)
  have hb1_7_8 : 0 < b1_7_8 := by
    exact h 1 7 8 (by decide) (by decide)
  let b1_7_9 : ℝ := area (p 1) (p 7) (p 9)
  have hb1_7_9 : 0 < b1_7_9 := by
    exact h 1 7 9 (by decide) (by decide)
  let b1_7_10 : ℝ := area (p 1) (p 7) (p 10)
  have hb1_7_10 : 0 < b1_7_10 := by
    exact h 1 7 10 (by decide) (by decide)
  let b1_7_11 : ℝ := area (p 1) (p 7) (p 11)
  have hb1_7_11 : 0 < b1_7_11 := by
    exact h 1 7 11 (by decide) (by decide)
  let b1_7_12 : ℝ := area (p 1) (p 7) (p 12)
  have hb1_7_12 : 0 < b1_7_12 := by
    exact h 1 7 12 (by decide) (by decide)
  let b1_7_13 : ℝ := area (p 1) (p 7) (p 13)
  have hb1_7_13 : 0 < b1_7_13 := by
    exact h 1 7 13 (by decide) (by decide)
  let b1_8_12 : ℝ := area (p 1) (p 8) (p 12)
  have hb1_8_12 : 0 < b1_8_12 := by
    exact h 1 8 12 (by decide) (by decide)
  let b1_8_13 : ℝ := -(area (p 1) (p 8) (p 13))
  have hb1_8_13 : 0 < b1_8_13 := by
    exact neg_pos.mpr (h 1 8 13 (by decide) (by decide))
  let b1_9_11 : ℝ := -(area (p 1) (p 9) (p 11))
  have hb1_9_11 : 0 < b1_9_11 := by
    exact neg_pos.mpr (h 1 9 11 (by decide) (by decide))
  let b1_10_12 : ℝ := -(area (p 1) (p 10) (p 12))
  have hb1_10_12 : 0 < b1_10_12 := by
    exact neg_pos.mpr (h 1 10 12 (by decide) (by decide))
  let b1_11_13 : ℝ := area (p 1) (p 11) (p 13)
  have hb1_11_13 : 0 < b1_11_13 := by
    exact h 1 11 13 (by decide) (by decide)
  let b2_3_4 : ℝ := area (p 2) (p 3) (p 4)
  have hb2_3_4 : 0 < b2_3_4 := by
    exact h 2 3 4 (by decide) (by decide)
  let b2_3_5 : ℝ := area (p 2) (p 3) (p 5)
  have hb2_3_5 : 0 < b2_3_5 := by
    exact h 2 3 5 (by decide) (by decide)
  let b2_3_6 : ℝ := area (p 2) (p 3) (p 6)
  have hb2_3_6 : 0 < b2_3_6 := by
    exact h 2 3 6 (by decide) (by decide)
  let b2_3_7 : ℝ := area (p 2) (p 3) (p 7)
  have hb2_3_7 : 0 < b2_3_7 := by
    exact h 2 3 7 (by decide) (by decide)
  let b2_3_9 : ℝ := area (p 2) (p 3) (p 9)
  have hb2_3_9 : 0 < b2_3_9 := by
    exact h 2 3 9 (by decide) (by decide)
  let b2_4_5 : ℝ := area (p 2) (p 4) (p 5)
  have hb2_4_5 : 0 < b2_4_5 := by
    exact h 2 4 5 (by decide) (by decide)
  let b2_4_11 : ℝ := area (p 2) (p 4) (p 11)
  have hb2_4_11 : 0 < b2_4_11 := by
    exact h 2 4 11 (by decide) (by decide)
  let b2_5_6 : ℝ := area (p 2) (p 5) (p 6)
  have hb2_5_6 : 0 < b2_5_6 := by
    exact h 2 5 6 (by decide) (by decide)
  let b2_5_9 : ℝ := area (p 2) (p 5) (p 9)
  have hb2_5_9 : 0 < b2_5_9 := by
    exact h 2 5 9 (by decide) (by decide)
  let b2_5_12 : ℝ := area (p 2) (p 5) (p 12)
  have hb2_5_12 : 0 < b2_5_12 := by
    exact h 2 5 12 (by decide) (by decide)
  let b2_5_13 : ℝ := -(area (p 2) (p 5) (p 13))
  have hb2_5_13 : 0 < b2_5_13 := by
    exact neg_pos.mpr (h 2 5 13 (by decide) (by decide))
  let b2_6_9 : ℝ := -(area (p 2) (p 6) (p 9))
  have hb2_6_9 : 0 < b2_6_9 := by
    exact neg_pos.mpr (h 2 6 9 (by decide) (by decide))
  let b2_6_10 : ℝ := -(area (p 2) (p 6) (p 10))
  have hb2_6_10 : 0 < b2_6_10 := by
    exact neg_pos.mpr (h 2 6 10 (by decide) (by decide))
  let b2_6_12 : ℝ := -(area (p 2) (p 6) (p 12))
  have hb2_6_12 : 0 < b2_6_12 := by
    exact neg_pos.mpr (h 2 6 12 (by decide) (by decide))
  let b2_9_10 : ℝ := area (p 2) (p 9) (p 10)
  have hb2_9_10 : 0 < b2_9_10 := by
    exact h 2 9 10 (by decide) (by decide)
  let b2_9_12 : ℝ := -(area (p 2) (p 9) (p 12))
  have hb2_9_12 : 0 < b2_9_12 := by
    exact neg_pos.mpr (h 2 9 12 (by decide) (by decide))
  let b3_4_5 : ℝ := area (p 3) (p 4) (p 5)
  have hb3_4_5 : 0 < b3_4_5 := by
    exact h 3 4 5 (by decide) (by decide)
  let b3_4_11 : ℝ := -(area (p 3) (p 4) (p 11))
  have hb3_4_11 : 0 < b3_4_11 := by
    exact neg_pos.mpr (h 3 4 11 (by decide) (by decide))
  let b3_5_6 : ℝ := area (p 3) (p 5) (p 6)
  have hb3_5_6 : 0 < b3_5_6 := by
    exact h 3 5 6 (by decide) (by decide)
  let b3_5_7 : ℝ := -(area (p 3) (p 5) (p 7))
  have hb3_5_7 : 0 < b3_5_7 := by
    exact neg_pos.mpr (h 3 5 7 (by decide) (by decide))
  let b3_5_9 : ℝ := area (p 3) (p 5) (p 9)
  have hb3_5_9 : 0 < b3_5_9 := by
    exact h 3 5 9 (by decide) (by decide)
  let b3_5_11 : ℝ := -(area (p 3) (p 5) (p 11))
  have hb3_5_11 : 0 < b3_5_11 := by
    exact neg_pos.mpr (h 3 5 11 (by decide) (by decide))
  let b3_5_13 : ℝ := -(area (p 3) (p 5) (p 13))
  have hb3_5_13 : 0 < b3_5_13 := by
    exact neg_pos.mpr (h 3 5 13 (by decide) (by decide))
  let b3_6_7 : ℝ := -(area (p 3) (p 6) (p 7))
  have hb3_6_7 : 0 < b3_6_7 := by
    exact neg_pos.mpr (h 3 6 7 (by decide) (by decide))
  let b3_6_9 : ℝ := -(area (p 3) (p 6) (p 9))
  have hb3_6_9 : 0 < b3_6_9 := by
    exact neg_pos.mpr (h 3 6 9 (by decide) (by decide))
  let b3_7_9 : ℝ := area (p 3) (p 7) (p 9)
  have hb3_7_9 : 0 < b3_7_9 := by
    exact h 3 7 9 (by decide) (by decide)
  let b4_5_6 : ℝ := -(area (p 4) (p 5) (p 6))
  have hb4_5_6 : 0 < b4_5_6 := by
    exact neg_pos.mpr (h 4 5 6 (by decide) (by decide))
  let b4_5_10 : ℝ := -(area (p 4) (p 5) (p 10))
  have hb4_5_10 : 0 < b4_5_10 := by
    exact neg_pos.mpr (h 4 5 10 (by decide) (by decide))
  let b4_5_11 : ℝ := -(area (p 4) (p 5) (p 11))
  have hb4_5_11 : 0 < b4_5_11 := by
    exact neg_pos.mpr (h 4 5 11 (by decide) (by decide))
  let b4_5_12 : ℝ := -(area (p 4) (p 5) (p 12))
  have hb4_5_12 : 0 < b4_5_12 := by
    exact neg_pos.mpr (h 4 5 12 (by decide) (by decide))
  let b4_5_13 : ℝ := -(area (p 4) (p 5) (p 13))
  have hb4_5_13 : 0 < b4_5_13 := by
    exact neg_pos.mpr (h 4 5 13 (by decide) (by decide))
  let b5_6_9 : ℝ := -(area (p 5) (p 6) (p 9))
  have hb5_6_9 : 0 < b5_6_9 := by
    exact neg_pos.mpr (h 5 6 9 (by decide) (by decide))
  let b5_6_10 : ℝ := -(area (p 5) (p 6) (p 10))
  have hb5_6_10 : 0 < b5_6_10 := by
    exact neg_pos.mpr (h 5 6 10 (by decide) (by decide))
  let b5_6_11 : ℝ := -(area (p 5) (p 6) (p 11))
  have hb5_6_11 : 0 < b5_6_11 := by
    exact neg_pos.mpr (h 5 6 11 (by decide) (by decide))
  let b5_6_12 : ℝ := -(area (p 5) (p 6) (p 12))
  have hb5_6_12 : 0 < b5_6_12 := by
    exact neg_pos.mpr (h 5 6 12 (by decide) (by decide))
  let b5_6_13 : ℝ := -(area (p 5) (p 6) (p 13))
  have hb5_6_13 : 0 < b5_6_13 := by
    exact neg_pos.mpr (h 5 6 13 (by decide) (by decide))
  let b5_9_11 : ℝ := -(area (p 5) (p 9) (p 11))
  have hb5_9_11 : 0 < b5_9_11 := by
    exact neg_pos.mpr (h 5 9 11 (by decide) (by decide))
  let b5_9_13 : ℝ := -(area (p 5) (p 9) (p 13))
  have hb5_9_13 : 0 < b5_9_13 := by
    exact neg_pos.mpr (h 5 9 13 (by decide) (by decide))
  let b5_10_12 : ℝ := -(area (p 5) (p 10) (p 12))
  have hb5_10_12 : 0 < b5_10_12 := by
    exact neg_pos.mpr (h 5 10 12 (by decide) (by decide))
  let b5_11_13 : ℝ := area (p 5) (p 11) (p 13)
  have hb5_11_13 : 0 < b5_11_13 := by
    exact h 5 11 13 (by decide) (by decide)
  let b6_7_9 : ℝ := area (p 6) (p 7) (p 9)
  have hb6_7_9 : 0 < b6_7_9 := by
    exact h 6 7 9 (by decide) (by decide)
  have g0 : b0_1_2 * b0_3_5 = b0_1_5 * b0_2_3 + b0_1_3 * b0_2_5 := by
    dsimp [b0_1_2, b0_1_3, b0_1_5, b0_2_3, b0_2_5, b0_3_5, area]
    ring
  have c0 : b0_1_5 * b0_2_3 < b0_1_2 * b0_3_5 := by
    linarith only [g0, mul_pos hb0_1_3 hb0_2_5]
  have l0 : 0 < Real.log b0_1_2 + Real.log b0_3_5 -
      Real.log b0_1_5 - Real.log b0_2_3 := by
    have q := Real.log_lt_log (mul_pos hb0_1_5 hb0_2_3) c0
    rw [Real.log_mul (ne_of_gt hb0_1_5) (ne_of_gt hb0_2_3),
        Real.log_mul (ne_of_gt hb0_1_2) (ne_of_gt hb0_3_5)] at q
    linarith only [q]
  have g1 : b0_1_7 * b0_3_8 = b0_1_3 * b0_7_8 + b0_1_8 * b0_3_7 := by
    dsimp [b0_1_3, b0_1_7, b0_1_8, b0_3_7, b0_3_8, b0_7_8, area]
    ring
  have c1 : b0_1_3 * b0_7_8 < b0_1_7 * b0_3_8 := by
    linarith only [g1, mul_pos hb0_1_8 hb0_3_7]
  have l1 : 0 < Real.log b0_1_7 + Real.log b0_3_8 -
      Real.log b0_1_3 - Real.log b0_7_8 := by
    have q := Real.log_lt_log (mul_pos hb0_1_3 hb0_7_8) c1
    rw [Real.log_mul (ne_of_gt hb0_1_3) (ne_of_gt hb0_7_8),
        Real.log_mul (ne_of_gt hb0_1_7) (ne_of_gt hb0_3_8)] at q
    linarith only [q]
  have g2 : b0_2_7 * b0_3_6 = b0_2_3 * b0_6_7 + b0_2_6 * b0_3_7 := by
    dsimp [b0_2_3, b0_2_6, b0_2_7, b0_3_6, b0_3_7, b0_6_7, area]
    ring
  have c2 : b0_2_3 * b0_6_7 < b0_2_7 * b0_3_6 := by
    linarith only [g2, mul_pos hb0_2_6 hb0_3_7]
  have l2 : 0 < Real.log b0_2_7 + Real.log b0_3_6 -
      Real.log b0_2_3 - Real.log b0_6_7 := by
    have q := Real.log_lt_log (mul_pos hb0_2_3 hb0_6_7) c2
    rw [Real.log_mul (ne_of_gt hb0_2_3) (ne_of_gt hb0_6_7),
        Real.log_mul (ne_of_gt hb0_2_7) (ne_of_gt hb0_3_6)] at q
    linarith only [q]
  have g3 : b0_2_3 * b0_7_9 = b0_2_7 * b0_3_9 + b0_2_9 * b0_3_7 := by
    dsimp [b0_2_3, b0_2_7, b0_2_9, b0_3_7, b0_3_9, b0_7_9, area]
    ring
  have c3 : b0_2_7 * b0_3_9 < b0_2_3 * b0_7_9 := by
    linarith only [g3, mul_pos hb0_2_9 hb0_3_7]
  have l3 : 0 < Real.log b0_2_3 + Real.log b0_7_9 -
      Real.log b0_2_7 - Real.log b0_3_9 := by
    have q := Real.log_lt_log (mul_pos hb0_2_7 hb0_3_9) c3
    rw [Real.log_mul (ne_of_gt hb0_2_7) (ne_of_gt hb0_3_9),
        Real.log_mul (ne_of_gt hb0_2_3) (ne_of_gt hb0_7_9)] at q
    linarith only [q]
  have g4 : b0_2_7 * b0_6_9 = b0_2_6 * b0_7_9 + b0_2_9 * b0_6_7 := by
    dsimp [b0_2_6, b0_2_7, b0_2_9, b0_6_7, b0_6_9, b0_7_9, area]
    ring
  have c4 : b0_2_6 * b0_7_9 < b0_2_7 * b0_6_9 := by
    linarith only [g4, mul_pos hb0_2_9 hb0_6_7]
  have l4 : 0 < Real.log b0_2_7 + Real.log b0_6_9 -
      Real.log b0_2_6 - Real.log b0_7_9 := by
    have q := Real.log_lt_log (mul_pos hb0_2_6 hb0_7_9) c4
    rw [Real.log_mul (ne_of_gt hb0_2_6) (ne_of_gt hb0_7_9),
        Real.log_mul (ne_of_gt hb0_2_7) (ne_of_gt hb0_6_9)] at q
    linarith only [q]
  have g5 : b0_3_12 * b0_5_7 = b0_3_5 * b0_7_12 + b0_3_7 * b0_5_12 := by
    dsimp [b0_3_12, b0_3_5, b0_3_7, b0_5_12, b0_5_7, b0_7_12, area]
    ring
  have c5 : b0_3_5 * b0_7_12 < b0_3_12 * b0_5_7 := by
    linarith only [g5, mul_pos hb0_3_7 hb0_5_12]
  have l5 : 0 < Real.log b0_3_12 + Real.log b0_5_7 -
      Real.log b0_3_5 - Real.log b0_7_12 := by
    have q := Real.log_lt_log (mul_pos hb0_3_5 hb0_7_12) c5
    rw [Real.log_mul (ne_of_gt hb0_3_5) (ne_of_gt hb0_7_12),
        Real.log_mul (ne_of_gt hb0_3_12) (ne_of_gt hb0_5_7)] at q
    linarith only [q]
  have g6 : b0_3_5 * b0_7_13 = b0_3_13 * b0_5_7 + b0_3_7 * b0_5_13 := by
    dsimp [b0_3_13, b0_3_5, b0_3_7, b0_5_13, b0_5_7, b0_7_13, area]
    ring
  have c6 : b0_3_13 * b0_5_7 < b0_3_5 * b0_7_13 := by
    linarith only [g6, mul_pos hb0_3_7 hb0_5_13]
  have l6 : 0 < Real.log b0_3_5 + Real.log b0_7_13 -
      Real.log b0_3_13 - Real.log b0_5_7 := by
    have q := Real.log_lt_log (mul_pos hb0_3_13 hb0_5_7) c6
    rw [Real.log_mul (ne_of_gt hb0_3_13) (ne_of_gt hb0_5_7),
        Real.log_mul (ne_of_gt hb0_3_5) (ne_of_gt hb0_7_13)] at q
    linarith only [q]
  have g7 : b0_3_11 * b0_7_8 = b0_3_8 * b0_7_11 + b0_3_7 * b0_8_11 := by
    dsimp [b0_3_11, b0_3_7, b0_3_8, b0_7_11, b0_7_8, b0_8_11, area]
    ring
  have c7 : b0_3_8 * b0_7_11 < b0_3_11 * b0_7_8 := by
    linarith only [g7, mul_pos hb0_3_7 hb0_8_11]
  have l7 : 0 < Real.log b0_3_11 + Real.log b0_7_8 -
      Real.log b0_3_8 - Real.log b0_7_11 := by
    have q := Real.log_lt_log (mul_pos hb0_3_8 hb0_7_11) c7
    rw [Real.log_mul (ne_of_gt hb0_3_8) (ne_of_gt hb0_7_11),
        Real.log_mul (ne_of_gt hb0_3_11) (ne_of_gt hb0_7_8)] at q
    linarith only [q]
  have g8 : b0_3_9 * b0_7_10 = b0_3_10 * b0_7_9 + b0_3_7 * b0_9_10 := by
    dsimp [b0_3_10, b0_3_7, b0_3_9, b0_7_10, b0_7_9, b0_9_10, area]
    ring
  have c8 : b0_3_10 * b0_7_9 < b0_3_9 * b0_7_10 := by
    linarith only [g8, mul_pos hb0_3_7 hb0_9_10]
  have l8 : 0 < Real.log b0_3_9 + Real.log b0_7_10 -
      Real.log b0_3_10 - Real.log b0_7_9 := by
    have q := Real.log_lt_log (mul_pos hb0_3_10 hb0_7_9) c8
    rw [Real.log_mul (ne_of_gt hb0_3_10) (ne_of_gt hb0_7_9),
        Real.log_mul (ne_of_gt hb0_3_9) (ne_of_gt hb0_7_10)] at q
    linarith only [q]
  have g9 : b0_3_10 * b0_7_12 = b0_3_12 * b0_7_10 + b0_3_7 * b0_10_12 := by
    dsimp [b0_10_12, b0_3_10, b0_3_12, b0_3_7, b0_7_10, b0_7_12, area]
    ring
  have c9 : b0_3_12 * b0_7_10 < b0_3_10 * b0_7_12 := by
    linarith only [g9, mul_pos hb0_3_7 hb0_10_12]
  have l9 : 0 < Real.log b0_3_10 + Real.log b0_7_12 -
      Real.log b0_3_12 - Real.log b0_7_10 := by
    have q := Real.log_lt_log (mul_pos hb0_3_12 hb0_7_10) c9
    rw [Real.log_mul (ne_of_gt hb0_3_12) (ne_of_gt hb0_7_10),
        Real.log_mul (ne_of_gt hb0_3_10) (ne_of_gt hb0_7_12)] at q
    linarith only [q]
  have g10 : b0_3_13 * b0_7_11 = b0_3_11 * b0_7_13 + b0_3_7 * b0_11_13 := by
    dsimp [b0_11_13, b0_3_11, b0_3_13, b0_3_7, b0_7_11, b0_7_13, area]
    ring
  have c10 : b0_3_11 * b0_7_13 < b0_3_13 * b0_7_11 := by
    linarith only [g10, mul_pos hb0_3_7 hb0_11_13]
  have l10 : 0 < Real.log b0_3_13 + Real.log b0_7_11 -
      Real.log b0_3_11 - Real.log b0_7_13 := by
    have q := Real.log_lt_log (mul_pos hb0_3_11 hb0_7_13) c10
    rw [Real.log_mul (ne_of_gt hb0_3_11) (ne_of_gt hb0_7_13),
        Real.log_mul (ne_of_gt hb0_3_13) (ne_of_gt hb0_7_11)] at q
    linarith only [q]
  have g11 : b0_1_2 * b1_4_11 = b0_1_4 * b1_2_11 + b0_1_11 * b1_2_4 := by
    dsimp [b0_1_11, b0_1_2, b0_1_4, b1_2_11, b1_2_4, b1_4_11, area]
    ring
  have c11 : b0_1_4 * b1_2_11 < b0_1_2 * b1_4_11 := by
    linarith only [g11, mul_pos hb0_1_11 hb1_2_4]
  have l11 : 0 < Real.log b0_1_2 + Real.log b1_4_11 -
      Real.log b0_1_4 - Real.log b1_2_11 := by
    have q := Real.log_lt_log (mul_pos hb0_1_4 hb1_2_11) c11
    rw [Real.log_mul (ne_of_gt hb0_1_4) (ne_of_gt hb1_2_11),
        Real.log_mul (ne_of_gt hb0_1_2) (ne_of_gt hb1_4_11)] at q
    linarith only [q]
  have g12 : b0_1_9 * b1_2_11 = b0_1_2 * b1_9_11 + b0_1_11 * b1_2_9 := by
    dsimp [b0_1_11, b0_1_2, b0_1_9, b1_2_11, b1_2_9, b1_9_11, area]
    ring
  have c12 : b0_1_2 * b1_9_11 < b0_1_9 * b1_2_11 := by
    linarith only [g12, mul_pos hb0_1_11 hb1_2_9]
  have l12 : 0 < Real.log b0_1_9 + Real.log b1_2_11 -
      Real.log b0_1_2 - Real.log b1_9_11 := by
    have q := Real.log_lt_log (mul_pos hb0_1_2 hb1_9_11) c12
    rw [Real.log_mul (ne_of_gt hb0_1_2) (ne_of_gt hb1_9_11),
        Real.log_mul (ne_of_gt hb0_1_9) (ne_of_gt hb1_2_11)] at q
    linarith only [q]
  have g13 : b0_1_4 * b1_7_11 = b0_1_7 * b1_4_11 + b0_1_11 * b1_4_7 := by
    dsimp [b0_1_11, b0_1_4, b0_1_7, b1_4_11, b1_4_7, b1_7_11, area]
    ring
  have c13 : b0_1_7 * b1_4_11 < b0_1_4 * b1_7_11 := by
    linarith only [g13, mul_pos hb0_1_11 hb1_4_7]
  have l13 : 0 < Real.log b0_1_4 + Real.log b1_7_11 -
      Real.log b0_1_7 - Real.log b1_4_11 := by
    have q := Real.log_lt_log (mul_pos hb0_1_7 hb1_4_11) c13
    rw [Real.log_mul (ne_of_gt hb0_1_7) (ne_of_gt hb1_4_11),
        Real.log_mul (ne_of_gt hb0_1_4) (ne_of_gt hb1_7_11)] at q
    linarith only [q]
  have g14 : b0_1_5 * b1_9_11 = b0_1_9 * b1_5_11 + b0_1_11 * b1_5_9 := by
    dsimp [b0_1_11, b0_1_5, b0_1_9, b1_5_11, b1_5_9, b1_9_11, area]
    ring
  have c14 : b0_1_9 * b1_5_11 < b0_1_5 * b1_9_11 := by
    linarith only [g14, mul_pos hb0_1_11 hb1_5_9]
  have l14 : 0 < Real.log b0_1_5 + Real.log b1_9_11 -
      Real.log b0_1_9 - Real.log b1_5_11 := by
    have q := Real.log_lt_log (mul_pos hb0_1_9 hb1_5_11) c14
    rw [Real.log_mul (ne_of_gt hb0_1_9) (ne_of_gt hb1_5_11),
        Real.log_mul (ne_of_gt hb0_1_5) (ne_of_gt hb1_9_11)] at q
    linarith only [q]
  have g15 : b1_2_4 * b1_6_7 = b1_2_7 * b1_4_6 + b1_2_6 * b1_4_7 := by
    dsimp [b1_2_4, b1_2_6, b1_2_7, b1_4_6, b1_4_7, b1_6_7, area]
    ring
  have c15 : b1_2_7 * b1_4_6 < b1_2_4 * b1_6_7 := by
    linarith only [g15, mul_pos hb1_2_6 hb1_4_7]
  have l15 : 0 < Real.log b1_2_4 + Real.log b1_6_7 -
      Real.log b1_2_7 - Real.log b1_4_6 := by
    have q := Real.log_lt_log (mul_pos hb1_2_7 hb1_4_6) c15
    rw [Real.log_mul (ne_of_gt hb1_2_7) (ne_of_gt hb1_4_6),
        Real.log_mul (ne_of_gt hb1_2_4) (ne_of_gt hb1_6_7)] at q
    linarith only [q]
  have g16 : b1_2_7 * b1_4_9 = b1_2_4 * b1_7_9 + b1_2_9 * b1_4_7 := by
    dsimp [b1_2_4, b1_2_7, b1_2_9, b1_4_7, b1_4_9, b1_7_9, area]
    ring
  have c16 : b1_2_4 * b1_7_9 < b1_2_7 * b1_4_9 := by
    linarith only [g16, mul_pos hb1_2_9 hb1_4_7]
  have l16 : 0 < Real.log b1_2_7 + Real.log b1_4_9 -
      Real.log b1_2_4 - Real.log b1_7_9 := by
    have q := Real.log_lt_log (mul_pos hb1_2_4 hb1_7_9) c16
    rw [Real.log_mul (ne_of_gt hb1_2_4) (ne_of_gt hb1_7_9),
        Real.log_mul (ne_of_gt hb1_2_7) (ne_of_gt hb1_4_9)] at q
    linarith only [q]
  have g17 : b1_3_7 * b1_4_6 = b1_3_4 * b1_6_7 + b1_3_6 * b1_4_7 := by
    dsimp [b1_3_4, b1_3_6, b1_3_7, b1_4_6, b1_4_7, b1_6_7, area]
    ring
  have c17 : b1_3_4 * b1_6_7 < b1_3_7 * b1_4_6 := by
    linarith only [g17, mul_pos hb1_3_6 hb1_4_7]
  have l17 : 0 < Real.log b1_3_7 + Real.log b1_4_6 -
      Real.log b1_3_4 - Real.log b1_6_7 := by
    have q := Real.log_lt_log (mul_pos hb1_3_4 hb1_6_7) c17
    rw [Real.log_mul (ne_of_gt hb1_3_4) (ne_of_gt hb1_6_7),
        Real.log_mul (ne_of_gt hb1_3_7) (ne_of_gt hb1_4_6)] at q
    linarith only [q]
  have g18 : b1_4_5 * b1_7_9 = b1_4_9 * b1_5_7 + b1_4_7 * b1_5_9 := by
    dsimp [b1_4_5, b1_4_7, b1_4_9, b1_5_7, b1_5_9, b1_7_9, area]
    ring
  have c18 : b1_4_9 * b1_5_7 < b1_4_5 * b1_7_9 := by
    linarith only [g18, mul_pos hb1_4_7 hb1_5_9]
  have l18 : 0 < Real.log b1_4_5 + Real.log b1_7_9 -
      Real.log b1_4_9 - Real.log b1_5_7 := by
    have q := Real.log_lt_log (mul_pos hb1_4_9 hb1_5_7) c18
    rw [Real.log_mul (ne_of_gt hb1_4_9) (ne_of_gt hb1_5_7),
        Real.log_mul (ne_of_gt hb1_4_5) (ne_of_gt hb1_7_9)] at q
    linarith only [q]
  have g19 : b1_4_10 * b1_5_7 = b1_4_5 * b1_7_10 + b1_4_7 * b1_5_10 := by
    dsimp [b1_4_10, b1_4_5, b1_4_7, b1_5_10, b1_5_7, b1_7_10, area]
    ring
  have c19 : b1_4_5 * b1_7_10 < b1_4_10 * b1_5_7 := by
    linarith only [g19, mul_pos hb1_4_7 hb1_5_10]
  have l19 : 0 < Real.log b1_4_10 + Real.log b1_5_7 -
      Real.log b1_4_5 - Real.log b1_7_10 := by
    have q := Real.log_lt_log (mul_pos hb1_4_5 hb1_7_10) c19
    rw [Real.log_mul (ne_of_gt hb1_4_5) (ne_of_gt hb1_7_10),
        Real.log_mul (ne_of_gt hb1_4_10) (ne_of_gt hb1_5_7)] at q
    linarith only [q]
  have g20 : b1_4_8 * b1_7_12 = b1_4_12 * b1_7_8 + b1_4_7 * b1_8_12 := by
    dsimp [b1_4_12, b1_4_7, b1_4_8, b1_7_12, b1_7_8, b1_8_12, area]
    ring
  have c20 : b1_4_12 * b1_7_8 < b1_4_8 * b1_7_12 := by
    linarith only [g20, mul_pos hb1_4_7 hb1_8_12]
  have l20 : 0 < Real.log b1_4_8 + Real.log b1_7_12 -
      Real.log b1_4_12 - Real.log b1_7_8 := by
    have q := Real.log_lt_log (mul_pos hb1_4_12 hb1_7_8) c20
    rw [Real.log_mul (ne_of_gt hb1_4_12) (ne_of_gt hb1_7_8),
        Real.log_mul (ne_of_gt hb1_4_8) (ne_of_gt hb1_7_12)] at q
    linarith only [q]
  have g21 : b1_4_13 * b1_7_8 = b1_4_8 * b1_7_13 + b1_4_7 * b1_8_13 := by
    dsimp [b1_4_13, b1_4_7, b1_4_8, b1_7_13, b1_7_8, b1_8_13, area]
    ring
  have c21 : b1_4_8 * b1_7_13 < b1_4_13 * b1_7_8 := by
    linarith only [g21, mul_pos hb1_4_7 hb1_8_13]
  have l21 : 0 < Real.log b1_4_13 + Real.log b1_7_8 -
      Real.log b1_4_8 - Real.log b1_7_13 := by
    have q := Real.log_lt_log (mul_pos hb1_4_8 hb1_7_13) c21
    rw [Real.log_mul (ne_of_gt hb1_4_8) (ne_of_gt hb1_7_13),
        Real.log_mul (ne_of_gt hb1_4_13) (ne_of_gt hb1_7_8)] at q
    linarith only [q]
  have g22 : b1_4_12 * b1_7_10 = b1_4_10 * b1_7_12 + b1_4_7 * b1_10_12 := by
    dsimp [b1_10_12, b1_4_10, b1_4_12, b1_4_7, b1_7_10, b1_7_12, area]
    ring
  have c22 : b1_4_10 * b1_7_12 < b1_4_12 * b1_7_10 := by
    linarith only [g22, mul_pos hb1_4_7 hb1_10_12]
  have l22 : 0 < Real.log b1_4_12 + Real.log b1_7_10 -
      Real.log b1_4_10 - Real.log b1_7_12 := by
    have q := Real.log_lt_log (mul_pos hb1_4_10 hb1_7_12) c22
    rw [Real.log_mul (ne_of_gt hb1_4_10) (ne_of_gt hb1_7_12),
        Real.log_mul (ne_of_gt hb1_4_12) (ne_of_gt hb1_7_10)] at q
    linarith only [q]
  have g23 : b1_4_11 * b1_7_13 = b1_4_13 * b1_7_11 + b1_4_7 * b1_11_13 := by
    dsimp [b1_11_13, b1_4_11, b1_4_13, b1_4_7, b1_7_11, b1_7_13, area]
    ring
  have c23 : b1_4_13 * b1_7_11 < b1_4_11 * b1_7_13 := by
    linarith only [g23, mul_pos hb1_4_7 hb1_11_13]
  have l23 : 0 < Real.log b1_4_11 + Real.log b1_7_13 -
      Real.log b1_4_13 - Real.log b1_7_11 := by
    have q := Real.log_lt_log (mul_pos hb1_4_13 hb1_7_11) c23
    rw [Real.log_mul (ne_of_gt hb1_4_13) (ne_of_gt hb1_7_11),
        Real.log_mul (ne_of_gt hb1_4_11) (ne_of_gt hb1_7_13)] at q
    linarith only [q]
  have g24 : b0_2_6 * b1_2_10 = b0_1_2 * b2_6_10 + b0_2_10 * b1_2_6 := by
    dsimp [b0_1_2, b0_2_10, b0_2_6, b1_2_10, b1_2_6, b2_6_10, area]
    ring
  have c24 : b0_1_2 * b2_6_10 < b0_2_6 * b1_2_10 := by
    linarith only [g24, mul_pos hb0_2_10 hb1_2_6]
  have l24 : 0 < Real.log b0_2_6 + Real.log b1_2_10 -
      Real.log b0_1_2 - Real.log b2_6_10 := by
    have q := Real.log_lt_log (mul_pos hb0_1_2 hb2_6_10) c24
    rw [Real.log_mul (ne_of_gt hb0_1_2) (ne_of_gt hb2_6_10),
        Real.log_mul (ne_of_gt hb0_2_6) (ne_of_gt hb1_2_10)] at q
    linarith only [q]
  have g25 : b1_2_5 * b2_6_12 = b1_2_12 * b2_5_6 + b1_2_6 * b2_5_12 := by
    dsimp [b1_2_12, b1_2_5, b1_2_6, b2_5_12, b2_5_6, b2_6_12, area]
    ring
  have c25 : b1_2_12 * b2_5_6 < b1_2_5 * b2_6_12 := by
    linarith only [g25, mul_pos hb1_2_6 hb2_5_12]
  have l25 : 0 < Real.log b1_2_5 + Real.log b2_6_12 -
      Real.log b1_2_12 - Real.log b2_5_6 := by
    have q := Real.log_lt_log (mul_pos hb1_2_12 hb2_5_6) c25
    rw [Real.log_mul (ne_of_gt hb1_2_12) (ne_of_gt hb2_5_6),
        Real.log_mul (ne_of_gt hb1_2_5) (ne_of_gt hb2_6_12)] at q
    linarith only [q]
  have g26 : b1_2_9 * b2_6_10 = b1_2_10 * b2_6_9 + b1_2_6 * b2_9_10 := by
    dsimp [b1_2_10, b1_2_6, b1_2_9, b2_6_10, b2_6_9, b2_9_10, area]
    ring
  have c26 : b1_2_10 * b2_6_9 < b1_2_9 * b2_6_10 := by
    linarith only [g26, mul_pos hb1_2_6 hb2_9_10]
  have l26 : 0 < Real.log b1_2_9 + Real.log b2_6_10 -
      Real.log b1_2_10 - Real.log b2_6_9 := by
    have q := Real.log_lt_log (mul_pos hb1_2_10 hb2_6_9) c26
    rw [Real.log_mul (ne_of_gt hb1_2_10) (ne_of_gt hb2_6_9),
        Real.log_mul (ne_of_gt hb1_2_9) (ne_of_gt hb2_6_10)] at q
    linarith only [q]
  have g27 : b1_2_12 * b2_6_9 = b1_2_9 * b2_6_12 + b1_2_6 * b2_9_12 := by
    dsimp [b1_2_12, b1_2_6, b1_2_9, b2_6_12, b2_6_9, b2_9_12, area]
    ring
  have c27 : b1_2_9 * b2_6_12 < b1_2_12 * b2_6_9 := by
    linarith only [g27, mul_pos hb1_2_6 hb2_9_12]
  have l27 : 0 < Real.log b1_2_12 + Real.log b2_6_9 -
      Real.log b1_2_9 - Real.log b2_6_12 := by
    have q := Real.log_lt_log (mul_pos hb1_2_9 hb2_6_12) c27
    rw [Real.log_mul (ne_of_gt hb1_2_9) (ne_of_gt hb2_6_12),
        Real.log_mul (ne_of_gt hb1_2_12) (ne_of_gt hb2_6_9)] at q
    linarith only [q]
  have g28 : b0_1_3 * b2_3_7 = b0_2_3 * b1_3_7 + b0_3_7 * b1_2_3 := by
    dsimp [b0_1_3, b0_2_3, b0_3_7, b1_2_3, b1_3_7, b2_3_7, area]
    ring
  have c28 : b0_2_3 * b1_3_7 < b0_1_3 * b2_3_7 := by
    linarith only [g28, mul_pos hb0_3_7 hb1_2_3]
  have l28 : 0 < Real.log b0_1_3 + Real.log b2_3_7 -
      Real.log b0_2_3 - Real.log b1_3_7 := by
    have q := Real.log_lt_log (mul_pos hb0_2_3 hb1_3_7) c28
    rw [Real.log_mul (ne_of_gt hb0_2_3) (ne_of_gt hb1_3_7),
        Real.log_mul (ne_of_gt hb0_1_3) (ne_of_gt hb2_3_7)] at q
    linarith only [q]
  have g29 : b0_2_3 * b3_6_7 = b0_3_6 * b2_3_7 + b0_3_7 * b2_3_6 := by
    dsimp [b0_2_3, b0_3_6, b0_3_7, b2_3_6, b2_3_7, b3_6_7, area]
    ring
  have c29 : b0_3_6 * b2_3_7 < b0_2_3 * b3_6_7 := by
    linarith only [g29, mul_pos hb0_3_7 hb2_3_6]
  have l29 : 0 < Real.log b0_2_3 + Real.log b3_6_7 -
      Real.log b0_3_6 - Real.log b2_3_7 := by
    have q := Real.log_lt_log (mul_pos hb0_3_6 hb2_3_7) c29
    rw [Real.log_mul (ne_of_gt hb0_3_6) (ne_of_gt hb2_3_7),
        Real.log_mul (ne_of_gt hb0_2_3) (ne_of_gt hb3_6_7)] at q
    linarith only [q]
  have g30 : b0_3_9 * b3_5_7 = b0_3_5 * b3_7_9 + b0_3_7 * b3_5_9 := by
    dsimp [b0_3_5, b0_3_7, b0_3_9, b3_5_7, b3_5_9, b3_7_9, area]
    ring
  have c30 : b0_3_5 * b3_7_9 < b0_3_9 * b3_5_7 := by
    linarith only [g30, mul_pos hb0_3_7 hb3_5_9]
  have l30 : 0 < Real.log b0_3_9 + Real.log b3_5_7 -
      Real.log b0_3_5 - Real.log b3_7_9 := by
    have q := Real.log_lt_log (mul_pos hb0_3_5 hb3_7_9) c30
    rw [Real.log_mul (ne_of_gt hb0_3_5) (ne_of_gt hb3_7_9),
        Real.log_mul (ne_of_gt hb0_3_9) (ne_of_gt hb3_5_7)] at q
    linarith only [q]
  have g31 : b1_3_9 * b2_3_5 = b1_3_5 * b2_3_9 + b1_2_3 * b3_5_9 := by
    dsimp [b1_2_3, b1_3_5, b1_3_9, b2_3_5, b2_3_9, b3_5_9, area]
    ring
  have c31 : b1_3_5 * b2_3_9 < b1_3_9 * b2_3_5 := by
    linarith only [g31, mul_pos hb1_2_3 hb3_5_9]
  have l31 : 0 < Real.log b1_3_9 + Real.log b2_3_5 -
      Real.log b1_3_5 - Real.log b2_3_9 := by
    have q := Real.log_lt_log (mul_pos hb1_3_5 hb2_3_9) c31
    rw [Real.log_mul (ne_of_gt hb1_3_5) (ne_of_gt hb2_3_9),
        Real.log_mul (ne_of_gt hb1_3_9) (ne_of_gt hb2_3_5)] at q
    linarith only [q]
  have g32 : b1_3_5 * b3_7_9 = b1_3_9 * b3_5_7 + b1_3_7 * b3_5_9 := by
    dsimp [b1_3_5, b1_3_7, b1_3_9, b3_5_7, b3_5_9, b3_7_9, area]
    ring
  have c32 : b1_3_9 * b3_5_7 < b1_3_5 * b3_7_9 := by
    linarith only [g32, mul_pos hb1_3_7 hb3_5_9]
  have l32 : 0 < Real.log b1_3_5 + Real.log b3_7_9 -
      Real.log b1_3_9 - Real.log b3_5_7 := by
    have q := Real.log_lt_log (mul_pos hb1_3_9 hb3_5_7) c32
    rw [Real.log_mul (ne_of_gt hb1_3_9) (ne_of_gt hb3_5_7),
        Real.log_mul (ne_of_gt hb1_3_5) (ne_of_gt hb3_7_9)] at q
    linarith only [q]
  have g33 : b2_3_9 * b3_5_6 = b2_3_5 * b3_6_9 + b2_3_6 * b3_5_9 := by
    dsimp [b2_3_5, b2_3_6, b2_3_9, b3_5_6, b3_5_9, b3_6_9, area]
    ring
  have c33 : b2_3_5 * b3_6_9 < b2_3_9 * b3_5_6 := by
    linarith only [g33, mul_pos hb2_3_6 hb3_5_9]
  have l33 : 0 < Real.log b2_3_9 + Real.log b3_5_6 -
      Real.log b2_3_5 - Real.log b3_6_9 := by
    have q := Real.log_lt_log (mul_pos hb2_3_5 hb3_6_9) c33
    rw [Real.log_mul (ne_of_gt hb2_3_5) (ne_of_gt hb3_6_9),
        Real.log_mul (ne_of_gt hb2_3_9) (ne_of_gt hb3_5_6)] at q
    linarith only [q]
  have g34 : b1_3_4 * b2_4_11 = b1_4_11 * b2_3_4 + b1_2_4 * b3_4_11 := by
    dsimp [b1_2_4, b1_3_4, b1_4_11, b2_3_4, b2_4_11, b3_4_11, area]
    ring
  have c34 : b1_4_11 * b2_3_4 < b1_3_4 * b2_4_11 := by
    linarith only [g34, mul_pos hb1_2_4 hb3_4_11]
  have l34 : 0 < Real.log b1_3_4 + Real.log b2_4_11 -
      Real.log b1_4_11 - Real.log b2_3_4 := by
    have q := Real.log_lt_log (mul_pos hb1_4_11 hb2_3_4) c34
    rw [Real.log_mul (ne_of_gt hb1_4_11) (ne_of_gt hb2_3_4),
        Real.log_mul (ne_of_gt hb1_3_4) (ne_of_gt hb2_4_11)] at q
    linarith only [q]
  have g35 : b2_3_4 * b4_5_11 = b2_4_11 * b3_4_5 + b2_4_5 * b3_4_11 := by
    dsimp [b2_3_4, b2_4_11, b2_4_5, b3_4_11, b3_4_5, b4_5_11, area]
    ring
  have c35 : b2_4_11 * b3_4_5 < b2_3_4 * b4_5_11 := by
    linarith only [g35, mul_pos hb2_4_5 hb3_4_11]
  have l35 : 0 < Real.log b2_3_4 + Real.log b4_5_11 -
      Real.log b2_4_11 - Real.log b3_4_5 := by
    have q := Real.log_lt_log (mul_pos hb2_4_11 hb3_4_5) c35
    rw [Real.log_mul (ne_of_gt hb2_4_11) (ne_of_gt hb3_4_5),
        Real.log_mul (ne_of_gt hb2_3_4) (ne_of_gt hb4_5_11)] at q
    linarith only [q]
  have g36 : b0_4_5 * b2_5_6 = b0_5_6 * b2_4_5 + b0_2_5 * b4_5_6 := by
    dsimp [b0_2_5, b0_4_5, b0_5_6, b2_4_5, b2_5_6, b4_5_6, area]
    ring
  have c36 : b0_5_6 * b2_4_5 < b0_4_5 * b2_5_6 := by
    linarith only [g36, mul_pos hb0_2_5 hb4_5_6]
  have l36 : 0 < Real.log b0_4_5 + Real.log b2_5_6 -
      Real.log b0_5_6 - Real.log b2_4_5 := by
    have q := Real.log_lt_log (mul_pos hb0_5_6 hb2_4_5) c36
    rw [Real.log_mul (ne_of_gt hb0_5_6) (ne_of_gt hb2_4_5),
        Real.log_mul (ne_of_gt hb0_4_5) (ne_of_gt hb2_5_6)] at q
    linarith only [q]
  have g37 : b0_5_6 * b4_5_12 = b0_4_5 * b5_6_12 + b0_5_12 * b4_5_6 := by
    dsimp [b0_4_5, b0_5_12, b0_5_6, b4_5_12, b4_5_6, b5_6_12, area]
    ring
  have c37 : b0_4_5 * b5_6_12 < b0_5_6 * b4_5_12 := by
    linarith only [g37, mul_pos hb0_5_12 hb4_5_6]
  have l37 : 0 < Real.log b0_5_6 + Real.log b4_5_12 -
      Real.log b0_4_5 - Real.log b5_6_12 := by
    have q := Real.log_lt_log (mul_pos hb0_4_5 hb5_6_12) c37
    rw [Real.log_mul (ne_of_gt hb0_4_5) (ne_of_gt hb5_6_12),
        Real.log_mul (ne_of_gt hb0_5_6) (ne_of_gt hb4_5_12)] at q
    linarith only [q]
  have g38 : b1_5_13 * b2_3_5 = b1_2_5 * b3_5_13 + b1_3_5 * b2_5_13 := by
    dsimp [b1_2_5, b1_3_5, b1_5_13, b2_3_5, b2_5_13, b3_5_13, area]
    ring
  have c38 : b1_2_5 * b3_5_13 < b1_5_13 * b2_3_5 := by
    linarith only [g38, mul_pos hb1_3_5 hb2_5_13]
  have l38 : 0 < Real.log b1_5_13 + Real.log b2_3_5 -
      Real.log b1_2_5 - Real.log b3_5_13 := by
    have q := Real.log_lt_log (mul_pos hb1_2_5 hb3_5_13) c38
    rw [Real.log_mul (ne_of_gt hb1_2_5) (ne_of_gt hb3_5_13),
        Real.log_mul (ne_of_gt hb1_5_13) (ne_of_gt hb2_3_5)] at q
    linarith only [q]
  have g39 : b1_5_6 * b3_4_5 = b1_4_5 * b3_5_6 + b1_3_5 * b4_5_6 := by
    dsimp [b1_3_5, b1_4_5, b1_5_6, b3_4_5, b3_5_6, b4_5_6, area]
    ring
  have c39 : b1_4_5 * b3_5_6 < b1_5_6 * b3_4_5 := by
    linarith only [g39, mul_pos hb1_3_5 hb4_5_6]
  have l39 : 0 < Real.log b1_5_6 + Real.log b3_4_5 -
      Real.log b1_4_5 - Real.log b3_5_6 := by
    have q := Real.log_lt_log (mul_pos hb1_4_5 hb3_5_6) c39
    rw [Real.log_mul (ne_of_gt hb1_4_5) (ne_of_gt hb3_5_6),
        Real.log_mul (ne_of_gt hb1_5_6) (ne_of_gt hb3_4_5)] at q
    linarith only [q]
  have g40 : b1_5_11 * b3_5_13 = b1_5_13 * b3_5_11 + b1_3_5 * b5_11_13 := by
    dsimp [b1_3_5, b1_5_11, b1_5_13, b3_5_11, b3_5_13, b5_11_13, area]
    ring
  have c40 : b1_5_13 * b3_5_11 < b1_5_11 * b3_5_13 := by
    linarith only [g40, mul_pos hb1_3_5 hb5_11_13]
  have l40 : 0 < Real.log b1_5_11 + Real.log b3_5_13 -
      Real.log b1_5_13 - Real.log b3_5_11 := by
    have q := Real.log_lt_log (mul_pos hb1_5_13 hb3_5_11) c40
    rw [Real.log_mul (ne_of_gt hb1_5_13) (ne_of_gt hb3_5_11),
        Real.log_mul (ne_of_gt hb1_5_11) (ne_of_gt hb3_5_13)] at q
    linarith only [q]
  have g41 : b1_4_5 * b5_6_10 = b1_5_6 * b4_5_10 + b1_5_10 * b4_5_6 := by
    dsimp [b1_4_5, b1_5_10, b1_5_6, b4_5_10, b4_5_6, b5_6_10, area]
    ring
  have c41 : b1_5_6 * b4_5_10 < b1_4_5 * b5_6_10 := by
    linarith only [g41, mul_pos hb1_5_10 hb4_5_6]
  have l41 : 0 < Real.log b1_4_5 + Real.log b5_6_10 -
      Real.log b1_5_6 - Real.log b4_5_10 := by
    have q := Real.log_lt_log (mul_pos hb1_5_6 hb4_5_10) c41
    rw [Real.log_mul (ne_of_gt hb1_5_6) (ne_of_gt hb4_5_10),
        Real.log_mul (ne_of_gt hb1_4_5) (ne_of_gt hb5_6_10)] at q
    linarith only [q]
  have g42 : b2_5_9 * b3_5_13 = b2_3_5 * b5_9_13 + b2_5_13 * b3_5_9 := by
    dsimp [b2_3_5, b2_5_13, b2_5_9, b3_5_13, b3_5_9, b5_9_13, area]
    ring
  have c42 : b2_3_5 * b5_9_13 < b2_5_9 * b3_5_13 := by
    linarith only [g42, mul_pos hb2_5_13 hb3_5_9]
  have l42 : 0 < Real.log b2_5_9 + Real.log b3_5_13 -
      Real.log b2_3_5 - Real.log b5_9_13 := by
    have q := Real.log_lt_log (mul_pos hb2_3_5 hb5_9_13) c42
    rw [Real.log_mul (ne_of_gt hb2_3_5) (ne_of_gt hb5_9_13),
        Real.log_mul (ne_of_gt hb2_5_9) (ne_of_gt hb3_5_13)] at q
    linarith only [q]
  have g43 : b2_4_5 * b5_6_13 = b2_5_6 * b4_5_13 + b2_5_13 * b4_5_6 := by
    dsimp [b2_4_5, b2_5_13, b2_5_6, b4_5_13, b4_5_6, b5_6_13, area]
    ring
  have c43 : b2_5_6 * b4_5_13 < b2_4_5 * b5_6_13 := by
    linarith only [g43, mul_pos hb2_5_13 hb4_5_6]
  have l43 : 0 < Real.log b2_4_5 + Real.log b5_6_13 -
      Real.log b2_5_6 - Real.log b4_5_13 := by
    have q := Real.log_lt_log (mul_pos hb2_5_6 hb4_5_13) c43
    rw [Real.log_mul (ne_of_gt hb2_5_6) (ne_of_gt hb4_5_13),
        Real.log_mul (ne_of_gt hb2_4_5) (ne_of_gt hb5_6_13)] at q
    linarith only [q]
  have g44 : b2_5_6 * b5_9_13 = b2_5_9 * b5_6_13 + b2_5_13 * b5_6_9 := by
    dsimp [b2_5_13, b2_5_6, b2_5_9, b5_6_13, b5_6_9, b5_9_13, area]
    ring
  have c44 : b2_5_9 * b5_6_13 < b2_5_6 * b5_9_13 := by
    linarith only [g44, mul_pos hb2_5_13 hb5_6_9]
  have l44 : 0 < Real.log b2_5_6 + Real.log b5_9_13 -
      Real.log b2_5_9 - Real.log b5_6_13 := by
    have q := Real.log_lt_log (mul_pos hb2_5_9 hb5_6_13) c44
    rw [Real.log_mul (ne_of_gt hb2_5_9) (ne_of_gt hb5_6_13),
        Real.log_mul (ne_of_gt hb2_5_6) (ne_of_gt hb5_9_13)] at q
    linarith only [q]
  have g45 : b3_5_11 * b5_9_13 = b3_5_13 * b5_9_11 + b3_5_9 * b5_11_13 := by
    dsimp [b3_5_11, b3_5_13, b3_5_9, b5_11_13, b5_9_11, b5_9_13, area]
    ring
  have c45 : b3_5_13 * b5_9_11 < b3_5_11 * b5_9_13 := by
    linarith only [g45, mul_pos hb3_5_9 hb5_11_13]
  have l45 : 0 < Real.log b3_5_11 + Real.log b5_9_13 -
      Real.log b3_5_13 - Real.log b5_9_11 := by
    have q := Real.log_lt_log (mul_pos hb3_5_13 hb5_9_11) c45
    rw [Real.log_mul (ne_of_gt hb3_5_13) (ne_of_gt hb5_9_11),
        Real.log_mul (ne_of_gt hb3_5_11) (ne_of_gt hb5_9_13)] at q
    linarith only [q]
  have g46 : b4_5_10 * b5_6_12 = b4_5_12 * b5_6_10 + b4_5_6 * b5_10_12 := by
    dsimp [b4_5_10, b4_5_12, b4_5_6, b5_10_12, b5_6_10, b5_6_12, area]
    ring
  have c46 : b4_5_12 * b5_6_10 < b4_5_10 * b5_6_12 := by
    linarith only [g46, mul_pos hb4_5_6 hb5_10_12]
  have l46 : 0 < Real.log b4_5_10 + Real.log b5_6_12 -
      Real.log b4_5_12 - Real.log b5_6_10 := by
    have q := Real.log_lt_log (mul_pos hb4_5_12 hb5_6_10) c46
    rw [Real.log_mul (ne_of_gt hb4_5_12) (ne_of_gt hb5_6_10),
        Real.log_mul (ne_of_gt hb4_5_10) (ne_of_gt hb5_6_12)] at q
    linarith only [q]
  have g47 : b4_5_13 * b5_6_11 = b4_5_11 * b5_6_13 + b4_5_6 * b5_11_13 := by
    dsimp [b4_5_11, b4_5_13, b4_5_6, b5_11_13, b5_6_11, b5_6_13, area]
    ring
  have c47 : b4_5_11 * b5_6_13 < b4_5_13 * b5_6_11 := by
    linarith only [g47, mul_pos hb4_5_6 hb5_11_13]
  have l47 : 0 < Real.log b4_5_13 + Real.log b5_6_11 -
      Real.log b4_5_11 - Real.log b5_6_13 := by
    have q := Real.log_lt_log (mul_pos hb4_5_11 hb5_6_13) c47
    rw [Real.log_mul (ne_of_gt hb4_5_11) (ne_of_gt hb5_6_13),
        Real.log_mul (ne_of_gt hb4_5_13) (ne_of_gt hb5_6_11)] at q
    linarith only [q]
  have g48 : b5_6_13 * b5_9_11 = b5_6_11 * b5_9_13 + b5_6_9 * b5_11_13 := by
    dsimp [b5_11_13, b5_6_11, b5_6_13, b5_6_9, b5_9_11, b5_9_13, area]
    ring
  have c48 : b5_6_11 * b5_9_13 < b5_6_13 * b5_9_11 := by
    linarith only [g48, mul_pos hb5_6_9 hb5_11_13]
  have l48 : 0 < Real.log b5_6_13 + Real.log b5_9_11 -
      Real.log b5_6_11 - Real.log b5_9_13 := by
    have q := Real.log_lt_log (mul_pos hb5_6_11 hb5_9_13) c48
    rw [Real.log_mul (ne_of_gt hb5_6_11) (ne_of_gt hb5_9_13),
        Real.log_mul (ne_of_gt hb5_6_13) (ne_of_gt hb5_9_11)] at q
    linarith only [q]
  have g49 : b0_6_7 * b3_6_9 = b0_6_9 * b3_6_7 + b0_3_6 * b6_7_9 := by
    dsimp [b0_3_6, b0_6_7, b0_6_9, b3_6_7, b3_6_9, b6_7_9, area]
    ring
  have c49 : b0_6_9 * b3_6_7 < b0_6_7 * b3_6_9 := by
    linarith only [g49, mul_pos hb0_3_6 hb6_7_9]
  have l49 : 0 < Real.log b0_6_7 + Real.log b3_6_9 -
      Real.log b0_6_9 - Real.log b3_6_7 := by
    have q := Real.log_lt_log (mul_pos hb0_6_9 hb3_6_7) c49
    rw [Real.log_mul (ne_of_gt hb0_6_9) (ne_of_gt hb3_6_7),
        Real.log_mul (ne_of_gt hb0_6_7) (ne_of_gt hb3_6_9)] at q
    linarith only [q]
  have total := (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos (add_pos l0 l1) l2) l3) l3) l4) l5) l6) l7) l8) l9) l10) l11) l12) l13) l14) l15) l16) l17) l18) l19) l20) l21) l22) l23) l24) l25) l26) l27) l28) l29) l30) l31) l32) l33) l34) l35) l36) l37) l38) l39) l40) l41) l42) l43) l44) l45) l46) l47) l48) l49)
  have impossible : (0 : ℝ) < 0 := by
    convert total using 1 <;> ring
  exact (lt_irrefl (0 : ℝ)) impossible

#print axioms no_realization


end Central14Witness
