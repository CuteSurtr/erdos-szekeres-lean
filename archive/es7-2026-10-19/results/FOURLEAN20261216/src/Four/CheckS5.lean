import Four.Form

/-!
# Kernel evaluations (stOk)
-/

namespace Four

theorem s_234 : KRup4.allOk stOk 14976 64 = true := by decide +kernel
theorem s_235 : KRup4.allOk stOk 15040 64 = true := by decide +kernel
theorem s_236 : KRup4.allOk stOk 15104 64 = true := by decide +kernel
theorem s_237 : KRup4.allOk stOk 15168 64 = true := by decide +kernel

end Four
