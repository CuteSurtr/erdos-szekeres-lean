import Four.Form

/-!
# Kernel evaluations (stOk)
-/

namespace Four

theorem s_513 : KRup4.allOk stOk 32832 64 = true := by decide +kernel
theorem s_514 : KRup4.allOk stOk 32896 64 = true := by decide +kernel
theorem s_515 : KRup4.allOk stOk 32960 64 = true := by decide +kernel
theorem s_516 : KRup4.allOk stOk 33024 64 = true := by decide +kernel
theorem s_517 : KRup4.allOk stOk 33088 64 = true := by decide +kernel

end Four
