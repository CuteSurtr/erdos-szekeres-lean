import N857Enc.Bridge

/-! The native writer and the verdict hypotheses use the same checked rendering function. -/

namespace L13

open N857Enc

def checkedText (nv : Nat) (f : List (List Int)) : Option String :=
  if cnfWf nv f then some (EncB.render nv f) else none

def cubeText (budget : Nat) (rows : List (List (Fin 56))) (c : Cube) (k : Nat)
    (ds : List LazyDesc) : Option String :=
  checkedText (numVars budget) (toDimacsFast budget (renderCubeS budget (rows.take k) c ds))

def rowText (s : List (Fin 56)) : Option String :=
  checkedText (subNumVars s) (subCnfFast s)

theorem checkedText_spec {nv f t} (h : checkedText nv f = some t) :
    cnfWf nv f = true ∧ EncB.render nv f = t := by
  simpa [checkedText, apply_ite] using h

theorem cube_unsat_of_print {budget rows c k ds t}
    (hp : cubeText budget rows c k ds = some t) (hu : TextUnsat t) :
    ¬ EncB.DimacsSatisfiable (fullCnf budget rows c) :=
  let ⟨hw, he⟩ := checkedText_spec hp
  fullUnsat_of_text_take budget k rows c ds hw (he ▸ hu)

theorem row_unsat_of_print {s t} (hp : rowText s = some t) (hu : TextUnsat t) :
    ¬ EncB.DimacsSatisfiable (subCnf s) :=
  let ⟨hw, he⟩ := checkedText_spec hp
  subUnsat_of_text s hw (he ▸ hu)

end L13
