import Mirror910.Main
-- must fail: N_mirror(9) ≤ 205 does not follow from mirror_9_le_206
example : ∀ m ∈ MirrorGen.mirrorSizes 9, m ≤ 205 := Mirror910.mirror_9_le_206
