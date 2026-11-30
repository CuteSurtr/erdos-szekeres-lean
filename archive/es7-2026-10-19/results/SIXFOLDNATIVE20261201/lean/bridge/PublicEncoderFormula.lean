import PublicEncoderBridge
import HistoricalSixfoldPhaseB

/-! # The base formula of this development is the public encoder's clause list

One native evaluation: the 2,387,083 clauses read from the embedded pages equal `EncB.encB 6 8 11`, clause by clause and
literal by literal. New file of 1 December 2026. -/

set_option autoImplicit false

namespace SixfoldPublicBridge

theorem same_formula : ArchivedResearchCNF.formula HistoricalSixfoldPhaseB.base = toCNF (EncB.encB 6 8 11) := by
  native_decide

end SixfoldPublicBridge
