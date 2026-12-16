import Res116.Main

open ErdosSzekeres ErdosSzekeres.Omission ES301Rows Res117 Res116

-- Must fail: residual_bound_116 does NOT prove ResidualBound 115
example : Base2650Valid → N66Bound 54 → N857Bound 42 → Partition.ResidualBound 115 := Res116.residual_bound_116
