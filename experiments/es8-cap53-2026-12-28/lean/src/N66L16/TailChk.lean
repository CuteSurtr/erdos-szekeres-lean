import N66L16.Tail

/-! # N66L16.TailChk: kernel checks of the counter and the mirror block (Std-only) -/

namespace N66L16

/-- Every clause of the counter and of the mirror block follows from the meanings of its variables. -/
theorem tailChk_true : tailChk = true := by decide +kernel

theorem tail_lengths : cntClauses.length = 1214 ∧ mirClauses.length = 525 ∧ N66E15.sbClauses.length = 79 := by decide +kernel

end N66L16
