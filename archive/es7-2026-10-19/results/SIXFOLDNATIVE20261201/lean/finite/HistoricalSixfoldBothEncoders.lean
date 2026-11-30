import HistoricalSixfoldFiniteConclusions
import HistoricalSixfoldInverseModels

open Std.Sat ArchivedResearchCNF
namespace HistoricalSixfoldBothEncoders

theorem B_unsat : CNF.Unsat (formula HistoricalSixfoldPhaseB.base) :=
  HistoricalSixfoldFiniteConclusions.B_unsat

theorem A_unsat : CNF.Unsat (formula HistoricalSixfoldPhaseA.base) :=
  HistoricalSixfoldInverseModels.A_unsat_of_B B_unsat

end HistoricalSixfoldBothEncoders
