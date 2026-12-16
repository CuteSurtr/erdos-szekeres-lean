import Mirror910.Main
-- must fail: dropping Baek row 0 invalidates the exclusion tree for N(9,5,9) ≤ 103
example : Mirror910.checkCert 7 9 16 Mirror910.cert959_states Mirror910.cert959_rows.tail Mirror910.cert959_tree = true := by
  decide +kernel
