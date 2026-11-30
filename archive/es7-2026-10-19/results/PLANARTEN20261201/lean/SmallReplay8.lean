import SmallDeletion
import KernelReplay

/-! The refutation `small8.lrat` (the one accepted by cake_lpr) is replayed in the Lean kernel. -/

namespace SmallDeletion

open Lean Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

run_cmd do
  KernelReplay.replay `SmallDeletion.Replay8
    (mkApp2 (mkConst ``numbered) (mkNatLit 8) (mkApp (mkConst ``constraints) (mkNatLit 8)))
    ((numbered (constraints 8)).map KernelReplay.mask) (include_str "small8.lrat")

theorem unsat8 : CNF.Unsat (numbered (constraints 8)) := by
  intro a
  cases h : (numbered (constraints 8)).eval a with
  | false => rfl
  | true => exact False.elim (Replay8.contradiction a h)

end SmallDeletion

assert_no_sorry SmallDeletion.unsat8
#print axioms SmallDeletion.Replay8.masks
#print axioms SmallDeletion.unsat8
