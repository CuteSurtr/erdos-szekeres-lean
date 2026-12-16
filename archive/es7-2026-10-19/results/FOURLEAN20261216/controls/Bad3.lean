import Four.Form
open Four KRup4
-- must fail: formula clause 100 checked against descriptor 101
example : (match descCl (dg (dsAt 101) 6) (dg (dsAt 101) 5) (dg (dsAt 101) 4) (dg (dsAt 101) 3)
    (dg (dsAt 101) 2) (dg (dsAt 101) 1) (dg (dsAt 101) 0) with
  | none => false
  | some cls => allI (fun x => anyL (isLit x) (digs bb bmask 512 (fcAt 100))) cls) = true := by decide +kernel
