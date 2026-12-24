import Split.A245NStat
import Split.Group
import Typed.Kernel

/-! Generated. The multipliers come from linear programs, the trees from a search; the kernel recomputes everything. -/

set_option autoImplicit false
set_option linter.all false
set_option maxRecDepth 100000

noncomputable section

namespace TwoCase.Split.A245N

open TwoCase.Typed

set_option maxHeartbeats 0

theorem z3 : Seg (fun g => E.zG g = true) 66 88 := .of_all (n := 22) (by decide +kernel)

end TwoCase.Split.A245N
