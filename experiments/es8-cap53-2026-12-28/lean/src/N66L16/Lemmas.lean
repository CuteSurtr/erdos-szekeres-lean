import N66L16.Assembly
import N66L16.Count
import N66L16.Reverse
import N66L16.Ends
import N66L16.RowsValid

/-!
# N66L16.Lemmas: the new lemmas N1-N11, collected

N1-N4, N9, N10: Count.lean; N5: Reverse.lean; N6-N8: Ends.lean; N11: RowsValid.lean.
-/

namespace N66L16
open ErdosSzekeres ErdosSzekeres.Omission ErdosSzekeres.Omission.ActualRanks N66E15 N66G15

theorem gaps16 : Gaps16 where
  inner := okInner_sound
  count := okCount_sound
  mirror := okMirror_sound
  unused := unused_le
  reverse := reverse_holds
  ends_rev := ends_reverse
  ends_D := endsBoth_iff_D
  starts_C := startsBoth_C
  cnt_points := cnt_points
  cnt_tau := cnt_tau
  rows := rowsValid16

end N66L16
