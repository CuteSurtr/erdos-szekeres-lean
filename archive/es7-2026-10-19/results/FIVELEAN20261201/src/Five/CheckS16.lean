import Five.Form

/-!
# Kernel evaluations (stOk)
-/

namespace Five

theorem s_297 : KRup.allOk stOk 19008 64 = true := by decide +kernel
theorem s_298 : KRup.allOk stOk 19072 64 = true := by decide +kernel
theorem s_299 : KRup.allOk stOk 19136 64 = true := by decide +kernel
theorem s_300 : KRup.allOk stOk 19200 58 = true := by decide +kernel

end Five
