/-!
# N857Enc.States: 56 diagonal states in `[1..3] × [1..5]`, refined domains `D'`, `TT`, and reachability (Std-only)

Matches `lazymono_diag.cpp` (lines 50-154) and `sub_diag.cpp` (lines 42-151) for `CA = 3, CB = 5, N = 56`.
-/

namespace N857Enc

abbrev CA : Nat := 3
abbrev CB : Nat := 5
abbrev amax : Nat := 4
abbrev bmax : Nat := 6

/-- A Young diagram in `[1..3] × [1..5]` encoded by its 3 column heights `5 ≥ a ≥ b ≥ c ≥ 0`. -/
abbrev Prof := Nat × Nat × Nat

def Prof.col (p : Prof) : Nat → Nat
  | 0 => p.1
  | 1 => p.2.1
  | 2 => p.2.2
  | _ => 0

/-- The 56 states sorted by `(sum, lex)`, matching `lazymono_diag.cpp` and `sub_diag.cpp`. -/
def stateList : List Prof := [
  (0, 0, 0), (1, 0, 0), (1, 1, 0), (2, 0, 0), (1, 1, 1), (2, 1, 0), (3, 0, 0),
  (2, 1, 1), (2, 2, 0), (3, 1, 0), (4, 0, 0), (2, 2, 1), (3, 1, 1), (3, 2, 0),
  (4, 1, 0), (5, 0, 0), (2, 2, 2), (3, 2, 1), (3, 3, 0), (4, 1, 1), (4, 2, 0),
  (5, 1, 0), (3, 2, 2), (3, 3, 1), (4, 2, 1), (4, 3, 0), (5, 1, 1), (5, 2, 0),
  (3, 3, 2), (4, 2, 2), (4, 3, 1), (4, 4, 0), (5, 2, 1), (5, 3, 0), (3, 3, 3),
  (4, 3, 2), (4, 4, 1), (5, 2, 2), (5, 3, 1), (5, 4, 0), (4, 3, 3), (4, 4, 2),
  (5, 3, 2), (5, 4, 1), (5, 5, 0), (4, 4, 3), (5, 3, 3), (5, 4, 2), (5, 5, 1),
  (4, 4, 4), (5, 4, 3), (5, 5, 2), (5, 4, 4), (5, 5, 3), (5, 5, 4), (5, 5, 5)
]

theorem stateList_length : stateList.length = 56 := by decide +kernel

def stateArr : Array Prof := stateList.toArray

def prof (s : Fin 56) : Prof := stateArr.getD s.val (0, 0, 0)

def capH (p : Prof) : Nat :=
  (if p.1 > 0 then 1 else 0) + (if p.2.1 > 0 then 1 else 0) + (if p.2.2 > 0 then 1 else 0)

def cupH (p : Prof) : Nat := p.1

def isStart (p : Prof) : Bool := decide (p.1 < 5 ∧ p.2.2 == 0)

def isEnd (p : Prof) : Bool := decide (p.1 == 5 ∧ p.2.2 ≥ 1)

def cellIn (p : Prof) (x y : Nat) : Bool :=
  decide (1 ≤ x ∧ x ≤ 3 ∧ 1 ≤ y ∧ y ≤ p.col (x - 1))

/-- The 15 grid cells `(x, y) ∈ [1..3] × [1..5]` in `(a, b)` loop order. -/
def grid : List (Nat × Nat) :=
  (List.range 3).flatMap fun a => (List.range 5).map fun b => (a + 1, b + 1)

/-- Refined domain membership `(x, y) ∈ D'(p → q)` (state separation + Lemma R). -/
def domRef (p q : Prof) (x y : Nat) : Bool :=
  cellIn q x y && !cellIn p x y && decide (x ≤ capH p + 1 ∧ y ≤ cupH p + 1)

def drefList (p q : Prof) : List (Nat × Nat) :=
  grid.filter fun xy => domRef p q xy.1 xy.2

