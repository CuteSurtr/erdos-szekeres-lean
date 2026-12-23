import L13.Legacy
import E302ZZ.Final

/-! Final implications from the two N66 and two L13 certificate families. -/

namespace L13

open ErdosSzekeres N857Enc

theorem forces_300_of_texts (c : N66R15Enc.CubesUnsat105R) (r : N66R15Geo.RowCertsUnsat)
    (hc : CubeVerdicts TextUnsat) (hr : RowVerdicts TextUnsat) : ForcesConvexNGon 300 8 :=
  forces_of_budget69 (fun _ h ↦ h) E302ZZ.Final.excludes_69 c r hc hr

theorem forces_300_of_leanLrat (c : N66R15Enc.CubesUnsat105R) (r : N66R15Geo.RowCertsUnsat)
    (hc : CubeVerdicts LeanLratVerdict) (hr : RowVerdicts LeanLratVerdict) : ForcesConvexNGon 300 8 :=
  forces_of_budget69 leanLrat_sound E302ZZ.Final.excludes_69 c r hc hr

end L13
