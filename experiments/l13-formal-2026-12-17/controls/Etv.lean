import L13.Render

/-! Print the coupled-row CNF for a positive-control support supplied in increasing order. -/

def main (args : List String) : IO UInt32 := do
  let mut states : Array (Fin 56) := #[]
  for s in args do
    let some i := s.toNat? | throw (IO.userError "invalid selector")
    if h : i < 56 then states := states.push ⟨i, h⟩
    else throw (IO.userError "selector out of range")
  let some t := L13.rowText states.toList | throw (IO.userError "failed cnfWf")
  (← IO.getStdout).putStr t
  return 0
