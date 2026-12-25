import MidH.Sound
import Mid.Main212

/-!
# The root windows of class (2,1,2) from one run with the mirror form of rule H5

`Caps212H m`: the six windows `F = {3,4,5,6}`, `D ⊂ {7,…,10}` (D above F) have at most `m` points in every labelled system whose labels obey `H5`, and
the windows `F = {6,…,9}`, `D ⊂ {2,…,5}` in every system that obeys the mirror form `H5m`. In the root frame only the first half is of use.
-/

open ErdosSzekeres ErdosSzekeres.Omission ES301Rows ES8H3 TwoCase

namespace Mid

open B5Text (Rows R6 caps0)

theorem h5tab212 : ∀ D ∈ win212, h5B 5 6 D 6 = true := by decide +kernel

/-- the cap `m` for the six windows with `D` above `F` under `H5` (`up`, written as in `Caps212`), and for their mirror images under `H5m` -/
structure Caps212H (m : ℕ) : Prop where
  up : ∀ D ∈ win212, ValidH 1 5 6 (inMid 11 (D.map (12 - ·)) 3) m
  mirror : ∀ D ∈ win212, ValidH 2 5 6 (inMid 11 D 6) m

theorem mid212H {K : List (Rows × ℕ)} {m : ℕ} {vs : List ℕ} {PP : List (List (ℕ × Bool))} (hc : covers vs PP = true)
    (hK : ∀ D ∈ win212, ∀ q ∈ K, ProvedCapH 5 6 D 6 q) (V : RunH ⟨2, 1, 2, 0⟩ R6 K m PP) : Caps212H m := by
  have key D (hD : D ∈ win212) : ValidH 2 5 6 (inMid 11 D 6) m ∧ ValidH 1 5 6 (inMid 11 (D.map (12 - ·)) 3) m := by
    obtain ⟨T, hκ⟩ := tab212 D hD
    exact windowH (by decide) (by decide) T (h5tab212 D hD) (hκ ▸ V) (hκ ▸ (by decide +kernel : (names ⟨2, 1, 2, 0⟩ R6).Nodup)) hc (hK D hD)
  exact ⟨fun D hD => (key D hD).2, fun D hD => (key D hD).1⟩

/-- **The run at 28 points for the six rows, with the mirror form of rule H5, gives the cap 27** for the six windows with `D` above `F`, under rule H5. -/
theorem mid212H_27 (h2 : WindowCap 2 12) (h3 : WindowCap 3 16) {vs : List ℕ} {PP : List (List (ℕ × Bool))} (hc : covers vs PP = true)
    (V : RunH ⟨2, 1, 2, 0⟩ R6 caps0 27 PP) : Caps212H 27 :=
  mid212H hc (fun D hD q hq => ((tab212 D hD).1.builtin h2 h3 q hq).toH) V

end Mid

#print axioms Mid.mid212H_27