def canF (s t : Fin 56) : Bool :=
  decide (s ≠ t) && !(drefList (prof s) (prof t)).isEmpty

def mn0F (s t : Fin 56) : Nat :=
  (drefList (prof s) (prof t)).foldl (fun acc xy => min acc xy.1) 99

def mx0F (s t : Fin 56) : Nat :=
  (drefList (prof s) (prof t)).foldl (fun acc xy => max acc xy.1) 0

def mn1F (s t : Fin 56) : Nat :=
  (drefList (prof s) (prof t)).foldl (fun acc xy => min acc xy.2) 99

def mx1F (s t : Fin 56) : Nat :=
  (drefList (prof s) (prof t)).foldl (fun acc xy => max acc xy.2) 0

def hasCapF (s t : Fin 56) (k : Nat) : Bool :=
  (drefList (prof s) (prof t)).any fun xy => xy.1 == k

def hasCupF (s t : Fin 56) (k : Nat) : Bool :=
  (drefList (prof s) (prof t)).any fun xy => xy.2 == k

/-- Forced positive triple test (`TT[a,b,c]` in `lazymono_diag.cpp` lines 103-120). -/
def ttCond (coord : Bool) (p q r : Fin 56) : Bool :=
  !(canF p q && canF q r && canF p r) ||
    decide ((if coord then mx1F q r else mx0F q r) ≤ (if coord then mn1F p q else mn0F p q))

def ttF (a b c : Fin 56) : Bool :=
  decide (a ≠ b ∧ a ≠ c ∧ b ≠ c) &&
    ttCond false a b c && ttCond true a c b && ttCond true b a c &&
    ttCond false b c a && ttCond false c a b && ttCond true c b a

/-! ### Direct table accessors (zero giant `Array.ofFn` in kernel terms) -/

def fr56 : List (Fin 56) := List.finRange 56

def can (s t : Fin 56) : Bool := canF s t
def mn0 (s t : Fin 56) : Nat := mn0F s t
def mx0 (s t : Fin 56) : Nat := mx0F s t
def mn1 (s t : Fin 56) : Nat := mn1F s t
def mx1 (s t : Fin 56) : Nat := mx1F s t
def tt (a b c : Fin 56) : Bool := ttF a b c

theorem can_eq (s t : Fin 56) : can s t = canF s t := rfl
theorem mn0_eq (s t : Fin 56) : mn0 s t = mn0F s t := rfl
theorem mx0_eq (s t : Fin 56) : mx0 s t = mx0F s t := rfl
theorem mn1_eq (s t : Fin 56) : mn1 s t = mn1F s t := rfl
theorem mx1_eq (s t : Fin 56) : mx1 s t = mx1F s t := rfl
theorem tt_eq (a b c : Fin 56) : tt a b c = ttF a b c := rfl

/-! ### Joint reachability DP (shared by `lazymono_diag` and `sub_diag`) -/

structure ReachTables (n : Nat) where
  capOk : Array Bool     -- size n * 5 * n, indexed ((p * 5 + k) * n + u)
  cupOk : Array Bool     -- size n * 7 * n, indexed ((p * 7 + k) * n + u)
  jointPair : Array Bool -- size n * n, indexed (p * n + q)

def ReachTables.getCap {n : Nat} (R : ReachTables n) (p k u : Nat) : Bool :=
  R.capOk.getD ((p * 5 + k) * n + u) false

def ReachTables.getCup {n : Nat} (R : ReachTables n) (p k u : Nat) : Bool :=
  R.cupOk.getD ((p * 7 + k) * n + u) false

def ReachTables.getJoint {n : Nat} (R : ReachTables n) (p q : Nat) : Bool :=
  R.jointPair.getD (p * n + q) false

