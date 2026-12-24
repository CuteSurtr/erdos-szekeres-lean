import Split.A245NStatT
import Split.A245NStatZ0
import Split.A245NStatZ1
import Split.A245NStatZ2
import Split.A245NStatZ3

/-! Generated. The multipliers come from linear programs, the trees from a search; the kernel recomputes everything. -/

set_option autoImplicit false
set_option linter.all false
set_option maxRecDepth 100000

noncomputable section

namespace TwoCase.Split.A245N

open TwoCase.Typed

set_option maxHeartbeats 0

theorem e_len : E.EL.length = E.N := by decide +kernel
theorem e_sp : Wide.cl.length ≤ E.T.length ∧ ((Wide.cl.zip E.T).all fun x => x.2.ok E.Fs x.1) = true := ⟨by decide +kernel, by decide +kernel⟩
theorem e_ko : Wide.kindsOK E.HO E.KO = true := E.kinds (fun e => (.f, e)) (fun e => (.s, e)) (by decide +kernel)
theorem e_ki : Wide.kindsOK E.HI E.KI = true := E.kinds (fun e => (.s, e.mir)) (fun e => (.f, e.mir)) (by decide +kernel)
theorem e_z : (List.range E.Fs.length).all (zok E.Fs E.Z E.HT) = true := E.ztab e_len (List.all_eq_true.mpr fun g h => (z0.trans (z1.trans (z2.trans (z3))) : Seg _ 0 88) g (Nat.zero_le _) (List.mem_range.mp h))
theorem e_wt : ((List.range 462).all fun i => E.chkW i (E.WT.get i)) = true := by decide +kernel

/-- the list of entries is complete and all tables are right -/
theorem E_ok : E.Ok := ⟨e_len, e_sp, e_ao, e_oa, e_ob, e_ko, e_ai, e_ia, e_ib, e_ki, e_ab, e_z, e_wt⟩

end TwoCase.Split.A245N
