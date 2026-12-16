import Res116.Main

open ErdosSzekeres ErdosSzekeres.Omission ES301Rows Res117 Res116

-- Must fail: forces_300 does NOT prove ForcesConvexNGon 299 8
example : Partition.BalancedBound 182 → Base2650Valid → N66Bound 54 → N857Bound 42 → ForcesConvexNGon 299 8 := Res116.forces_300
