import Four.Form
open Four KRup4
-- must fail: the last step (the empty clause) with its first hint left out
example : rup bb bmask db dmask (clauseAt fcAt lcAt nF) (nF + 40776) 1024
    (negM bb bmask 512 (lcAt 40776) 0) (Nat.shiftRight (hcAt 40776) db) = true := by decide +kernel
