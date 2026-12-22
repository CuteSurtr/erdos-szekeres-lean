import L13.NumericBridge
import E302ZZ.Final

/-! The original and Ferrers routes to the least forcing size with all certificate hypotheses explicit. -/

namespace L13

open ErdosSzekeres N857Enc

theorem esNumber_eight_le_300_of_texts (c : N66R15Enc.CubesUnsat105R)
    (r : N66R15Geo.RowCertsUnsat) (hc : CubeVerdicts TextUnsat) (hr : RowVerdicts TextUnsat) :
    esNumber 8 ≤ 300 := number_of_budget69 (fun _ h ↦ h) E302ZZ.Final.excludes_69 c r hc hr

theorem esNumber_eight_le_300_of_leanLrat (c : N66R15Enc.CubesUnsat105R)
    (r : N66R15Geo.RowCertsUnsat) (hc : CubeVerdicts LeanLratVerdict)
    (hr : RowVerdicts LeanLratVerdict) : esNumber 8 ≤ 300 :=
  number_of_budget69 leanLrat_sound E302ZZ.Final.excludes_69 c r hc hr

theorem esNumber_eight_le_300_short_of_texts (c : N66R15Enc.CubesUnsat105R)
    (r : N66R15Geo.RowCertsUnsat) (hc : CubeVerdicts TextUnsat) (hr : RowVerdicts TextUnsat) :
    esNumber 8 ≤ 300 := short_number_of_budget69 (fun _ h ↦ h) E302ZZ.Final.excludes_69 c r hc hr

theorem esNumber_eight_le_300_short_of_leanLrat (c : N66R15Enc.CubesUnsat105R)
    (r : N66R15Geo.RowCertsUnsat) (hc : CubeVerdicts LeanLratVerdict)
    (hr : RowVerdicts LeanLratVerdict) : esNumber 8 ≤ 300 :=
  short_number_of_budget69 leanLrat_sound E302ZZ.Final.excludes_69 c r hc hr

end L13
