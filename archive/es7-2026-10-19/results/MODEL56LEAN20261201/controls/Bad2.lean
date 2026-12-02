import Model56.Theorem
open Model56
-- must fail: a comparison with exchanged terms
example : (certRows.all fun r => rowOk (r.1.1, r.1.2.1, r.1.2.2.1, r.1.2.2.2.1, r.1.2.2.2.2.1, r.1.2.2.2.2.2.2, r.1.2.2.2.2.2.1)) = true := by decide +kernel
