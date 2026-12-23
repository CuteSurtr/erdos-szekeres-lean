import OneLetter.Finite

namespace OneLetter

set_option maxRecDepth 100000 in
theorem check2 : models4 (fun r t _ => concl2 r t) = true := by
  decide +kernel

end OneLetter
