import Lean
/- lean4 #14613 (test tests/elab/kernelImaxProp.lean of v4.33.1), completed to False. Same file for 4.24.0 and 4.33.1.
   A structure in `Sort (imax 1 0)` is a proposition, but `is_prop` compared syntactically with `Sort 0`. -/
open Lean

#eval show CoreM Unit from
  addDecl <| .inductDecl [] 0 [
    { name := `KMDummy
      type := .sort .zero
      ctors := [{ name := `KMDummy.intro, type := .const `KMDummy [] }] },
    { name := `KMWeird
      type := .sort (.imax (.succ .zero) .zero)
      ctors := [{ name := `KMWeird.mk
                  type := .forallE `value (.const ``Bool []) (.const `KMWeird []) .default }] }] false

def KMAsProp : Prop := KMWeird
theorem kmLeft : KMAsProp := KMWeird.mk false
theorem kmRight : KMAsProp := KMWeird.mk true

#eval show CoreM Unit from do
  addDecl <| .defnDecl {
    name := `kmLeak
    levelParams := []
    type := .forallE `proof (.const ``KMAsProp []) (.const ``Bool []) .default
    value := .lam `proof (.const ``KMAsProp []) (.proj `KMWeird 0 (.bvar 0)) .default
    hints := .abbrev
    safety := .safe }

theorem irrel (P : Prop) (a b : P) : a = b := rfl

/-- `kmLeak kmLeft` reduces to `false`, `kmLeak kmRight` to `true`, and `kmLeft`, `kmRight` are proofs of the same proposition. -/
theorem boom : False := by
  have h1 : kmLeak (KMWeird.mk false) = false := rfl
  have h2 : kmLeak (KMWeird.mk true) = true := rfl
  have h3 := irrel KMAsProp (KMWeird.mk false) (KMWeird.mk true)
  exact Bool.noConfusion (h1.symm.trans ((congrArg kmLeak h3).trans h2))

#print axioms kmLeak
#print axioms boom
#eval IO.println s!"Lean {Lean.versionString}"
