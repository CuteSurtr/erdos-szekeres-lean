import Five.Form
open Five KRup
-- must fail: a formula clause with another descriptor
example : allI (fun x => bif isNegOne x then true else anyL (isLit x) (digs base 512 (fcAt 100)))
    (cl (dg (dsAt 101) 6) (dg (dsAt 101) 5) (dg (dsAt 101) 4) (dg (dsAt 101) 3) (dg (dsAt 101) 2) (dg (dsAt 101) 1) (dg (dsAt 101) 0)) = true := by decide +kernel
