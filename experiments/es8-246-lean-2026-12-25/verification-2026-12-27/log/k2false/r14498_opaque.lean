import Lean
/- lean4 #14498 / issue #14484 (test tests/elab/issue14484.lean of v4.33.1), without the message guards. Same file for 4.24.0 and 4.33.1.
   The value of an `opaque` declaration was not checked for free variables. -/
open Lean

private def cachePrimingType : Expr :=
  let falseE := mkConst ``False
  let falseToFalse := .forallE `h falseE falseE .default
  let identity := .lam `h falseE (.bvar 0) .default
  .app (.lam `_ falseToFalse falseE .default) identity

run_meta
  let name := `opaqueFVarCacheFalse
  addDecl <| .opaqueDecl {
    name
    levelParams := []
    type := cachePrimingType
    value := .fvar { name := .num `_kernel_fresh 2 }
    isUnsafe := false }
  logInfo m!"kernel accepted {name} : False"

theorem assumptionFreeFalse : False := opaqueFVarCacheFalse
#print axioms opaqueFVarCacheFalse
#print axioms assumptionFreeFalse
#eval IO.println s!"Lean {Lean.versionString}"
