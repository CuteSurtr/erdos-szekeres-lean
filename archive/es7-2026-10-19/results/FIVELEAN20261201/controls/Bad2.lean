import Five.Form
open Five KRup
-- must fail: the last step (the empty clause) with its first hint left out
example : rup base hbase (clauseAt fcAt lcAt nF) (nF + 19257) 4096 (negM base 512 (lcAt 19257) 0) (hcAt 19257 / hbase) = true := by decide +kernel
