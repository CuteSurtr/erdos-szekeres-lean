import MidH.Split

/-! `DIR=… NAMES="NAME NAME …" lean Print246.lean`: write the texts with these names (as in `evidence/verdicts246.tsv`) to `DIR/NAME.cnf`.
Each has about 90 MB. Without `NAMES`: print the names of the 408 texts, in the order of the list `Mid.cubesX Mid.split5` of the theorem.
A name shows which of the eight words `t1, …, t4, r1, …, r4` occur (1), do not occur (0) or are left open (`*`), then, for the split cases,
which of the six words `RijB2` occur (`+`) or not (`-`). -/

open Mid

def nameOf (P : List (Nat × Bool)) : String :=
  String.join ((cores ⟨2, 1, 2, 0⟩ B5Text.R6).map fun a => match P.lookup a with | none => "*" | some true => "1" | some false => "0") ++
  String.join (((b2 ⟨2, 1, 2, 0⟩ B5Text.R6).zip ["R12B2", "R13B2", "R14B2", "R23B2", "R24B2", "R34B2"]).map fun (a, n) =>
    match P.lookup a with | none => "" | some true => "+" ++ n | some false => "-" ++ n)

#eval show IO Unit from do
  let L := (cubesX split5).map fun P => (nameOf P, P)
  match ← IO.getEnv "NAMES" with
  | none => for (n, _) in L do IO.println n
  | some names =>
    let some dir ← IO.getEnv "DIR" | throw (IO.userError "set DIR")
    for n in names.splitOn " " do
      let some P := L.lookup n | throw (IO.userError s!"unknown name {n}")
      IO.FS.writeFile s!"{dir}/{n}.cnf" (cubeH ⟨2, 1, 2, 0⟩ B5Text.R6 B5Text.caps0 28 P).dimacs
