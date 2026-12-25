import Split.A244Sides
import Split.A244RowsOk

/-! Generated. The multipliers come from linear programs, the trees from a search; the kernel recomputes everything. -/

set_option autoImplicit false
set_option linter.all false
set_option maxRecDepth 100000

noncomputable section

namespace TwoCase.Split.A244

open TwoCase TwoCase.Typed TwoCase.Tree ErdosSzekeres ErdosSzekeres.Omission ES301Rows ES8H3

theorem sides0 : Seg (fun j => chkS E (tyE A 908022980 99586071 99586071 99586071) (dig SK) (ST.get j) = true) 0 238 := .of_all (n := 238) (by decide +kernel)
theorem sides_eq : ((List.range 714).map fun j => ((ST.get j).w, (ST.get j).k)) = SL := by decide +kernel

end TwoCase.Split.A244
