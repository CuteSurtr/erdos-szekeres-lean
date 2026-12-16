import Four.Form

/-!
# Kernel evaluations (stOk)
-/

namespace Four

theorem s_523 : KRup4.allOk stOk 33472 64 = true := by decide +kernel
theorem s_524 : KRup4.allOk stOk 33536 64 = true := by decide +kernel
theorem s_525 : KRup4.allOk stOk 33600 64 = true := by decide +kernel
theorem s_526 : KRup4.allOk stOk 33664 64 = true := by decide +kernel

end Four
