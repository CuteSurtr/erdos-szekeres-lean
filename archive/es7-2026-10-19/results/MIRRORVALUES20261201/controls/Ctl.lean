import MirrorValues.Main
open MirrorValues ErdosSzekeres
-- the definition determines the value: it cannot hold for two numbers
example {k v v' : ℕ} (h : MirrorMax k v) (h' : MirrorMax k v') : v = v' := by
  obtain ⟨hu, S, hS, gp, sym, hno⟩ := h
  obtain ⟨hu', S', hS', gp', sym', hno'⟩ := h'
  have h1 := hu 1 0 0 (by norm_num) S' gp' sym' hno'
  have h2 := hu' 1 0 0 (by norm_num) S gp sym hno
  omega
