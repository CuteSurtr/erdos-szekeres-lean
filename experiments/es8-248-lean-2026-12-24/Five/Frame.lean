import Five.Main
import Typed.Cover

/-! # The bound in the form that the frame uses -/

namespace Five

/-- **`LockSum 5`** from five solver verdicts. -/
theorem lockSum_five (V5 : N857Enc.TextUnsat LockPts.lockText) (Vl : N857Enc.TextUnsat SixPts.ll.text) (Vm : N857Enc.TextUnsat SixPts.ml.text)
    (V42 : N857Enc.TextUnsat l4m2) (V33 : N857Enc.TextUnsat l3m3) : TwoCase.Typed.LockSum 5 :=
  fun _ _ nc oct nc' oct' => lock_sum_le_five V5 Vl Vm V42 V33 nc oct nc' oct'

end Five

#print axioms Five.lockSum_five
