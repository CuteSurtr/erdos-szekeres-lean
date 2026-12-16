import Four.Form

/-!
# Kernel evaluations (stOk)
-/

namespace Four

theorem s_508 : KRup4.allOk stOk 32512 64 = true := by decide +kernel
theorem s_509 : KRup4.allOk stOk 32576 64 = true := by decide +kernel
theorem s_510 : KRup4.allOk stOk 32640 64 = true := by decide +kernel
theorem s_511 : KRup4.allOk stOk 32704 64 = true := by decide +kernel
theorem s_512 : KRup4.allOk stOk 32768 64 = true := by decide +kernel

end Four
