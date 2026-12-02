import Split.Theorems
open ErdosSzekeres Split
-- must fail: the theorem does not say that 27 such points exist
example : Etv757 := split_iff_etv.1 trivial
