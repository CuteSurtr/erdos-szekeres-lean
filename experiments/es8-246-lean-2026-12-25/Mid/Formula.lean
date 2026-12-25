import Mid.Gen
import B5Text.Formulas

/-!
# The formulas of a middle window

`B5Text.R6` are the six rows of a window, `B5Text.caps0` the 16 caps for smaller sets of rows that every formula contains.
`cube κ R K m P` is the formula for `m` points and the class `κ`: `R` are the rows (every name `t`, `r` must lie in one of them),
`K` is `caps R`, possibly followed by further caps; `P` lists the assigned names in the order of the text: those of `t1, …, t4, r1, …, r4` that
are assigned, then further names. `cube` is the formula without rule H5; the bound 246 uses `Mid.cubeH` (`MidH.Text`).
-/

namespace B5Text

def R6 : Rows := [(1, 2), (1, 3), (1, 4), (2, 3), (2, 4), (3, 4)]

/-- the built-in caps in the order of the text: rows, pairs of rows, triples of rows -/
def caps0 : List (Rows × Nat) :=
  R6.map (([·], 7)) ++
  [([(1, 2), (1, 3)], 12), ([(1, 3), (1, 4)], 12), ([(1, 3), (2, 3)], 12), ([(1, 4), (2, 4)], 12), ([(2, 3), (2, 4)], 12),
    ([(2, 4), (3, 4)], 12), ([(1, 2), (1, 3), (1, 4)], 16), ([(1, 2), (1, 3), (2, 3)], 16), ([(2, 3), (2, 4), (3, 4)], 16),
    ([(1, 4), (2, 4), (3, 4)], 16)]

end B5Text

namespace Mid

open B5Text (Rows R6 caps0)

/-- the built-in caps for the rows `R` -/
def caps (R : Rows) : List (Rows × Nat) := caps0.filter fun q => q.1.all R.contains

def addUnits (G : GenOut) (B : Std.Sat.CNF Nat) (P : List (Nat × Bool)) : Std.Sat.CNF Nat := B ++ units G P
def cube (κ : Cls) (R : Rows) (K : List (Rows × Nat)) (m : Nat) (P : List (Nat × Bool)) : Std.Sat.CNF Nat :=
  addUnits (gen κ R K m) (body κ R K m (gen κ R K m)) P

/-- the numbers of the names `t1, …, t4, r1, …, r4` -/
def cores (κ : Cls) (R : Rows) : List Nat := (List.range 8).map (R.length * (κ.p + 1 + κ.q + 1 + κ.r + if κ.a = 0 then 0 else 1) + ·)

/-- the numbers of the names HighB of index 2 -/
def b2 (κ : Cls) (R : Rows) : List Nat :=
  (List.range (names κ R).length).filter fun a => ((names κ R)[a]?.getD default).kind == 2 && ((names κ R)[a]?.getD default).idx == 2

/-- Every assignment of the names agrees with one of the cubes `PP` (names not in `vs` count as unassigned). -/
def covers : List Nat → List (List (Nat × Bool)) → Bool
  | [], PP => PP.any List.isEmpty
  | v :: vs, PP =>
    let r (b : Bool) := (PP.filter fun P => !P.contains (v, !b)).map fun P => P.filter fun x => x.1 != v
    if PP.any fun P => P.any fun x => x.1 == v then covers vs (r true) && covers vs (r false) else covers vs PP

end Mid
