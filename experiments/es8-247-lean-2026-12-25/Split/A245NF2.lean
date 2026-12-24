import Split.A245NFam

/-! Generated. The multipliers come from linear programs, the trees from a search; the kernel recomputes everything. -/

set_option autoImplicit false
set_option linter.all false
set_option maxRecDepth 100000

noncomputable section

namespace TwoCase.Split.A245N

open TwoCase TwoCase.Typed TwoCase.Tree ErdosSzekeres ErdosSzekeres.Omission ES301Rows ES8H3

theorem fam2 : Seg (fun q => chkF Tree.cap (FT.get q) = true) 244 414 := .of_all (n := 170) (by decide +kernel)

end TwoCase.Split.A245N
