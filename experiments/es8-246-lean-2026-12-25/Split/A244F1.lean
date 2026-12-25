import Split.A244Fam

/-! Generated. The multipliers come from linear programs, the trees from a search; the kernel recomputes everything. -/

set_option autoImplicit false
set_option linter.all false
set_option maxRecDepth 100000

noncomputable section

namespace TwoCase.Split.A244

open TwoCase TwoCase.Typed TwoCase.Tree ErdosSzekeres ErdosSzekeres.Omission ES301Rows ES8H3

theorem fam1 : Seg (fun q => (chkF Tree.cap (FT.get q) || chkX high212 (FT.get q)) = true) 82 210 := .of_all (n := 128) (by decide +kernel)

end TwoCase.Split.A244
