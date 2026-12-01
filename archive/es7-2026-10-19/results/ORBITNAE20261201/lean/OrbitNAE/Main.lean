import OrbitNAE.Sound
import OrbitNAE.Text

/-!
# Eleven orbits: the 990 clauses of the file hold for every realizable family
-/

namespace OrbitNAE

/-- **Main theorem for eleven orbits.** Let `p a i` (`a` one of eleven orbits, `i` modulo three) be 33 points of
the real plane in general position, such that the orientation sign of every ordered triple is unchanged when all
second indices are increased by one. Then every assignment of truth values that gives the literal
`ccw 11 x y z` the meaning "the points with the labels `x, y, z` are counterclockwise" satisfies every clause of
`clauses 11`, whose text is the file `c3_area_balance_m11.clauses` (`clauseFile`). The geometric valuation `geoVal p` is such
an assignment. -/
theorem eleven_orbits (p : Fin 11 → ZMod 3 → Point) (hgp : GenPos p) (hinv : ShiftInvariant p) :
    dimacs (clauses 11) = clauseFile ∧
      (clauses 11).length = 990 ∧
      Reads p (geoVal p) ∧
      ∀ val : ℕ → Prop, Reads p val → ∀ cl ∈ clauses 11, ∃ l ∈ cl, LitTrue val l :=
  ⟨clause_file, clause_count, geoVal_reads hgp hinv, clauses_true hgp hinv⟩

/-- The geometric valuation satisfies every clause of the file. -/
theorem eleven_orbits_geoVal (p : Fin 11 → ZMod 3 → Point) (hgp : GenPos p) (hinv : ShiftInvariant p) :
    ∀ cl ∈ clauses 11, ∃ l ∈ cl, LitTrue (geoVal p) l :=
  geoVal_clauses hgp hinv

end OrbitNAE
