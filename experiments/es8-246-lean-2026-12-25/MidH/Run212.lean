import MidH.Main212

/-!
# The 93 cubes for 28 points

The formulas for 28 points in the six rows, with the mirror form of rule H5, for the 93 patterns of `pats93`: all patterns of the eight core names
`t1, …, t4, r1, …, r4` with at most two ones; for the others the first three ones and the zeros between them are fixed.
-/

open TwoCase ES301Rows

namespace Mid

open B5Text (R6 caps0)

/-- all 0/1 lists of length `n` with exactly `k` ones -/
def exact : ℕ → ℕ → List (List (Option Bool))
  | 0, 0 => [[]]
  | 0, _ + 1 => []
  | n + 1, 0 => (exact n 0).map (some false :: ·)
  | n + 1, k + 1 => (exact n k).map (some true :: ·) ++ (exact n (k + 1)).map (some false :: ·)

/-- the 0/1/`*` lists of length `n` in which `k` ones are fixed and everything after the last of them is `*` -/
def stars : ℕ → ℕ → List (List (Option Bool))
  | n, 0 => [List.replicate n none]
  | 0, _ + 1 => []
  | n + 1, k + 1 => (stars n k).map (some true :: ·) ++ (stars n (k + 1)).map (some false :: ·)

def pats93 : List (List (Option Bool)) := exact 8 0 ++ exact 8 1 ++ exact 8 2 ++ stars 8 3

def cubes212H : List (List (ℕ × Bool)) := pats93.map fun s => ((cores ⟨2, 1, 2, 0⟩ R6).zip s).filterMap fun x => x.2.map (x.1, ·)

theorem cubes212H_cover : covers (cores ⟨2, 1, 2, 0⟩ R6) cubes212H = true := by decide +kernel

/-- **The cap 27 for the six windows with `D` above `F` from the 93 verdicts** -/
theorem caps212H_of_run (h2 : WindowCap 2 12) (h3 : WindowCap 3 16) (V : RunH ⟨2, 1, 2, 0⟩ R6 caps0 27 cubes212H) : Caps212H 27 :=
  mid212H_27 h2 h3 cubes212H_cover V

end Mid

#print axioms Mid.caps212H_of_run
