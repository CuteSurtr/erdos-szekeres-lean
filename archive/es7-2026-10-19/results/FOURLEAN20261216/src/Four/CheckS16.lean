import Four.Form

/-!
# Kernel evaluations (stOk)
-/

namespace Four

theorem s_480 : KRup4.allOk stOk 30720 64 = true := by decide +kernel
theorem s_481 : KRup4.allOk stOk 30784 64 = true := by decide +kernel
theorem s_482 : KRup4.allOk stOk 30848 64 = true := by decide +kernel
theorem s_483 : KRup4.allOk stOk 30912 64 = true := by decide +kernel
theorem s_484 : KRup4.allOk stOk 30976 64 = true := by decide +kernel

end Four
