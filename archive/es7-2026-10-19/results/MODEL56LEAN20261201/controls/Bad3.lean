import Model56.GPCheck
open Model56
-- must fail: the Grassmann–Plücker check of label 0 with one flipped sign, that of (0, 1, 30)
def flipped : List ℕ := ((rowTab.getD 0 []).set 1 (((rowTab.getD 0 []).getD 1 0) ^^^ 2 ^ 30)).set 30 (((rowTab.getD 0 []).getD 30 0) ^^^ 2 ^ 1)
example : loopB 0 0 flipped = true := by decide +kernel
