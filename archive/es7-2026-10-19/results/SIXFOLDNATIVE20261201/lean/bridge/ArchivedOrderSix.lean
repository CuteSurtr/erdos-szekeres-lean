import SixfoldRotationBridge
import ArchivedSixfoldExtremal

/-! # The attained maximum in the notation of the public records, for a rotation of order six in either direction

New file of 1 December 2026. Native evaluation enters through the 24 leaf refutations, the formula checks and the
60-point witness. -/

set_option autoImplicit false

namespace HistoricalSixfoldAngles
open ErdosSzekeres

theorem order_six_octagon (S : Finset Point) (o : Point) (gp : GeneralPosition S) (closed : ClosedOfOrderSix S o)
    (size : 61 ≤ S.card) : HasConvexNGon 8 S :=
  sixty_one_forces_octagon S o gp (closed_of_order_six closed) size

theorem greatest_order_six_size : IsGreatest orderSixAvoidingSizes 60 := by
  rw [orderSixAvoidingSizes_eq]
  exact greatest_sixfold_size

end HistoricalSixfoldAngles
