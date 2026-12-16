import Four.Form

/-!
# Kernel evaluations (stOk)
-/

namespace Four

theorem s_550 : KRup4.allOk stOk 35200 64 = true := by decide +kernel
theorem s_551 : KRup4.allOk stOk 35264 64 = true := by decide +kernel
theorem s_552 : KRup4.allOk stOk 35328 64 = true := by decide +kernel
theorem s_553 : KRup4.allOk stOk 35392 64 = true := by decide +kernel

end Four
