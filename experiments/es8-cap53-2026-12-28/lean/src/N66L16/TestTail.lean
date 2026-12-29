import N66L16.TailChk
/-! Test of the tail on random selections: with the meanings of the variables every clause is true exactly when at most 16 are unused (counter) and
unused in D >= unused in C (mirror); lex block is November's and not tested here. -/
open N66L16 N66E15
instance : Inhabited Lit := ⟨(true, .aux 0)⟩
def pc (m : Nat) : Nat := (List.range 70).foldl (fun n s => if m.testBit s then n + 1 else n) 0
def full : Nat := (1 <<< 70) - 1
def cntB (occ : Nat) (u : Bool) (m : Nat) : Nat := pc (m &&& (if u then occ else full ^^^ occ))
def val (facts : Array (Option Fact)) (occ : Nat) : Var → Bool
  | .old (.sel s) => occ.testBit s.val
  | .aux k => match facts[k]! with | some (u, m, t) => decide (t ≤ cntB occ u m) | none => false
  | _ => false
def holds (facts : Array (Option Fact)) (occ : Nat) (cl : List Lit) : Bool := cl.any fun l => val facts occ l.2 == l.1
def main' : IO Unit := do
  let facts := ((List.range 478).map auxFact).toArray
  IO.println s!"aux variables without a meaning: {(facts.toList.filter (·.isNone)).length}"
  let mut g := mkStdGen 5
  let mut a := 0; let mut r := 0; let mut bad := 0; let mut am := 0; let mut rm := 0
  for i in List.range 60 do
    let k := 8 + i % 16
    let mut occ := full
    for _ in List.range 200 do
      if cntB occ false full < k then
        let (s, g') := randNat g 2 69; g := g'; occ := occ &&& (full ^^^ (1 <<< s))
    let un := cntB occ false full
    let ok := cntClauses.all (holds facts occ)
    if ok != decide (un ≤ 16) then bad := bad + 1
    if ok then a := a + 1 else r := r + 1
    let okm := mirClauses.all (holds facts occ)
    if okm != decide (cntB occ true dMask ≤ cntB occ true cMask) then bad := bad + 1
    if okm then am := am + 1 else rm := rm + 1
  IO.println s!"C {pc cMask} D {pc dMask} free {pc freeMask}; counter accepted {a} refused {r}; mirror accepted {am} refused {rm}; disagreements with the definition {bad}"
  -- one-place changes: the kernel check must refuse wrong clauses
  let mut mut_ := 0; let mut acc := 0
  for cl in cntClauses ++ mirClauses do
    for i in List.range cl.length do
      let cl' := cl.set i ((cl[i]!).neg)
      mut_ := mut_ + 1
      if okInner cl' || okCount cl' || okMirror cl' then acc := acc + 1
  IO.println s!"sign mutants {mut_}, accepted by the checks {acc}"
#eval main'
