import SmallDeletion
import KernelReplay

/-! The refutation `small7.lrat` (the one accepted by cake_lpr) is replayed in the Lean kernel. -/

namespace SmallDeletion

open Lean Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

run_cmd do
  KernelReplay.replay `SmallDeletion.Replay7
    (mkApp2 (mkConst ``numbered) (mkNatLit 7) (mkApp (mkConst ``constraints) (mkNatLit 7)))
    ((numbered (constraints 7)).map KernelReplay.mask) (include_str "small7.lrat")

theorem unsat7 : CNF.Unsat (numbered (constraints 7)) := by
  intro a
  cases h : (numbered (constraints 7)).eval a with
  | false => rfl
  | true => exact False.elim (Replay7.contradiction a h)

end SmallDeletion

assert_no_sorry SmallDeletion.unsat7
#print axioms SmallDeletion.Replay7.masks
#print axioms SmallDeletion.unsat7
