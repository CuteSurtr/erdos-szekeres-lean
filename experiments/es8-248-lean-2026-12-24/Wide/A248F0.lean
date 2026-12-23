import Wide.A248Fam

/-! Written by `gen_rows.py`. The multipliers come from linear programs, the trees from a search; the kernel recomputes everything. -/

set_option autoImplicit false
set_option linter.all false
set_option maxRecDepth 100000

noncomputable section

namespace TwoCase.Wide.A248

open TwoCase TwoCase.Typed TwoCase.Tree ErdosSzekeres ErdosSzekeres.Omission ES301Rows ES8H3

theorem fam0 : Seg (fun q => chkF Tree.cap (FT.get q) = true) 0 99 := .of_all (n := 99) (by decide +kernel)

end TwoCase.Wide.A248
