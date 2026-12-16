import Mirror910.Main
-- must fail: tighter budget 5 instead of 4 for N(9,5,8)
example : Mirror910.checkCert 6 9 5 Mirror910.cert958_states Mirror910.cert958_rows Mirror910.cert958_tree = true := by
  decide +kernel
