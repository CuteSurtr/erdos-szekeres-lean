import Five.Form
open Five KRup
-- must fail: the last step without the learned clauses
example : rup base hbase (clauseAt fcAt lcAt nF) nF 4096 (negM base 512 (lcAt 19257) 0) (hcAt 19257) = true := by decide +kernel
