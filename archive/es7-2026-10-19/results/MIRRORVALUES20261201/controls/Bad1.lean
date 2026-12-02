import MirrorValues.Main
open MirrorValues
-- must fail: the value for k = 6 is not 11 (there are 12-point sets)
example : MirrorMax 6 11 := max6