/-- Exact forward/backward reachability DP matching `lazymono_diag.cpp` lines 124-154
and `sub_diag.cpp` lines 118-151 on any state list `S`. -/
def computeReach (S : Array (Fin 56)) : ReachTables S.size := Id.run do
  let n := S.size
  let mut capOk := Array.replicate (n * 5 * n) false
  let mut cupOk := Array.replicate (n * 7 * n) false
  let mut jointPair := Array.replicate (n * n) false
  let mut canM := Array.replicate (n * n) false
  let mut capMaskM := Array.replicate (n * n * 5) false
  let mut cupMaskM := Array.replicate (n * n * 7) false
  for u in [:n] do
    for v in [:n] do
      let su := S[u]!
      let sv := S[v]!
      let c := can su sv
      canM := canM.setIfInBounds (u * n + v) c
      if c then
        for k in [1:4] do
          capMaskM := capMaskM.setIfInBounds ((u * n + v) * 5 + k) (hasCapF su sv k)
        for k in [1:6] do
          cupMaskM := cupMaskM.setIfInBounds ((u * n + v) * 7 + k) (hasCupF su sv k)
  for p in [:n] do
    let sp := S[p]!
    if isStart (prof sp) then
      let mut cf := Array.replicate (5 * n) false
      let mut uf := Array.replicate (7 * n) false
      cf := cf.setIfInBounds (1 * n + p) true
      for k in [2:5] do
        for u in [:n] do
          if cf.getD ((k - 1) * n + u) false then
            for v in [:n] do
              if canM.getD (p * n + v) false && capMaskM.getD ((u * n + v) * 5 + (k - 1)) false then
                cf := cf.setIfInBounds (k * n + v) true
      uf := uf.setIfInBounds (1 * n + p) true
      for k in [2:7] do
        for u in [:n] do
          if uf.getD ((k - 1) * n + u) false then
            for v in [:n] do
              if canM.getD (p * n + v) false && cupMaskM.getD ((u * n + v) * 7 + (k - 1)) false then
                uf := uf.setIfInBounds (k * n + v) true
      let mut cb := Array.replicate (5 * n) false
      let mut ub := Array.replicate (7 * n) false
      for q in [:n] do
        let sq := S[q]!
        if isEnd (prof sq) && cf.getD (4 * n + q) false && uf.getD (6 * n + q) false then
          jointPair := jointPair.setIfInBounds (p * n + q) true
          cb := cb.setIfInBounds (4 * n + q) true
          ub := ub.setIfInBounds (6 * n + q) true
      for ki in [:3] do
        let k := 3 - ki
        for u in [:n] do
          if cf.getD (k * n + u) false then
            for v in [:n] do
              if cb.getD ((k + 1) * n + v) false && capMaskM.getD ((u * n + v) * 5 + k) false then
                cb := cb.setIfInBounds (k * n + u) true
      for ki in [:5] do
        let k := 5 - ki
        for u in [:n] do
          if uf.getD (k * n + u) false then
            for v in [:n] do
              if ub.getD ((k + 1) * n + v) false && cupMaskM.getD ((u * n + v) * 7 + k) false then
                ub := ub.setIfInBounds (k * n + u) true
      for k in [1:5] do
        for u in [:n] do
          capOk := capOk.setIfInBounds ((p * 5 + k) * n + u) (cf.getD (k * n + u) false && cb.getD (k * n + u) false)
      for k in [1:7] do
        for u in [:n] do
          cupOk := cupOk.setIfInBounds ((p * 7 + k) * n + u) (uf.getD (k * n + u) false && ub.getD (k * n + u) false)
  ⟨capOk, cupOk, jointPair⟩

@[irreducible] def reach56 : ReachTables 56 :=
  let arr : Array (Fin 56) := Array.ofFn id
  have h : arr.size = 56 := Array.size_ofFn
  h ▸ computeReach arr

/-- The 8 forbidden signotope 4-tuple orientation patterns (`BAD4`). -/
def bad4 : List (Bool × Bool × Bool × Bool) := [
  (true,  true,  false, true),  (false, false, true,  false),
  (true,  false, true,  true),  (false, true,  false, false),
  (true,  false, false, true),  (false, true,  true,  false),
  (true,  false, true,  false), (false, true,  false, true)
]

end N857Enc
