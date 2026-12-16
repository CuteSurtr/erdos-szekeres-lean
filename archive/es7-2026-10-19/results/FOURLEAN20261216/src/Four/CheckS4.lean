import Four.Form

/-!
# Kernel evaluations (stOk)
-/

namespace Four

theorem s_230 : KRup4.allOk stOk 14720 64 = true := by decide +kernel
theorem s_231 : KRup4.allOk stOk 14784 64 = true := by decide +kernel
theorem s_232 : KRup4.allOk stOk 14848 64 = true := by decide +kernel
theorem s_233 : KRup4.allOk stOk 14912 64 = true := by decide +kernel

end Four
