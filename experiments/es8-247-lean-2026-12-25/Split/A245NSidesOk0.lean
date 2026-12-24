import Split.A245NSides
import Split.A245NRowsOk

/-! Generated. The multipliers come from linear programs, the trees from a search; the kernel recomputes everything. -/

set_option autoImplicit false
set_option linter.all false
set_option maxRecDepth 100000

noncomputable section

namespace TwoCase.Split.A245N

open TwoCase TwoCase.Typed TwoCase.Tree ErdosSzekeres ErdosSzekeres.Omission ES301Rows ES8H3

theorem sides0 : Seg (fun j => chkS E (tyE A 944741372 101107288 101107288 76342390) (dig SK) (ST.get j) = true) 0 238 := .of_all (n := 238) (by decide +kernel)
theorem sides_eq : ((List.range 714).map fun j => ((ST.get j).w, (ST.get j).k)) = SL := by decide +kernel

end TwoCase.Split.A245N
