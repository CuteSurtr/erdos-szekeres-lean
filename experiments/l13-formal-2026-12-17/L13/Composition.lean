import L13.Verdicts
import Res116.Main

/-! Exact L13 composition with the 521,403-leaf residual exclusion. -/

namespace L13

open N857Enc ErdosSzekeres ErdosSzekeres.Omission

theorem n857_of_verdicts {accept} (sound : ∀ t, accept t → TextUnsat t)
    (hc : CubeVerdicts accept) (hr : RowVerdicts accept) : ES301Rows.N857Bound 42 :=
  N857Geo.n857_bound_of_verdicts 13 (by decide) rows leaves rows_nodup covers
    (cubes_of_verdicts sound hc) (rows_of_verdicts sound hr)

theorem forces_of_bounds (hb : Partition.BalancedBound 182) (hbase : Res117.Base2650Valid)
    (h66 : ES301Rows.N66Bound 54) (hc : CubeVerdicts TextUnsat) (hr : RowVerdicts TextUnsat) :
    ForcesConvexNGon 300 8 :=
  Res116.forces_300 hb hbase h66 (n857_of_verdicts (fun _ h ↦ h) hc hr)

end L13
