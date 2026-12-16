import Four.Form

/-!
# Kernel evaluations (stOk)
-/

namespace Four

theorem s_475 : KRup4.allOk stOk 30400 64 = true := by decide +kernel
theorem s_476 : KRup4.allOk stOk 30464 64 = true := by decide +kernel
theorem s_477 : KRup4.allOk stOk 30528 64 = true := by decide +kernel
theorem s_478 : KRup4.allOk stOk 30592 64 = true := by decide +kernel
theorem s_479 : KRup4.allOk stOk 30656 64 = true := by decide +kernel

end Four
