import BackwardRules

namespace HistoricalSixfoldBackward

open ArchivedResearchCNF Erdos810.SixteenCertificate Std.Sat

/-- Check each page separately so verification can release the parsed clauses from earlier pages. -/
private def checkedPages (skip : Nat) : List String → Bool
  | [] => true
  | page :: pages =>
    let clauses := readDimacs page
    (clauses.drop skip).all checked && checkedPages (skip - clauses.length) pages

private theorem checkedPages_eq (skip : Nat) (pages : List String) :
    checkedPages skip pages = ((pages.flatMap readDimacs).drop skip).all checked := by
  induction pages generalizing skip with
  | nil => simp [checkedPages]
  | cons p ps ih => simp only [checkedPages, List.flatMap_cons, List.drop_append, List.all_append, ih]

private theorem matchArchive :
    checkedPages 10657 ArchivedBase479e31a9e8d58d752c86.pages.toList = true := by native_decide

theorem archived_rule_count :
    ((formula ArchivedBase479e31a9e8d58d752c86.pages).drop 10657).length = 2376426 := by
  unfold formula
  rw [List.length_drop, List.length_flatMap]
  native_decide

/-- Every row after the angular and nesting prefix of encoder B is an exact, valid backward rule. -/
theorem archived_rules {row : CNF.Clause Nat}
    (member : row ∈ (formula ArchivedBase479e31a9e8d58d752c86.pages).drop 10657) :
    ∃ rule : Rule, row = rule.clause ∧ rule.valid = true := by
  have ok := matchArchive
  rw [checkedPages_eq] at ok
  exact checked_witness (List.all_eq_true.mp ok row member)

end HistoricalSixfoldBackward
