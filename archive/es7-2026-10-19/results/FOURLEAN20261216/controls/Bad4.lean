import Four.Form
open Four KRup4
-- must fail: the last step without the learned clauses
example : rup bb bmask db dmask (clauseAt fcAt lcAt nF) nF 1024
    (negM bb bmask 512 (lcAt 40776) 0) (hcAt 40776) = true := by decide +kernel
