import Four.Form

/-!
# Kernel evaluations (stOk)
-/

namespace Four

theorem s_500 : KRup4.allOk stOk 32000 64 = true := by decide +kernel
theorem s_501 : KRup4.allOk stOk 32064 64 = true := by decide +kernel
theorem s_502 : KRup4.allOk stOk 32128 64 = true := by decide +kernel
theorem s_503 : KRup4.allOk stOk 32192 64 = true := by decide +kernel

end Four
