import ES245.Final245

/-! Checks of the conditional theorem: its axioms, its hypotheses against those of the public theorem for 246, the two changed entries of the table. -/

open Lean Meta Elab Command TwoCase.Typed TwoCase.Split

/-- info: 'ES245.esNumber_eight_le_245_of_texts' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms ES245.esNumber_eight_le_245_of_texts

/-- info: 'ES245.forces_245_of_texts' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms ES245.forces_245_of_texts

/-- the hypotheses of a theorem and its conclusion; no hypothesis occurs in a later one -/
partial def binders (e : Expr) (acc : Array (Name × Expr)) : MetaM (Array (Name × Expr) × Expr) := do
  match e with
  | .forallE n t b _ => if b.hasLooseBVar 0 then throwError "{n} occurs later" else binders (b.lowerLooseBVars 1 1) (acc.push (n, t))
  | _ => return (acc, e)

/-- Same number of hypotheses, same names and same types (as terms) at every place but one: there `c` is replaced by `cubes`, the hypothesis
of `N66L16.n66_bound_53`. -/
def compareWith (new old : Name) : MetaM Unit := do
  let (a, ca) ← binders (← getConstInfo new).type #[]
  let (b, cb) ← binders (← getConstInfo old).type #[]
  let (l, _) ← binders (← getConstInfo ``N66L16.n66_bound_53).type #[]
  unless a.size == b.size do throwError "sizes {a.size} {b.size}"
  let mut diff := #[]
  for i in [0:a.size] do unless a[i]! == b[i]! do diff := diff.push (i, b[i]!.1, a[i]!.1)
  unless diff.size == 1 && a[diff[0]!.1]!.2 == l[0]!.2 do throwError "differences {diff}"
  logInfo s!"{a.size} hypotheses, different: {diff}; {← ppExpr cb} becomes {← ppExpr ca}"

/-- info: 61 hypotheses, different: #[(4, (c, cubes))]; ErdosSzekeres.esNumber 8 ≤ 246 becomes ErdosSzekeres.esNumber 8 ≤ 245 -/
#guard_msgs in
run_cmd liftTermElabM (compareWith ``ES245.esNumber_eight_le_245_of_texts ``esNumber_eight_le_246_of_texts)

/-- info: 61 hypotheses, different: #[(4, (c, cubes))]; ErdosSzekeres.ForcesConvexNGon 246 8 becomes ErdosSzekeres.ForcesConvexNGon 245 8 -/
#guard_msgs in
run_cmd liftTermElabM (compareWith ``ES245.forces_245_of_texts ``forces_246_of_texts)

/-! The table: families and sets of words are the same at every place, the capacities differ at 14 and 24 only (54, now 53). -/

example (q : ℕ) : (ES245.FT53.get q).fam = (A244.FT.get q).fam ∧ (ES245.FT53.get q).F = (A244.FT.get q).F := by rw [ES245.get53]; exact ⟨rfl, rfl⟩

example : (List.range 366).filterMap (fun q => bif Nat.beq (A244.FT.get q).cap (ES245.FT53.get q).cap then none
    else some (q, (A244.FT.get q).cap, (ES245.FT53.get q).cap)) = [(14, 54, 53), (24, 54, 53)] := by decide +kernel

/-- the rows of these two families: number, family, multiplier -/
example : (List.range 3510).filterMap (fun p => bif Nat.beq (A244.RT.get p).f 14 || Nat.beq (A244.RT.get p).f 24 then
    some (p, (A244.RT.get p).f, (A244.RT.get p).y) else none) = [(19, 14, 949585133), (32, 24, 196291538)] := by decide +kernel

-- the certificate behind it
#check @ES245.asymmetric53
#check @ES245.value53
