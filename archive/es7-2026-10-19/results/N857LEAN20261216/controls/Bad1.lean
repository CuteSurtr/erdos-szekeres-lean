import N857Geo.Main

/-!
# Negative control (`Bad1`): must fail — `n857_bound_43` does NOT prove `N857Bound 42`
-/

example : N857Enc.CubesUnsat96 → N857Enc.RowsUnsat2364 → ES301Rows.N857Bound 42 :=
  N857Geo.n857_bound_43
