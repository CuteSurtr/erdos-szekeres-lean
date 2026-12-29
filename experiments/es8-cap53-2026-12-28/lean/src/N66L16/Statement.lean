import N66L16.Lemmas

/-!
# N66L16.Statement: at most 53 points

`cubes`: for each of the 609 leaves of the campaign's split tree the frozen formula is unsatisfiable (`fullCnf16 R16 c` is,
printed by `l16print`, byte for byte the frozen text of the leaf). `rows`: November's 629 row-certificate verdicts,
unchanged. `n66_bound_53_of_tree` is the same for any split tree, for the case that a leaf is split later.
-/

namespace N66L16
open N66E15

theorem leaves609_length : tree609.leaves.length = 609 := by decide +kernel

theorem n66_bound_53_of_tree (t : SplitTree) (cubes : LeavesUnsat t) (rows : N66R15Geo.RowCertsUnsat) :
    OmissionZRow.N66Bound 53 := n66_bound_53_of_gaps gaps16 t cubes rows

/-- **Every point configuration without 6-cap, 6-cup and convex octagon has at most 53 points**, modulo the verdicts. -/
theorem n66_bound_53 (cubes : ∀ c ∈ tree609.leaves, ¬ EncB.DimacsSatisfiable (fullCnf16 R16 c))
    (rows : N66R15Geo.RowCertsUnsat) : OmissionZRow.N66Bound 53 := n66_bound_53_of_tree tree609 cubes rows

/-- The end statement written out. -/
example (cubes : ∀ c ∈ tree609.leaves, ¬ EncB.DimacsSatisfiable (fullCnf16 R16 c))
    (rows : (∀ t ∈ N66R15Enc.templates, ¬ EncB.DimacsSatisfiable (N66R15Enc.certCnf t)) ∧
      ∀ k ∈ N66R15Enc.cores, ¬ EncB.DimacsSatisfiable (N66R15Enc.certCnf k)) :
    ∀ n : ℕ, ∀ c : ErdosSzekeres.Omission.Configuration n, ¬ c.HasCap 6 → ¬ c.HasCup 6 →
      ¬ ErdosSzekeres.HasConvexNGon 8 (Finset.univ.image c.point) → n ≤ 53 := n66_bound_53 cubes rows

end N66L16

#print axioms N66L16.n66_bound_53
#print axioms N66L16.leaves609_length
