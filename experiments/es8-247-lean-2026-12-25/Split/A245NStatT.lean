import Split.A245NStat
import Split.Group

/-! Generated. The multipliers come from linear programs, the trees from a search; the kernel recomputes everything. -/

set_option autoImplicit false
set_option linter.all false
set_option maxRecDepth 100000

noncomputable section

namespace TwoCase.Split.A245N

open TwoCase.Typed

set_option maxHeartbeats 0

theorem e_ao : tableOK Wide.Facts.atom E.HO E.AO = true := E.table (fun e => (.f, e)) (fun e => (.s, e)) (by decide +kernel)
theorem e_oa : tableOK Wide.Facts.atomA E.HO E.OA = true := E.table (fun e => (.f, e)) (fun e => (.s, e)) (by decide +kernel)
theorem e_ob : tableOK Wide.Facts.atomB E.HO E.OB = true := E.table (fun e => (.f, e)) (fun e => (.s, e)) (by decide +kernel)
theorem e_ai : tableOK Wide.Facts.atom E.HI E.AI = true := E.table (fun e => (.s, e.mir)) (fun e => (.f, e.mir)) (by decide +kernel)
theorem e_ia : tableOK Wide.Facts.atomA E.HI E.IA = true := E.table (fun e => (.s, e.mir)) (fun e => (.f, e.mir)) (by decide +kernel)
theorem e_ib : tableOK Wide.Facts.atomB E.HI E.IB = true := E.table (fun e => (.s, e.mir)) (fun e => (.f, e.mir)) (by decide +kernel)
theorem e_ab : tableOK Wide.atom E.HB E.AB = true := E.table (fun e => (.b, e)) (fun e => (.g, e)) (by decide +kernel)

end TwoCase.Split.A245N
