import EncB4.CutData

/-!
# Every cut passes the checker (kernel)

`cuts_ok` evaluates the Std-only checkers `Cut.ok` (EncB4.CutDefs) on the data (EncB4.CutData) by `decide +kernel`:
the labels of every triple are valid and distinct, the three Grassmann-Pluecker products of a `gp` cut have one common
sign, every row of a `bq` cut has its minority product, and the weighted bracket exponents of every `bq` cut cancel.
No real arithmetic and no DIMACS evaluation is involved here.
-/

namespace EncB.Cut4

theorem cuts_ok : cuts.all Cut.ok = true := by decide +kernel

end EncB.Cut4

#print axioms EncB.Cut4.cuts_ok
