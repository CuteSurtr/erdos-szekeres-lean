import OneLetter.Finite

namespace OneLetter

set_option maxRecDepth 100000 in
theorem check1 : models4 (fun r _ c => concl1 r c) = true := by
  decide +kernel

end OneLetter
