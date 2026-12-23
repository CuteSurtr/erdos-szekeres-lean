import B5Text.Gen

/-! # The two formulas and their cubes -/

namespace B5Text

def R4 : Rows := [(1, 3), (1, 4), (2, 3), (2, 4)]
def R5 : Rows := [(1, 3), (1, 4), (2, 3), (2, 4), (3, 4)]
def K4 : List (Rows × Nat) :=
  [([(1, 3)], 7), ([(1, 4)], 7), ([(2, 3)], 7), ([(2, 4)], 7), ([(1, 3), (1, 4)], 12), ([(1, 3), (2, 3)], 12),
    ([(1, 4), (2, 4)], 12), ([(2, 3), (2, 4)], 12)]
def K5 : List (Rows × Nat) :=
  K4 ++ [([(3, 4)], 7), ([(2, 4), (3, 4)], 12), ([(2, 3), (2, 4), (3, 4)], 16), ([(1, 4), (2, 4), (3, 4)], 16), (R4, 20)]

/-- the square: `gsq14 3 0 2 21 13,14,23,24 0` -/
def gen4 : GenOut := gen R4 K4 21 {} [0, 1, 2, 3, 4, 5, 6, 7, 8]
def body4 : Std.Sat.CNF Nat := body R4 K4 21 {} gen4
/-- the five rows: `gsq14 3 0 2 24 13,14,23,24,34 6 ******** - - 13142324:20` -/
def gen5 : GenOut := gen R5 K5 24 { nf := true } [0, 1, 2, 3, 4, 9, 5, 6, 7, 8, 10, 11, 12, 13]
def body5 : Std.Sat.CNF Nat := body R5 K5 24 { nf := true } gen5

/-- all assignments of a list of names -/
def patterns : List Nat → List (List (Nat × Bool))
  | [] => [[]]
  | a :: l => (patterns l).flatMap fun P => [(a, false) :: P, (a, true) :: P]

/-- the names `t1, …, t4` (and `r1, …, r4`), which lie in several rows -/
def cores4 : List Nat := [28, 29, 30, 31]
def cores5 : List Nat := [35, 36, 37, 38, 39, 40, 41, 42]

/-- the formula of a cube; `CNF.dimacs` of the core library writes it as text -/
def cube4 (P : List (Nat × Bool)) : Std.Sat.CNF Nat := body4 ++ units gen4 P
def cube5 (P : List (Nat × Bool)) : Std.Sat.CNF Nat := body5 ++ units gen5 P

end B5Text
